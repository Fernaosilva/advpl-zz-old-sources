#include "protheus.ch"
#include "CNTAUPD03.CH"

// data da ultima atualização realizada
#define CMP_LAST_UPDATED "12/01/2012"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdtGCT03 ³ Autor ³ Marcelo Custodio      ³ Data ³ 02.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao dos dicionarios do GCT - Gestao de Contratos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GCTUPD02 - Para execucao a partir do Remote                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaGCT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Main Function GCTUPD03()

cArqEmp := "SigaMat.Emp"
nModulo		:= 69
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd  	:= 	{}
PRIVATE aREOPEN	 	:= 	{} 
PRIVATE aFathers 	:=	{}
PRIVATE aMenus		:=	{}

Set Dele On

lHistorico 	:=   MsgYesNo(OemToAnsi(STR0001) + CMP_LAST_UPDATED + OemToAnsi(STR0002) + OemToAnsi(STR0003), OemToAnsi(STR0004)) 
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 0,40 TITLE OemToAnsi(STR0005)
	
ACTIVATE 	WINDOW oMainWnd;
			ON INIT If(lHistorico,(Processa({|lEnd| CNUPDComp(@lEnd)},OemToAnsi(STR0006),OemToAnsi(STR0007),.F.) , oMainWnd:End()),oMainWnd:End()) 																		

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CNUPDComp    ³ Autor ³ Marcelo Custodio      ³ Data ³27/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente Dicionarios de dados      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador de dicionarios do SIGAGCT                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CNUPDComp()

Local nOpca      := 0
Local cCodEmp	 := "!!"

PRIVATE cMessage
PRIVATE aArqUpd  := {}
PRIVATE aREOPEN  := {}

cMens := OemToAnsi(STR0004) + Chr(13) + OemToAnsi(STR0008)//Mensagem Alternativa

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia Processamentoguir abrir o SX2 como exclusivo                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Aviso(OemToAnsi(STR0009) + CMP_LAST_UPDATED, cMens,{OemToAnsi(STR0010),OemToAnsi(STR0011)},3) == 1
	Processa({|lEnd| 	CNUProc(@lEnd)},OemToAnsi(STR0006),OemToAnsi(STR0007),.F.)
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CNUProc   ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CNUProc(lEnd)

Local cTexto    := ""
Local cFile     := ""
Local cMask     := STR0012
Local nRecno    := 0
Local nCont     :=0
Local nX			 := 0
Local nY			 := 0
Local cCOdEmp	 := "!!"
Local lOpen     := .F.
Local aRecnoSM0 := {}
Local oDlg

Private aEmpr	:= {}
PRIVATE aMsgErr	 	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica abertura do SM0                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Armazena empresas                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Varre empresas                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(aRecnoSM0)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Configura Ambiente                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SM0->(dbGoto(aRecnoSM0[nX,1]))
			RpcSetType(3) //-- Nao consome licensas
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 69 //SIGAGCT
			lMsFinalAuto := .F.   
			
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0013+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			ProcRegua(8)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX2) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0014) + " - " + OemToAnsi(STR0015))
			GCTUP03SX2()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX3) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0014) + " - " + OemToAnsi(STR0016))
			GCTUP03SX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX6) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			IncProc(OemToAnsi(STR0014) + " - " + OemToAnsi(STR0017))
			GCTUP03SX6()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX9) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0014) + " - " + OemToAnsi(STR0019))
			GCTUP03SX9()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices (SIX) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0014) + " - " + OemToAnsi(STR0020))
			GCTUP03SIX()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza estrutura das tabelas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			__SetX31Mode(.F.)
			For nY := 1 To Len(aArqUpd)
				IncProc(OemToAnsi(STR0021)+aArqUpd[nY]+"]")
				If Select(aArqUpd[nY])>0
					dbSelecTArea(aArqUpd[nY])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nY])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(OemToAnsi(STR0004),OemToAnsi(STR0022)+ aArqUpd[nY] + OemToAnsi(STR0023),{OemToAnsi(STR0024)},2)
					cTexto += OemToAnsi(STR0022)+aArqUpd[nY]+CHR(13)+CHR(10)
				EndIf
			Next nY
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza campo tipo de multa / bonificacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
   		CNUpTipo()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza eventos do M-Messenger            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0050))
   		CNUPCriaEvt()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza transacoes do controle de acesso  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0049))
			CNUPCriaTra()
			
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza menu                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		cTexto += CNUPMenu()

		If lOpen
			cTexto := OemToAnsi(STR0025)+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0026) From 3,0 to 340,417 PIXEL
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
±±³Fun‡…o    ³CNUPAtuSIX³ Autor ³Marcelo Custodio       ³ Data ³ 27/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP03SIX(lUnico)

Local cTexto 	:= ''
Local lSIX   	:= .F.
Local lNew   	:= .F.
Local aSIX   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local cAlias 	:= ''   

Default lUnico  := .F.
                  
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSIX com os indices a serem criados. Utilize a mesma ordem indicada na      ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut	 := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indice da tabela de amarracao da Medicao x Multas     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSIX,{"CNR","1","CNR_FILIAL+CNR_NUMMED","Num Medicao","Num Medicao","Num Medicao","S","","","S"})

If !lUnico	
	dbSelectArea("SIX")
	dbSetOrder(1)
	
	For i:= 1 To Len(aSIX)
		If !Empty(aSIX[i,1])
			If !dbSeek(aSIX[i,1]+aSIX[i,2])
				lNew:= .T.
			Else
				lNew:= .F.
			EndIf
			
			If lNew.Or.UPPER(Alltrim(aSIX[i,3]))!=UPPER(AllTrim(CHAVE))
				aAdd(aArqUpd,aSIX[i,1])		
				lSIX := .T.
				If !(aSIX[i,1]$cAlias)
					cAlias += aSIX[i,1]+"/"
				EndIf
		
				RecLock("SIX",lNew)
				For j:=1 To Len(aSIX[i])
					If FieldPos(aEstrut[j])>0
						FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
					EndIf
				Next j
				dbCommit()        
				MsUnLock()
			EndIf
			
			IncProc(OemToAnsi(STR0027))
		EndIf
	Next i
	
	If lSIX
		cTexto += OemToAnsi(STR0028)+cAlias+CHR(13)+CHR(10)
	EndIf   
EndIf

Return aSIX

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP03SX2³ Autor ³Marcelo Custodio       ³ Data ³ 27/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP03SX2(lUnico)

Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome 

Default lUnico := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXS com os arquivos a serem criadas. Utilize a mesma ordem indicada na     ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME"}

aAdd(aSx2,{"CNR","\DATA\","CNR990","Amarração Medicao x Multas","","","","E",0,"","","N"})


If !lUnico
	dbSelectArea("SX2")
	dbSetOrder(1)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A partir de um registro do SX2, carrega informacoes para gravacao de novo registro: path, no. ³
	//³ da empresa, modo de abertura. Neste exemplo, utilizou-se AF8.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX2->( dbSeek("CN9"))
	cPath := SX2->X2_PATH
	cNome := Substr(SX2->X2_ARQUIVO,4,5)
	cModo	:= SX2->X2_MODO
	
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
				SX2->X2_PATH    := cPath
				SX2->X2_ARQUIVO := aSX2[i,1]+cNome
				SX2->X2_MODO    := cModo
				dbCommit()
				MsUnLock()
				IncProc(OemToAnsi(STR0029))
			EndIf
		EndIf
	Next i    
EndIf

Return aSx2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP03SX3   ³ Autor ³Marcelo Custtodio   ³ Data ³ 27/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP03SX3(lUnico)

Local aSX3   	:= {}
Local aEstrut	:= {}
Local i      	:= 0    
Local j      	:= 0
Local lSX3	 	:= .F.
Local cTexto 	:= ''
Local cAlias 	:= ''   
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}   

Default lUnico := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CN4 - Multas / bonificacoes                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aSx3,{"CN4","10","CN4_TIPO","C",1,0,"Tipo movto.","","","Tipo de movimento","","","@!","Pertence('12')","€€€€€€€€€€€€€€ ","'1'","",1,"‡€","","","","S","A","R","","","1=Multa;2=Bonificacao","","","","","","","","N","",""})
AAdd(aSx3,{"CN4","06","CN4_VLDALT","C",80,0,"Form.Alt.Vld","Form.Alt.Vld","","Formula altern.validacao","Formula altern.validacion","","@!","","€€€€€€€€€€€€€€ ","","",1,"–€","","","","S","A","R","","","","","","","","","","","N","",""})
AAdd(aSx3,{"CN4","09","CN4_VLRALT","C",80,0,"Form.Alt.Vlr","Form.Alt.Vlr","","Formula valor alternativa","Formula valor alternativa","","@!","","€€€€€€€€€€€€€€ ","","",1,"–€","","","","S","A","R","","","","","","","","","","","N","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CN1 - Tipo de Contrato                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aSx3,{"CN1","05","CN1_MEDAUT","C",1,0,"Med. Automat","","","Medição Automática","","","@!","Pertence('12') .And. CN020Vld()","€€€€€€€€€€€€€€ ","","",1,"—€","","","","S","A","R","","","1=Sim;2=Não","1=Si;2=No","1=Yes;2=No","","","","","1","N","",""})
AAdd(aSx3,{"CN1","06","CN1_LMTMED","N",5,2,"Limite Med.","","","Limite de Medição","","","@E 99.99","Positivo()","€€€€€€€€€€€€€€ ","","",1,"–€","","","","S","A","R","","","","","","","","","","1","N","",""})
AAdd(aSx3,{"CN1","07","CN1_PRDALT","C",20,0,"Dias / Aviso","","","Dias de aviso","","","@!","CN020VldDt()","€€€€€€€€€€€€€€ ","","",1,"–€","","","","S","A","R","","","","","","","","","","1","N","",""})
AAdd(aSx3,{"CN1","08","CN1_TPMULT","C",1,0,"Multa/Bonif.","","","Aplica. das Multas/Bonif.","","","@!","Pertence('12')","€€€€€€€€€€€€€€ ","","",1,"‡€","","","","S","A","R","","","1=Recebimento;2=Medicao","1=Recebimento;2=Medicao","1=Recebimento;2=Medicao","","","","","1","N","",""})
AAdd(aSx3,{"CN1","09","CN1_MULMAN","C",1,0,"Mult.Manual","","","Multas / bonific. manuais","","","@!","Pertence('1234')","€€€€€€€€€€€€€€ ","'4'","",1,"‡€","","","","S","A","R","","","1=Nao permite;2=Multas;3=Bonificacoes;4=Ambos","1=Nao permite;2=Multas;3=Bonificacoes;4=Ambos","1=Nao permite;2=Multas;3=Bonificacoes;4=Ambos","","","","","1","N","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CNL - Tipos de Planilha                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aSx3,{"CNL","03","CNL_LMTAVS","N",5,2,"Perc. Aviso","","","Percentual de aviso","","","@E 99.99","Positivo()","€€€€€€€€€€€€€€ ","","",1,"x€","","","","S","A","R","","","","","","","","","","","N","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CNR - Amarracao Medicao x Multas                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aSx3,{"CNR","01","CNR_FILIAL","C",02,0,"Filial"      ,"","","Filial do Sistema"        ,"","",""                    ,""                               ,"€€€€€€€€€€€€€€€",""   ,"",1,"„€","","","","" ,"" ,"" ,"","",""                     ,"","","","","","","","N","",""})
AAdd(aSx3,{"CNR","02","CNR_NUMMED","C",06,0,"Num Medicao" ,"","","Numero da Medicao"        ,"","","@!"                  ,"ExistCpo('CND',M->CNR_NUMMED,4)","€€€€€€€€€€€€€€€",""   ,"",1,"€€","","","","" ,"A","R","","",""                     ,"","","","","","","","N","",""})
AAdd(aSx3,{"CNR","03","CNR_TIPO"  ,"C",01,0,"Tipo / Movto","","","Tipo de Movimento"        ,"","","@!"                  ,"Pertence('12')"                 ,"€€€€€€€€€€€€€€ ","'1'","",1,"‡€","","","","S","A","R","","","1=Multa;2=Bonificacao","","","","","","","","N","",""})
AAdd(aSx3,{"CNR","04","CNR_DESCRI","C",50,0,"Descricao"   ,"","","Descr.multa / Bonificacao","","","@!"                  ,""                               ,"€€€€€€€€€€€€€€ ",""   ,"",1,"–€","","","","S","A","R","","",""                     ,"","","","","","","","N","",""})
AAdd(aSx3,{"CNR","05","CNR_VALOR" ,"N",14,2,"Valor"       ,"","","Valor do movimento"       ,"","","@E 99,999,999,999.99",""                               ,"€€€€€€€€€€€€€€ ",""   ,"",1,"x€","","","","S","A","R","","",""                     ,"","","","","","","","N","",""})
AAdd(aSx3,{"CNR","06","CNR_MODO"  ,"C",01,0,"Modo"        ,"","","Modo do Movimento"        ,"","","@!"                  ,"Pertence('12')"                 ,"€€€€€€€€€€€€€€€",""   ,"",1,"€€","","","","S","A","R","","","1=Automatico;2=Manual","","","","","","","","N","",""})
  
If !lUnico
	dbSelectArea("SX3")
	dbSetOrder(2)                                                                                                                                                              
	
	For i:= 1 To Len(aSX3)
		If !Empty(aSX3[i][1])
			If !dbSeek(aSX3[i,3])	
				RecLock("SX3",.T.)
			Else	
				RecLock("SX3",.F.)
			Endif
			For j:=1 To Len(aSX3[i])		
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			IncProc(OemToAnsi(STR0030))
		EndIf
	Next i  
	
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Corrige X3_VALID do CND_CONTRA                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If dbSeek("CND_CONTRA") .And. Empty(SX3->X3_VALID)
		RecLock("SX3",.F.)
		X3_VALID := "ExistCpo('CN9')"
		MsUnlock()
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Corrige X3_F3 do CND_CONTRA                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If dbSeek("CND_CONTRA") .And. Empty(SX3->X3_F3)
		RecLock("SX3",.F.)
		X3_F3 := "CN9"
		MsUnlock()
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Corrige descricao e ordem dos campos CN4_CODIGO,  ³
	//³ CN4_DESCRI,CN4_FORMUL e CN4_DESFOR devido aos     ³
	//³ novos campos do arquivo CN4                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If dbSeek("CN4_CODIGO")
		RecLock("SX3",.F.)
		X3_DESCRIC := "Codigo de Multa/Bonif."
		MsUnlock()
	EndIf
	
	If dbSeek("CN4_DESCRI")
		RecLock("SX3",.F.)
		X3_DESCRIC := "Descricao da Multa/Bonif."
		MsUnlock()
	EndIf
	
	If dbSeek("CN4_FORMUL")
		RecLock("SX3",.F.)
		X3_ORDEM  := "07"
		X3_TITULO := "Valor"
		X3_TITSPA := "Valor"
		X3_DESCRIC:= "Formula para valor"
		X3_DESCSPA:= "Formula para valor"
		MsUnlock()
	EndIf
	
	If dbSeek("CN4_DESFOR")
		RecLock("SX3",.F.)
		X3_ORDEM  := "08"
		X3_TITULO := "Form. Valor"
		X3_TITSPA := "Form. Valor"
		X3_DESCRIC:= "Descr. da Formula / valor"
		X3_DESCSPA:= "Descr. de Formula / valor"
		MsUnlock()
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retira obrigatoriedade dos campos CN4_VALID e CN4_FORMUL ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If dbSeek("CN4_VALID") .And. X3_RESERV == "‡€"
		RecLock("SX3",.F.)
		X3_RESERV := "†€"
		MsUnlock()
	EndIf
	
	If dbSeek("CN4_FORMUL") .And. X3_RESERV == "‡€"
		RecLock("SX3",.F.)
		X3_RESERV := "†€"
		MsUnlock()
	EndIf
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Corrige X3_F3 do CND_NUMMED                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If dbSeek("CND_NUMMED") .And. Empty(SX3->X3_VALID)
		RecLock("SX3",.F.)
		X3_F3 := "ExistChav('CND')"
		MsUnlock()
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CN1_LMTMED                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Informa o percentual limite das medições ')
	AADD(aHelpPor,' além do previsto em cronograma')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Informa el porcentaje limite de ')
	AADD(aHelpSpa,'las mediciones ademas de lo previsto en calendario.')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CN1_LMTMED",aHelpPor,aHelpEng,aHelpSpa,.T.)	 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CN4_TIPO                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Tipo de movimento. Indica se o movimento ')
	AADD(aHelpPor,'é de multa ou bonificação.')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Tipo de movimiento. Indica si el movimient')
	AADD(aHelpSpa,' es de multa o de bonificacion. ')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CN4_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CN4_VLDALT                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Fórmula alternativa de validação')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CN4_VLDALT",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CN4_VLRALT                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Fórmula alternativa de cálculo do valor')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CN4_VLRALT",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CN1_MEDAUT                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Informa se o contrato é medido automaticamente ')
	AADD(aHelpPor,'através de um JOB ou manualmente através da rotina Medições')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Informa si el contrato se mide automaticamente ')
	AADD(aHelpSpa,'por un JOB o manualmente por la rutina Mediciones.')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CN1_MEDAUT",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CN1_DENUNC                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Informa período em dias, para emissão de alerta sobre ')
	AADD(aHelpPor,'o término da vigência do contrato')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CN1_DENUNC",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CN1_TPMULT                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Informa em qual momento serão ')
	AADD(aHelpPor,'aplicadas as multas de contrato.')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Informa en cual momento se aplicaran ')
	AADD(aHelpSpa,'las multas de contrato.   ')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CN1_TPMULT",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CN1_MULMAN                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Indica a permissao de uso do recurso de multas')
	AADD(aHelpPor,'e bonificacoes inseridos manualmente.')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Indica el permiso para usar el recurso de multas')
	AADD(aHelpSpa,'y bonificaciones incluidas manualmente.')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CN1_MULMAN",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNL_LMTMED                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Informa percentual mínimo da planilha, ')
	AADD(aHelpPor,'para emissão de alerta.')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNL_LMTMED",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNR_NUMMED                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Número da medilçao onde a multa/bonificação foi aplicada')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNR_NUMMED",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNR_TIPO                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Tipo da incidência sobre a medição, multa ou bonificação')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNR_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNR_DESCRI                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Descrição da multa/bonificação')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNR_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNR_VALOR                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Valor aplicado sobre a medição')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNR_VALOR",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNR_MODO                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Modo da incidência, automática/manual')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNR_MODO",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	If lSX3
		cTexto := OemToAnsi(STR0031)+cAlias+CHR(13)+CHR(10)
	EndIf    
EndIf

Return aSx3
                 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP03SX6   ³ Autor ³Aline Sebrian       ³ Data ³ 18/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP03SX6(lUnico)

Local aSX6   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := '' 

Default lUnico := .F.
              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX6 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}
 	
Aadd(aSX6,{"  ","MV_CNSUGME","C","Indica se sugere quantidade no momento da medicao" ,"Indica si sugiere cantidad al hacer la medicion de" ,""                                                  ,"do contrato"                                       ,"contrato."                                      ,""                        ,""                        ,""                        ,"","1"       ,"1"       ,"1"       ,"S"})
Aadd(aSX6,{"  ","MV_MEDPEND","C","Informa se durante a rotina de medição automática ",""                                                   ,""                                                  ,"o sistema deve encerrar as medições já existentes ",""                                               ,""                        ,"para a mesma competência",""                        ,"","1"       ,"1"       ,"1"       ,"S"})
Aadd(aSX6,{"  ","MV_MEDDIAS","N","Informa quantos dias o sistema deve retornar para" ,"Informa cuantos dias el sistema debe devolver para" ,""                                                  ,"verificar pendencias de medicao na rotina de medic","comprobar pendencias de medicion en esta rutina",""                        ,"ao automatica do SIGAGCT"," automatica del SIGAGCT.","","0"       ,"0"       ,"0"       ,"S"})
Aadd(aSX6,{"  ","MV_ATUGCT" ,"D","Data de atualizacao do sistema, usada pela rotina ",""                                                   ,""                                                  ,"de emissão de eventos do SIGAGCT."                 ,""                                               ,""                        ,""                        ,""                        ,"","20060101","20060101","20060101","S"})

If !lUnico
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
				IncProc(OemToAnsi(STR0032))
			EndIf
		EndIf
	Next i
	
	If lSX6
		cTexto := OemToAnsi(STR0033)+cAlias+CHR(13)+CHR(10)
	EndIf 
EndIf

Return aSX6

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CNUPAtuSX9³ Autor ³Marcelo Custodio       ³ Data ³ 27/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX9                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP03SX9(lUnico)

Local aSX9   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0    

Default lUnico := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX9 com os relacionamentos a serem criados. Utilize a mesma ordem indicada na  ³
//³ matriz aEstrut                                                             		                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := {"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Relaciona CND X CNR       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSx9,{"CND","003","CNR","CND_NUMMED","CNR_NUMMED","S","1","N","","S","S"})

If !lUnico
	dbSelectArea("SX9")
	dbSetOrder(2) // n + X9_DOM
	
	For i:= 1 To Len(aSX9)
		If !Empty(aSX9[i][1])                                                    
			If !dbSeek(aSX9[i,3]+aSX9[i,1] )	
				RecLock("SX9",.T.)
		            
				For j:=1 To Len(aSX9[i])		
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSX9[i,j])
					EndIf
				Next j
		  
				dbCommit()        
				MsUnLock()
				IncProc(OemToAnsi(STR0035))
			EndIf
		EndIf
	Next i   
EndIf
Return aSx9
                                                                                  
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CNUPMenu	 ³ Autor ³ Marcelo Custodio      ³ Data ³ 27/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclui nova opcao de menu					               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Ver parametros enviados								       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function CNUPMenu()
Local aMenuInc	:={}
Local cTexto	:=""
Local nX    	:=0
aLog:={}

//Inclusao no Menu
aadd(aMenuInc,{10,{"Processamento","",""},"&Miscelanea","",{},"69"}) 	//Item Menu Cadastros
aadd(aMenuInc,{10,{"Med. Automatica","",""},"Processamento","CNTA260",{"CND"},"69"}) 	//Item Menu Cadastros

AtuMenu(aMenuInc)
For nX := 1 to Len(aLog)
	cTexto+=aLog[nX]+chr(13)+CHR(10)
Next i
Return cTexto

//Atualizacao de Menus
Static Function BuildRecur( aXnu, oTree1, i, nTipo, lNoSon, nSkip )
Local nI
Local nX
Local nK
Local cTitle
Local cFolder
Local cTipo
Local aReg
Local cAlias
Local cCargo
Local cFather
//Novas
Default lNoSon	:= .F.   
Default i		:= 1
Default nTipo	:= 1
Default nSkip	:= 0
Default aMenus	:= {}

For nI := 1 To Len( aXnu )
	nNext 	:= nNext + 1
	cTipo	:= StrZero(nTipo,1)+"0"
	If ( ValType( aXnu [nI][3] ) == 'A' )
		cFather := If(Len(aFathers)>0,aFathers[Len(aFathers)],StrZero(nI,1)+"0")
		lNoSon	:= Ascan( aXnu[nI][3], {|x| ValType(x[3]) == "A" } ) == 0
		nSkip 	+= 1
		cCargo  := cTipo+StrZero(nNext,6,0)
		aReg := {Str(nTipo,1)+"0",;
				 {Padr(aXnu[nI][1][1],25),Padr(aXnu[nI][1][2],25),Padr(aXnu[nI][1][3],25)},;
				 Space(10),;
				 Space(90),;
				 Space(10),;
				 Space(02),;
				 cCargo,;
				 cFather,;
				 i,;
				 "",;
				 1}
		aReg[10] := StrZero(i,6,0)+aReg[7]
		Aadd(aMenus,Aclone(aReg))
		cFather := cCargo
		Aadd( aFathers, cFather )
		BuildRecur( aXnu [nI][3],, i, nTipo, lNoSon, @nSkip )
		Adel( aFathers, Len(aFathers) )
		ASize( aFathers, Len(aFathers)-1 )
	Else
		cFather := aFathers[Len(aFathers)]
		cAlias := aXnu[nI,2]
		For nX:=1 To Len(aXnu[nI,4])
			cAlias += aXnu[nI,4,nX]
		Next nX
		aReg := {Str(nTipo,1)+"0",;
				 {Padr(aXnu[nI][1][1],25),Padr(aXnu[nI][1][2],25),Padr(aXnu[nI][1][3],25)},;
				 aXnu [nI][3],;
				 cAlias,;
				 aXnu [nI][5],;
				 aXnu [nI][6],;
				 cTipo+StrZero(nNext,6,0),;
				 cFather,;
				 i,;
				 "",;
				 aXnu [nI][7]}
		aReg[10] := StrZero(i,6,0)+aReg[7]
		If !Empty(cFather)
			aReg[8] := cFather
		EndIf
		Aadd(aMenus,Aclone(aReg))
	EndIf
Next

Return

Static Function AtuMenu(aMenuInc)
Local cStartPath	:= GetSrvProfString("Startpath","")
Local nI			:=1 
Local nX			:=1 
Local cFile 		:= cStartPath+If(Right(cStartPath,1)=="\","","\")+"SIGAGCT.XNU"
Local i				:=3
Local cAlias		:=""
Local cAcesso		:=""
Local nEnd 			:=0
Local cDescFather	:=""
Local cProg			:=""
Local aAlias		:={}

Private nNext		:=0
Private aNewMnu		:={}
Private cTab		:= Chr(9)

aXnu := XNULoad( cFile )
For nI := 1 To Len( aXnu )
	If ( ValType( aXnu [nI][3] ) == 'A' )
		cCargo := Padr("@"+StrZero(i,3,0)+StrZero(nI,1)+"0",10)
 		cFather := StrZero(nI,1)+"0"
 		Aadd( aFathers, cFather )
		BuildRecur( aXnu [nI][3],, i, nI )
	Else
		cCargo := StrZero(i,1)+"0"+StrZero(nNext,6,0)
	EndIf
Next nI
aAdd(aLog,"Opcoes de Menu:")
For nI:=1 to Len(aMenuInc)
	cAcesso		:=""
	cAlias		:=""
	nTipo		:=aMenuInc[nI][1]
	aItemMenu	:=Aclone(aMenuInc[nI][2])
	cDescFather	:=If(aMenuInc[nI][3]=Nil,"",aMenuInc[nI][3])
	cProg		:=If(aMenuInc[nI][4]=Nil,"",aMenuInc[nI][4])
	aAlias		:=aMenuInc[nI,5]
	cModulo		:=aMenuInc[nI,6]
	If Valtype(aAlias)=="A".AND.Len(aAlias)>0
		cAcesso	:="xxxxxxxxxx"
		cAlias	:="E"
		For nX:=1 To Len(aAlias)
		   cAlias += aAlias[nX]
		Next nX
	EndIf
    //Verifica se a opcao ja existe no Menu
	If (nPosFather:=Ascan(aMenus,{|x| AllTrim(Upper(x[2,1])) == Alltrim(Upper(Padr(aItemMenu[1],25))).AND.Alltrim(Upper(cProg))==Alltrim(Upper(x[3]))}))>0
       Loop
    EndIf   
	nNext++
	//Determinara o sequencia do Pai (GRUPO) atraves do Nome informado
	cFather	:=StrZero(nTipo,2)
	If (nPosFather:=Ascan(aMenus,{|x|  AllTrim(Upper(x[2,1])) == Alltrim(Upper(cDescFather)) }))>0
		If Empty(aMenus[nPosFather,3]).AND.Strzero(nTipo,2)==aMenus[nPosFather,1]
			cFather	:=aMenus[nPosFather,7]
		Else
			cFather	:=aMenus[nPosFather,8]
		EndIf	
	EndIf
	//criando a estrutura da nova opcao de menu
	aReg := {;
	StrZero(nTipo,2)														,;  //01-Grupo de Menu
	{Padr(aItemMenu[1],25),Padr(aItemMenu[2],25),Padr(aItemMenu[3],25)}	,;  //02-Item de menu nos 3 idiomas {Porugues, Espanhol, Ingles}
	Upper(cProg)															,;  //03-Programa que ira executar
	cAlias																	,;  //04-Enable+ Lista de Alias
	cAcesso																	,;  //05-Lista de opcao do browse
	cModulo																	,;	//06-Codigo do modulo
	Strzero(nTipo,2)+StrZero(nNext,6,0)							     	,;  //07-Grupo do Menu+Sequencia de linha
	cFather																	,;	//08-Nivel do Menu Pai
	i																		,;	//09-Fixo 3
	StrZero(i,6,0)+StrZero(nTipo,2)+StrZero(nNext,6,0)						,;	//10-????																		,;
	1																		 } 	//11-Tipo do Menu sempre 1
	
	//Adicionando a nova opcao no 
	Aadd(aMenus,Aclone(aReg))
	aAdd(aLog,"              "+Padr(aItemMenu[1],25))
Next nI
aMenus 	:= Asort(aMenus,,,{|x,y| x[7]<y[7]})

For nI:=1 to Len(aMenus)
	cNext	:=aMenus[nI,7]
	cFather	:=aMenus[nI,8]
	Aadd(aNewMnu,Aclone(aMenus[nI]))
	nLen := Len(aNewMnu)
	aNewMnu[nI][7]	 := Empty(aMenus[nI][3])
	aNewMnu[nI][8] 	 := cNext
	aNewMnu[nI][9]	 := cFather
	aNewMnu[nI][10]	 := .F.
Next nI
BuildXNU( cFile, aMenus )
Return nil

Static Function BuildXNU( cFile, aNewXNU )
Local i
Local nHdl
Local bSeek
Local cBackup
Local nBytes := 0
Local aTipos := {"10","20","30","40"}
Local cArquivo
Local cDir
Local nAt
Local aStruct
Local cTab	:= Chr(9)
aStruct:= 	{	{ "&Atualizaçoes","&Actualizaciones", "&Updates" },;
				{ "&Consultas", "&Consultas", "&Queries" },;
				{ "&Relatorios", "&Informes", "&Reports" },;
				{ "&Miscelanea", "&Miscelanea", "&Miscellaneous" }}

nAt := At( '.', cFile )
If nAt > 0
	cArquivo := Subs(Upper(cFile), 1, nAt -1 ) + RetExtMnu()
Else
	cArquivo := AllTrim(Upper(cFile)) + RetExtMnu()
EndIf
//cria backup do arquivo
cBackup := StrTran(cArquivo,".X",".#")
Frename(cArquivo,cBackup)

//cria e verifica se houve sucesso
nHdl := Fcreate(cArquivo)
If nHdl < 0
	MsgAlert("Não foi possível criar o arquivo "+cArquivo+" .","Atenção") //"Não foi possível criar o arquivo " # "Atenção"
	aAdd(aLog,"Não foi possível criar o arquivo "+cArquivo+" .")
Else

	FWrite( nHdl, '<ApMenu>' + CRLF )
	FWrite( nHdl, cTab + '<DocumentProperties>' + CRLF )
	FWrite( nHdl, cTab + cTab + '<Module>'+Subs(Upper(cFile), 1, At( '.', cFile ) -1 )+'</Module>' + CRLF )
	FWrite( nHdl, cTab + cTab + '<Version>7.10</Version>' + CRLF )
	FWrite( nHdl, cTab + '</DocumentProperties>' + CRLF )
	For i := 1 To Len(aTipos)
		FWrite( nHdl, cTab + '<Menu Status="Enable">' + CRLF )
		FWrite( nHdl, cTab + '	<Title lang="pt">'+aStruct[i][1]+'</Title>' + CRLF )
		FWrite( nHdl, cTab + '	<Title lang="es">'+aStruct[i][2]+'</Title>' + CRLF )
		FWrite( nHdl, cTab + '	<Title lang="en">'+aStruct[i][3]+'</Title>' + CRLF )
	
		bSeek := &("{|x| x[9] == '"+aTipos[i]+"'}" )
		SearchWriteItem(nHdl,bSeek,2)
		
		FWrite( nHdl, cTab + '</Menu>' + CRLF )

	Next
	FWrite( nHdl, '</ApMenu>' + CRLF )
	Fclose(nHdl)
	DbCommit()
	aAdd(aLog,"Criado o arquivo de menu :"+cArquivo+" .")
EndIf
Return

Static Function SearchWriteItem(nHdl,bSeek,nTabs)
Local nStart := 1
Local nPos := 0
Local nEnd := Len(aNewMnu)
Local bBlock
Local cBuffer
Local aGroups := {}
Local nWrite := 0
Local lHasGroup := .F.
Local cStatus	:= ""
Local nJ

Local cTable

While ( nPos := Ascan(aNewMnu,bSeek,nStart)) > 0
	If ( aNewMnu[nPos][7] )
		
		FWrite( nHdl, Replicate(cTab, nTabs) + '<Menu Status="Enable">' + CRLF )
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Title lang="pt">' + Capital(AllTrim(aNewMnu [nPos][2][1])) + '</Title>' + CRLF )
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Title lang="es">' + Capital(AllTrim(aNewMnu [nPos][2][2])) + '</Title>' + CRLF )
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Title lang="en">' + Capital(AllTrim(aNewMnu [nPos][2][3])) + '</Title>' + CRLF )
		
		Aadd(aGroups,aNewMnu[nPos][8])
        bBlock := &("{|x| x[9] == '"+aNewMnu[nPos][8]+"'}")
		SearchWriteItem(nHdl,bBlock,nTabs+1)
		
		FWrite( nHdl, Replicate(cTab, nTabs) + '</Menu>' + CRLF )
		
    ElseIf ( Ascan(aGroups,{|x| x == aNewMnu[nPos][9]}) == 0 )
		
		cStatus := Subs(aNewMnu[nPos][4],1,1)
		FWrite( nHdl, Replicate(cTab, nTabs) + '<MenuItem Status="'+If(cStatus=="D",'Disable',If(cStatus=="H",'Hidden','Enable'))+'">' + CRLF )		
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Title lang="pt">' + Capital(AllTrim(aNewMnu [nPos][2][1])) + '</Title>' + CRLF )
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Title lang="es">' + Capital(AllTrim(aNewMnu [nPos][2][2])) + '</Title>' + CRLF )
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Title lang="en">' + Capital(AllTrim(aNewMnu [nPos][2][3])) + '</Title>' + CRLF )
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Function>' + AllTrim(aNewMnu [nPos][3]) + '</Function>' + CRLF )
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Type>' + AllTrim( Str(aNewMnu [nPos][11]) ) + '</Type>' + CRLF )
		
		For nJ := 2 To Len( aNewMnu [nPos][4] ) Step 3
		
			cTable := Subs( aNewMnu [nPos][4], nJ, 3 )
			
			If ( cTable == '...' )
                Exit
			Else
				FWrite( nHdl, Replicate(cTab, nTabs) + '	<Tables>' + cTable + '</Tables>' + CRLF )		
			EndIf
		
		Next
		
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Access>' + aNewMnu [nPos][5] + '</Access>' + CRLF )		
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Module>' + aNewMnu [nPos][6] + '</Module>' + CRLF )		
   		FWrite( nHdl, Replicate(cTab, nTabs) + '</MenuItem>' + CRLF )
		
	EndIf
	
	nStart := nPos+1
	If ( nStart > nEnd )
		Exit
	EndIf
End
Return nWrite

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GCT                                            ³±±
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
	Aviso( OemToAnsi(STR0004), OemToAnsi(STR0036), { OemToAnsi(STR0010) }, 2 ) 
EndIf                                 

Return( lOpen )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CNUPTipo   ³ Autor ³Sergio Silveira       ³ Data ³04/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alimenta o campo tipo de multa / bonificacao               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GCT                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CNUPTipo()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o campo tipo como multa em todos os registros que estiverem em branco ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         
CN4->( dbGotop() ) 

While !CN4->( Eof()) 
	If Empty( CN4->CN4_TIPO )   
	   Reclock( "CN4", .F. ) 
		CN4->CN4_TIPO := "1" // Multa 
		CN4->( MsUnlock()) 
	EndIf 	
	CN4->( dbSkip() ) 		
EndDo                    

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CNUPCriaTra³ Autor ³Marcelo Custodio      ³ Data ³03/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria novas transacoes para o controle de acesso do SIGAGCT ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GCT                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CNUPCriaTra()
Local aTrans :={}
Local cCodFil:=Space(FWSizeFilial())
Local nx

aAdd(aTrans,{"031",STR0038,"002"})//"Caucoes - Visualizacao"
aAdd(aTrans,{"032",STR0039,"006"})//"Planilhas - Visualizacao"
aAdd(aTrans,{"033",STR0040,"010"})//"Cronogramas - Visualizacao"
aAdd(aTrans,{"034",STR0041,"014"})//"Documentos - Visualizacao"
aAdd(aTrans,{"035",STR0042,"020"})//"Medicoes - Visualizacao"
aAdd(aTrans,{"037",STR0044,"001"})//"Contratos - Visualizacao"
aAdd(aTrans,{"038",STR0051,"014"})//"Documentos - Banco de Conhec."

If AliasInDic("CNO")
	dbSelectArea("CNO")
	dbSetOrder(1)
	For nx:=1 to len(aTrans)
		If !dbSeek(cCodFil+aTrans[nx,1])
			RecLock("CNO",.T.)
			CNO->CNO_CODTRA := aTrans[nx,1]
		else
			RecLock("CNO",.F.)
		EndIf
		CNO->CNO_DESCRI := aTrans[nx,2]
		CNO->CNO_CODPAI := aTrans[nx,3]
		MsUnlock()
	Next
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CNUPCriaEvt³ Autor ³Marcelo Custodio      ³ Data ³03/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria novos eventos da M-Messenger na tabela E3 na SX5      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GCT                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CNUPCriaEvt()
Local aEvt :={}
Local cCodFil:=xFilial("SX5")
Local nx

aAdd(aEvt,{"038",STR0045})//"Denuncia do Contrato - (SIGAGCT)"
aAdd(aEvt,{"039",STR0046})//"Termino do Contrato - (SIGAGCT)"
aAdd(aEvt,{"040",STR0047})//"Limite de saldo das planilhas de contrato - (SIGAGCT)"
aAdd(aEvt,{"041",STR0048})//"Log de execucao das medicoes automaticas - (SIGAGCT)"

dbSelectArea("SX5")
dbSetOrder(1)
For nx:=1 to len(aEvt)
	If !dbSeek(cCodFil+"E3"+aEvt[nx,1])
		RecLock("SX5",.T.)
		SX5->X5_FILIAL := cCodFil
		SX5->X5_TABELA := "E3"
		SX5->X5_CHAVE  := aEvt[nx,1]
		SX5->X5_DESCRI := aEvt[nx,2]
		MsUnlock()
	EndIf
Next

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GCTUPHelp ³ Autor ³Aline Sebrian          ³ Data ³ 11/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza help de campo do sistema                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGCT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GCTUP03Help()
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}    
Local cTexto   := ""  
Local cAlias   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CN1_LMTMED                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Informa o percentual limite das medições ')
AADD(aHelpPor,' além do previsto em cronograma')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Informa el porcentaje limite de ')
AADD(aHelpSpa,'las mediciones ademas de lo previsto en calendario.')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CN1_LMTMED",aHelpPor,aHelpEng,aHelpSpa,.T.)	 

cAlias += "CN1/"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CN4_TIPO                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Tipo de movimento. Indica se o movimento ')
AADD(aHelpPor,'é de multa ou bonificação.')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Tipo de movimiento. Indica si el movimient')
AADD(aHelpSpa,' es de multa o de bonificacion. ')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CN4_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CN4_VLDALT                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Fórmula alternativa de validação')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CN4_VLDALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CN4_VLRALT                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Fórmula alternativa de cálculo do valor')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CN4_VLRALT",aHelpPor,aHelpEng,aHelpSpa,.T.)

cAlias += "CN4/"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CN1_MEDAUT                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Informa se o contrato é medido automaticamente ')
AADD(aHelpPor,'através de um JOB ou manualmente através da rotina Medições')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Informa si el contrato se mide automaticamente ')
AADD(aHelpSpa,'por un JOB o manualmente por la rutina Mediciones.')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CN1_MEDAUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CN1_DENUNC                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Informa período em dias, para emissão de alerta sobre ')
AADD(aHelpPor,'o término da vigência do contrato')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CN1_DENUNC",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CN1_TPMULT                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Informa em qual momento serão ')
AADD(aHelpPor,'aplicadas as multas de contrato.')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Informa en cual momento se aplicaran ')
AADD(aHelpSpa,'las multas de contrato.   ')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CN1_TPMULT",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CN1_MULMAN                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Indica a permissao de uso do recurso de multas')
AADD(aHelpPor,'e bonificacoes inseridos manualmente.')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Indica el permiso para usar el recurso de multas')
AADD(aHelpSpa,'y bonificaciones incluidas manualmente.')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CN1_MULMAN",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNL_LMTMED                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Informa percentual mínimo da planilha, ')
AADD(aHelpPor,'para emissão de alerta.')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNL_LMTMED",aHelpPor,aHelpEng,aHelpSpa,.T.)
cAlias += "CNL/"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNR_NUMMED                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Número da medilçao onde a multa/bonificação foi aplicada')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNR_NUMMED",aHelpPor,aHelpEng,aHelpSpa,.T.)  
cAlias += "CNR/"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNR_TIPO                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Tipo da incidência sobre a medição, multa ou bonificação')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNR_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNR_DESCRI                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Descrição da multa/bonificação')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNR_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNR_VALOR                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Valor aplicado sobre a medição')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNR_VALOR",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNR_MODO                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Modo da incidência, automática/manual')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNR_MODO",aHelpPor,aHelpEng,aHelpSpa,.T.)

cTexto := OemToAnsi(STR0056)+ cAlias

Return cTexto
                      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GCTUP03AtuBD ³ Autor ³Aline Sebrian       ³ Data ³ 11/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza dicionario SX3 				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGCT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GCTUP03AtuBD()  
Local cTexto:= ""   
Local cAlias:= ""

dbSelectArea("SX3")
dbSetOrder(2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Corrige X3_VALID do CND_CONTRA                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dbSeek("CND_CONTRA") .And. Empty(SX3->X3_VALID)
	RecLock("SX3",.F.)
	X3_VALID := "ExistCpo('CN9')"
	MsUnlock()
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Corrige X3_F3 do CND_CONTRA                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dbSeek("CND_CONTRA") .And. Empty(SX3->X3_F3)
	RecLock("SX3",.F.)
	X3_F3 := "CN9"
	MsUnlock()
EndIF 

cAlias += "CND/"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Corrige descricao e ordem dos campos CN4_CODIGO,  ³
//³ CN4_DESCRI,CN4_FORMUL e CN4_DESFOR devido aos     ³
//³ novos campos do arquivo CN4                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dbSeek("CN4_CODIGO")
	RecLock("SX3",.F.)
	X3_DESCRIC := "Codigo de Multa/Bonif."
	MsUnlock()
EndIf

If dbSeek("CN4_DESCRI")
	RecLock("SX3",.F.)
	X3_DESCRIC := "Descricao da Multa/Bonif."
	MsUnlock()
EndIf

If dbSeek("CN4_FORMUL")
	RecLock("SX3",.F.)
	X3_ORDEM  := "07"
	X3_TITULO := "Valor"
	X3_TITSPA := "Valor"
	X3_DESCRIC:= "Formula para valor"
	X3_DESCSPA:= "Formula para valor"
	MsUnlock()
EndIf

If dbSeek("CN4_DESFOR")
	RecLock("SX3",.F.)
	X3_ORDEM  := "08"
	X3_TITULO := "Form. Valor"
	X3_TITSPA := "Form. Valor"
	X3_DESCRIC:= "Descr. da Formula / valor"
	X3_DESCSPA:= "Descr. de Formula / valor"
	MsUnlock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retira obrigatoriedade dos campos CN4_VALID e CN4_FORMUL ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dbSeek("CN4_VALID") .And. X3_RESERV == "‡€"
	RecLock("SX3",.F.)
	X3_RESERV := "†€"
	MsUnlock()
EndIf

If dbSeek("CN4_FORMUL") .And. X3_RESERV == "‡€"
	RecLock("SX3",.F.)
	X3_RESERV := "†€"
	MsUnlock()
EndIf
           

cAlias += "CN4/"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Corrige X3_F3 do CND_NUMMED                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dbSeek("CND_NUMMED") .And. Empty(SX3->X3_VALID)
	RecLock("SX3",.F.)
	X3_F3 := "ExistChav('CND')"
	MsUnlock()
EndIF 

CNUpTipo()  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza transacoes do controle de acesso  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(OemToAnsi(STR0049))
CNUPCriaTra()
cAlias += "CNO/ "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza eventos do M-Messenger            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc(OemToAnsi(STR0050))
CNUPCriaEvt() 
cAlias += ", incluído os eventos 038,039,040 e 041 na tabela SX5 "


cTexto := OemToAnsi(STR0052) + cAlias 
Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GCTUPD003D ³ Autor ³TOTVS S.A.            ³ Data ³ 11/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna informacoes sobre o Update                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUPD003D()
Local aRet := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aRet, OemToAnsi(STR0053))
AAdd( aRet, OemToAnsi(STR0054))
AAdd( aRet, AliasInDic("CNR"))
AAdd( aRet, OemToAnsi(STR0055))

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³GCTUPD003 ³Autor  ³ TOTVS S.A.            ³Data  ³ 11/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Retorna informacoes para utilizacao do Update Unico SIGAGCT ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAGCT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUPD003()
Local aRet      := {{},{},{},{},{},{},{},{},{},{,}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                               ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                      ³
//³ aRet[02] - Array com os dados SX3                                      ³
//³ aRet[03] - Array com os dados SX5                                      ³
//³ aRet[04] - Array com os dados SX6                                      ³
//³ aRet[05] - Array com os dados SX7                                      ³
//³ aRet[06] - Array com os dados SIX                                      ³
//³ aRet[07] - Array com os dados SXA                                      ³
//³ aRet[08] - Array com os dados SXB                                      ³
//³ aRet[09] - Array com os dados SX9 (Integridade Referencial)            ³
//³ aRet[10.1] - Array com o nome da funcao de ajuste de Help e Perguntas  ³
//³ aRet[10.2] - Array com o nome da funcao de Carga de Dados              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRet[01] := GCTUP03SX2(.T.)
aRet[02] := GCTUP03SX3(.T.)
aRet[03] := {}
aRet[04] := GCTUP03SX6(.T.)
aRet[05] := {}
aRet[06] := GCTUP03SIX(.T.)
aRet[07] := {}
aRet[08] := {}
aRet[09] := GCTUP03SX9(.T.)
aRet[10,1] := "GCTUP03Help"
aRet[10,2] := "GCTUP03AtuBD"

Return(aRet)

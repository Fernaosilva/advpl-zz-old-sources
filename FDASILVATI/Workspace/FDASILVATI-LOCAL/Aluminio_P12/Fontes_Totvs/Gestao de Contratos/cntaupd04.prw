#include "protheus.ch"
#include "CNTAUPD04.CH"

// data da ultima atualização realizada
#define CMP_LAST_UPDATED "18/01/2012"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUPD04  ³ Autor ³ Marcelo Custodio      ³ Data ³ 31.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao dos dicionarios do GCT - Gestao de Contratos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GCTUPD04 - Para execucao a partir do Remote                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaGCT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Main Function GCTUPD04()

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
±±³Fun‡…o    ³CNUPDComp    ³ Autor ³ Marcelo Custodio      ³ Data ³31/08/06  ³±±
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
±±³Fun‡…o    ³CNUProc   ³ Autor ³Generico               ³ Data ³ 31/08/06 ³±±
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
			GCTUP04SX2()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX3) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0014) + " - " + OemToAnsi(STR0016))
			GCTUP04SX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX9) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0014) + " - " + OemToAnsi(STR0019))
			GCTUP04SX9()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices (SIX) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0014) + " - " + OemToAnsi(STR0020))
			GCTUP04SIX()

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
						
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next
		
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
±±³Fun‡…o    ³CNUPAtuSIX³ Autor ³Marcelo Custodio       ³ Data ³ 31/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP04SIX(lUnico)

Local cTexto 	:= ''
Local lSIX   	:= .F.
Local lNew   	:= .F.
Local aSIX   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local cAlias 	:= ''     

Default lUnico := .F.
                  
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSIX com os indices a serem criados. Utilize a mesma ordem indicada na      ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut	 := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indice da tabela de cronograma fisico                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSIX,{"CNS","1","CNS_FILIAL+CNS_CONTRA+CNS_REVISA+CNS_CRONOG+CNS_PARCEL+CNS_ITEM","Contrato + RevisÒo + Cronograma + Parcela + Item","","Contract + Review + Schedule + Installment + Item","S","","","S"})
aAdd(aSIX,{"CNS","2","CNS_FILIAL+CNS_CONTRA+CNS_REVISA+CNS_PLANI+CNS_ITEM"            ,"Contrato + RevisÒo + Planilha + Item"            ,"","Contract + Review + Worksheet + Item"             ,"S","","","S"})
	            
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
±±³Fun‡…o    ³GCTUP04SX2³ Autor ³Marcelo Custodio       ³ Data ³ 31/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP04SX2(lUnico)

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria tabela do cronograma fisico     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSx2,{"CNS","\DATA\","CNS990","Cronograma FÝsico","Cronograma Fisico","Physical schedule","","E",0,"","CNS_FILIAL+CNS_CONTRA+CNS_REVISA+CNS_CRONOG+CNS_PARCEL+CNS_PLANI+CNS_ITEM","S"})
         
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP04SX3³ Autor ³Marcelo Custtodio      ³ Data ³ 31/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP04SX3(lUnico)

Local aSX3   	:= {}
Local aEstrut	:= {}
Local i      	:= 0    
Local j      	:= 0
Local nTamFil := FWSizeFilial()
Local lSX3	 	:= .F.
Local cTexto 	:= ''
Local cAlias 	:= ''  
Local nTamParc  := 1 
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local cOrdem   := ""
Local lRet     := .F.  

Default lUnico := .F.  

SXG->(dbSetOrder(1))
If SXG->(dbSeek("011"))
	nTamParc := SXG->XG_SIZE
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica ordem do arquivo CN1       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := .F.
SX3->(DbSetOrder(1))
SX3->(MsSeek("CN1"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "CN1"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ CN1 - Tipo de Contrato                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd(aSx3,{"CN1",cOrdem,"CN1_CROFIS","C",1,0,"Cronog. Fis.","Cronog. Fis.","Phys. sched.","Cronograma Fisico","Cronograma Fisico","Physical schedule","@!","Pertence('12') .And. CN020Vld()","€€€€€€€€€€€€€€ ",""   ,"",1,"‡€","","","","S","A","R","","","1=Sim;2=Não"          ,"1=Si;2=No"            ,"1=Yes;2=No"            ,"","INCLUI","","","1","S","",""})

	cOrdem := Soma1(cOrdem)
	AAdd(aSx3,{"CN1",cOrdem,"CN1_TPLMT" ,"C",1,0,"Tp. Limite"  ,"Tp. Limite"  ,"Limit type"  ,"Tipo do Limite"   ,"Tipo do Limite"   ,"Limit type"       ,"@!","Pertence('12') .And. CN020Vld()","€€€€€€€€€€€€€€ ","'1'","",1,"‡€","","","","S","A","R","","","1=Financeiro;2=Fisico","1=Financeiro;2=Fisico","1=Financial;2=Physical","","","","","1","S","",""})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CNS - Cronograma fisico                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aSx3,{"CNS","01","CNS_FILIAL","C",nTamFil,0,"Filial"  ,"Sucursal","Branch"      ,"Filial do Sistema"   ,"","System branch"        ,"@!"             ,""               ,"€€€€€€€€€€€€€€€","",""   ,1,"€€","","","","" ,"" ,"" ,"","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"CNS","02","CNS_CONTRA","C",15,0,"Contrato"     ,""        ,"Contract"    ,"Codigo do Contrato"  ,"","Contract code"        ,"@!"             ,"ExistCpo('CN9')","€€€€€€€€€€€€€€°","","CN9",1,"‡€","","","","S","A","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"CNS","03","CNS_REVISA","C",03,0,"RevisÒo"      ,""        ,"Review"      ,"RevisÒo do Contrato" ,"","Contract review"      ,"@!"             ,""               ,"€€€€€€€€€€€€€€°","",""   ,1,"†€","","","","S","A","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"CNS","04","CNS_CRONOG","C",06,0,"Cronograma"   ,""        ,"Schedule"    ,"Num. do Cronograma"  ,"","Schedule number"      ,"@!"             ,""               ,"€€€€€€€€€€€€€€°","",""   ,1,"‡€","","","","S","A","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"CNS","05","CNS_PARCEL","C",nTamParc,0,"Parcela",""        ,"Installment" ,"Num. Parcela"        ,"","Number of installment","@!"             ,""               ,"€€€€€€€€€€€€€€°","",""   ,1,"‡€","","","","S","A","R","","","","","","","","","011","","S","",""})
AAdd(aSx3,{"CNS","06","CNS_PLANI" ,"C",06,0,"Planilha"     ,""        ,"Worksheet"   ,"Num. Planilha"       ,"","Worksheet number"     ,"@!"             ,""               ,"€€€€€€€€€€€€€€°","",""   ,1,"‡€","","","","S","A","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"CNS","07","CNS_ITEM"  ,"C",03,0,"Item"         ,""        ,"Item"        ,"Item da Planilha"    ,"","Worksheet item"       ,"@!"             ,""               ,"€€€€€€€€€€€€€€°","",""   ,1,"‡€","","","","S","A","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"CNS","08","CNS_PRODUT","C",15,0,"Produto"      ,""        ,"Product"     ,"Codigo do Produto"   ,"","Product code"         ,"@!"             ,""               ,"€€€€€€€€€€€€€€ ","",""   ,1,"–€","","","","S","V","V","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"CNS","09","CNS_DESCRI","C",30,0,"Descricao"    ,""        ,"Description" ,"Descricao do Produto","","Product description"  ,"@!"             ,""               ,"€€€€€€€€€€€€€€ ","",""   ,1,"–€","","","","S","V","V","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"CNS","10","CNS_PRVQTD","N",12,4,"Qtd Prevista" ,""        ,"Estim.Quant.","Quantidade Prevista" ,"","Estimated quantity"   ,"@E 999,999.9999","CN110FsVld()"   ,"€€€€€€€€€€€€€€ ","",""   ,1,"‡€","","","","S","A","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"CNS","11","CNS_RLZQTD","N",12,4,"Qtd Medida"   ,""        ,"Qty. Measur.","Quantidade Medida"   ,"","Quantity Measured"    ,"@E 999,999.9999",""               ,"€€€€€€€€€€€€€€ ","",""   ,1,"‡€","","","","S","A","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"CNS","12","CNS_SLDQTD","N",12,4,"Saldo"        ,""        ,"Balance"     ,"Saldo"               ,"","Balance"              ,"@E 999,999.9999",""               ,"€€€€€€€€€€€€€€ ","",""   ,1,"‡€","","","","S","A","R","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"CNS","13","CNS_DISTSL","N",12,4,"Sld. Distrib" ,""        ,"Bal. Distr." ,"Saldo a Distribuir"  ,"","Balance to Distribute","@E 999,999.9999",""               ,"€€€€€€€€€€€€€€ ","",""   ,1,"x€","","","","S","V","V","","","","","","","","",""   ,"","S","",""})
AAdd(aSx3,{"CNS","14","CNS_TOTQTD","N",12,4,"Qtd. Total"   ,""        ,"Total Qty."  ,"Quantidade Total"    ,"","Total Quantity"       ,"@E 999,999.9999",""               ,"€€€€€€€€€€€€€€ ","",""   ,1,"x€","","","","S","V","V","","","","","","","","",""   ,"","S","",""})
          
          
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
	//³ Atualiza Help do campo CN1_CROFIS                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Informa se o contrato terá controle')
	AADD(aHelpPor,' físico das parcelas')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'Determine whether the contract has')
	AADD(aHelpEng,' physical schedule')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Informa si el contrato tendra')
	AADD(aHelpSpa,' control fisico de las cuotas.')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CN1_CROFIS",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CN1_TPLMT                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Informa o tipo do percentual de limite da medição.Se Financeiro, considera')
	AADD(aHelpPor,' o valor total da medição, se Fisico, considera as quantidades dos itens')
	AADD(aHelpPor,' da medição, contra o cronograma físico do contrato')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Informa el tipo de porcentaje de limite de medicion. Si Financiero considera')
	AADD(aHelpSpa,' el valor total de la medicion, si Fisco considera las cantidades de items')
	AADD(aHelpSpa,' de la medicion, contra el calendario fisico del contrato. ')
	PutSX1Help("P"+"CN1_TPLMT",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNS_FILIAL                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Filial do sistema')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'Sucursal del Sistema')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'System Branch')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNS_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNS_CONTRA                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Código do contrato')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Codigo del contrato.')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNS_CONTRA",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNS_REVISA                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Revisão do Contrato')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Revision del contrato. ')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNS_REVISA",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNS_CRONOG                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Código do cronograma')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Codigo del calendario.')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNS_CRONOG",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNS_PARCEL                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Parcela do cronograma')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Cuota del calendario de actividades.')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNS_PARCEL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNS_PLANI                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Planilha do contrato')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Planilla del contrato.')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNS_PLANI",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNS_ITEM                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Item da Planilha')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Item de la planilla.')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNS_ITEM",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNS_PRODUT                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Código do produto')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Codigo del producto.')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNS_PRODUT",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNS_DESCRI                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Descrição do produto')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Descripcion del producto.')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNS_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNS_PRVQTD                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Quantidade prevista para a parcela')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Cantidad prevista para la cuota.')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNS_PRVQTD",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNS_RLZQTD                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Quantidade medida na parcela')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Cantidad medida en la cuota.')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNS_RLZQTD",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNS_SLDQTD                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Saldo do item em relação à quantidade prevista')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Saldo del item con relacion a la cantidad prevista.')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNS_SLDQTD",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNS_DISTSL                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Saldo a distribuir do item')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Saldo por distribuir del item.')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNS_DISTSL",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Help do campo CNS_TOTQTD                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,'Quantidade total em planilha')
	AADD(aHelpPor,'')
	AADD(aHelpPor,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpEng,'')
	AADD(aHelpSpa,'Cantidad total en planilla.')
	AADD(aHelpSpa,'')
	AADD(aHelpSpa,'')
	PutSX1Help("P"+"CNS_TOTQTD",aHelpPor,aHelpEng,aHelpSpa,.T.)
	
	If lSX3
		cTexto := OemToAnsi(STR0031)+cAlias+CHR(13)+CHR(10)
	EndIf
EndIf            

Return aSx3

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP04SX9³ Autor ³Marcelo Custodio       ³ Data ³ 31/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX9                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP04SX9(lUnico)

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
//³ Relaciona CNS X CN9       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSx9,{"CN9","003","CNS","CN9_NUMERO+CN9_REVISA"                   ,"CNS_CONTRA+CNS_REVISA"                   ,"S","1","N","","S","S"})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Relaciona CNS X CNB       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSx9,{"CNB","001","CNS","CNB_CONTRA+CNB_REVISA+CNB_NUMERO+CNB_ITEM","CNS_CONTRA+CNS_REVISA+CNS_PLANI+CNS_ITEM","S","1","N","","S","S"})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Relaciona CNS X CNF       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSx9,{"CNF","002","CNS","CNF_CONTRA+CNF_REVISA+CNF_NUMERO"         ,"CNS_CONTRA+CNS_REVISA+CNS_CRONOG"        ,"S","1","N","","S","S"})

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
                                                                                  
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³ 31/08/06 ³±±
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
Function GCTUP04Help()                     

Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}    
Local cTexto   := ""   
Local cAlias   := ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CN1_CROFIS                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Informa se o contrato terá controle')
AADD(aHelpPor,' físico das parcelas')
AADD(aHelpPor,'')
AADD(aHelpEng,'Determine whether the contract has')
AADD(aHelpEng,' physical schedule')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Informa si el contrato tendra')
AADD(aHelpSpa,' control fisico de las cuotas.')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CN1_CROFIS",aHelpPor,aHelpEng,aHelpSpa,.T.)
	           
cAlias += "CN1/"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CN1_TPLMT                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Informa o tipo do percentual de limite da medição.Se Financeiro, considera')
AADD(aHelpPor,' o valor total da medição, se Fisico, considera as quantidades dos itens')
AADD(aHelpPor,' da medição, contra o cronograma físico do contrato')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Informa el tipo de porcentaje de limite de medicion. Si Financiero considera')
AADD(aHelpSpa,' el valor total de la medicion, si Fisco considera las cantidades de items')
AADD(aHelpSpa,' de la medicion, contra el calendario fisico del contrato. ')
PutSX1Help("P"+"CN1_TPLMT",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNS_FILIAL                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Filial do sistema')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'Sucursal del Sistema')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'System Branch')
ADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNS_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNS_CONTRA                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Código do contrato')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
ADD(aHelpSpa,'Codigo del contrato.')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNS_CONTRA",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNS_REVISA                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
HelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Revisão do Contrato')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Revision del contrato. ')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNS_REVISA",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNS_CRONOG                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Código do cronograma')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Codigo del calendario.')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNS_CRONOG",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNS_PARCEL                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Parcela do cronograma')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Cuota del calendario de actividades.')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNS_PARCEL",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNS_PLANI                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Planilha do contrato')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Planilla del contrato.')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNS_PLANI",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNS_ITEM                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Item da Planilha')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Item de la planilla.')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNS_ITEM",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNS_PRODUT                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Código do produto')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Codigo del producto.')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNS_PRODUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNS_DESCRI                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Descrição do produto')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Descripcion del producto.')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNS_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNS_PRVQTD                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Quantidade prevista para a parcela')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Cantidad prevista para la cuota.')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNS_PRVQTD",aHelpPor,aHelpEng,aHelpSpa,.T.)

	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNS_RLZQTD                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Quantidade medida na parcela')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Cantidad medida en la cuota.')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNS_RLZQTD",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNS_SLDQTD                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Saldo do item em relação à quantidade prevista')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Saldo del item con relacion a la cantidad prevista.')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNS_SLDQTD",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNS_DISTSL                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Saldo a distribuir do item')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Saldo por distribuir del item.')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNS_DISTSL",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help do campo CNS_TOTQTD                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Quantidade total em planilha')
AADD(aHelpPor,'')
AADD(aHelpPor,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpEng,'')
AADD(aHelpSpa,'Cantidad total en planilla.')
AADD(aHelpSpa,'')
AADD(aHelpSpa,'')
PutSX1Help("P"+"CNS_TOTQTD",aHelpPor,aHelpEng,aHelpSpa,.T.)

cAlias += "CNS/"

cTexto := OemToAnsi(STR0037) + cAlias

Return cTexto
                     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GCTUPD004D ³ Autor ³TOTVS S.A.            ³ Data ³ 11/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna informacoes sobre o Update                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUPD004D()
Local aRet := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aRet, OemToAnsi(STR0038))
AAdd( aRet, OemToAnsi(STR0039))
AAdd( aRet, AliasInDic("CNS"))
AAdd( aRet, OemToAnsi(STR0040))

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³GCTUPD004 ³Autor  ³ TOTVS S.A.            ³Data  ³ 11/01/12 ³±±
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
Function GCTUPD004()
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

aRet[01] := GCTUP04SX2(.T.)
aRet[02] := GCTUP04SX3(.T.)
aRet[03] := {}
aRet[04] := {}
aRet[05] := {}
aRet[06] := GCTUP04SIX(.T.)
aRet[07] := {}
aRet[08] := {}
aRet[09] := GCTUP02SX9(.T.)
aRet[10,1] := "GCTUP04Help"
aRet[10,2] := ""

Return(aRet)

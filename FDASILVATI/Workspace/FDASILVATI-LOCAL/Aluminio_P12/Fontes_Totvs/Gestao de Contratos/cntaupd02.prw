#include "protheus.ch"
#INCLUDE "TBICONN.CH" 
#include "CNTAUPD02.CH"

// data da ultima atualização realizada
#define CMP_LAST_UPDATED "12/01/2012"


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdtGCT02 ³ Autor ³ Marcelo Custodio      ³ Data ³ 27.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao dos dicionarios do GCT - Gestao de Contratos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GCTUPD02 - Para execucao a partir do Remote                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaGPC                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Main Function GCTUPD02()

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
Local cCadastro :=STR0069
Local cUsrGet   :=""
Local oListBox
Local aList := {}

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
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ So roda esta atualizacao se nao existe a tabela CNN        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
			If !AliasInDic("CNN") 

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Exibe tela de selecao do usuario que se tornara o gestor   ³
				//³ de todos os contratos cadastrados                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
			  	While Empty(cUsrGet)//Primeira execucao
					aUsers:=AllUsers()//Funciona apenas com ambiente configurado
					alist:={}
				   aEval(aUsers,{|x| aAdd(aList,{x[1,1],x[1,2]})})
						
					If len(alist)>0
	  					cUsrGet:=aList[1,1]
		 			EndIf
									
					DEFINE MSDIALOG oDlg TITLE cCadastro From 100,100 TO 305,400 PIXEL
			
					@ 001,002 Say STR0070 Of oDlg PIXEL
					
					oListBox := TWBrowse():New( 10,2,148,78,,{STR0071,STR0072},,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
					oListBox:SetArray(aList)
					oListBox:bLine := { || {aList[oListBox:nAT,1],aList[oListBox:nAT,2]}}
			
					DEFINE SBUTTON FROM 90, 120 TYPE 1 ACTION ((cUsrGet := aList[oListBox:nAT,1]),lout:=.T.,oDlg:End()) ENABLE OF oDlg
						
					ACTIVATE MSDIALOG oDlg CENTERED			
				EndDo
				
			EndIf 					
	
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0013+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			ProcRegua(8)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX2) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0014) + " - " + OemToAnsi(STR0015))
			GCTUP02SX2()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX3) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0014) + " - " + OemToAnsi(STR0016))
			GCTUP02SX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX7) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0014) + " - " + OemToAnsi(STR0018))
			GCTUP02SX7()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX9) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0014) + " - " + OemToAnsi(STR0019))
			GCTUP02SX9()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SXB) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0014) + " - " + OemToAnsi(STR0037))
			GCTUP02SXB()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices (SIX) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0014) + " - " + OemToAnsi(STR0020))
			GCTUP02SIX()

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
			
			If !Empty( cUsrGet ) 
				IncProc(OemToAnsi(STR0068))
				GCTUP02AtuBD(cUsrGet)
			EndIf 	
					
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
±±³Fun‡…o    ³GCTUP02SIX³ Autor ³Marcelo Custodio       ³ Data ³ 27/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP02SIX(lUnico)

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
aAdd(aSIX,{"CNN","1","CNN_FILIAL+CNN_USRCOD+CNN_CONTRA+CNN_TRACOD","Usuário + Contrato + Transação","Usuário + Contrato + Transação","Usuário + Contrato + Transação","S","","","S"})
aAdd(aSIX,{"CNN","2","CNN_FILIAL+CNN_GRPCOD+CNN_CONTRA+CNN_TRACOD","Grupo + Contrato + Transação"  ,"Grupo + Contrato + Transação"  ,"Grupo + Contrato + Transação"  ,"S","","","S"})
aAdd(aSIX,{"CNO","1","CNO_FILIAL+CNO_CODTRA"                      ,"Transação"                     ,"Transação"                     ,"Transação"                     ,"S","","","S"})
aAdd(aSIX,{"CNP","1","CNP_FILIAL+CNP_CODIGO"                      ,"Código"                        ,"Código"                        ,"Código"                        ,"S","","","S"})
aAdd(aSIX,{"CNQ","1","CNQ_FILIAL+CNQ_NUMMED+CNQ_TPDESC"           ,"Num Medição + Tipo Desc."      ,"Num Medição + Tipo Desc."      ,"Num Medição + Tipo Desc."      ,"S","","","S"})
aAdd(aSIX,{"CNQ","2","CNQ_FILIAL+CNQ_CONTRA+CNQ_TPDESC"           ,"Contrato + Tipo Desc."         ,"Contrato + Tipo Desc."         ,"Contrato + Tipo Desc."         ,"S","","","S"})
	           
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
±±³Fun‡…o    ³GCTUP02SX2³ Autor ³Marcelo Custodio       ³ Data ³ 27/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP02SX2(lUnico)

Local aSX2   := {}
Local aEstrut:= {}
Local aChvUn := {}
Local i      := 0
Local j      := 0
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome     

Default lUnico  := .F.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXS com os arquivos a serem criadas. Utilize a mesma ordem indicada na     ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME"}
aAdd(aSx2,{"CNN","\DATA\","CNN990","Amarração UsuárioXContrato","","","","E",0,"","CNN_FILIAL+CNN_CONTRA+CNN_USRCOD+CNN_GRPCOD+CNN_TRACOD","N"})
aAdd(aSx2,{"CNO","\DATA\","CNO990","Transações de Controle"    ,"","","","E",0,"","CNO_FILIAL+CNO_CODTRA","N"})
aAdd(aSx2,{"CNP","\DATA\","CNP990","Tipos de Desconto"         ,"","","","E",0,"","CNP_FILIAL+CNP_CODIGO","N"})
aAdd(aSx2,{"CNQ","\DATA\","CNQ990","Amarração MedXDescontos"   ,"","","","E",0,"","CNQ_FILIAL+CNQ_NUMMED+CNQ_TPDESC","N"})

If !lUnico
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Configura chave unica dos arquivos   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aChvUn,{"CN0","CN0_FILIAL+CN0_CODIGO"})
	aAdd(aChvUn,{"CN1","CN1_FILIAL+CN1_CODIGO"})
	aAdd(aChvUn,{"CN2","CN2_FILIAL+CN2_CODIGO"})
	aAdd(aChvUn,{"CN3","CN3_FILIAL+CN3_CODIGO"})
	aAdd(aChvUn,{"CN4","CN4_FILIAL+CN4_CODIGO"})
	aAdd(aChvUn,{"CN5","CN5_FILIAL+CN5_CODIGO"})
	aAdd(aChvUn,{"CN6","CN6_FILIAL+CN6_CODIGO"})
	aAdd(aChvUn,{"CN7","CN7_FILIAL+CN7_CODIGO+DTOS(CN7_DATA)+CN7_COMPET"})
	aAdd(aChvUn,{"CN8","CN8_FILIAL+CN8_CODIGO"})
	aAdd(aChvUn,{"CN9","CN9_FILIAL+CN9_NUMERO+CN9_REVISA"})
	aAdd(aChvUn,{"CNA","CNA_FILIAL+CNA_CONTRA+CNA_REVISA+CNA_NUMERO"})
	aAdd(aChvUn,{"CNB","CNB_FILIAL+CNB_CONTRA+CNB_REVISA+CNB_NUMERO+CNB_ITEM"})
	aAdd(aChvUn,{"CNC","CNC_FILIAL+CNC_NUMERO+CNC_CODIGO+CNC_LOJA"})
	aAdd(aChvUn,{"CND","CND_FILIAL+CND_NUMMED"})
	aAdd(aChvUn,{"CNE","CNE_FILIAL+CNE_NUMMED+CNE_ITEM"})
	aAdd(aChvUn,{"CNF","CNF_FILIAL+CNF_CONTRA+CNF_REVISA+CNF_NUMERO+CNF_PARCEL"})
	aAdd(aChvUn,{"CNH","CNH_FILIAL+CNH_NUMERO+CNH_CODIGO"})
	aAdd(aChvUn,{"CNI","CNI_FILIAL+CNI_CODIGO+CNI_ITEM"})
	aAdd(aChvUn,{"CNJ","CNJ_FILIAL+CNJ_SITUAC+CNJ_TPCTO+CNJ_TPDOC"})
	aAdd(aChvUn,{"CNK","CNK_FILIAL+CNK_CODIGO"})
	aAdd(aChvUn,{"CNL","CNL_FILIAL+CNL_CODIGO"})
	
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
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza chave unica dos arquivos        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For i:=1 to len(aChvUn)
		If dbSeek(aChvUn[i,1])
			RecLock("SX2",.F.)
			SX2->X2_UNICO := aChvUn[i,2]
			MsUnlock()
			If aScan(aArqUpd,aChvUn[i,1]) == 0
				aAdd(aArqUpd,aChvUn[i,1])		
			EndIf
			If !(aChvUn[i,2]$cAlias)
				cAlias += aChvUn[i,1]+"/"
			EndIf
		EndIf
	Next i
EndIf	

Return aSx2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP02SX3³ Autor ³Marcelo Custtodio      ³ Data ³ 27/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP02SX3(lUnico)

Local aSX3   	:= {}
Local aEstrut	:= {}
Local i      	:= 0    
Local j      	:= 0
Local lSX3	 	:= .F.
Local cTexto 	:= ''
Local cAlias 	:= ''   
                          
Default lUnico := .F.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CNN - Controle de acesso                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSx3,{"CNN","01","CNN_FILIAL","C",02,0,"Filial"      ,"Sucursal"  ,"Branch"     ,"Filial"              ,"Sucursal"           ,"System Branch",""                 ,""                       ,"€€€€€€€€€€€€€€€",""                                                                                  ,""   ,1,"„€","","" ,"","" ,"" ,"" ,"","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNN","02","CNN_CONTRA","C",15,0,"Num.Contrato","Contrato"  ,"Contract"   ,"Numero do Contrato"  ,"Contrato"           ,"Contract"     ,"@!"               ,"ExistCpo('CN9')"        ,"€€€€€€€€€€€€€€ ",""                                                                                  ,"CN9",1,"•€","","" ,"","S","A","R","","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNN","03","CNN_USRCOD","C",06,0,"Cod. Usuario","Usuario"   ,"User Code"  ,"Codigo do Usuario"   ,"Codigo del Usuario" ,"User Code"    ,"@!"               ,"UsrExist(M->CNN_USRCOD)","€€€€€€€€€€€€€€ ",""                                                                                  ,"USR",1,"„€","","" ,"","S","A","R","","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNN","04","CNN_GRPCOD","C",06,0,"Cod. Grupo"  ,"Grupo"     ,"Group"      ,"Codigo do Grupo"     ,"Grupo"              ,"Group"        ,"@!"               ,""                       ,"€€€€€€€€€€€€€€ ",""                                                                                  ,"GRP",1,"„€","","" ,"","S","A","R","","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNN","05","CNN_TRACOD","C",03,0,"Transação"   ,"Transacion","Transaction","Código da Transação" ,"Transacion"         ,"Transaction"  ,"@!"               ,""                       ,"€€€€€€€€€€€€€€ ",""                                                                                  ,""   ,1,"…€","","" ,"","S","A","R","","","","","","","","","","","N","",""})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CNO - Controle de transacoes                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSx3,{"CNO","01","CNO_FILIAL","C",02,0,"Filial"      ,"Sucursal"     ,"Branch"      ,"Filial"                ,"Sucursal"            ,"System Branch"   ,""  ,"","€€€€€€€€€€€€€€€","",""   ,1,"„€","","" ,"","" ,"" ,"" ,"","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNO","02","CNO_CODTRA","C",03,0,"Transação"   ,"Transacion"   ,"Transaction" ,"Código da Transação"   ,"Transacion"          ,"Transaction"     ,"@!","","€€€€€€€€€€€€€€ ","",""   ,1,"„€","","" ,"","S","A","R","","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNO","03","CNO_DESCRI","C",30,0,"Descrição"   ,"Descripcion"  ,"Description" ,"Descrição da Transação","Descripcion"         ,"Description"     ,"@!","","€€€€€€€€€€€€€€ ","",""   ,1,"„€","","" ,"","S","A","R","","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNO","04","CNO_DSCSPA","C",30,0,"Descrição"   ,"Descripcion"  ,"Description" ,"Descrição da Transação","Descripcion"         ,"Description"     ,"@!","","€€€€€€€€€€€€€€ ","",""   ,1,"„€","","" ,"","S","A","R","","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNO","05","CNO_DSCENG","C",30,0,"Descrição"   ,"Descripcion"  ,"Description" ,"Descrição da Transação","Descripcion"         ,"Description"     ,"@!","","€€€€€€€€€€€€€€ ","",""   ,1,"„€","","" ,"","S","A","R","","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNO","06","CNO_CODPAI","C",03,0,"Trans. Pai"  ,"Trans. Princ.","Main Transc.","Transação Pai"         ,"Transacion Principal","Main Transaction","@!","","€€€€€€€€€€€€€€ ","",""   ,1,"„€","","" ,"","S","A","R","","","","","","","","","","","N","",""})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CNP - Tipos de Descontos                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSx3,{"CNP","01","CNP_FILIAL","C",02,0,"Filial"      ,"Sucursal","Branch"   ,"Filial"                  ,"Sucursal"           ,"System Branch",""                 ,""                       ,"€€€€€€€€€€€€€€€",""                                                                                  ,""   ,1,"„€","","" ,"","" ,"" ,"" ,"","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNP","02","CNP_CODIGO","C",04,0,"Codigo"      ,"Codigo"  ,"Code"     ,"Codigo do Tp de Desconto","Codigo"             ,"Code"         ,"@!"               ,"ExistChav('CNP')"       ,"€€€€€€€€€€€€€€°","GetSX8Num('CNP','CNP_CODIGO')"                                                     ,""   ,1,"‡€","","" ,"","S","A","R","","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNP","03","CNP_DESCRI","C",20,0,"Descricao"   ,"Codigo"  ,"Code"     ,"Descricao"               ,"Codigo"             ,"Code"         ,"@!"               ,""                       ,"€€€€€€€€€€€€€€ ",""                                                                                  ,""   ,1,"‡€","","" ,"","S","A","R","","","","","","","","","","","N","",""})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CNQ - Amarracao MedXDescontos                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSx3,{"CNQ","01","CNQ_FILIAL","C",02,0,"Filial"      ,"Sucursal"            ,"Branch"      ,"Filial"            ,"Sucursal"           ,"System Branch"     ,""                 ,""                       ,"€€€€€€€€€€€€€€€",""                                                                                  ,""   ,1,"„€","","" ,"","" ,"" ,"" ,"","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNQ","02","CNQ_TPDESC","C",04,0,"Tipo Desc."  ,"Descuento"           ,"Discount"    ,"Tipo de Desconto"  ,"Descuento"          ,"Discount"          ,"@!"               ,"ExistCpo('CNP')"        ,"€€€€€€€€€€€€€€°",""                                                                                  ,"CNP",1,"‡€","","S","","S","A","R","","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNQ","03","CNQ_DESCRI","C",20,0,"Descricao"   ,"Descripcion"         ,"Description" ,"Descricao"         ,"Descripcion"        ,"Description"       ,"@!"               ,""                       ,"€€€€€€€€€€€€€€ ","IF(!INCLUI,POSICIONE('CNP',1,XFILIAL('CNP')+CNQ->CNQ_TPDESC,'CNP->CNP_DESCRI'),'')",""   ,1,"†€","","" ,"","S","V","V","","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNQ","04","CNQ_CONTRA","C",15,0,"Num.Contrato","Contrato Nr."        ,"Contract No.","Numero do Contrato","Numero del contrato","Contract Number"   ,"@!"               ,"ExistCpo('CN9')"        ,"€€€€€€€€€€€€€€°",""                                                                                  ,"CN9",1,"‡€","","" ,"","S","A","R","","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNQ","05","CNQ_NUMMED","C",06,0,"Num. Medicao","Nr Medicion"         ,"Measur. Nbr.","Numero da Medicao" ,"Numero de Medicion" ,"Measurement Number","@!"               ,"ExistCpo('CND')"        ,"€€€€€€€€€€€€€€°",""                                                                                  ,""   ,1,"‡€","","" ,"","S","A","R","","","","","","","","","","","N","",""})
aAdd(aSx3,{"CNQ","06","CNQ_VALOR" ,"N",18,2,"Valor Desc"  ,"Valor Desc."         ,"Disc. Value" ,"Valor de Desconto" ,"Valor de Descuento" ,"Discount Value"    ,"@E 999,999,999.99","Positivo()"             ,"€€€€€€€€€€€€€€°",""                                                                                  ,""   ,1,"‡€","","" ,"","S","A","R","","","","","","","","","","","N","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CND - Medicao - campo de desconto                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSx3,{"CND","32","CND_DESCME","N",18,2,"Desconto Med","Descuento","Discount","Desconto da Medicao","Descuento","Discount","@E 999,999,999,999.99","","€€€€€€€€€€€€€€ ","","",1,"†€","","","","S","A","R","","","","","","","","","","","N","",""})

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
	
	If lSX3
		cTexto := OemToAnsi(STR0031)+cAlias+CHR(13)+CHR(10)
	EndIf     
EndIf

Return aSx3

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP02SX7³ Autor ³Marcelo Custodio       ³ Data ³ 27/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP02SX7(lUnico)


Local aSX7    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0

Default lUnico := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX7 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aEstrut := {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
aAdd(aSX7,{"CNQ_TPDESC","001","CNP->CNP_DESCRI","CNQ_DESCRI","P","S","CNP",1,"xFilial('CNP')+M->CNQ_TPDESC","","S"})

If !lUnico
	dbSelectArea("SX7")
	dbSetOrder(1)
	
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
				IncProc(OemToAnsi(STR0034))
			EndIf
		EndIf
	Next i   
EndIf

Return aSX7

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CNUPAtuSXB³ Autor ³Marcelo Custodio       ³ Data ³ 27/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUP02SXB(lUnico)
Local aSXB   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0        

Default lUnico := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXB com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Aadd(aSXB,{"CNP   ","1","01","DB","Tipos de Desconto","Tipos de Descuento","Discount"   ,"CNP"})
Aadd(aSXB,{"CNP   ","2","01","01","Codigo"           ,"Codigo"            ,"Code"       ,""})
Aadd(aSXB,{"CNP   ","3","01","01","Cadastra Novo"    ,"Registra Nuevo"    ,"Add New"    ,"01"})
Aadd(aSXB,{"CNP   ","4","01","01","Codigo"           ,"Codigo"            ,"Code"       ,"CNP_CODIGO"})
Aadd(aSXB,{"CNP   ","4","01","02","Descricao"        ,"Descripcion"       ,"Description","CNP_DESCRI"})
Aadd(aSXB,{"CNP   ","5","01",""  ,""                 ,""                  ,""           ,"CNP->CNP_CODIGO"})

If !lUnico
	dbSelectArea("SXB")
	dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
	For i:= 1 To Len(aSXB)
		If !Empty(aSXB[i][1])
			If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])	
				RecLock("SXB",.T.)
		   
				For j:=1 To Len(aSXB[i])		
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
					EndIf
				Next j
		  
				dbCommit()        
				MsUnLock()
			EndIf
		EndIf
	Next i  
EndIf

Return aSXB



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
Function GCTUP02SX9(lUnico)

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
aAdd(aSx9,{"CNP","001","CNQ","CNP_CODIGO","CNQ_TPDESC","S","1","N","","S","S"})
aAdd(aSx9,{"CN9","004","CNQ","CN9_NUMERO","CNQ_CONTRA","S","1","N","","S","S"})
aAdd(aSx9,{"CND","001","CNQ","CND_NUMMED","CNQ_NUMMED","S","1","N","","S","S"})
                 
If !lUnico
	dbSelectArea("SX9")
	dbSetOrder(2) // X9_CDOM + X9_DOM
	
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
±±³Parametros³ Ver parametros enviados						               ³±±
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
aadd(aMenuInc,{10,{"Tipos de Desconto","",""},"Contratos","CNTA250",{"CNP"},"69"}) 	//Menu Contratos? Tipos de Documento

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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GCTUP02AtuBD³Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria transacoes padrao do SIGAGCT e configura acesso       ³±±
±±³          ³ total para o usuario selecionado no inicio do configurador ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao GCT                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GCTUP02AtuBD()
Local aTrans := {}   
Local aUsers := {}    
Local aList  := {}
Local aChvUn := {}  
Local cCodFil:=Space(FWSizeFilial())
Local cTexto := ""   
Local cUsrGet:= ""
Local cAlias := ""    
Local cAlias1:= ""
Local nx     := 0
Local i      := 0  



aUsers:=AllUsers()//Funciona apenas com ambiente configurado
alist:={}
 aEval(aUsers,{|x| aAdd(aList,{x[1,1],x[1,2]})})
						
If len(alist)>0
	cUsrGet:=aList[1,1]
EndIf

aAdd(aTrans,{"001",STR0038,""})//"Controle Total"
aAdd(aTrans,{"002",STR0039,"001"})//"Cauções - Contr. Total"
aAdd(aTrans,{"003",STR0040,"002"})//"Cauções - Inclusão"
aAdd(aTrans,{"004",STR0041,"002"})//"Cauções - Edição"
aAdd(aTrans,{"005",STR0042,"002"})//"Cauções - Exclusão"
aAdd(aTrans,{"006",STR0043,"001"})//"Planilhas - Contr. Total"
aAdd(aTrans,{"007",STR0044,"006"})//"Planilhas - Inclusão"
aAdd(aTrans,{"008",STR0045,"006"})//"Planilhas - Edição"
aAdd(aTrans,{"009",STR0046,"006"})//"Planilhas - Exclusão"
aAdd(aTrans,{"010",STR0047,"001"})//"Cronogramas - Contr. Total"
aAdd(aTrans,{"011",STR0048,"010"})//"Cronogramas - Inclusão"
aAdd(aTrans,{"012",STR0049,"010"})//"Cronogramas - Edição"
aAdd(aTrans,{"013",STR0050,"010"})//"Cronogramas - Exclusão"
aAdd(aTrans,{"014",STR0051,"001"})//"Documentos - Contr. Total"
aAdd(aTrans,{"015",STR0052,"014"})//"Documentos - Inclusão"
aAdd(aTrans,{"016",STR0053,"014"})//"Documentos - Edição"
aAdd(aTrans,{"017",STR0054,"014"})//"Documentos - Exclusão"
aAdd(aTrans,{"018",STR0055,"001"})//"Controlar Situação"
aAdd(aTrans,{"019",STR0056,"001"})//"Movimentações - Contr. Total"
aAdd(aTrans,{"020",STR0057,"019"})//"Medições - Contr. Total"
aAdd(aTrans,{"021",STR0058,"020"})//"Medições - Inclusão"
aAdd(aTrans,{"022",STR0059,"020"})//"Medições - Edição"
aAdd(aTrans,{"023",STR0060,"020"})//"Medições - Exclusão"
aAdd(aTrans,{"024",STR0061,"020"})//"Medições - Encerramento"
aAdd(aTrans,{"025",STR0062,"020"})//"Medições - Estorno"
aAdd(aTrans,{"026",STR0063,"019"})//"Revisões - Contr. Total"
aAdd(aTrans,{"027",STR0064,"026"})//"Revisões - Inclusão"
aAdd(aTrans,{"028",STR0065,"026"})//"Revisões - Edição"
aAdd(aTrans,{"029",STR0066,"026"})//"Revisões - Exclusão"
aAdd(aTrans,{"030",STR0067,"026"})//"Revisões - Aprovação"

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

cAlias += "CNO/ "  

dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("CN9")
	dbSelectArea("CN9")
	dbSetOrder(1)
	dbSelectArea("CNN")
	dbSetOrder(1)
	
	//Configura acesso ao usuario selecionado
	While !CN9->(Eof())
		If !dbSeek(CN9->CN9_FILIAL+cUsrGet+CN9->CN9_NUMERO+"001")
			RecLock("CNN",.T.)
			CNN->CNN_FILIAL := CN9->CN9_FILIAL
			CNN->CNN_CONTRA := CN9->CN9_NUMERO
			CNN->CNN_USRCOD := cUsrGet
			CNN->CNN_TRACOD := "001"//Transacao Principal
			MsUnlock()
		EndIf
		CN9->(dbSkip())	
	EndDo
EndIf   
            
cAlias += "CNN/ "  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura chave unica dos arquivos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aChvUn,{"CN0","CN0_FILIAL+CN0_CODIGO"})
aAdd(aChvUn,{"CN1","CN1_FILIAL+CN1_CODIGO"})
aAdd(aChvUn,{"CN2","CN2_FILIAL+CN2_CODIGO"})
aAdd(aChvUn,{"CN3","CN3_FILIAL+CN3_CODIGO"})
aAdd(aChvUn,{"CN4","CN4_FILIAL+CN4_CODIGO"})
aAdd(aChvUn,{"CN5","CN5_FILIAL+CN5_CODIGO"})
aAdd(aChvUn,{"CN6","CN6_FILIAL+CN6_CODIGO"})
aAdd(aChvUn,{"CN7","CN7_FILIAL+CN7_CODIGO+DTOS(CN7_DATA)+CN7_COMPET"})
aAdd(aChvUn,{"CN8","CN8_FILIAL+CN8_CODIGO"})
aAdd(aChvUn,{"CN9","CN9_FILIAL+CN9_NUMERO+CN9_REVISA"})
aAdd(aChvUn,{"CNA","CNA_FILIAL+CNA_CONTRA+CNA_REVISA+CNA_NUMERO"})
aAdd(aChvUn,{"CNB","CNB_FILIAL+CNB_CONTRA+CNB_REVISA+CNB_NUMERO+CNB_ITEM"})
aAdd(aChvUn,{"CNC","CNC_FILIAL+CNC_NUMERO+CNC_CODIGO+CNC_LOJA"})
aAdd(aChvUn,{"CND","CND_FILIAL+CND_NUMMED"})
aAdd(aChvUn,{"CNE","CNE_FILIAL+CNE_NUMMED+CNE_ITEM"})
aAdd(aChvUn,{"CNF","CNF_FILIAL+CNF_CONTRA+CNF_REVISA+CNF_NUMERO+CNF_PARCEL"})
aAdd(aChvUn,{"CNH","CNH_FILIAL+CNH_NUMERO+CNH_CODIGO"})
aAdd(aChvUn,{"CNI","CNI_FILIAL+CNI_CODIGO+CNI_ITEM"})
aAdd(aChvUn,{"CNJ","CNJ_FILIAL+CNJ_SITUAC+CNJ_TPCTO+CNJ_TPDOC"})
aAdd(aChvUn,{"CNK","CNK_FILIAL+CNK_CODIGO"})
aAdd(aChvUn,{"CNL","CNL_FILIAL+CNL_CODIGO"})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza chave unica dos arquivos        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i:=1 to len(aChvUn)
	If dbSeek(aChvUn[i,1])
		RecLock("SX2",.F.)
		SX2->X2_UNICO := aChvUn[i,2]
		MsUnlock()
		If aScan(aArqUpd,aChvUn[i,1]) == 0
			aAdd(aArqUpd,aChvUn[i,1])		
		EndIf
		If !(aChvUn[i,2]$cAlias)
			cAlias += aChvUn[i,1]+"/"
		EndIf
	EndIf
Next i
                                              
cAlias1 +=  "CN0/CN1/CN2/CN3/CN4/CN5/CN6/CN7/CN8/CN9/CNA/CNB/CNC/CND/CNE/CNF/CNH/CNI/CNJ/CNK/CNL"
                                                                                                                                                                                                                                                                                                                                                                                                                                                         
cTexto += OemToAnsi(STR0073) + cAlias + OemToAnsi(STR0077) +cAlias1
Return cTexto           


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GCTUPD002D ³ Autor ³TOTVS S.A.            ³ Data ³ 11/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna informacoes sobre o Update                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCTUPD002D()
Local aRet       := {}    
Local lExecuta   := AliasInDic("CNN") .And. AliasInDic("CNO") .And. AliasInDic("CNP") .And. AliasInDic("CNQ")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aRet, OemToAnsi(STR0074))
AAdd( aRet, OemToAnsi(STR0075))
AAdd( aRet, lExecuta)
AAdd( aRet, OemToAnsi(STR0076))   

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³GCTUPD002 ³Autor  ³ TOTVS S.A.            ³Data  ³ 11/01/12 ³±±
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
Function GCTUPD002()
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

aRet[01] := GCTUP02SX2(.T.)
aRet[02] := GCTUP02SX3(.T.)
aRet[03] := {}
aRet[04] := {}
aRet[05] := GCTUP02SX7(.T.)
aRet[06] := GCTUP02SIX(.T.)
aRet[07] := {}
aRet[08] := GCTUP02SXB(.T.)
aRet[09] := GCTUP02SX9(.T.)
aRet[10,1] := ""
aRet[10,2] := "GCTUP02AtuBD"

Return(aRet)       

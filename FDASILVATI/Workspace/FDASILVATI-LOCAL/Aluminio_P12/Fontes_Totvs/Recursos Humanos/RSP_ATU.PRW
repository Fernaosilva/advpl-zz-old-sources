#INCLUDE "PROTHEUS.CH" 
#INCLUDE "RSP_ATU.CH"
                                                        
#IFNDEF RSP_LAST_UPDATED
	//#define RSP_LAST_UPDATED "04/11/2005"
	//#DEFINE RSP_LAST_UPDATED " 29/10/2007. "
	#DEFINE RSP_LAST_UPDATED   " 22/12/2010. "
#ENDIF

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSP       ³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente para o SIGARSP         ³±±
±±³          ³ configurando o SX2,SX3 e SX6.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programador  ³ Data     ³ FNC            ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Rogerio R.   ³29/07/2009³00000018274/2009³Compatibilizacao dos fontes para aumento do³±±
±±³             ³          ³                ³campo filial e gestão corporativa.         ³±±
±±³Alceu P.     ³17/12/2010³                ³Incluido CH no fonte pela necessidade da  ³±±
±±³             ³          ³                ³traducao de itens de menu e mensagens (MEX)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RSP_ATU()
Local nOpca      := 0
Local aAreaSIX   := SIX->(GetArea())
Local aAreaSX1   := SX1->(GetArea())
Local aAreaSX2   := SX2->(GetArea())
Local aAreaSX3   := SX3->(GetArea())
Local aAreaSX5   := SX5->(GetArea())
Local aAreaSX6   := SX6->(GetArea())
Local aAreaSX7   := SX7->(GetArea())
Local aAreaSXA   := SXA->(GetArea())
Local aAreaSXB   := SXB->(GetArea())
Local cArqSx2    := "SX2" + SM0->M0_CODIGO + "0"
Local cIndSx2    := cArqSx2
PRIVATE cMessage
PRIVATE aArqUpd  := {}
PRIVATE aREOPEN  := {}

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

cMens := "Atencao !" + Chr(13) +; 
		 	"Esta rotina ira atualizar os dicionarios de dados" + Chr(13) +; 
		 	"para a utilizacao das novas funcionalidades do SIGARSP." + Chr(13) +;
		 	"Nao deve existir usuarios utilizando o sistema durante a atualizacao!"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ So continua se conseguir abrir o SX2 como exclusivo          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Aviso("Atualizacao de Dados  v. " + RSP_LAST_UPDATED, cMens,{"OK","Cancela"},3) == 1 .And. OpenSX2Excl(cArqSx2,cIndSx2)
	cMens := "Os novos campos serao criados no dicionario de dados" + chr(13)+;
			 	"e nos arquivos do sistema."+chr(13)+;
			 	"Confirma a operacao ?"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ So continua se usuario autorizar criacao no SX3              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({|lEnd| RSPProc(@lEnd)},"Processando","Aguarde , processando preparacao dos arquivos",.F.)
EndIf


RestArea(aAreaSIX)
RestArea(aAreaSX1)
RestArea(aAreaSX2)
RestArea(aAreaSX3)
RestArea(aAreaSX5)
RestArea(aAreaSX6)
RestArea(aAreaSX7)
RestArea(aAreaSXA)

RestArea(aAreaSXB)
Return
*/

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdSIGARSP³ Autor ³ Emerson Grassi Rocha  ³ Data ³ 31.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Refaz a sequencia de lancamentos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UpdSeqLan - Para execucao a partir do Ap6Rmt               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCtb                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function UpdSIGARSP()
Local nOp:=1
Local aMenuInc	:={}
cArqEmp := "SigaMat.Emp"
nModulo		:= 20
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE aLog	 := {}
PRIVATE cTexto	 := ''
PRIVATE aMenus   := {}
Private aFathers := {}
Private aCreated := {}

Public cEmpAt	 := Space(2)
__lPyme:=.f.


#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

OpenSm0()
DbGoTop()

lHistorico 	:= MsgNoYes( OemToAnsi(STR0001) + RSP_LAST_UPDATED + OemToansi(STR0002) , OemToAnsi(STR0003))  //" Esta rotina deve ser utilizada em modo exclusivo ! Recomendamos a execução de um backup completo ( Dicionarios e Base de Dados ) antes desta atualizacao !" 
lEmpenho	:= .F.																						   // "Deseja efetuar a atualizacao do Dicionario do SIGARSP v."                                                                                                                                                                                                                                                                                                                                                                                                                                                          	
lAtuMnu		:= .F.                                                                                         // "Aencao"

DEFINE MSDIALOG oMainWnd TITLE STR0004 From 3,0 to 100,417 PIXEL //"Seleçao da empresa"
@ 10,5 SAY STR0005 OF oMainWnd PIXEL //Empresa
@ 18,5 GET cEmpAt  SIZE 15,10 OF oMainWnd PIXEL 

DEFINE SBUTTON  FROM 35,120 TYPE 1 ACTION (nOp:=1,oMainWnd:End()) ENABLE OF oMainWnd PIXEL //Apaga
DEFINE SBUTTON  FROM 35,150 TYPE 2 ACTION (nOp:=2,oMainWnd:End()) ENABLE OF oMainWnd PIXEL 

ACTIVATE MSDIALOG oMainWnd CENTER
If nOp=2
   Return nil
EndIf   

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,1 TITLE STR0006 //"Atualizacao do Dicionario"  

ACTIVATE WINDOW oMainWnd ;
		ON INIT If(lHistorico,(Processa({|lEnd| RSPProc(@lEnd)},STR0007,.F.) , oMainWnd:End()),oMainWnd:End()) 
Return
             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDRSP   ³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function UPDRSP()
	UPDSIGARSP()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSPProc   ³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RSPProc(lEnd)
Local cFile    :=""
Local cMask    := STR0008 //"Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo  := "DM"
Local nRecno   := 0
Local nX       := 0
Local cLog     := ""

ProcRegua(1)
IncProc(STR0009)  //"Verificando integridade dos dicionarios...."

OpenSm0Excl()
dbSelectArea("SM0")
dbGotop()
While !Eof()
	If SM0->M0_CODIGO<>cEmpAt.AND.!Empty(cEmpAt)
		dbSkip()
		Loop
	EndIf   
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
	SM0->(dbSkip())
	nRecno := SM0->(Recno())
	SM0->(dbSkip(-1))
	RpcClearEnv()
	OpenSm0Excl()
	SM0->(DbGoTo(nRecno))
EndDo

dbSelectArea("SM0")
dbGotop()
While !Eof()
		If SM0->M0_CODIGO<>cEmpAt.AND.!Empty(cEmpAt)
			dbSkip()
			Loop
		EndIf   
		RpcSetType(2)
		RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0010+SM0->M0_CODIGO+STR0011+FWGETCODFILIAL+"-"+SM0->M0_NOME+CHR(13)+CHR(10) //Empresa :        Filial
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza as perguntes de relatorios.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcRegua(9)
		IncProc(STR0012) //"Analisando Perguntas de Relatorios..."
//		cTexto += RSPAtuSX1()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario de arquivos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0013)//"Analisando Dicionario de Arquivos..."
		cTexto += RSPAtuSX2()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario de dados.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0014) //"Analisando Dicionario de Dados..."
		cTexto += RSPAtuSX3()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os parametros.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0015) //"Analisando Tabelas..."
//		cTexto += RSPAtuSX5()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os parametros.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0016) //"Analisando Parametros..."
//		cTexto += RSPAtuSX6()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os gatilhos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0017) //"Analisando Gatilhos..."
//		cTexto += RSPAtuSX7()
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o Relacionamentos.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0018) //"Analisando Relacionamentos..."
//		cTexto += RSPAtuSX9()

    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os folder's de cadastro.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//IncProc("Analisando Folder de Cadastro...")
		//RSPAtuSXA()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza as consultas padroes.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0019) //"Analisando Consultas Padroes..."
		cTexto += RSPAtuSXB()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os indices.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ProcRegua(2)
		IncProc(STR0020) //"Analisando Indices..."
		cTexto += RSPAtuSIX()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza Menus      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//IncProc("Analisando Menus...")
		//cTexto += RSPAtuMenu()
		__SetX31Mode(.F.)

		If Len(aArqUpd)>0
			cLog := oEmToAnsi(STR0021) // "Atualizado Estruturas.Empres.:"	
			aAdd(aLog,cLog+cEmpAt)
			For nX := 1 To Len(aArqUpd)
				IncProc(STR0022+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0023 + aArqUpd[nx] + STR0024 ,{STR0025},2) //"Atencao! ,Ocorreu um erro desconhecido durante a atualizacao da tabela : "   // ". Verifique a integridade do dicionario e da tabela." // "Continuar"
					cTexto += STR0026+aArqUpd[nx] +CHR(13)+CHR(10) // "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : " 
				EndIf 
				cLog := oEmToAnsi(STR0027) // "      Tabelas................:" 
	    		aAdd(aLog,cLog+aArqUpd[nx])
			Next nX		
			aAdd(aLog,"                                                                                                                                   ")
			For nX := 1 to Len(aLog)
				cTexto+=aLog[nX]+chr(13)+CHR(10)
			Next i
        EndIf
        
   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza tabela RA0 - Inclusao de Universidades para o Portal. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(STR0028) // "Incluindo Registros na RA0..." 
		cTexto += RSPAtuRA0()
		
		SM0->(dbSkip())
		nRecno := SM0->(Recno())
		SM0->(dbSkip(-1))
		RpcClearEnv()
		OpenSm0Excl()
		SM0->(DbGoTo(nRecno))
EndDo

dbSelectArea("SM0")
dbGotop()
RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL, NIL, NIL, NIL, NIL, { "RD0" })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza Menus      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTexto += RSPAtuMenu()
cTexto += STR0029 // "--------------------------------------------Final----------------------------------------------------------------------------------"
cTexto += STR0030+CHR(13)+CHR(10)+cTexto // "Log da atualizacao "  +  "--------------------------------------------Final----------------------------------------------------------------------------------"

__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)

DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg TITLE STR0031 From 3,0 to 340,417 PIXEL 
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL 
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."

ACTIVATE MSDIALOG oDlg CENTER


Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSPAtuSIX ³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RSPAtuSIX()                          
Local cTexto := ''
Local lSIX   := .F.
Local lNew   := .F.
Local aSIX   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cLog     := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura da tabela SX1que foi retirados dados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= {}
aadd(aEstrut,"INDICE")
aadd(aEstrut,"ORDEM")
aadd(aEstrut,"CHAVE")
aadd(aEstrut,"DESCRICAO")
aadd(aEstrut,"DESCSPA")
aadd(aEstrut,"DESCENG")
aadd(aEstrut,"PROPRI")
aadd(aEstrut,"F3")
aadd(aEstrut,"NICKNAME")
aadd(aEstrut,"SHOWPESQ")

//Aadd(aSIX,{"RA1","5","RA1_FILIAL+RA1_TIPOPP+RA1_CURSO","Tp Curso Ext + Cod.Curso","Tp Curso Ext + Curso","Ext.Cour.Tp. + Course Code","S","","","S"})
//Aadd(aSIX,{"RBK","3","RBK_FILIAL+RBK_TIPO+RBK_ESCALA","Tipo + Cod. Escala","Tipo +","Type +","S","","","S"})

Aadd(aSIX,{"SQX","1","QX_FILIAL+QX_CODIGO","Cod. Tipo","Cod. Tipo","Type Code","S","","","S"})
Aadd(aSIX,{"SQX","2","QX_FILIAL+QX_DESC","Desc. Tipo","Desc. Tipo","Type Descr.","S","","","S"})

//Indices para delecao
aSXDel:={}
//Aadd(aSXDel,{"SQT","1"})
//Aadd(aSXDel,{"SRA","F"})

aLog:={}
cLog := oEmToAnsi(STR0032)  
aAdd(aLog,cLog)
If Len(aSxDel)>0
    cLog := oEmToAnsi(STR0033)
	aAdd(aLog,cLog)
	For i:= 1 To Len(aSxDel)
		If !Empty(aSxDel[i][1])
			If dbSeek(aSxDel[i,1]+aSxDel[i,2])	
				aAdd(aLog,"                           :"+aSxDel[i,1]+"-"+aSxDel[i,2])
				RecLock("SIX",.F.)
				Delete()
				dbCommit()        
				MsUnLock()
			EndIf
		EndIf
	Next i
EndIf
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSIX)
	cLog := oEmToAnsi(STR0034)
	aAdd(aLog,cLog+aSIX[i][1])
	If !Empty(aSIX[i,1])
		If !dbSeek(aSIX[i,1]+aSIX[i,2])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf
		//Caso exista um indice e nao e da Microsiga, procurar o proximo ordem disponivel
		If !lNew.AND.PROPRI<>"S"
			dbSeek(aSIX[i,1])
			While !eof().AND.Alltrim(INDICE)==Alltrim(aSIX[i,1])
			   nNewOrder:=ORDEM
			   dbSkip()
			End 
			cLog := oEmToAnsi(STR0035)  		
			aAdd(aLog,cLog)
			cLog := oEmToAnsi(STR0036) 
			aAdd(aLog,cLog+aSIX[i,1]+" "+aSIX[i,2]+" "+aSIX[i,3])
			aSIX[i,2]:=Inc(nNewOrder)
			cLog:= oEmToAnsi(STR0037)
			aAdd(aLog,cLog+aSIX[i,1]+" "+aSIX[i,2]+" "+aSIX[i,3])
			lNew:= .T.
		EndIf
		If lNew.Or.!(UPPER(Alltrim(aSIX[i,3]))==UPPER(AllTrim(CHAVE)))
            If Ascan(aArqUpd,aSIX[i,1])=0
				aAdd(aArqUpd,aSIX[i,1])
			EndIf
			lSIX := .T.
			RecLock("SIX",lNew)
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
					If lNew
					    cLog := oEmToAnsi(STR0038) 
						aAdd(aLog,cLog+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSIX[i,j]))
					Else
						cLog := oEmToAnsi(STR0039)	
						aAdd(aLog,cLog+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSIX[i,j]))
						cLog := oEmToAnsi(STR0040)
						aAdd(aLog,cLog+Alltrim(ValXType(FieldGet(FieldPos(aEstrut[j])))))
					EndIf	
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
		EndIf
		IncProc(STR0032) // Atualiando indices
	EndIf     
	cLog := oEmToAnsi(STR0041) // Processamento Finalizado
	aAdd(aLog,+aSIX[i][1]+" - OK")
Next i
cLog := oEmToAnsi(STR0029) // Final
aAdd(aLog,cLog)
aAdd(aLog,"                                                                                                                                   ")
If lSIX
//	cTexto += "Indices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf
For i := 1 to Len(aLog)
	cTexto+=aLog[i]+chr(13)+CHR(10)
Next i

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSPAtuSX1 ³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RSPAtuSX1()
Local aSX1   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX1	 := .F.
Local cTexto := ''
Local cLog   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura da tabela SX1que foi retirados dados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aEstrut,"X1_GRUPO")
aadd(aEstrut,"X1_ORDEM")
aadd(aEstrut,"X1_PERGUNT")
aadd(aEstrut,"X1_PERSPA")
aadd(aEstrut,"X1_PERENG")
aadd(aEstrut,"X1_VARIAVL")
aadd(aEstrut,"X1_TIPO")
aadd(aEstrut,"X1_TAMANHO")
aadd(aEstrut,"X1_DECIMAL")
aadd(aEstrut,"X1_PRESEL")
aadd(aEstrut,"X1_GSC")
aadd(aEstrut,"X1_VALID")
aadd(aEstrut,"X1_VAR01")
aadd(aEstrut,"X1_DEF01")
aadd(aEstrut,"X1_DEFSPA1")
aadd(aEstrut,"X1_DEFENG1")
aadd(aEstrut,"X1_CNT01")
aadd(aEstrut,"X1_VAR02")
aadd(aEstrut,"X1_DEF02")
aadd(aEstrut,"X1_DEFSPA2")
aadd(aEstrut,"X1_DEFENG2")
aadd(aEstrut,"X1_CNT02")
aadd(aEstrut,"X1_VAR03")
aadd(aEstrut,"X1_DEF03")
aadd(aEstrut,"X1_DEFSPA3")
aadd(aEstrut,"X1_DEFENG3")
aadd(aEstrut,"X1_CNT03")
aadd(aEstrut,"X1_VAR04")
aadd(aEstrut,"X1_DEF04")
aadd(aEstrut,"X1_DEFSPA4")
aadd(aEstrut,"X1_DEFENG4")
aadd(aEstrut,"X1_CNT04")
aadd(aEstrut,"X1_VAR05")
aadd(aEstrut,"X1_DEF05")
aadd(aEstrut,"X1_DEFSPA5")
aadd(aEstrut,"X1_DEFENG5")
aadd(aEstrut,"X1_CNT05")
aadd(aEstrut,"X1_F3")
aadd(aEstrut,"X1_PYME")
aadd(aEstrut,"X1_GRPSXG")
aadd(aEstrut,"X1_HELP")
aadd(aEstrut,"X1_PICTURE")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³alteracao de campos              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//RSPUpdField(("SX1",1, "RSP10001", "X1_DEF04", "Espec.Campos")

aSX1:={}
//aadd(aSX1,{ "RSPM10","01","Avaliado de ?","¿De Evaluado ?","From evaluated ?","MV_CH1"    ,"C"         ,6           , 0          ,0         ,"G"          ,""         ,"MV_PAR01"  ,""         ,""          ,""          ,""          ,""          ,""          ,""         ,""          ,""          ,""         ,""          ,""         ,""          ,""          ,""          ,""        ,""          ,""          ,""          ,""         ,""          ,""         ,""          ,""          ,"RD0"       ,"S"        ,""      ,".RHADODE.",""})
//aadd(aSX1,{ "RSPM10","02","Avaliado Ate ?","¿A Evaluado ?","To evaluated ?","MV_CH2","C",6,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","RD0","S","",".RHADOAT.",""})

aLog:={} 
cLog := oEmToAnsi(STR0042) //"Atualizacao Perguntes(SX1)..."
aAdd(aLog,cLog)
ProcRegua(Len(aSX1))
dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	cLog := oEmToAnsi(STR0043) //"      Pergunte.............:" 
	aAdd(aLog,cLog+aSX1[i][1]+" "+aSX1[i][2])
	If !Empty(aSX1[i][1])
		If !dbSeek(Padr(aSX1[i,1], Len(SX1->X1_GRUPO))+aSX1[i,2])
			lSX1 := .T.
			RecLock("SX1",.T.)
			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
					cLog := oEmToAnsi(STR0044) // "            Atualizado.... :" 
					aAdd(aLog,cLog+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSX1[i,j]))
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			IncProc(STR0045) // "Atualizando Perguntas de Relatorios..."
		Else
			For j:=1 To Len(aSX1[i])
				If FieldPos(aEstrut[j]) > 0.AND.Alltrim(ValXType(FieldGet(FieldPos(aEstrut[j]))))<>Alltrim(ValXType(aSX1[i,j])).AND.!(FieldName(FieldPos(aEstrut[j]))$"X2_PATH#X2_ARQUIVO#X2_MODO")
					cLog := oEmToAnsi(STR0046)	// "      Campo Nao Atualizado.:" 	
					aAdd(aLog,cLog+FieldName(FieldPos(aEstrut[j])))
					cLog := oEmToAnsi(STR0047) // "                            Dicionario..:" 
					aAdd(aLog,cLog+ ValXType(FieldGet(FieldPos(aEstrut[j]))))
					cLog := oEmToAnsi(STR0048) // "                            Atualizador.:"   
					aAdd(aLog,cLog+ ValXType(aSX1[i,j]))
				EndIf
			Next j
		EndIf
	EndIf
	cLog := oEmToAnsi(STR0049) // "Processamento Finalizado...:"
	aAdd(aLog,+aSX1[i][1]+" "+aSX1[i][2]+" - OK")
Next i    
cLog := oEmToAnsi(STR0029) // Final
aAdd(aLog,cLog)
aAdd(aLog,"                                                                                                                                   ")
If lSX1
	//cTexto += "Incluidas novas perguntas no SX1."+CHR(13)+CHR(10) 
EndIf
For i := 1 to Len(aLog)
	cTexto+=aLog[i]+chr(13)+CHR(10)
Next i
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSPAtuSX2 ³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RSPAtuSX2()
//X2_CHAVE X2_PATH X2_ARQUIVOC,X2_NOME,X2_NOMESPAC X2_NOMEENGC X2_DELET X2_MODO X2_TTS X2_ROTINA
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome
Local cLog   := ""

aEstrut:= {}
aadd(aEstrut,"X2_CHAVE")
aadd(aEstrut,"X2_PATH")
aadd(aEstrut,"X2_ARQUIVO")
aadd(aEstrut,"X2_NOME")
aadd(aEstrut,"X2_NOMESPA")
aadd(aEstrut,"X2_NOMEENG")
aadd(aEstrut,"X2_ROTINA")
aadd(aEstrut,"X2_MODO")
aadd(aEstrut,"X2_DELET")
aadd(aEstrut,"X2_TTS")
aadd(aEstrut,"X2_UNICO")
aadd(aEstrut,"X2_PYME")

//Aadd(aSX2,{"RBN","\DATA\","RBN010","ATIVIDADES DO FUNCIONARIO","ACTIVIDADES DEL EMPLEADO","EMPLOYEE ACTIVITIES","","E",0," ","","N"})
//Aadd(aSX2,{"RBO","\DATA\","RBO010","Cadastro Mapa de Conhecimento","Archivo mapas de conocimiento","Record of Knowledge Maps","","E",0," ","RBO_FILIAL+RBO_CODIGO+RBO_PERIOD","S"})

Aadd(aSX2,{"SQX","\DATA\","SQX010","Tipo de Curso","Tipo de Curso","Course type","","C",0,"","QX_FILIAL+QX_CODIGO","N"})

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("RD0")
aLog:={}
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo	:= SX2->X2_MODO
cLog := oEmToAnsi(STR0050) //"Atualizacao Arquivos(SX2)..."
aAdd(aLog,cLog)
For i:= 1 To Len(aSX2)
	 cLog := oEmToAnsi(STR0027) // "      Tabela...............:"
	aAdd(aLog,cLog+aSX2[i][1])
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
					cLog := OemToAnsi(STR0039) //"            Atualizado.... :"
					aAdd(aLog,cLog+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSX2[i,j]))
				EndIf
			Next j
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			SX2->X2_MODO    := cModo
			dbCommit()
			MsUnLock()
			IncProc(STR0006) //"Atualizacao do Dicionario"
		Else
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0.AND.Alltrim(ValXType(FieldGet(FieldPos(aEstrut[j]))))<>Alltrim(ValXType(aSX2[i,j])).AND.!(FieldName(FieldPos(aEstrut[j]))$"X2_PATH#X2_ARQUIVO#X2_MODO")
				    cLog := oEmToAnsi(STR0046) // "      Campo Nao Atualizado.:"
					aAdd(aLog,+FieldName(FieldPos(aEstrut[j])))
					cLog := oEmToAnsi(STR0047) //"                            Dicionario..:"
					aAdd(aLog,cLog+ ValXType(FieldGet(FieldPos(aEstrut[j]))))
					cLog := oEmToAnsi(STR0048) // "                            Atualizador.:"
					aAdd(aLog,cLog+ ValXType(aSX2[i,j]))
				EndIf
			Next j
		EndIf                                  
		cLog := oEmToAnsi(STR0049) // "Processamento Finalizado...:"
		aAdd(aLog,cLog+aSX2[i][1]+" - OK")
		EndIf
Next i
cLog := oEmToAnsi(STR0029) // Final
aAdd(aLog,cLog)
aAdd(aLog,"                                                                                                                                   ")
For i := 1 to Len(aLog)
	cTexto+=aLog[i]+chr(13)+CHR(10)
Next i
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSPAtuSX3 ³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RSPAtuSX3()

Local aSX3   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX3	 := .F.
Local cTexto := ''
Local cLog   := ""

aEstrut:= {}
aadd(aEstrut,"X3_ARQUIVO")
aadd(aEstrut,"X3_ORDEM")
aadd(aEstrut,"X3_CAMPO")
aadd(aEstrut,"X3_TIPO")
aadd(aEstrut,"X3_TAMANHO")
aadd(aEstrut,"X3_DECIMAL")
aadd(aEstrut,"X3_TITULO")
aadd(aEstrut,"X3_TITSPA")
aadd(aEstrut,"X3_TITENG")
aadd(aEstrut,"X3_DESCRIC")
aadd(aEstrut,"X3_DESCSPA")
aadd(aEstrut,"X3_DESCENG")
aadd(aEstrut,"X3_PICTURE")
aadd(aEstrut,"X3_VALID")
aadd(aEstrut,"X3_USADO")
aadd(aEstrut,"X3_RELACAO")
aadd(aEstrut,"X3_F3")
aadd(aEstrut,"X3_NIVEL")
aadd(aEstrut,"X3_RESERV")
aadd(aEstrut,"X3_CHECK")
aadd(aEstrut,"X3_TRIGGER")
aadd(aEstrut,"X3_PROPRI")
aadd(aEstrut,"X3_BROWSE")
aadd(aEstrut,"X3_VISUAL")
aadd(aEstrut,"X3_CONTEXT")
aadd(aEstrut,"X3_OBRIGAT")
aadd(aEstrut,"X3_VLDUSER")
aadd(aEstrut,"X3_CBOX")
aadd(aEstrut,"X3_CBOXSPA")
aadd(aEstrut,"X3_CBOXENG")
aadd(aEstrut,"X3_PICTVAR")
aadd(aEstrut,"X3_WHEN")
aadd(aEstrut,"X3_INIBRW")
aadd(aEstrut,"X3_GRPSXG")
aadd(aEstrut,"X3_FOLDER")
aadd(aEstrut,"X3_PYME")
aadd(aEstrut,"X3_CONDSQL")
aadd(aEstrut,"X3_CHKSQL")  
aadd(aEstrut,"X3_IDXSRV")   
aadd(aEstrut,"X3_ORTOGRA")
aadd(aEstrut,"X3_IDXFLD")

Aadd(aSX3, {"RA0","13","RA0_UTIL","C",1,0,"Utilizacao","","","Utilizacao","","","@!","Ra0UtilVld()","€€€€€€€€€€€€€€ ","Ra0UtilInit()","",1,"–€","","","","","","","","","#Ra0UtilBox()","","","","","","","","","","","N","N","N"} )
Aadd(aSX3, {"RA0","14","RA0_TIPO","C",3,0,"Tipo","Tipo","Type","Tipo de curso","Tipo de Curso","Course type","@!","Ra0TipoVld()","€€€€€€€€€€€€€€ ","","SQX",1,"„€","","","","N","A","R","","","","","","","","","","","N","","","N","N","N"} )
Aadd(aSX3, {"RA0","15","RA0_DESTIP","C",30,0,"Desc.Tipo","Desc.Tipo","Type Descr.","Desc. do tipo de curso","Desc. del Tipo de curso","Course type description","","","€€€€€€€€€€€€€€ ",'If(Inclui,"",FDesc("SQX",RA0->RA0_TIPO,"QX_DESC"))',"",1,"„€","","","","N","V","V","","","","","","","","","","","N","","","N","N","N"} )

Aadd(aSX3, {"SQX","01","QX_FILIAL"	,"C", FWGETTAMFILIAL, 0,"Filial"		,"Sucursal"	,"Branch"	,"Filial"		,"Sucursal"	,"Branch"	,"@!",""			,"€€€€€€€€€€€€€€€",""				,"",1,"„€","","","","N","A","R"	,"","",""				,"","","","","","","","N","","","N","N","N"} )
Aadd(aSX3, {"SQX","02","QX_CODIGO","C",3,0,"Cod. Tipo","Cod. Tipo","Type Code","Codigo do tipo de curso","Codigo del tipo de curso","Course Type Code","@!",'NaoVazio() .And. ExistChav("SQX") .And. Val(M->QX_CODIGO) > 0 .And. FreeForUse("SQX", M->QX_CODIGO)',"€€€€€€€€€€€€€€¸",'GetSx8Num("SQX", "QX_CODIGO")',"",1,"„€","","","","S","A","R","","","","","","","","","","","N","","","S","N","N"} )
Aadd(aSX3, {"SQX","03","QX_DESC","C",30,0,"Desc. Tipo","Desc. Tipo","Type Descr.","Desc. tipo de curso","Desc. Tipo de curso","Course type description","","","€€€€€€€€€€€€€€ ","","",1,"„€","","","","S","A","R","","","","","","","","","","","N","","","S","N","N"} )
Aadd(aSX3, {"SQX","04","QX_NIVEL","C",2,0,"Escala Nivel","Escala Nivel","Level Scale","Cod. Escala do Nivel","Cod. Escala del Nivel","Level Scale Code","@!","NaoVazio() .And. ExistCpo('RBL',M->QX_NIVEL)","€€€€€€€€€€€€€€ ","","RBK",1,"„€","","","","N","","","","","","","","","","","","","N","","","N","N","N"} )
Aadd(aSX3, {"SQX","05","QX_STATUS","C",2,0,"Escal.Status","Esca.Estatus","Scale Status","Cod. Escala do Status","Cod. Escala del Estatus","Scale Status code","@!","NaoVazio() .And. ExistCpo('RBL',M->QX_STATUS)","€€€€€€€€€€€€€€ ","","RBK",1,"„€","","","","N","","","","","","","","","","","","","N","","","N","N","N"} )
Aadd(aSX3, {"SQX","06","QX_GRUPO","C",2,0,"Escala Grupo","Escala Grupo","Group scale","Cod.Escala Grupo de Curso","Cod.Escala Grupo de Curso","Course group scale code","@!","NaoVazio() .And. ExistCpo('RBL',M->QX_GRUPO)","€€€€€€€€€€€€€€ ","","RBK",1,"„€","","S","","N","","","","","","","","","","","","","N","","","N","N","N"} )
Aadd(aSX3, {"SQX","07","QX_DESGRU","C",30,0,"Desc.Grupo","Desc.Grupo","Group Descr.","Desc. Grupo de Curso","Desc. Grupo de Curso","Group item descr.","@!","","€€€€€€€€€€€€€€ ","If(!Inclui, FDesc('RBK',SQX->QX_GRUPO,'RBK_DESCRI'),'')","",1,"„€","","","","N","V","V","","","","","","","","","","","N","","","N","N","N"} )
Aadd(aSX3, {"SQX","08","QX_TIPO","C",1,0,"Tela CVE","Pant. CVE","ECV Screen","Tela do Curriculo Eletron","Pant. Curric. Elec.","Electr. Curriculum Screen","@!","","€€€€€€€€€€€€€€ ",'"1"',"",1,"„€","","","","N","A","R","","","0=Outros;1=Historico;2=Cap Mercado;3=Cap Interna;4=Certif Mercado;5=Filiacao;6=Idiomas;7=Comentarios","0=Otros;1=Historial;2=Cap Mercado;3=Cap Interna;4=Certif Mercado;5=Filiacion;6=Idiomas;7=Comentarios","0=Others;1=History;2=Market Qualif;3=Microsiga Qualif;4=Market Certif;5=Filiation;6=Languages;7=Comments","","","","","","S","","","N","N","N"} )

//Campos para delecao
aSxDel:={}
//Aadd(aSxDel,{"RDU","RDU_EDITIN"})
//Aadd(aSxDel,{"RDU","RDU_APRVIN"})

aLog  :={}
aLog2 :={}
cLog  := oEmToAnsi(STR0051) //"Atualizacao Dicionario(SX3)..."
aAdd(aLog,cLog)

RSPUpdField("SX3",2,"QX_TIPO","X3_VALID","NaoVazio()")
RSPUpdField("SX3",2,"QX_TIPO","X3_RELACAO",'"1"') 

ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)
For i:= 1 To Len(aSX3)
	cLog := oEmToAnsi(STR0052) //"      Campo......................:"
	aAdd(aLog,cLog+aSX3[i][3])
	If !Empty(aSX3[i][1])
		If !dbSeek(Padr(  aSX3[i,3], Len(SX3->X3_CAMPO)))	
			lSX3	:= .T.
            If Ascan(aArqUpd,aSX3[i,1])=0
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])		
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
					cLog := oEmToAnsi(STR0044) // "            Atualizado.... :"
					aAdd(aLog,cLog+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSX3[i,j]))
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			IncProc(STR0006)  //"Atualizacao do Dicionario"
		Else
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j]) > 0.AND.Alltrim(ValXType(FieldGet(FieldPos(aEstrut[j]))))<>Alltrim(ValXType(aSX3[i,j])).AND.!(FieldName(FieldPos(aEstrut[j]))$"X2_PATH#X2_ARQUIVO#X2_MODO")
					cLog := oEmToAnsi(STR0046) // "      Campo Nao Atualizado.:"
					aAdd(aLog,cLog+FieldName(FieldPos(aEstrut[j])))
					cLog := oemToAnsi(STR0047) // "                            Dicionario..:"
					aAdd(aLog,cLog+ ValXType(FieldGet(FieldPos(aEstrut[j]))))
					cLog := oEmToAnsi(STR0048) // "                            Atualizador.:"
					aAdd(aLog,cLog+ ValXType(aSX3[i,j]))
					aAdd(aLog2,"RSPUpdField('SX3',2,'"+aSX3[i][3]+"','"+FieldName(FieldPos(aEstrut[j]))+"','"+ValXType(aSX3[i,j])+"')")					
				EndIf
			Next j
		EndIf
	EndIf
	cLog := oEmToAnsi(STR0049) //"      Processamento Finalizado...:" 
	aAdd(aLog,cLog+aSX3[i][3]+" - OK")
Next i
If Len(aSxDel)>0
	cLog := oEmToAnsi(STR0053) //	" Exclusao de Campos........:"
	aAdd(aLog,cLog)
	For i:= 1 To Len(aSxDel)
		If !Empty(aSxDel[i][1])
			If dbSeek(Padr(aSxDel[i,2], Len(SX3->X3_CAMPO)))	
				aAdd(aLog,"                           :"+aSxDel[i,2])
				RecLock("SX3",.F.)
				dbDelete()
				MsUnLock()
				MsUnLock()
			EndIf
		EndIf
	Next i
EndIf
// atualizacao em um campo especifico do SX3
//RSPX3Field("AE8_TPREAL", "X3_CBOX" , cVar + ";5=Valor Fixo Mensal", cVar)

// para provocar alteracao na estrutura da base por Tabela
//aAdd(aArqUpd,"AKC")  
If lSX3
	//cTexto := 'Tabelas atualizadas : '+cAlias+CHR(13)+CHR(10) 
EndIf
cLog := oEmToAnsi(STR0029) // Final 
aAdd(aLog,cLog)
aAdd(aLog,"                                                                                                                                   ")
For i := 1 to Len(aLog)
	cTexto+=aLog[i]+chr(13)+CHR(10)
Next i
For i := 1 to Len(aLog2)
	cTexto+=aLog2[i]+chr(13)+CHR(10)
Next i

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSPAtuSX5 ³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RSPAtuSX5()

Local aSX5   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
              
If (cPaisLoc == "BRA")
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
Else
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
EndIf

ProcRegua(Len(aSX5))

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])	
			RecLock("SX5",.T.)
	   
			For j:=1 To Len(aSX5[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			IncProc(STR0006)  // Atualizacao do Dicionario
		EndIf
	EndIf
Next i

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSPAtuSX6 ³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RSPAtuSX6()
//  X6_FIL   X6_VAR     X6_TIPO    X6_DESCRIC X6_DSCSPA  X6_DSCENG  X6_DESC1 X6_DSCSPA1 X6_DSCENG1
//  X6_DESC2 X6_DSCSPA2 X6_DSCENG2 X6_CONTEUD X6_CONTSPA X6_CONTENG X6_PROPRI

Local aSX6   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''
Local cLog   := "" 

aEstrut:={}
aadd(aEstrut,"X6_FIL     ")
aadd(aEstrut,"X6_VAR     ")
aadd(aEstrut,"X6_TIPO    ")
aadd(aEstrut,"X6_DESCRIC ")
aadd(aEstrut,"X6_DSCSPA  ")
aadd(aEstrut,"X6_DSCENG  ")
aadd(aEstrut,"X6_DESC1   ")
aadd(aEstrut,"X6_DSCSPA1 ")
aadd(aEstrut,"X6_DSCENG1 ")
aadd(aEstrut,"X6_DESC2   ")
aadd(aEstrut,"X6_DSCSPA2 ")
aadd(aEstrut,"X6_DSCENG2 ")
aadd(aEstrut,"X6_CONTEUD ")
aadd(aEstrut,"X6_CONTSPA ")
aadd(aEstrut,"X6_CONTENG ")
aadd(aEstrut,"X6_PROPRI  ")
aadd(aEstrut,"X6_PYME    ")

aSX6:={}              
//aadd(aSX6,{"  ","MV_RSPVIS","C","Codigo da visao atual do participante. Modulo de a","Codigo de vision actual del participante. Modulo","Code of current vision of participant. Module of","avaliacao de performance","de evaluacion de desempeno","performance appraisal","","","","","","","S","S"})
//aadd(aSX6,{"  ","MV_CVMAIL","C","E-mail para onde serão enviadas as alterações de","E-mail para donde seran enviadas alteraciones de","E-mail to which will be sent changes in","cadastro de dados pessoais do curriculo eletrônico","archivo datos personales de curriculo eletronico","records of personal details in electronic resume","","","","","","","S","S"})

aLog:={}
cLog := oEmToAnsi(STR0054) //"Atualizacao Parametros(SX6)..." 
aAdd(aLog,cLog)
ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	cLog := oEmToAnsi(STR0055) // "      Parametro.....................:"
	aAdd(aLog,cLog+aSX6[i][2])
	If !Empty(aSX6[i][2])
		If !dbSeek(Padr(aSX6[i,1], Len(SX6->X6_FIL))+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(Alltrim(aEstrut[j]))))
					FieldPut(FieldPos(Alltrim(aEstrut[j])),aSX6[i,j])
					cLog := oEmToAnsi(STR0044) // "            Atualizado.... :"
					aAdd(aLog,cLog+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSX6[i,j]))
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			IncProc(STR0056)  //"Atualizando Parametros..."
		Else
			For j:=1 To Len(aSX6[i])
				If FieldPos(aEstrut[j]) > 0.AND.Alltrim(ValXType(FieldGet(FieldPos(aEstrut[j]))))<>Alltrim(ValXType(aSX6[i,j])).AND.!(FieldName(FieldPos(aEstrut[j]))$"X2_PATH#X2_ARQUIVO#X2_MODO")
					cLog := oEmToAnsi(STR0046) // "      Campo Nao Atualizado.:"
					aAdd(aLog,cLog+FieldName(FieldPos(aEstrut[j])))
					cLog := oEmToAnsi(STR0047) //"                            Dicionario..:"
					aAdd(aLog,cLog+ ValXType(FieldGet(FieldPos(aEstrut[j]))))
					cLog := oEmToAnsi(STR0048) //"                            Atualizador.:"
					aAdd(aLog,cLog+ ValXType(aSX6[i,j]))
				EndIf
			Next j
		EndIf
	EndIf     
	cLog := oEmToAnsi(STR0049) //"Processamento Finalizado...:"
	aAdd(aLog,cLog+aSX6[i][2]+" - OK")
Next i    
cLog := oEmToAnsi(STR0029) // Final
aAdd(aLog,cLog)
aAdd(aLog,"                                                                                                                                   ")
If lSX6
	//cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10) 
EndIf
For i := 1 to Len(aLog)
	cTexto+=aLog[i]+chr(13)+CHR(10)
Next i
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSPAtuSX7 ³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RSPAtuSX7()
//  X7_CAMPO X7_SEQUENC X7_REGRA X7_CDOMIN X7_TIPO X7_SEEK X7_ALIAS X7_ORDEM X7_CHAVE X7_PROPRI X7_CONDIC

Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSX7	 := .F. 

If (cPaisLoc == "BRA")
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
Else
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
EndIf                        

//Aadd(aSX7,{"AJ8_PROJPM","001","SPACE(LEN(M->AJ8_EDTPMS))","AJ8_EDTPMS","P","","",0,"","S",""})
ProcRegua(Len(aSX7))

dbSelectArea("SX7")
dbSetOrder(1)
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(Padr(aSX7[i,1], Len(SX7->X7_CAMPO))+aSX7[i,2])
			lSX7 := .T.
			If !(aSX7[i,1]$cAlias)
				cAlias += aSX7[i,1]+"/"
			EndIf
			RecLock("SX7",.T.)
	   
			For j:=1 To Len(aSX7[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			IncProc(STR0057) //"Atualizando Gatilhos..."
		EndIf
	EndIf
Next i

If lSX7
	cTexto :=STR0058+cAlias+CHR(13)+CHR(10) 
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSPAtuSX9 ³ Autor ³Marcos Alves           ³ Data ³15/10/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX9                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RSPAtuSX9()

Local aSX9   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSX9	 := .F.
Local cLog   := ""

aEstrut:= {}
aadd(aEstrut,"X9_DOM")
aadd(aEstrut,"X9_IDENT")
aadd(aEstrut,"X9_CDOM")
aadd(aEstrut,"X9_EXPDOM")
aadd(aEstrut,"X9_EXPCDOM")
aadd(aEstrut,"X9_PROPRI")
aadd(aEstrut,"X9_LIGDOM")
aadd(aEstrut,"X9_LIGCDOM")
aadd(aEstrut,"X9_CONDSQL")
aadd(aEstrut,"X9_USEFIL")
aadd(aEstrut,"X9_ENABLE")

//Aadd(aSX9,{"RBO","001","RBP","RBO_CODIGO","RBP_CODMAP","S","1","N","","S","S"})
//Aadd(aSX9,{"RBP","001","RBQ","RBP_CODMAP+RBP_CODADO+RBP_CODDOR","RBQ_CODMAP+RBQ_CODADO+RBQ_CODDOR","S","1","N","","S","S"})

aLog2:={}
aLog:={}  
cLog := oEmToAnsi(STR0059) //"Atualizacao dos relacionamentos(SX9)..."
aAdd(aLog,)

//RSPUpdField('SX9',2,'RBPRD0','X9_IDENT','003')
//RSPUpdField('SX9',2,'RBPRD0','X9_EXPCDOM','RBP_CODDOR')
ProcRegua(Len(aSX9))

dbSelectArea("SX9")
dbSetOrder(2)
For i:= 1 To Len(aSX9)   
	cLog := oEmToAnsi(STR0060) //"      Relacionamento.......:" 
	aAdd(aLog,cLog+aSX9[i][1])
	If !Empty(aSX9[i][1])
		If !dbSeek(aSX9[i,3]+aSX9[i,1])
			lSX9 := .T.
			If !(aSX9[i,1]$cAlias)
				cAlias += aSX9[i,1]+"/"
			EndIf
			RecLock("SX9",.T.)
	   
			For j:=1 To Len(aSX9[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX9[i,j])
					cLog := oEmToAnsi(STR0044) //"            Atualizado.... :"
					aAdd(aLog,cLog+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSX9[i,j]))
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			IncProc(STR0061)  //"Atualizando Relacionamentos..."
		Else
			For j:=1 To Len(aSX9[i])
				If FieldPos(aEstrut[j]) > 0.AND.Alltrim(ValXType(FieldGet(FieldPos(aEstrut[j]))))<>Alltrim(ValXType(aSX9[i,j]))
					cLog := oEmToAnsi(STR0046) //"      Campo Nao Atualizado.:"
					aAdd(aLog,+FieldName(FieldPos(aEstrut[j])))
					cLog := oEmToAnsi(STR0047) //"                            Dicionario..:"
					aAdd(aLog,cLog+ ValXType(FieldGet(FieldPos(aEstrut[j]))))
					cLog := oEmToAnsi(STR0048)//"                            Atualizador.:"
					aAdd(aLog,cLog+ ValXType(aSX9[i,j]))
					aAdd(aLog2,"RSPUpdField('SX9',2,'"+aSX9[i,3]+aSX9[i,1]+"','"+FieldName(FieldPos(aEstrut[j]))+"','"+ValXType(aSX9[i,j])+"')")					
				EndIf
			Next j
		EndIf
	EndIf     
	cLog := oEmToAnsi(STR0049) //"Processamento Finalizado...:"
	aAdd(aLog,cLog+aSX9[i][1]+" - OK")
Next i        
cLog := oEmToAnsi(STR0029) // Final
aAdd(aLog,cLog)
aAdd(aLog,"                                                                                                                                   ")

If lSX9
	//cTexto := "Relacionamentos atualizados"+cAlias+CHR(13)+CHR(10) //'Gatilhos atualizados : '
EndIf
For i := 1 to Len(aLog)
	cTexto+=aLog[i]+chr(13)+CHR(10)
Next i
For i := 1 to Len(aLog2)
	cTexto+=aLog2[i]+chr(13)+CHR(10)
Next i
Return cTexto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSPAtuSXA ³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RSPAtuSXA()
//"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"

Local aSXA   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local aSX3	 := {}
Local nX		 := 0

If (cPaisLoc == "BRA")
	aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
Else
	aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
EndIf	

/*EXEMPLO PARA ALTERAR PASTAS
aSXA:= 	{	{"AF1","3","Codigo Estruturado","Codigo Estruturado","Structured Number","S"},;
			{"AF8","5","Codigo Estruturado","Codigo Estruturado","Structured Number","S"},;
			{"AFF","2","Contratos","Contratos","Contratos","S"}	}
*/

ProcRegua(Len(aSXA))

dbSelectArea("SXA")
dbSetOrder(1)
For i:= 1 To Len(aSXA)
	If !Empty(aSXA[i][1])
		If !dbSeek(aSXA[i,1]+aSXA[i,2])
			RecLock("SXA",.T.)
			For j:=1 To Len(aSXA[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXA[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			IncProc(STR0062) 
		EndIf
	EndIf
Next i

aSX3 := {}
                
dbSelectArea("SX3")
dbSetOrder(2)
For nx := 1 to Len(aSX3)
	If dbSeek(aSX3[nx][1])
		RecLock("SX3",.F.)
		SX3->X3_FOLDER := aSX3[nx][2]
		MsUnlock()
	EndIf
Next

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSPAtuSXB ³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RSPAtuSXB()
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM 

Local aSXB    := {}
Local aAjSXB  := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local cTexto  := ''
Local cAlias  := ''
Local lSXB    := .F.        
Local cLog    := ""

aEstrut:= {}

aadd(aEstrut,"XB_ALIAS")
aadd(aEstrut,"XB_TIPO")
aadd(aEstrut,"XB_SEQ")
aadd(aEstrut,"XB_COLUNA")
aadd(aEstrut,"XB_DESCRI")
aadd(aEstrut,"XB_DESCSPA")
aadd(aEstrut,"XB_DESCENG")
aadd(aEstrut,"XB_CONTEM")
aadd(aEstrut,"XB_WCONTEM")

aSXB:={}
//Aadd(aSXB,{"RBO","1","01","DB","Mapa de Conhecimento","","","RBO",""})
//Aadd(aSXB,{"RBO","2","01","01","Codigo do Mapa","","","",""})

Aadd(aSXB,{"SQX","1","01","DB","Tipo de Curso","Tipo de Curso","Course Type","SQX",""})
Aadd(aSXB,{"SQX","2","01","01","Codigo","Codigo","Code","",""})
Aadd(aSXB,{"SQX","2","02","02","Descricäo","Descripcion","Description","",""})
Aadd(aSXB,{"SQX","3","01","01","Cadastra Novo","Registra Nuevo","New Record","01",""})
Aadd(aSXB,{"SQX","4","01","01","Codigo","Codigo","Code","SQX->QX_CODIGO",""})
Aadd(aSXB,{"SQX","4","01","02","Descricäo","Descripcion","Description","SQX->QX_DESC",""})
Aadd(aSXB,{"SQX","4","02","03","Descricäo","Descripcion","Description","SQX->QX_DESC",""})
Aadd(aSXB,{"SQX","4","02","04","Codigo","Codigo","Code","SQX->QX_CODIGO",""})
Aadd(aSXB,{"SQX","5","01","","","","","SQX->QX_CODIGO",""})

aLog:={}
aLog2:={}
cLog := oEmToAnsi(STR0063) // "Atualizacao Consulta Padrao(SXB)..."
aAdd(aLog,cLog)

RSPUpdField('SXB',1,'SQX   40101','XB_CONTEM','SQX->QX_CODIGO') 
RSPUpdField('SXB',1,'SQX   40102','XB_CONTEM','SQX->QX_DESC')
RSPUpdField('SXB',1,'SQX   40203','XB_CONTEM','SQX->QX_DESC')
RSPUpdField('SXB',1,'SQX   40204','XB_CONTEM','SQX->QX_CODIGO')
RSPUpdField('SXB',1,'SQX   501  ','XB_CONTEM','SQX->QX_CODIGO')


ProcRegua(Len(aSXB))
//Documentar as situacoes em troca de cordem
dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	cLog := oEmToAnsi(STR0064) //"      Consulta.............:"
	aAdd(aLog,cLog+aSXB[i][1]+"|"+aSXB[i][2])
	If !Empty(aSXB[i][1])
		If !dbSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])	
			lSXB := .T.
			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			EndIf
			RecLock("SXB",.T.)
	   
			For j:=1 To Len(aSXB[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
					cLog := oEmToAnsi(STR0039) //"            Atualizado.... :"      
					aAdd(aLog,cLog+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSXB[i,j]))
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			IncProc(STR0065) 
		Else
			For j:=1 To Len(aSXB[i])
				If FieldPos(aEstrut[j]) > 0.AND.Alltrim(ValXType(FieldGet(FieldPos(aEstrut[j]))))<>Alltrim(ValXType(aSXB[i,j])).AND.!(FieldName(FieldPos(aEstrut[j]))$"X2_PATH#X2_ARQUIVO#X2_MODO")
					cLog := oEmToAnsi(STR0046) //"      Campo Nao Atualizado.:"					
					aAdd(aLog,cLog+FieldName(FieldPos(aEstrut[j])))
					cLog := oEmtoAnsi(STR0047) //"                            Dicionario..:"
					aAdd(aLog,cLog+ ValXType(FieldGet(FieldPos(aEstrut[j]))))
					cLog := oEmToAnsi(STR0036) // "                            Atualizador.:"
					aAdd(aLog,cLog+ ValXType(aSXB[i,j]))
					aAdd(aLog2,"RSPUpdField('SXB',1,'"+Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]+"','"+FieldName(FieldPos(aEstrut[j]))+"','"+ValXType(aSXB[i,j])+"')")					
				EndIf
			Next j
		EndIf
	EndIf    
	cLog := oEmtoAnsi(STR0049) // 	"Processamento Finalizado...:" 
	aAdd(aLog,cLog+aSXB[i][1]+"|"+aSXB[i][2]+" - OK")
Next i        
cLog := oEmToAnsi(STR0029) // Final
aAdd(aLog,cLog)
aAdd(aLog,"                                                                                                                                   ")

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aAjSXB)
	If !Empty(aAjSXB[i][1])
		If dbSeek(PadR(aAjSXB[i,1], Len(SXB->XB_ALIAS))+aAjSXB[i,2]+aAjSXB[i,3]+aAjSXB[i,4])	
			lSXB := .T.
			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			EndIf

			RecLock("SXB",.F.)
	   		If !Empty(FieldName(FieldPos(aAjSXB[i,5,1])))
				FieldPut(FieldPos(aAjSXB[i,5,1]),aAjSXB[i,5,2])
			EndIf
			dbCommit()        
			MsUnLock()
			IncProc(STR0065) //"Atualizando Consultas Padroes..."
		EndIf
	EndIf
Next i
If lSXB
//	cTexto := 'Consultas Padroes Atualizadas : '+cAlias+CHR(13)+CHR(10) 
EndIf
For i := 1 to Len(aLog)
	cTexto+=aLog[i]+chr(13)+CHR(10)  
Next i
For i := 1 to Len(aLog2)
	cTexto+=aLog2[i]+chr(13)+CHR(10)
Next i
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSPAtuRA0 ³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do RA0                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RSPAtuRA0()                          
Local aRA0		:= {}
Local cTexto := ''
Local i      := 0
Local nSaveSX8RA0:= GetSX8Len()
Local nReg	:=0 		// Contador de registro de Instituicoes incluidas
Local cLog  := ""
aRA0:= {"Centro de Ensino Superior de Vitória"  ,;
     "Centro Federal de Educação Tecnológica do Espírito Santo - CEFET-ES"   ,;
     "Centro Superior de Vila Velha",; 
     "Centro Universitário Assunção – UniFAI",;
     "Centro Universitário das Faculdades Metropolitanas Unidas – UniFMU",;   
     "Centro Universitário de Belo Horizonte - UNI-BH",;
     "Centro Universitário de São José do Rio Preto - UNIRP",;
     "Centro Universitário FIEO - UNIFIEO",;
     "Centro Universitário Ibero-Americano - Unibero",;
     "Centro Universitário Monte Serrat - UniMontes",;
     "Centro Universitário Municipal de São Caetano do Sul - IMES",;
     "Centro Universitário Nove de Julho - UniNove",;
     "Centro Universitário São Camilo",;
     "Escola Estadual de Engenharia de Itajubá - EFEI",;
     "Escola Superior de Propaganda e Marketing - ESPM",;
     "Faculdade Brasília de São Paulo",;
     "Faculdade Carioca",;
     "Faculdade Carlos Drummond de Andrade",;
     "Faculdade Cásper Líbero",;
     "Faculdade de Administração e Ciências Contábeis Luzwell",;
     "Faculdade de Administração e Informática Paulista - FIAP",;
     "Faculdade de Belas Artes",;
     "Faculdade de Engenharia Industrial - FEI",;
     "Faculdade de Tecnologia - FATEC",;
     "Faculdade do Espírito Santo - FAESA",;
     "Faculdade do Oeste de Minas Gerais - FADOM",;
     "Faculdade Estácio de Sá",;
     "Faculdade IBMEC",;
     "Faculdade Oswaldo Cruz",;   
     "Faculdade Paulistana",;
     "Faculdade Politécnica de Campinas - POLICAMP",;
     "Faculdade Politécnica de Jundiaí",;
     "Faculdade Renascença",;
     "Faculdade Salesiana de Vitória",;
     "Faculdade Santa Marcelina - FASM",;
     "Faculdade Senac",;
     "Faculdade Sumaré",;
     "Faculdade Trevisan",; 
     "Faculdades Associadas de São Paulo – FASP",;
     "Faculdades Hoyler",;
     "Faculdades Integradas Campos Salles",;
     "Faculdades Integradas de São Paulo - FISP",;
     "Faculdades Integradas de Vitória",;
     "Faculdades Integradas Ipep – Fipep",;
     "Faculdades Integradas Rio Branco",;
     "Faculdades Interlagos",; 
     "Faculdades Tancredo Neves",;
     "Fundação Armando Álvares Penteado - FAAP",;
     "Fundação Escola de Comércio Álvares Penteado",;
     "Fundação Getúlio Vargas - FGV",;
     "Instituto Mauá de Tecnologia",;
     "Instituto Presbiteriano Mackenzie",;
     "Instituto Tecnológico da Aeronáutica - ITA",;
     "Pontifícia Universidade Católica de Campinas - PUCCAMP",;
     "Pontifícia Universidade Católica de Minas Gerais - PUC-MG",;
     "Pontifícia Universidade Católica de São Paulo - PUC-SP",;
     "Pontifícia Universidade Católica do Paraná - PUC-PR",;
     "Pontifícia Universidade Católica do Rio de Janeiro - PUC-RJ",;
     "Pontifícia Universidade Católica do Rio Grande do Sul - PUC-RS",;
     "União de Escolas de Ensino Superior Capixaba - UNESC",;
     "Universidade Alfenas - UNIFENAS",;
     "Universidade Anhembi Morumbi",; 
     "Universidade Bandeirantes de São Paulo",;
     "Universidade Braz Cubas",;
     "Universidade Camilo Castelo Branco – Unicastelo",;
     "Universidade Cândido Mendes",;
     "Universidade Católica de Brasília - UCB",;
     "Universidade Católica de Pelotas - UCPEL",;
     "Universidade Católica de Pernambuco - UNICAP",;
     "Universidade Católica de Petrópolis",;
     "Universidade Cidade de São Paulo - UNICID",;
     "Universidade Cruzeiro do Sul - UNICSUL",;
     "Universidade da Amazônia - UNAMA",;
     "Universidade da Rigião da Campanha - URCAMP",;
     "Universidade de Brasília - UnB",;
     "Universidade de Guarulhos - UNG",;
     "Universidade de Marília",;
     "Universidade de Passo Fundo - UPF",;
     "Universidade de Ribeirão Preto - UNAERP",;
     "Universidade de São Paulo - USP",;
     "Universidade do Amazonas - UA",;
     "Universidade do Estado de Santa Catarina - UDESC",;
     "Universidade do Estado do Rio de Janeiro - UERJ",;
     "Universidade do Extremo Sul Catarinense - UNESC",;
     "Universidade do Grande ABC - UNIABC",;
     "Universidade do Oeste Paulista - UNIOEST",;
     "Universidade do Sul de Santa Catarina - UNISUL",;
     "Universidade do Tocantins - UNITINS",;
     "Universidade Estácio de Sá",;
     "Universidade Estadual de Campinas - UNICAMP",;
     "Universidade Estadual de Feira de Santana - UEFS",;
     "Universidade Estadual de Londrina - UEL",;
     "Universidade Estadual de Maringá - UEM",;
     "Universidade Estadual de Pernambuco - UPE",;
     "Universidade Estadual do Mato Grosso do Sul - UEMS",;
     "Universidade Estadual do Norte Fluminense - UENF",;
     "Universidade Estadual Paulista - UNESP",;
     "Universidade Federal da Bahia - UFBA",;
     "Universidade Federal da Paraíba - UFPB",;
     "Universidade Federal de Alagoas - UFAL",;
     "Universidade Federal de Goiás - UFG",;
     "Universidade Federal de Juiz de Fora - UFJF",;
     "Universidade Federal de Lavras - UFLA",;
     "Universidade Federal de Minas Gerais - UFMG",;
     "Universidade Federal de Ouro Preto - UFOP",;
     "Universidade Federal de Pelotas - UFPEL",;
     "Universidade Federal de Pernambuco - UFPE",;
     "Universidade Federal de Santa Catarina - UFSC",;
     "Universidade Federal de Santa Maria - UFSM",;
     "Universidade Federal de São Carlos - UFSCar",;
     "Universidade Federal de São Paulo - UNIFESP",;
     "Universidade Federal de Sergipe - UFS ",;
     "Universidade Federal de Uberlândia - UFU",;
     "Universidade Federal de Viçosa - UFV",;
     "Universidade Federal do Acre - UFAC",;
     "Universidade Federal do Ceará - UFC",;
     "Universidade Federal do Espírito Santo - UFES",;
     "Universidade Federal do Maranhão - UFMA",;
     "Universidade Federal do Mato Grosso - UFMT",;
     "Universidade Federal do Pará - UFP",;
     "Universidade Federal do Paraná - UFPR",;
     "Universidade Federal do Rio de Janeiro - UFRJ",;
     "Universidade Federal do Rio Grande do Norte - UFRN",;
     "Universidade Federal do Rio Grande do Sul - UFRGS",;
     "Universidade Federal Fluminense - UFF",;
     "Universidade Federal Rural do Rio de Janeiro - UFRRJ",;
     "Universidade Gama Filho",;
     "Universidade Ibirapuera - UNIB",;
     "Universidade Metodista de São Paulo - UMESP",;
     "Universidade Mogi das Cruzes - UMC",;
     "Universidade Paulista - UNIP",;  
     "Universidade Prebisteriana Mackenzie",;
     "Universidade Santa Cecília - UniSanta",;
     "Universidade Santa Cecília - USC",;
     "Universidade Sant'Anna - UniSant'Anna",;
     "Universidade Santo Amaro - UNISA",;
     "Universidade São Francisco",;
     "Universidade São Judas",;
     "Universidade São Marcos - UniMarco";
       }

aLog:={}
cLog := oEmToAnsi(STR0066) //  "Incluindo Registros (RA0)..."
aAdd(aLog,cLog)

ProcRegua(Len(aRA0))

dbSelectArea("RA0") 
dbSetOrder(2)

For i:= 1 To Len(aRA0)
	If !dbSeek(xFilial("RA0")+AllTrim(Upper(aRA0[i])))
		RecLock("RA0",.T.)
			RA0->RA0_FILIAL	:= xFilial("RA0")
			RA0->RA0_ENTIDA	:= GetSx8Num("RA0","RA0_ENTIDA") 
			RA0->RA0_DESC  	:= AllTrim(Upper(aRA0[i]))
			RA0->RA0_UTIL	:= "2" 						//Recrutamento
			RA0->RA0_TIPO	:= "001"			      	//Formacao academica
		MsUnLock()
	    nReg++
	EndIf
	IncProc(STR0038)  //"Incluindo"
	If __lSX8 
		While (GetSX8Len() > nSaveSX8RA0)
			ConfirmSX8()
		End
	Else
		RollBackSX8()
	Endif
Next i
cLog := oEmToAnsi(STR0066)      //"Incluindo Registros (RA0)..."
aAdd(aLog,cLog+Str(nReg,4))
cLog := oEmToAnsi(STR0066) // "Incluindo Registros (RA0)..."
aAdd(aLog,cLog)
aAdd(aLog,"                                                                                                                                   ")

For i := 1 to Len(aLog)
	cTexto+=aLog[i]+chr(13)+CHR(10)
Next i

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSPUpdField³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento de Modificacao de Dicionario       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RSPUpdField(cAlias, nOrder    , cIndexKey , cField       , cNewValue     , cTestValue, bBlockValue,cLog)

Local aArea := (cAlias)->(GetArea())
Local lRet := .F.
Local nFieldPos := 0
Local aLog		:={}
Local i			:=0
Local cLog      :=""

dbSelectArea(cAlias)
(cAlias)->(dbSetOrder(nOrder))

// verifica se o registro existe no alias
If !(cAlias)->(dbSeek(cIndexKey))
	RestArea(aArea)
	Return lRet	
EndIf

// verificar se o campo existe no alias
nFieldPos := (cAlias)->(FieldPos(cField))

If nFieldPos == 0
	RestArea(aArea)
	Return lRet
EndIf   
cLog := oEmToAnsi(STR0067) // "      Modificacao de Dicionario Forcada:"
aAdd(aLog,cLog+cAlias+" "+cField)
cLog := oEmToAnsi(STR0068) // "                             Antes.....:"
aAdd(aLog,cLog+AllTrim(Upper(ValXType((cAlias)->(FieldGet(nFieldPos))))))
cLog := oEmToAnsi(STR0069) // "                             Depois....:"
aAdd(aLog,cLog+AllTrim(Upper(ValXType(cNewValue))))
If bBlockValue == Nil

	// teste por valor
	If cTestValue == Nil
	
		// se o teste nao existe altera o valor
		RecLock(cAlias, .F.)
	  (cAlias)->(FieldPut(nFieldPos, cNewValue))
		MsUnlock()

		RestArea(aArea)							
		lRet := .T.
	Else

		// se o teste existe, testa e altera o valor  		
		If AllTrim(Upper(cTestValue)) == AllTrim(Upper((cAlias)->(FieldGet(nFieldPos))))
			RecLock(cAlias, .F.)
		  (cAlias)->(FieldPut(nFieldPos, cNewValue))
			MsUnlock()

			RestArea(aArea)							
			lRet := .T.
	  EndIf
	EndIf
Else

	// teste por bloco - nao implementado
    RestArea(aArea)
	Return lRet
EndIf

RestArea(aArea)
For i := 1 to Len(aLog)
		cTexto+=aLog[i]+chr(13)+CHR(10)
Next i

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValXType  ³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de verificacao do tipo de Variavel                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ValXType(cVar,cRetTip)
Local cRet	:=''
Local aRet	:={}

default cRetTip :="C"

cTip:=Valtype(cVar)
If cTip="C"
   aRet:={cVar,Val(cVar),cToD(cVar)}
ElseIf cTip="N"   
   aRet:={If(cVar<>0,Str(cVar),''),cVar,cToD("")}
ElseIf cTip="D"    
   aRet:={dToc(cVar),0,cVar}
EndIf
cRet:=aRet[If(cRetTip="C",1,If(cRetTip="N",2,3))]

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RSPAtuMenu³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de Atualizacao de menu                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function RSPAtuMenu()
Local aMenuInc	:={}
Local cTexto	:=""
Local nX    	:=0
Local aMenu1	:={}	//Array para conter os dados para gravacao na tabela AI9
Local aMenu2	:={}	//Array para conter os dados para gravacao na tabela AI8
Local aCodigo 	:={}	//Array contem os codigos dos itens de menu ja gravados para nao repetir.
Local cMenu     := ""   //String que contem o nome do menu
Local cMenuI     := ""  //String que contem o Item de menu  

aLog:={}

dbSelectArea("AI8")
dbSetOrder(1) //AI9_FILIAL+AI9_PORTAL

//Inclusao no Menu
cMenu := oEmToAnsi(STR0070) // Portal
aadd(aMenuInc,{10,{cMenu,cMenu,cMenu},"",,,"20"})  //Grupo Portal


cMenuI := oEmToansi(STR0071) //Menu Portais
aadd(aMenuInc,{10,{cMenuI,cMenuI,cMenuI},cMenu,"FATA240",{"AI8","AI9"},"20"}) 	//Item Menu Portal

cMenuI := oEmToAnsi(STR0072) //"Web Services"
aadd(aMenuInc,{10,{cMenuI,cMenuI,cMenuI},cMenu,"FATA230",{"AI7"},"20"})		// Item Web Services

cMenu  := oEmToAnsi(STR0073) //Cadastro
cMenuI := oEmToAnsi(STR0074) //"Entidades"
aadd(aMenuInc,{10,{cMenuI,cMenuI,cMenuI},cMenu,"TRMA010",{"SQI","RA6"},"10"}) 	//Item Menu Cadastro

AtuMenu(aMenuInc)

cLog := oEmToAnsi(STR0075) // "Cadastro de Menu (AI9,AI8):"
aAdd(aLog,cLog)
// Dados para gravacao dos dados principais do menu do portal na tabela AI9
cMenu := oEmToAnsi(STR0076) //"Portal do Candidato"
AAdd( aMenu1, { "000007", cMenu , cMenu, cMenu  } )

// Dados para gravacao dos dados dos itens de menu do portal na tabela AI8
cMenu := oEmToAnsi(STR0077) //"Vagas Disponíveis"
AAdd( aMenu2, { "000007", "000070", cMenu , cMenu , cMenu  , " ", "RHVACANCY", "W_PWSR020.APW" } )

cMenu := oEmToAnsi(STR0078) //"Currículo" 
AAdd( aMenu2, { "000007", "000071", cMenu , cMenu , cMenu  , " ", "", " " } )

cMenu := oEmToAnsi(STR0079) //Inclusao
AAdd( aMenu2, { "000007", "      ", cMenu , cMenu , cMenu  , "000071", "RHCURRICULUM", "W_PWSR000.APW" } )
                                    
cMenu := oEmToAnsi(STR0080) //"Atualização"
AAdd( aMenu2, { "000007", "      ", cMenu , cMenu , cMenu  , "000071", "RHCURRICULUM", "W_PWSR00D.APW" } )

cMenu := oEmToAnsi(STR0081) //"Fale Conosco"  
AAdd( aMenu2, { "000007", "000072", cMenu , cMenu , cMenu , " ", "", "W_PWSRFALE.APW" } )

//AI8_FILIAL+AI8_PORTAL+AI8_CODMNU

dbSelectArea("AI9")
dbSetOrder(1) //AI9_FILIAL+AI9_PORTAL
For nX := 1 To Len(aMenu1)
    If !dbSeek(xFilial("AI9")+aMenu1[nX][1])
		RecLock("AI9",.T.)
		AI9->AI9_FILIAL := xFilial("AI9")
		AI9->AI9_PORTAL := aMenu1[nX][1]
		AI9->AI9_DESCRI := aMenu1[nX][2]
		If AI9->(FieldPos("AI9_DESC_S"))<>0
			AI9->AI9_DESC_S := aMenu1[nX][3]	
		EndIf
		If AI9->(FieldPos("AI9_DESC_E"))<>0
			AI9->AI9_DESC_E := aMenu1[nX][4]
		EndIf
		aAdd(aLog,"                              "+aMenu1[nX][1]+" "+aMenu1[nX][2])
		FkCommit()			
		MsUnLock()
	EndIf	
Next nX

dbSelectArea("AI8")
dbSetOrder(1) //
For nX := 1 To Len(aMenu2)
    If !dbSeek(xFilial("AI8")+aMenu2[nX][1]+StrZero(nX,Len(AI8->AI8_CODMNU)))
		RecLock("AI8",.T.)
		AI8->AI8_FILIAL := xFilial("AI8")
		AI8->AI8_PORTAL := aMenu2[nX][1]
		AI8->AI8_CODMNU := StrZero(nX,Len(AI8->AI8_CODMNU))
		AI8->AI8_TEXTO  := aMenu2[nX][3]
		If AI8->(FieldPos("AI8_TEXTOS"))<>0
			AI8->AI8_TEXTOS := aMenu2[nX][4]
		EndIf
		If AI8->(FieldPos("AI8_TEXTOE"))<>0			
			AI8->AI8_TEXTOE := aMenu2[nX][5]
		EndIf
		AI8->AI8_CODPAI := ""
		AI8->AI8_WEBSRV := aMenu2[nX][7]
		AI8->AI8_ROTINA := aMenu2[nX][8]
		If !Empty(aMenu2[nX][7])	
			nY := aScan(aCodigo,{|x| x[1] == aMenu2[nX][6]})
			If nY <> 0
				AI8->AI8_CODPAI := aCodigo[nY][2]
			EndIf
		Else
			aadd(aCodigo,{aMenu2[nX][2],AI8->AI8_CODMNU})
		EndIf
		FkCommit()			
		MsUnLock()
		aAdd(aLog,"                              "+aMenu2[nX][3])
	EndIf	
Next nX
For nX := 1 to Len(aLog)
	cTexto+=aLog[nX]+chr(13)+CHR(10)
Next i
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³BuildRecur³ Autor ³Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de Atualizacao de menu                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuMenu³  Autor ³  Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de Atualizacao de menu                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AtuMenu(aMenuInc)
Local cStartPath	:= GetSrvProfString("Startpath","")
Local nI			:=1 
Local nX			:=1 
Local cFile 		:= cStartPath+If(Right(cStartPath,1)=="\","","\")+"SIGARSP.XNU"
Local i				:=3
Local cAlias		:=""
Local cAcesso		:=""
Local nEnd 			:=0
Local cDescFather	:=""
Local cProg			:=""
Local aAlias		:={}
Local cLog          :=""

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
cLog := oEmToAnsi(STR0082) // "Opcoes de Menu:"
aAdd(aLog,cLog)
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³BuildXNU³ Autor ³  Emerson Grassi Rocha   ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de Atualizacao de menu                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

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
Local cLog  :=""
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
	MsgAlert( STR0083 + " " + cArquivo + " .", STR0003) //"Não foi possível criar o arquivo " # "Atenção"
	cLog := oEmToAnsi(STR0083) // "Não foi possível criar o arquivo "
	aAdd(aLog,cLog+cArquivo+" .")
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
	cLog := oEmToAnsi() //"Criado o arquivo de menu :"
	aAdd(aLog,cLog+cArquivo+" .")
EndIf
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SearchWriteItem³ Autor ³  Emerson Grassi  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de Atualizacao de menu                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao RSP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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

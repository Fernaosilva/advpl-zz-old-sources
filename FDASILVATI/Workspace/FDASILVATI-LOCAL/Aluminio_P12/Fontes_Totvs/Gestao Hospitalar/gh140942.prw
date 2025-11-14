#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH140942  ³ Autor ³ MICROSIGA             ³ Data ³ 12/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH140942()

cArqEmp 					:= "SigaMat.Emp"
__cInterNet 	:= Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd
Private nModulo 	:= 51 // modulo SIGAHSP

Set Dele On

lEmpenho				:= .F.
lAtuMnu					:= .F.

Processa({|| ProcATU()},"Processando [GH140942]","Aguarde , processando preparação dos arquivos")

Return()


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcATU   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcATU()
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
If (lOpen := IIF(Alias() <> "SM0", MyOpenSm0Ex(), .T. ))

	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	

	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
 		nModulo := 51 // modulo SIGAHSP
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			ProcRegua(8)

			Begin Transaction

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += GeraSX3()

			End Transaction
	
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
				dbSelectArea(aArqUpd[nx])
			Next nX		

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit
		 EndIf
		Next nI
		
		If lOpen
			
			cTexto 				:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH140942] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
				@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont:=oFont
				DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
				DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
	
		EndIf
		
	EndIf
		
EndIf 	

Return(Nil)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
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
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
EndIf

Return( lOpen )




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX3  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX3()
Local aArea 			:= GetArea()
Local aRegs  		:= {}
Local cTexto 		:= '', cHelp  := ''
Local aHelp    := {}
Local aHelpI   := {}
Local aHelpE   := {}

aRegs  := {}
AADD(aRegs,{"GCM","11","GCM_TABMAT","C",06,00,"Tab Mat     ","Tab Mat     ","Tab Mat     ","Tabela Material          ","Tabela Material          ","Tabela Material          ","@!                                           ","HS_VldA18('GCM')                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GCA   ",01,"şÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GCM","12","GCM_DESMAT","C",60,00,"Desc Tab Mat","Desc TABMAT ","Desc TABMAT ","Descricao Tabela Mat     ","Descricao Tabela Mat     ","Descricao Tabela Mat     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadr('GCA',1,GCM->GCM_TABMAT,'GCA_DESCRI')                                                                                ","      ",01,"şÀ"," "," ","U","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GCM","13","GCM_TABMED","C",06,00,"Tab Med     ","Tab Med     ","Tab Med     ","Tabela Medicamento       ","Tabela Medicamento       ","Tabela Medicamento       ","@!                                           ","HS_VldA18('GCM')                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GCA   ",01,"şÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GCM","14","GCM_DESMED","C",60,00,"Desc Tab Med","Desc TABMED ","Desc TABMED ","Descricao Tabela MED     ","Descricao Tabela MED     ","Descricao Tabela MED     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadr('GCA',1,GCM->GCM_TABMED,'GCA_DESCRI')                                                                                ","      ",01,"şÀ"," "," ","U","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GCM","15","GCM_TABPRO","C",06,00,"Tab Pro     ","Tab Pro     ","Tab Pro     ","Tabela Procedimento      ","Tabela Procedimento      ","Tabela Procedimento      ","@!                                           ","HS_VldA18('GCM')                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GDB   ",01,"şÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GCM","16","GCM_DESPRO","C",60,00,"Desc Tab Pro","Desc TABPRO ","Desc TABPRO ","Descricao Tabela PRO     ","Descricao Tabela PRO     ","Descricao Tabela PRO     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadr('GDB',1,GCM->GCM_TABPRO,'GDB_DESCRI')                                                                                ","      ",01,"şÀ"," "," ","U","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GCM","17","GCM_TABTXD","C",06,00,"Tab Tax/Dia ","Tab Tax/Dia ","Tab Tax/Dia ","Tabela Taxa/Diaria       ","Tabela Taxa/Diaria       ","Tabela Taxa/Diaria       ","@!                                           ","HS_VldA18('GCM')                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GD2   ",01,"şÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GCM","18","GCM_DESTXD","C",60,00,"Desc Tab Txd","Desc TABTXD ","Desc TABTXD ","Descricao Tabela TXD     ","Descricao Tabela TXD     ","Descricao Tabela TXD     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_IniPadr('GD2',1,GCM->GCM_TABTXD,'GD2_DESCRI')                                                                                ","      ",01,"şÀ"," "," ","U","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

AADD(aRegs,{"GGK","06","GGK_CDITEM","C",09,00,"Codigo      ","Codigo      ","Codigo      ","Codigo do Item do Teto   ","Codigo do Item do Teto   ","Codigo do Item do Teto   ","@!                                           ","HS_VldA18('GGKC')                                                                                                               ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GA7   ",01,"ƒ€"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GGK","09","GGK_VLTETO","N",11,02,"Valor Teto  ","Valor Teto  ","Valor Teto  ","Valor do Item do Teto    ","Valor do Item do Teto    ","Valor do Item do Teto    ","@E 99999,999.99                              ","HS_VldA18('GGKV')                                                                                                               ","€€€€€€€€€€€€€€ ","0                                                                                                                               ","      ",01,"„€"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})    

aHelp := { "Informe a tabela de materiais padrão",;
           "que será usada no lançamento de despesas.",;
           "caso a despesa esteja em diferenciados.",;
           "Tecla <F3> disponível para consulta ao.",;
           "cadastro de tabelas de materiais."}
cHelp := "GCM_TABMAT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Descrição da tabela de materiais padrão ",;
           "que será usada no lançamento de despesas."}
cHelp := "GCM_DESMAT"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Informe a tabela de medicamentos padrão",;
           "que será usada no lançamento de despesas.",;
           "caso a despesa esteja em diferenciados.",;
           "Tecla <F3> disponível para consulta ao.",;
           "cadastro de tabelas de medicamentos."}
cHelp := "GCM_TABMED"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Descrição da tabela de medicametos padrão",;
           "que será usada no lançamento de despesas."}
cHelp := "GCM_DESMED"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Informe a tabela de procedimentos padrão",;
           "que será usada no lançamento de despesas.",;
           "caso a despesa esteja em diferenciados.",;
           "Tecla <F3> disponível para consulta ao.",;
           "cadastro de tabelas de procedimentos."}
cHelp := "GCM_TABPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Descrição da tabela de procedimentos padrão",;
           "que será usada no lançamento de despesas."}
cHelp := "GCM_DESPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aHelp := { "Informe a tabela de taxas/diárias padrão",;
           "que será usada no lançamento de despesas.",;
           "caso a despesa esteja em diferenciados.",;
           "Tecla <F3> disponível para consulta ao.",;
           "cadastro de tabelas de taxas\diárias."}
cHelp := "GCM_TABTXD"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.) 

aHelp := { "Descrição da tabela de taxas\diárias padrão ",;
           "que será usada no lançamento de despesas."}
cHelp := "GCM_DESTXD"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))
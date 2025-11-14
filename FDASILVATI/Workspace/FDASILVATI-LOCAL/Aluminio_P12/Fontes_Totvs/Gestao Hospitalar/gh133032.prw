#INCLUDE "protheus.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH133032  ³ Autor ³ MICROSIGA             ³ Data ³ 20/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH133032()

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd
Private aEmpFil := {}

Public cArqEmp 				:= "SigaMat.Emp"
Public __cInterNet := ""
Public nModulo 	   := 51 // modulo SIGAHSP

Set Dele On

lEmpenho				:= .F.
lAtuMnu					:= .F.

Processa({|| ProcATU()},"Processando [GH133032]","Aguarde , processando preparação dos arquivos")
                    
If Select("SM0") > 0
 DbSelectArea("SM0")
 DbCloseArea()
EndIf 

FS_IncItem()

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
		
		aAdd(aEmpFil, {SM0->M0_CODIGO, SM0->M0_CODFIL})
		dbSkip()
	EndDo	

	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
 		nModulo := 51 // modulo SIGAHSP
			lMsFinalAuto := .F.
			__cInterNet 	:= ""
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			ProcRegua(8)

			Begin Transaction
			
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += GeraSX3()
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
			cTexto += GeraSIX()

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
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH133032] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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
Local aCReord  := {}
Local cTexto 		:= ''


DbSelectArea("SX3")
DBSetOrder(2)
If !DbSeek("GA4_CDITEM")
 aCReord := {{"GA4_CDITEM", "GA4_FILIAL"}}
 aRegs  := {}
 AADD(aRegs,{"GA4","02","GA4_CDITEM","C",03,00,"Cd. Item    ","            ","            ","Codigo do item           ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 
 HS_Reorden("GA4", aCReord, , @aRegs)
 HS_Ajusta(aRegs, @aArqUpd, @cTexto) 
EndIf

aRegs  := {}
AADD(aRegs,{"GA4","06","GA4_ORIDES","C",01,00,"Orig Despesa","Orig. Gasto ","Expens. Orig","Origem da Despesa        ","Origen del Gasto         ","Expenses Origin          ","@!                                           ","Pertence('0123456789') .And. HS_F3A18('GA4') .And. HS_GDAtrib(oGA4, {{nGA4STAREG, 'BR_AMARELO', 'BR_VERDE'}})                   ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"ƒ€"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Mat/Med;1=Proc.;2=Tax/Dia;3=Mat/Med Esp.;4=Proc.Esp.;5=Urgencia;6=Grupo AMB;7=Grupo AMB Urg.;8=Urgencia Setor;9=Proc.Esp/Grupo","0=Mat/Med;1=Proc.;2=Tas/Dia;3=Mat/Med Esp.;4=Proc.Esp.;5=Urgencia;6=Grupo AMB;7=Grupo AMB Urg.;8=Urgencia Sector;9=Proc.Esp/Grup","0=Mat/Med;1=Proc.;2=Rate/Fee;3=Sp. Mat/Med.;4=Sp.Proc.;5=Urgency;6=AMB group;7=AMG Urg. group.;8=Sector urgency;9=Sp. proc.     ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA4","10","GA4_FATPAR","C",01,00,"Fatura Part.","Factura Part","Bill indiv. ","Fatura como particular   ","Factura como particular  ","Bill as individual       ","@!                                           ","Pertence('01') .And. HS_GDAtrib(oGA4, {{nGA4STAREG, 'BR_AMARELO','BR_VERDE'}})                                                  ","€€€€€€€€€€€€€€ ","'1'                                                                                                                             ","      ",01,"ÿÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","0=No;1=Si                                                                                                                       ","0=No;1=Yes                                                                                                                      ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_VALID"})  

//*********************************
aCReord := {}

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GA5_CDITEM")
 aCReord := {{"GA5_CDITEM", "GA5_FILIAL"}}
 aRegs  := {}
 AADD(aRegs,{"GA5","02","GA5_CDITEM","C",03,00,"Item        ","            ","            ","Codigo do item           ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 
 HS_Reorden("GA5", aCReord, , @aRegs)
 HS_Ajusta(aRegs, @aArqUpd, @cTexto)  
EndIf 

//*********************************

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GA6_CDITEM")
 aCReord := {{"GA6_CDITEM", "GA6_FILIAL"}}
 aRegs  := {}
 AADD(aRegs,{"GA6","02","GA6_CDITEM","C",03,00,"Item        ","            ","            ","Codigo do item           ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 
 HS_Reorden("GA6", aCReord, , @aRegs)
 HS_Ajusta(aRegs, @aArqUpd, @cTexto)  
EndIf 

aRegs  := {}
AADD(aRegs,{"GA6","06","GA6_TIPCHF","C",01,00,"Tipo do CH  ","Tipo de CH  ","CH quotient ","Tip Coeficiente Honorario","Tip Coeficiente Honorario","Fee quotient type        ","@!                                           ","Pertence('0123') .And. HS_GDAtrib(oGA6, {{nGA6STAREG, 'BR_AMARELO', 'BR_VERDE'}})                                               ","€€€€€€€€€€€€€€ ","' '                                                                                                                             ","      ",01,"ÿÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Exames;1=Honorarios;2=Filme;3=Custo Operacional                                                                               ","0=Examenes;1=Honorarios;2=Pelicula;3=Costo Operativo                                                                            ","0=Exams;1=Fees;2=Film;3=Operating cost                                                                                          ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GA6","08","GA6_MODLOC","C",01,00,"Modo Excecao","Modo Excepc.","Exception MD","Modo de utiliz. da excec.","Modo de utiliz. de excepc","Exception usage mode     ","@!                                           ","Pertence('01') .And. HS_GDAtrib(oGA6, {{nGA6STAREG, 'BR_AMARELO', 'BR_VERDE'}})                                                 ","€€€€€€€€€€€€€€°","' '                                                                                                                             ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Somente no setor;1=Menos no setor                                                                                             ","0=Solamente en el sector;1=Menos en el sector                                                                                   ","0=In sector only;1=Except in sector                                                                                             ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_VALID"})  

//*********************************
DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GAC_CDITEM")
 aCReord := {{"GAC_CDITEM", "GAC_FILIAL"}}
 aRegs  := {}
 AADD(aRegs,{"GAC","02","GAC_CDITEM","C",03,00,"Item        ","            ","            ","Codigo do Item           ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 
 HS_Reorden("GAC", aCReord, , @aRegs)
 HS_Ajusta(aRegs, @aArqUpd, @cTexto)  
EndIf 

aRegs  := {}
AADD(aRegs,{"GAC","06","GAC_ARQORI","C",01,00,"Orig Despesa","Orig Gasto  ","Expense Ori.","Origem da Despesa        ","Origen del Gasto         ","Expense Origin           ","@!                                           ","Pertence('01234') .And. HS_F3A18('GAC') .And. HS_GDAtrib(oGAC, {{nGACSTAREG, 'BR_AMARELO', 'BR_VERDE'}})                        ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"ƒ€"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Mat/Med;1=Procedimento;2=Kit;3=Taxas/Diarias;4=Pacote                                                                         ","0=Mat/Med;1=Procedimiento;2=Kit;3=Tasas/Diarias;4=Paquete                                                                       ","0=Med/Mat;1=Procedures;2=Kit;3=Daily rates;4=Package                                                                            ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_VALID"})  

//*********************************

DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GDG_CDITEM")
 aCReord := {{"GDG_CDITEM", "GDG_FILIAL"}}
 aRegs  := {}
 AADD(aRegs,{"GDG","02","GDG_CDITEM","C",03,00,"Item        ","            ","            ","Codigo do Item           ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"şÀ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
 
 HS_Reorden("GDG", aCReord, , @aRegs)
 HS_Ajusta(aRegs, @aArqUpd, @cTexto)  
EndIf 

aRegs  := {}
AADD(aRegs,{"GDG","03","GDG_DIASEM","C",01,00,"Dia semana  ","Dia semana  ","Weekday     ","Dia da semana            ","Dia de la semana         ","Day of the week          ","@!                                           ","Pertence('01234567') .And. HS_GDAtrib(oGDG, {{nGDGSTAREG, 'BR_AMARELO', 'BR_VERDE'}})                                           ","€€€€€€€€€€€€€€ ","'1'                                                                                                                             ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Feriado;1=Domingo;2=Segunda-feira;3=Terca-feira;4=Quarta-feira;5=Quinta-feira;6=Sexta-feira;7=Sabado                          ","1=Domingo;2=Lunes;3=Martes;4=Miercoles;5=Jueves;6=Viernes;7=Sabado                                                              ","0=Holiday;1=Sunday;2=Monday;3=Tuesday;4=Wednesday;5=Thursday;6=Friday;7=Saturday                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM", "X3_VALID"})  


//*********************************

aRegs  := {}
AADD(aRegs,{"GCR","09","GCR_HORPRO","C",01,00,"Hor. Proced.","Hor. Proced.","Proced. time","Horario do Procedimento  ","Horario de Procedimiento ","Procedure time           ","@!                                           ","Pertence('012') .And. HS_GDAtrib(oGCR, {{nGACSTAREG, 'BR_AMARELO', 'BR_VERDE'}})                                                ","€€€€€€€€€€€€€€ ","'2'                                                                                                                             ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Normal;1=Urgencia;2=Ambos                                                                                                     ","0=Normal;1=Urgencia;2=Ambos                                                                                                     ","0=Normal;1=Urgency;2=Both                                                                                                       ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_VALID"})  


//*********************************
aRegs  := {}
AADD(aRegs,{"GC1","11","GC1_FILDES","C",01,00,"Destaca Film","Destaca Pel.","Dettach Film","Destaca valor do Filme   ","Destaca valor Pelicula   ","Dettach film value       ","                                             ","Pertence('01') .And. HS_GDAtrib(oGC1, {{nGC1STAREG, 'BR_AMARELO', 'BR_VERDE'}})                                                 ","€€€€€€€€€€€€€€ ","'0'                                                                                                                             ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","0=No;1=Si                                                                                                                       ","0=No;1=Yes                                                                                                                      ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GC1","12","GC1_CFUEXA","C",01,00,"F. Urg Exame","F.Urg Examen","F. Urg Exam ","Fator Urg. Sobre Exames  ","Factor Urg.Sobre Examenes","Factor Urg. on exams     ","@!                                           ","Pertence('01') .And. HS_GDAtrib(oGC1, {{nGC1STAREG, 'BR_AMARELO', 'BR_VERDE'}})                                                                                                                  ","€€€€€€€€€€€€€€ ","'0'                                                                                                                             ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","0=No;1=Si                                                                                                                       ","0=No;1=Yes                                                                                                                      ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GC1","15","GC1_PGTMED","C",01,00,"Pgto Medico ","Pago Medico ","Paymt. Doct.","Pgto do Medico           ","Pago del Medico          ","Paym. to Doctor          ","@!                                           ","Pertence('012') .And. HS_GDAtrib(oGC1, {{nGC1STAREG, 'BR_AMARELO', 'BR_VERDE'}})                                                ","€€€€€€€€€€€€€€ ","'0'                                                                                                                             ","      ",01,"şÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Direto;1=Repasse;2=Conforme Credenciamento                                                                                    ","0=Directo;1=Transferencia;2=Conforme acreditacion                                                                               ","0=Direct;1=Transfer;2=According to Accreditation                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GC1","17","GC1_TPMMED","C",01,00,"Val Mat/Med ","Val Mat/Med ","Mat/Med Val ","Tipo Valorizacao Mat/Med ","Tipo Valorizac. Mat/Med  ","Mat/Med Valuation Type   ","@!                                           ","Pertence('012') .And. HS_GDAtrib(oGC1, {{nGC1STAREG, 'BR_AMARELO', 'BR_VERDE'}})                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"ÿÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Prioridade;1=Menor Valor;2=Maior Valor                                                                                        ","0=Prioridad;1=Menor Valor;2=Mayor Valor                                                                                         ","0=Priority;1=Lowest Value;2=Highest Value                                                                                       ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
AADD(aRegs,{"GC1","33","GC1_TPUFAT","C",01,00,"Usa Fator Mu","            ","            ","Usa Fator Multiplicador  ","                         ","                         ","@!                                           ","Pertence('01') .And. HS_GDAtrib(oGC1, {{nGC1STAREG, 'BR_AMARELO', 'BR_VERDE'}})                                                 ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"  "," "," ","U","S","A","R","€","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_VALID"}) 


//*********************************
aRegs  := {}
AADD(aRegs,{"GFV","09","GFV_STATUS","C",01,00,"Status      ","Estatus     ","Status      ","Status                   ","Estatus                  ","Status                   ","@!                                           ","HS_GDAtrib(oGFV, {{nGFVSTAREG, 'BR_AMARELO', 'BR_VERDE'}})                                                                      ","€€€€€€€€€€€€€€ ","'1'                                                                                                                             ","      ",01,"ÿÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Inativo;1=Ativo                                                                                                               ","0=Inactivo;1=Activo                                                                                                             ","0=Inactive;1=Active                                                                                                             ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_VALID"})            


//*********************************
aRegs  := {}
AADD(aRegs,{"GGK","05","GGK_TPITEM","C",01,00,"Tipo        ","Tipo        ","Tipo        ","Tipo do Item do teto     ","Tipo do Item do teto     ","Tipo do Item do teto     ","@!                                           ","HS_VldA18('GGKT') .And. HS_GDAtrib(oGGK, {{nGGKSTAREG, 'BR_AMARELO', 'BR_VERDE'}})                                              ","€€€€€€€€€€€€€€ ","'0'                                                                                                                             ","      ",01,"ƒ€"," "," ","S","S","A","R"," ","                                                                                                                                ","0=Procedimento;1=Especialidade                                                                                                  ","0=Procedimento;1=Especialidade                                                                                                  ","0=Procedimento;1=Especialidade                                                                                                  ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_VALID"})

 
RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))


Static Function FS_IncItem()
 Local nEmpFil := 0
  
 For nEmpFil := 1 To Len(aEmpFil) 
             
  RpcSetType(2)
	 RpcSetEnv(aEmpFil[nEmpFil][1], aEmpFil[nEmpFil][2])
  nModulo := 51 // modulo SIGAHSP
	 lMsFinalAuto := .F.
	 __cInterNet 	:= ""
	 
	 Processa({|| FS_EmpItem()}, "Proc. Emp/Fil " + aEmpFil[nEmpFil][1] + "/" + aEmpFil[nEmpFil][2], "Aguarde, gravando o campo CDITEM")
  
  RpcClearEnv()
  
 Next 

Return(Nil)  

Static Function FS_EmpItem()
  Local cCDItem := "000"
  Local cSql  := ""
  Local nCont := 0
  Local aVet  := {"GA4","GA5","GA6","GAC", "GDG"}
  Local cCodCon := "", cCodPla := "", nRecTot := 0, nPlaAtu := 0
  
  For nCont := 1 To Len(aVet)                                                 
  
   cSQL := "SELECT COUNT(DISTINCT " + aVet[nCont] + "_CODCON || " + aVet[nCont] + "_CODPLA) NRECCNT "
   cSQL += " FROM " + RetSQLName(aVet[nCont]) + " " + aVet[nCont]
   cSQL += " WHERE " + aVet[nCont] + "_FILIAL = '" + xFilial(aVet[nCont]) + "' AND " + aVet[nCont] + ".D_E_L_E_T_ <> '*'"
   
   cSQL := ChangeQuery(cSQL)
 	 TCQUERY cSQL NEW ALIAS "QRY"
 	              
 	 nRecTot += QRY->NRECCNT
 	 
 	 DbCloseArea()
   
  Next
  
  ProcRegua(nRecTot)
 
	 For nCont := 1 to Len(aVet)
	  
  	cSQL := "SELECT R_E_C_N_O_ NOREC, " + aVet[nCont] + "_CODCON CODCON, " + aVet[nCont] + "_CODPLA CODPLA"
  	cSQL += " FROM " + RetSQLName(aVet[nCont]) + " " + aVet[nCont]
  	cSQL += " WHERE " + aVet[nCont] + "_FILIAL = '" + xFilial(aVet[nCont]) + "' AND " + aVet[nCont] + ".D_E_L_E_T_ <> '*'"
  	cSQL += " ORDER BY " + aVet[nCont] + "_CODCON, " + aVet[nCont] + "_CODPLA"
	
	  cSQL := ChangeQuery(cSQL)
	  TCQUERY cSQL NEW ALIAS "QRY"
	
	  DbSelectArea("QRY")
	  DbGoTop()
	  
	  While !Eof()
	  	   
	   Begin Transaction
	    
	    cCodCon := QRY->CODCON
	    cCodPla := QRY->CODPLA
	    
	    nPlaAtu++
	    
	    IncProc("Arq. [" + aVet[nCont] + "] Convenio [" + cCodCon + "] Plano [" + cCodPla + "][" + AllTrim(Str(nPlaAtu)) + "/" + AllTrim(Str(nRecTot)) + "]")
	    ProcessMessages()
	    
	    cCDItem := "000"
	    
	    While !EOF() .And. cCodCon == QRY->CODCON .And. cCodPla == QRY->CODPLA
	     
	     cCDItem := Soma1(cCDItem, 3)
	     
  	   cQry := "UPDATE " + RetSqlName(aVet[nCont]) + " SET " + aVet[nCont] + "_CDITEM = '" + cCDItem + "'"
 	    cQry += " WHERE R_E_C_N_O_ = " + AllTrim(Str(QRY->NOREC))
	    	
	    	TcSqlExec(cQry)
 	    
 	    DbSelectArea("QRY")
 	    DbSkip()
 	   EndDo 	       
 	   
	   End Transaction
	  End
	  DbCloseArea()
  Next nCont
  
Return(Nil)




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSIX  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSIX()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"GA4","2","GA4_FILIAL+GA4_CODCON+GA4_CODPLA+GA4_CDITEM                                                                                                                     ","Cod Convenio + Plano + Item                                           ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GA5","3","GA5_FILIAL+GA5_CODCON+GA5_CODPLA+GA5_CDITEM                                                                                                                       ","Cod Convenio + Plano + Item                                           ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GA6","2","GA6_FILIAL+GA6_CODCON+GA6_CODPLA+GA6_CDITEM                                                                                                                     ","Cod Convenio + Plano + Item                                           ","                                                                      ","                                                                      "," ","                                                                                                                                                                ","          "," "})
AADD(aRegs,{"GAC","2","GAC_FILIAL+GAC_CODCON+GAC_CODPLA+GAC_CDITEM                                                                                                                     ","Cod Convenio + Plano + Item                                           ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GDG","2","GDG_FILIAL+GDG_CODCON+GDG_CODPLA+GDG_CDITEM                                                                                                                     ","Cod Convenio + Plano + Item                                           ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})

dbSelectArea("SIX")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(1)
 lInclui := !MsSeek(aRegs[i, 1] + aRegs[i, 2])
 If !lInclui
  TcInternal(60,RetSqlName(aRegs[i, 1]) + "|" + RetSqlName(aRegs[i, 1]) + aRegs[i, 2])
 Endif

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SIX", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i

RestArea(aArea)
Return('SIX : ' + cTexto  + CHR(13) + CHR(10))
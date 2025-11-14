#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH140678  ³ Autor ³ MICROSIGA             ³ Data ³ 03/04/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH140678()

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

Processa({|| ProcATU()},"Processando [GH140678]","Aguarde , processando preparação dos arquivos")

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
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH140678] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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
Local cTexto 		:= ''
Local aCReord  := {}

aRegs  := {}
aCReord  := {{"GC1_TPGRET", "GC1_DTPGPA"}, ;
             {"GC1_DTPGRT", "GC1_TPGRET"}, ;
             {"GC1_HORRTA", "GC1_NDIASR"}, ;
             {"GC1_HORRTP", "GC1_NDIASP"}}

AADD(aRegs,{"GC1","06","GC1_HORRTA","C",05,00,"Hor. Ret Amb","Hor. Ret Amb","Hor. Ret Amb","Qtd Horas Retorno Ambulat","Qtd Horas Retorno Ambulat","Qtd Horas Retorno Ambulat","99:99                                        ","HS_VldHora(M->GC1_HORRTA)                                                                                                       ","€€€€€€€€€€€€€€ ","TIME()                                                                                                                          ","      ",01,"şÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "," ","N","N","N","N","N"})
AADD(aRegs,{"GC1","08","GC1_HORRTP","C",05,00,"Hor. Ret. PA","Hor. Ret. PA","Hor. Ret. PA","Qtd Horas Retorno P.A.   ","Qtd Horas Retorno P.A.   ","Qtd Horas Retorno P.A.   ","99:99                                        ","HS_VldHora(M->GC1_HORRTP)                                                                                                       ","€€€€€€€€€€€€€€ ","TIME()                                                                                                                          ","      ",01,"şÀ"," "," ","U","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," "," ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "," ","N","N","N","N","N"})
AADD(aRegs,{"GC1","24","GC1_TPGRET","C",06,00,"Tp. Guia Ret","Tp. Guia Ret","Tp. Guia Ret","Tipo Guia Retorne        ","Tipo Guia Retorne        ","Tipo Guia Retorne        ","@!                                           ","HS_VldA18()                                                                                                                     ","€€€€€€€€€€€€€€ ","                                                                                                                                ","GCU   ",01,"şÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","P","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "," ","N","N","N","N","N"})
AADD(aRegs,{"GC1","25","GC1_DTPGRT","C",30,00,"Desc Tp Ret ","Desc Tp Ret ","Desc Tp Ret ","Descricao de Tipo da Guia","Descricao de Tipo da Guia","Descricao de Tipo da Guia","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","HS_INIPADR('GCU', 1, GC1->GC1_TPGRET, 'GCU_DESTPG')                                                                             ","      ",01,"şÀ"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "," ","N","N","N","N","N"})
               
DbSelectArea("SX3")
DbSetOrder(2)
If !DbSeek("GC1_TPGRET")
 HS_Reorden("GC1", aCReord, , @aRegs)
EndIf

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

//HELP - "GC1_HORRTA"
cHelp := "GC1_HORRTA"
aHelp := {"Informe a qtde de horas de retorno ",;
          " para Atendimentos Ambulatoriais."}									
aHelpE := {} //Solicitado ao traducao ao centra de traducoes
aHelpI := {}
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GC1_HORRTP"
cHelp := "GC1_HORRTP"
aHelp := {"Informe a qtde de horas de retorno ",;
          " para Pronto Atendimento."}
aHelpE := {} //Solicitado ao traducao ao centra de traducoes
aHelpI := {}
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GC1_TPGRET"
cHelp := "GC1_TPGRET"
aHelp := { "Informe tipo de guia de Retorno."}									
aHelpE := {} //Solicitado ao traducao ao centra de traducoes
aHelpI := {}
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "GC1_DTPGRT"
cHelp := "GC1_DTPGRT"
aHelp := { "Descrição tipo de guia de retorno." }									
aHelpE := {} //Solicitado ao traducao ao centra de traducoes
aHelpI := {}
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}
AADD(aRegs,{"GCU","04","GCU_TPGUIA","C",01,00,"Tipo Guia   ","Tipo Form.  ","Tipo Guia   ","Tipo de Guia             ","Tipo de Formulario       ","Tipo de Guia             ","@!                                           ","PERTENCE('01234567') .And. HS_VldA99('GCU')                                                                                     ","€€€€€€€€€€€€€€ ","'0'                                                                                                                             ","      ",01,"…€"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Plano;1=Amb.-Consulta Eletiva;2=Amb.-Exame Eletivo;3=Amb.-Geral;4=Pronto Atend.;5=Amb.+Pronto Atend.;6=Internacao;7=Retorno   ","1=Ambulatorial;2=Hospitalario                                                                                                   ","1=Ambulatorial;2=Hospitalar                                                                                                     ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GCU","05","GCU_FATURA","C",01,00,"Fatura      ","Factura     ","Fatura      ","Fatura esse tipo de Guia ","Factura este tipo de form","Fatura esse tipo de Guia ","@!                                           ","PERTENCE('01')                                                                                                                  ","€€€€€€€€€€€€€€ ","'1'                                                                                                                             ","      ",01,"…€"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","0=No;1=Si                                                                                                                       ","0=No;1=Yes                                                                                                                      ","                    ","!lTpRet                                                     ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GCU","06","GCU_MATMED","C",01,00,"Permite M/M ","Permite M/M ","Allow M/M   ","Permite Mat/Med          ","Permite Mat/Med          ","Allow Mat./Med.          ","@!                                           ","PERTENCE('01')                                                                                                                  ","€€€€€€€€€€€€€€ ","'1'                                                                                                                             ","      ",01,"…€"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","0=No;1=Si                                                                                                                       ","0=No;1=Yes                                                                                                                      ","                    ","!lTpRet                                                     ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
AADD(aRegs,{"GCU","07","GCU_TAXDIA","C",01,00,"Permite T/D ","Permite T/D ","Allow R/D   ","Permite Tax/Dia          ","Permite Tasa/Dia         ","Allows Rate/Day          ","@!                                           ","PERTENCE('01')                                                                                                                  ","€€€€€€€€€€€€€€ ","'1'                                                                                                                             ","      ",01,"…€"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","0=No;1=Si                                                                                                                       ","0=No;1=Yes                                                                                                                      ","                    ","!lTpRet                                                     ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})

HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

aRegs  := {}
AADD(aRegs,{"GCS","44","GCS_PERRET","C",01,00,"Per. Retorno","Per. Retorno","Per. Retorno","Permite Retorno          ","Permite Retorno          ","Permite Retorno          ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","'0'                                                                                                                             ","      ",01,"şÀ"," "," ","S","S","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","3","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

//HELP - "GCS_PERRET"
cHelp := "GCS_PERRET"
aHelp := { "Informe 'Sim' caso o setor admita retorno ",;
            "caso contrário informe 'Não'."}									
aHelpE := {} //Solicitado ao traducao ao centra de traducoes
aHelpI := {}
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)
                                                               
aRegs  := {}
AADD(aRegs,{"GAT","07","GAT_TIPATE","C",01,00,"Tipo Atend. ","Tipo Atenc. ","Serv.Type   ","Tipo de Atendimento      ","Tipo de Atencion         ","Servicing Type           ","@!                                           ","PERTENCE('01234567')                                                                                                            ","€€€€€€€€€€€€€€ ","'0'                                                                                                                             ","      ",01,"ƒ€"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Plano;1=Amb.-Consulta Eletiva;2=Amb.-Exame Eletivo;3=Amb.-Geral;4=Pronto Atend.;5=Amb.+Pronto Atend.;6=Internacao;7=Retorno   ","0=Internacion;1=Ambulatorio;2=Ambos                                                                                             ","0=Confinement;1=Policlinic;2=Both                                                                                               ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})  

//HELP - "GAT_TIPATE"
cHelp := "GAT_TIPATE"
aHelp := {"Informe o tipo do Atendimento para ",;
										"agrupar as guias. (0=Plano, ",;
										"1=Amb.-Consulta Eletiva, ",;
										"2=Amb.-Exame Eletivo, ",;
										"3=Amb.-Geral, 4=Pronto Atend., ",;
										"5=Amb.+Pronto Atend., 6=Internacao, ",;
										"7=Retorno)."}
																			
aHelpE := {} //Solicitado ao traducao ao centra de traducoes
aHelpI := {}
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

aRegs  := {}                                      
AADD(aRegs,{"GM1","04","GM1_AUTORI","C",01,00,"Autorizador ","Autorizador ","Authorizer  ","Usuario Autorizador      ","Usuario Autorizador      ","Authorizer user          ","@!                                           ","HS_GDAtrib(oGM1, {{nGM1_STAREG, 'BR_AMARELO', 'BR_VERDE'}})                                                                     ","€€€€€€€€€€€€€€ ","'0'                                                                                                                             ","      ",01,"ÿÀ"," "," "," ","S","A","R"," ","                                                                                                                                ","0=Nao;1=Sim                                                                                                                     ","0=No;1=Si                                                                                                                       ","0=No;1=Yes                                                                                                                      ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          ","N","N","N","N","N","N"})
HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})  

RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))
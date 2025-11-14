#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH148116  ³ Autor ³ MICROSIGA             ³ Data ³ 30/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH148116()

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

Processa({|| ProcATU()},"Processando [GH148116]","Aguarde , processando preparação dos arquivos")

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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de schedules.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Schedules...")
			cTexto += GeraSXD()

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
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH148116] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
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
±±³Fun‡ao    ³ GeraSXD  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSXD()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"R","HSPAHR01","HSR01A","","","","S","Prod. Ambulatorial                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR02","HSPR02","","","","S","Agend. Pront. End. Ext.               ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR03","HSPR03","","","","S","Solicitacao                           ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR04","HSPR04","","","","S","Devolucao                             ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR05","HSPR05","","","","S","Transferência Multi/Term              ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR06","HSPR06","","","","S","Nao Conformidades                     ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR07","HSPR07","","","","S","Contas Auditadas                      ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR08","HSPR08","","","","S","Agend. por Medico por End.            ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR09","HSPR09","","","","S","Analise Teto Orcamentario             ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR11","HSPR11","","","","S","Agenda Cancelada                      ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR12","HSPR12","","","","S","Recrutamento Doadores                 ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR13","HSPR13","","","","S","Envio de Amostras                     ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR14","HSPR14","","","","S","Carta de Recrutamento                 ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR15","HSPR15","","","","S","Contas Previas por Paciente           ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR16","HSPR16","","","","S","Carta de Agradecimento                ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR17","HSPR17","","","","S","Trabalhos Cientificos                 ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR19","HSPR19","","","","S","Atend. por Periodo                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR20","HSPR20","","","","S","Extrato Geral de Atend.               ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR21","HSPR21","","","","S","Pacotes                               ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR22","HSPR22","","","","S","Relatório Prescrição Médica           ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR23","HSPR23","","","","S","Itens Não Importados                  ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR25","HSPR25","","","","S","Relatório de Anamneses - Médico       ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR26","HSPR26","","","","S","Admissao Pacientes                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR27","HSPR27","","","","S","Atend. no Periodo                     ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR28","HSPR28","","","","S","Faturados por Convenio                ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR32","HSPR32","","","","S","Atend. Diário por Horario             ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR33","HSPR33","","","","S","Saida de Pacientes                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR34","HSPR34","","","","S","Médico/Proc./Convênio                 ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR35","HSPR35","","","","S","Posição de Produção e Glosa           ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR37","HSPR37","","","","S","Internacoes por Permanencia           ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR39","HSPR39","","","","S","Contas abertas com alta               ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR40","HSPR40","","","","S","Previs.Leitos Vagos                   ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR41","HSPR41","","","","S","Faturamento Bruto de Procedimento     ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR42","HSPR42","","","","S","Planilha do crescimento dos convênios ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR44","HSPR44","","","","S","Solic. Setor/Prod                     ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR45","HSPR45","","","","S","PacoteXFat. Conta Aberta              ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR46","HSPR46","","","","S","Estatist Marcacoes                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR47","HSPR47","","","","S","Pacientes Dias/Periodo                ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR48","HSPR48","","","","S","Agenda Marcada                        ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR49","HSPR49","","","","S","Atend. por Usuarios                   ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR50","HSPR50","","","","S","Medicos                               ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR51","HSPR51","","","","S","Censo Ocupac. Diario                  ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR52","HSPR52","","","","S","Pac. Atend./Faltosos                  ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR53","HSPR53","","","","S","Extrato Empr. x Hosp.                 ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR54","HSPR54","","","","S","Mov/Inventario                        ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR55","HSPR55","","","","S","Plantão                               ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR56","HSPR56","","","","S","Quadro                                ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR57","HSPR57","","","","S","Permanencia por convenio              ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR58","HSPR58","","","","S","Estatistico de Internacao             ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR59","HSPR59","","","","S","Vlr.Minimo/Teto                       ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR60","HSPR60","","","","S","Pagamento                             ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR61","HSPR61","","","","S","Decl. Nascido Vivo                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR62","HSPR62","","","","S","Altas No Periodo                      ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR63","HSPR63","","","","S","Guias com Advertencia                 ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR64","HSPR64","","","","S","Tabelas Mat/Med                       ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR65","HSPR65","","","","S","Tabelas Proced.                       ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR66","HSPR66","","","","S","Faturamento por Setor/Grupo despesas  ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR67","HSPR67","","","","S","Convenio x faturado                   ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR68","HSPR68","","","","S","Margem de contribuição                ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR69","HSPR69","","","","S","Tabelas Tax/Dia                       ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR70","HSPR70","","","","S","Hist. Transf. Prontuário              ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR71","HSPR71","","","","S","Impressao Etiqueta                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR72","HSPR72","","","","S","Protocolo Saídas Múltiplas            ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR73","HSPR73","","","","S","Agenda Cancelada                      ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR74","HSPR74","","","","S","Agenda Transferida                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR75","HSPR75","","","","S","Agenda Complementar                   ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR76","HSPR76","","","","S","Mnemonicos                            ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR77","HSPR77","","","","S","Relacao de kits                       ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR78","HSPR78","","","","S","Procedim/Medico                       ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR80","HSPR80","","","","S","Ordem de Serviço                      ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR81","HSPR81","","","","S","Quant. Partos e Nasc/Conv.            ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR82","HSPR82","","","","S","Consumo Prod/Paciente                 ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR83","HSPR83","","","","S","Matríc. Inválidas por Conv.           ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""})
AADD(aRegs,{"R","HSPAHR92","HSPR92","","","","S","Cc/Co/HmMapa Cirurgico                ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR95","HSPR95","","","","S","Relacao Solicit.                      ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHR99","HSPR99","","","","S","Credenc. Medico                       ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRA0","HSPRA0","","","","S","Marcacao  Periodo                     ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRA2","HSPRA2","","","","S","Saldos Empr. x Hosp.                  ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRA3","HSPRA3","","","","S","Capa Orcamento                        ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRA8","HSPRA8","","","","S","Descritivo Orcamento                  ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRAA","HSPRAA","","","","S","Faturas por Lote                      ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRAB","HSPRAB","","","","S","Auditoria de Conta                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRAC","HSPRAC","","","","S","Estoque por Farmaco                   ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRAD","HSPRAD","","","","S","Estat. Ocup. Sala Cirurgica           ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRAE","HSPRAE","","","","S","Mat/Med/Tax/Fil Prest/Conv            ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRAF","HSPRAF","","","","S","Reserva Cirurgica Canc.               ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRAG","HSPRAG","","","","S","Reserva Cirurgica Transf.             ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRB1","HSPRB1","","","","S","Relatório de Laudo                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRB3","HSPRB3","","","","S","Recibo Medico                         ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRB4","HSPRB4","","","","S","Prod Prest/Med/Conv                   ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRB5","HSPRB5","","","","S","Motivo Solicitacao                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRB6","HSPRB6","","","","S","Endereco                              ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRB7","HSPRB7","","","","S","Protuario/Endereco                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRB8","HSPRB8","","","","S","Solicit.prontuario                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRB9","HSPRB9","","","","S","Livro Reg. Nascim.                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRC1","HSPRC1","","","","S","Atend. Cancelado                      ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRC3","HSPRC3","","","","S","Extrato de Prontuarios                ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRC4","HSPRC4","","","","S","Mapa de Dietas                        ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRC5","HSPRC5","","","","S","Livro Entorpecente                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRC6","HSPRC6","","","","S","Descritivo Fatura                     ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRC7","HSPRC7","","","","S","Solic. Detalhamento                   ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRC8","HSPRC8","","","","S","Confere Lotes                         ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRC9","HSPRC9","","","","S","Guias por Setor                       ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRD0","HSPRD0","","","","S","Extr.medico-avulso                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRD1","HSPRD1","","","","S","Extr.Medico-Sintetico                 ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRD2","HSPRD2","","","","S","Pag.producao/Glosa                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRD3","HSPRD3","","","","S","Capa Fatura                           ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRD4","HSPRD4","","","","S","Indicadores                           ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRD5","HSPRD5","","","","S","Resumo Glosas Item                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRD6","HSPRD6","","","","S","Recurso de Glosa                      ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRD7","HSPRD7","","","","S","Previsao Repas. Prest.                ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRD8","HSPRD8","","","","S","Glosas Por Guia                       ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRD9","HSPRD9","","","","S","Tit.a Receber/Guia                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDB","HSPRDB","","","","S","Glosas Por Convenio                   ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDC","HSPRDC","","","","S","Infec. Clinica/Top                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDD","HSPRDD","","","","S","Extrato Atendimento                   ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDE","HSPRDE","","","","S","Duplic. Pacientes                     ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDF","HSPRDF","","","","S","Pacientes Cadastr.                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDG","HSPRDG","","","","S","Infec. Topografia                     ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDH","HSPRDH","","","","S","Infec. Clas.cirurg                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDI","HSPRDI","","","","S","Proced. Realizados                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDK","HSPRDK","","","","S","Infec. Clas. Asa                      ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDL","HSPRDL","","","","S","Infec. Fator e Risco                  ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDM","HSPRDM","","","","S","Orcamentos/Periodo                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDN","HSPRDN","","","","S","Pendencia Guia                        ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDO","HSPRDO","","","","S","Prontuario S/ Atend.                  ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDQ","HSPRDQ","","","","S","Disponib. Consultorio                 ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDR","HSPRDR","","","","S","Censo Ocupac. por Data                ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDS","HSPRDS","","","","S","Estat. Ocup. Mensal                   ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDT","HSPRDT","","","","S","Equipe por Paciente                   ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDU","HSPRDU","","","","S","Contas nao Enviadas                   ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDV","HSPRDV","","","","S","Participacao no Fatur.                ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPAHRDX","HSPRDX","","","","S","Contas não Faturadas no Período       ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR24AM","HSPR24","","","","S","Agendas por Medico                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR24CI","HSPR24","","","","S","Agendas por Medico                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR2901","HSPR29","","","","S","Medico/Proced.                        ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR2902","HSPR29","","","","S","Proced/Medico                         ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR2903","HSPR29","","","","S","Medico/Proced.                        ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR2904","HSPR29","","","","S","Proced./Medico                        ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR3101","HSPR31","","","","S","Municipio                             ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR3102","HSPR31","","","","S","Medico                                ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR3103","HSPR31","","","","S","Procedimento                          ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR3104","HSPR31","","","","S","Usuario                               ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR3105","HSPR31","","","","S","Municipio                             ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR3106","HSPR31","","","","S","Medico                                ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR3107","HSPR31","","","","S","Procedimento                          ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR3108","HSPR31","","","","S","Usuario                               ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPR7901","HSPR79","","","","S","Atendimento x Status                  ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPRA6AM","HSPRA6","","","","S","Marcacao Horario                      ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPRA6CI","HSPRA6","","","","S","Marcacao Horario                      ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPRC001","HSPRC0","","","","S","Atendimento por Clinica               ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPRC002","HSPRC0","","","","S","Atendimento por CID                   ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPRC003","HSPRC0","","","","S","Atendimento por Origem                ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPRC004","HSPRC0","","","","S","Atend. por Especialidade              ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPRC005","HSPRC0","","","","S","Atendimento por Convenio              ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPRC006","HSPRC0","","","","S","Atendimento por Plano                 ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPRC007","HSPRC0","","","","S","Atendimento por Profissional          ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPRC008","HSPRC0","","","","S","Atend. por Dia da Semana              ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""})
AADD(aRegs,{"R","HSPRC009","HSPRC0","","","","S","Atend. por Horario                    ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""}) 
AADD(aRegs,{"R","HSPRC010","HSPRC0","","","","S","Saida por Tipo de Alta                ","","","Este programa tem como objetivo imprimir relatorio  de acordo com os parametros informados pelo usuario.","","",""})

dbSelectArea("SXD")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 lInclui := !DbSeek(aRegs[i, 2])

 cTexto += aRegs[i,2] + " - " + aRegs[i,8] + Chr(13) + Chr(10)//IIf( aRegs[i,1] $ cTexto, "",)

 RecLock("SXD", lInclui)
 	If !lInclui .And. Empty(Field(3))
   XD_PERGUNT := aRegs[i,3]
  Else
   For j := 1 to FCount()
    FieldPut(j,aRegs[i,j])
   Next
  EndIf
 MsUnlock()
Next i

RestArea(aArea)                         
Return('SXD : ' + cTexto  + CHR(13) + CHR(10))
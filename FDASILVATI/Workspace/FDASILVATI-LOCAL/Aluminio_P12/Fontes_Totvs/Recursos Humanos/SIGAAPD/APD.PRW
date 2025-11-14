#include "Protheus.ch"
#include "APD.ch"

#ifndef APD_LAST_UPDATED
	#define APD_LAST_UPDATED "17/10/2005"
#endif

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥APD       ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Programa de atualizacao de ambiente para o SIGAAPD         ≥±±
±±≥          ≥ configurando o SX2,SX3 e SX6.                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao APD                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function APD()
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

cMens := STR0001 + Chr(13) +; // //"Atencao !"
		 	STR0002 + Chr(13) +; // //"Esta rotina ira atualizar os dicionarios de dados"
		 	STR0003 + Chr(13) +; // //"para a utilizacao das novas funcionalidades do SIGAAPD."
		 	STR0004 // //"Nao deve existir usuarios utilizando o sistema durante a atualizacao!"

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ So continua se conseguir abrir o SX2 como exclusivo          ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

If Aviso(STR0005 + APD_LAST_UPDATED, cMens,{"OK",STR0006},3) == 1 .And. OpenSX2Excl(cArqSx2,cIndSx2) // //"Atualizacao de Dados  v. "###"Cancela"
	cMens := STR0007 + chr(13)+; // //"Os novos campos serao criados no dicionario de dados"
			 	STR0008+chr(13)+;  //"e nos arquivos do sistema."
			 	STR0009 //"Confirma a operacao ?"
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ So continua se usuario autorizar criacao no SX3              ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	Processa({|lEnd| APDProc(@lEnd)},STR0010,STR0011,.F.) //"Processando"###"Aguarde , processando preparacao dos arquivos"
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


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥APDProc   ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao dos arquivos           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao APD                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function APDProc(lEnd)
//Local cTexto   := ''
Local cFile    :=""
Local cMask    := STR0012 //"Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo  := "DM"
Local nRecno   := 0
Local nX       :=0

ProcRegua(1)
IncProc(STR0013) //"Verificando integridade dos dicionarios...."

OpenSm0Excl()
dbSelectArea("SM0")
dbGotop()
While !Eof()
	If SM0->M0_CODIGO<>cEmpAt
		dbSkip()
		Loop
	EndIf   
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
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
		If SM0->M0_CODIGO<>cEmpAt
			dbSkip()
			Loop
		EndIf   
		RpcSetType(2)
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0014+SM0->M0_CODIGO+STR0015+SM0->M0_CODFIL+"-"+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "###" Filial : "
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Atualiza as perguntes de relatorios.≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		ProcRegua(9)
		IncProc(STR0016) // //"Analisando Perguntas de Relatorios..."
		cTexto += APDAtuSX1()
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Atualiza o dicionario de arquivos.≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		IncProc(STR0017) // //"Analisando Dicionario de Arquivos..."
		cTexto += APDAtuSX2()
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Atualiza o dicionario de dados.≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		IncProc(STR0018) // //"Analisando Dicionario de Dados..."
		cTexto += APDAtuSX3()
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Atualiza os parametros.≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		IncProc(STR0019) // // //"Analisando Tabelas..."
		//APDAtuSX5()
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Atualiza os parametros.≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		IncProc(STR0020) // //"Analisando Parametros..."
		cTexto += APDAtuSX6()
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Atualiza os gatilhos.≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		IncProc(STR0021) // //"Analisando Gatilhos..."
		cTexto += APDAtuSX7()
				
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Atualiza o Relacionamentos.    ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		IncProc("Analisando Relacionamentos...") // //"Analisando Dicionario de Dados..."
		cTexto += APDAtuSX9()

    	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Atualiza os folder's de cadastro.≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		//IncProc(STR0022) //"Analisando Folder de Cadastro..."
		//APDAtuSXA()
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Atualiza as consultas padroes.≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		IncProc(STR0023) // //"Analisando Consultas Padroes..."
		cTexto += APDAtuSXB()
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Atualiza os indices.≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		//ProcRegua(2)
		IncProc(STR0024) // //"Analisando Indices..."
		cTexto += APDAtuSIX()

		__SetX31Mode(.F.)

		If Len(aArqUpd)>0
			aAdd(aLog,"Atualizado Estruturas.Empres.:"+cEmpAt)
			For nX := 1 To Len(aArqUpd)
				IncProc(STR0025+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0026,STR0027+ aArqUpd[nx] + STR0028,{STR0029},2) //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
					cTexto += STR0030+aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
	    		aAdd(aLog,"      Tabelas................:"+aArqUpd[nx])
			Next nX		
			aAdd(aLog,"--------------------------------------------Final----------------------------------------------------------------------------------")
			aAdd(aLog,"                                                                                                                                   ")
			For nX := 1 to Len(aLog)
				cTexto+=aLog[nX]+chr(13)+CHR(10)
			Next i
        EndIf
		SM0->(dbSkip())
		nRecno := SM0->(Recno())
		SM0->(dbSkip(-1))
		RpcClearEnv()
		OpenSm0Excl()
		SM0->(DbGoTo(nRecno))
EndDo


dbSelectArea("SM0")
dbGotop()
RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,,, { "RD0" })

//If MsgYesNo("Voce deseja atualizar o Menu do SIGAAPD ( Atencao! Esta opcao substitui o SIGAAPD.MNU atual ) ?", "Atualizacao do Menu") 
//	APDAtuMnu()
//	cTexto += "Gravado menu SIGAAPD.MNU."+CHR(13)+CHR(10)
//EndIf

cTexto := STR0031+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)

DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg TITLE STR0032 From 3,0 to 340,417 PIXEL //"Atualizacao concluida."
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL 
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."

ACTIVATE MSDIALOG oDlg CENTER


Return(.T.)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥APDAtuSIX ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SIX                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao APD                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function APDAtuSIX()                          
Local cTexto := ''
Local lSIX   := .F.
Local lNew   := .F.
Local aSIX   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Estrutura da tabela SX1que foi retirados dados.≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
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

Aadd(aSIX,{"RA1","5","RA1_FILIAL+RA1_TIPOPP+RA1_CURSO","Tp Curso Ext + Cod.Curso","Tp Curso Ext + Curso","Ext.Cour.Tp. + Course Code","S","","","S"})
Aadd(aSIX,{"RBK","3","RBK_FILIAL+RBK_TIPO+RBK_ESCALA","Tipo + Cod. Escala","Tipo +","Type +","S","","","S"})
Aadd(aSIX,{"RBN","1","RBN_FILIAL+RBN_MAT+DTOS(RBN_DTINI)","Matricula + Dt.Inicio","Matricula + Fch.Inicial","Reg.Number + Ini.Date","S","","","S"})
Aadd(aSIX,{"RBO","1","RBO_FILIAL+RBO_CODIGO+RBO_PERIOD","Codigo Mapa + Periodo","Codigo Mapa + Periodo","Map Code + Period","S","","","S"})
Aadd(aSIX,{"RBO","2","RBO_FILIAL+RBO_DESC","Descricao","Descripcion","Descript.","S","","","S"})
Aadd(aSIX,{"RBP","1","RBP_FILIAL+RBP_CODMAP+RBP_CODADO+RBP_CODDOR+RBP_STATUS","Codigo + Avaliado + Avaliador + Status Mapa","Codigo + Evaluado + Evaluador + Estatus Mapa","Code + Appraised + Appraiser + Map Status","S","","","S"})
Aadd(aSIX,{"RBP","2","RBP_FILIAL+RBP_CODADO+RBP_CODDOR+RBP_STATUS","Avaliado + Avaliador + Status Mapa","Evaluado + Evaluador + Estatus Mapa","Appraised + Appraiser + Map Status","S","","","S"})
Aadd(aSIX,{"RBP","3","RBP_FILIAL+RBP_CODDOR+RBP_CODADO+RBP_STATUS","Avaliador + Avaliado + Status Mapa","Evaluador + Evaluado + Estatus Mapa","Appraiser + Appraised + Map Status","S","","","S"})
Aadd(aSIX,{"RBP","4","RBP_FILIAL+RBP_CODADO+RBP_CODMAP+RBP_VERSAO","Avaliado + Codigo + Versao","Evaluado + Codigo + Version","Appraised + Code + Version","S","","","S"})
Aadd(aSIX,{"RBQ","1","RBQ_FILIAL+RBQ_CODMAP+RBQ_CODADO+RBQ_VERSAO+RBQ_CODCOM+RBQ_ITECOM+RBQ_HABIL+RBQ_CODDOR","Codigo Mapa + Avaliado + Versao + Competencia + Item Compet + Habilida","Codigo Mapa + Evaluado + Version + Competencia + Item Compet + Habilid","Map Code + Appraiser + Version + Competence + Compet. Item + Ability +","S","","","S"})
Aadd(aSIX,{"RBQ","2","RBQ_FILIAL+RBQ_CODADO+RBQ_CODCOM+RBQ_ITECOM+RBQ_VERSAO+RBQ_CODDOR","Avaliado + Competencia + Item Compet + Versao + Avaliador","Evaluado + Competencia + Item Compet + Version + Evaluador","Appraiser + Competence + Compet. Item + Version + Appraiser","S","","","S"})
Aadd(aSIX,{"RBQ","3","RBQ_FILIAL+RBQ_CODADO+RBQ_CODMAP+RBQ_VERSAO+RBQ_CODCOM+RBQ_ITECOM+RBQ_HABIL","Avaliado + Codigo Mapa + Versao + Competencia + Item Compet + Habilida","Evaluado + Codigo Mapa + Version + Competencia + Item Compet + Habilid","Appraiser + Map Code + Version + Competence + Compet. Item + Ability","S","","","S"})
Aadd(aSIX,{"RDW","1","RDW_FILIAL+RDW_CODOBJ+RDW_ITEM","Cod.Objetivo + Item do Obj","Cod.Objetivo + Item del Obj","Objective Co + Objective It","S","","","S"})
Aadd(aSIX,{"SQX","1","QX_FILIAL+QX_CODIGO","Cod. Tipo","Cod. Tipo","Type Code","S","","","S"})
Aadd(aSIX,{"SQX","2","QX_FILIAL+QX_DESC","Desc. Tipo","Desc. Tipo","Type Descr.","S","","","S"})
Aadd(aSIX,{"RDJ","C","RDJ_FILIAL+RDJ_CODPAR+RDJ_CODOBJ+RDJ_PERIOD+RDJ_CODDOR+STR(RDJ_VERITM,5,2)+DTOS(RDJ_DATITM)","Cod.Particip + Cod.Objetivo + Cod.Periodo + Avaliador + Vers‰io item +","Cod.Particip + Cod.Objetivo + Cod.Periodo + Evaluador + Version item +","Attend.Code + Target Code + Period Code + Appraiser + Item version + I","S","","","N"})
Aadd(aSIX,{"SQ9","2","Q9_FILIAL+Q9_MAT+Q9_CURSO+DTOS(Q9_DATA)","Matricula + Cod. Curso + Data Termino","Matricula + Cod. Curso + Fecha","Registration + Course Cod + Conc.Date","S","","","S"})
Aadd(aSIX,{"SQT","1","QT_FILIAL+QT_CURSO+QT_TIPO","Cod Curso + Tipo","Curso + Tipo","Course Code + Type","S","","","S"})
Aadd(aSIX,{"SQT","3","QT_FILIAL+QT_TIPO+QT_CURSO","Tipo + Cod Curso","Tipo + Curso","Type + Course Code","S","","","S"})
Aadd(aSIX,{"SR3","2","R3_FILIAL+R3_MAT+DTOS(R3_DATA)+R3_SEQ+R3_TIPO+R3_PD","Matricula + Data Aumento + Sequencia + Tipo Aumento + Prov./Desc.","Matricula + Fch Aumento + Secuencia + Tipo Aumento + Ingr./Dsct.","Registration + Increase Dt. + Sequence + Incr. Type + Income/Disc.","S","","","S"})
Aadd(aSIX,{"SR7","2","R7_FILIAL+R7_MAT+DTOS(R7_DATA)+R7_SEQ+R7_TIPO","Matricula + Data Aumento + Sequencia + Tipo Aumento","Matricula + Fch Aumento + Secuencia + Tipo Aumento","Registration + Increase Dt. + Sequence + Increase Ty.","S","","","S"})
//Aadd(aSIX,{"SRA","F","RA_FILIAL+RA_MAT+RA_PROCES","Matricula + Cod Processo","Matricula + Cod Proceso","Registration + Process Code","S","","","S"})
//Aadd(aSIX,{"SRA","G","RA_FILIAL+RA_PROCES+RA_MAT","Cod Processo + Matricula","Cod Proceso + Matricula","Process Code + Registration","S","","","S"})

//Indices para delecao
aSXDel:={}
Aadd(aSXDel,{"SQT","1"})
Aadd(aSXDel,{"SRA","F"})
Aadd(aSXDel,{"SRA","G"})

aLog:={}
aAdd(aLog,"Atualizacao Indices(SIX)...")
If Len(aSxDel)>0
	aAdd(aLog," Exclusao de Indices.......:")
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
	aAdd(aLog,"      Indice...............:"+aSIX[i][1])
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
			aAdd(aLog,"      Conflito de Indice...:")
			aAdd(aLog,"      		Atualizador...:"+aSIX[i,1]+" "+aSIX[i,2]+" "+aSIX[i,3])
			aSIX[i,2]:=Inc(nNewOrder)
			aAdd(aLog,"      	    Reprogramado..:"+aSIX[i,1]+" "+aSIX[i,2]+" "+aSIX[i,3])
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
						aAdd(aLog,"            Incluido...... :"+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSIX[i,j]))
					Else	
						aAdd(aLog,"            Atualizado.... :"+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSIX[i,j]))
						aAdd(aLog,"      	   Dicionario.....:"+Alltrim(ValXType(FieldGet(FieldPos(aEstrut[j])))))
					EndIf	
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
		EndIf
		IncProc(STR0043) // //"Atualizando Indices..."
	EndIf
	aAdd(aLog,"Processamento Finalizado...:"+aSIX[i][1]+" - OK")
Next i
aAdd(aLog,"--------------------------------------------Final----------------------------------------------------------------------------------")
aAdd(aLog,"                                                                                                                                   ")
If lSIX
//	cTexto += STR0044+cAlias+CHR(13)+CHR(10) //"Indices atualizados  : "
EndIf
For i := 1 to Len(aLog)
	cTexto+=aLog[i]+chr(13)+CHR(10)
Next i

Return cTexto

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥APDAtuSX1 ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao dos SX1                ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao APD                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function APDAtuSX1()
Local aSX1   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX1	 := .F.
Local cTexto := ''
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Estrutura da tabela SX1que foi retirados dados.≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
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

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥alteracao de campos              ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
//APDUpdField(("SX1",1, "APD10001", "X1_DEF04", "Espec.Campos")

aSX1:={}
aadd(aSX1,{ "APDM10","01"       ,"Avaliado de ?","øDe Evaluado ?","From evaluated ?","MV_CH1"    ,"C"         ,6           , 0          ,0         ,"G"          ,""         ,"mv_par01"  ,""         ,""          ,""          ,""          ,""          ,""          ,""         ,""          ,""          ,""         ,""          ,""         ,""          ,""          ,""          ,""        ,""          ,""          ,""          ,""         ,""          ,""         ,""          ,""          ,"RD0"       ,"S"        ,""      ,".RHADODE.",""})
aadd(aSX1,{ "APDM10","02","Avaliado Ate ?","øA Evaluado ?","To evaluated ?","MV_CH2","C",6,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","RD0","S","",".RHADOAT.",""})
aadd(aSX1,{ "APDM10","03","Log de Ocorrencias ?","øLog de Ocurrencias ?","Occurrence Log ?","MV_CH3","N",1,0,0,"C","","mv_par03","1-Sim","1-Si","1-Yes","","","2-Nao","2-No","2-No","","","","","","","","","","","","","","","","","","S","","",""})
aadd(aSX1,{ "APDM20","01","Mapa de Conhecimento ?","ø ?","Knowledge Map ?","MV_CH1","C",6,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","RBO"," ","",".RHMAPAC.",""})
aadd(aSX1,{ "APDM20","02","Criterio ?","ø ?","Criterion ?","MV_CH2","C",6,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","RDS"," ","",".RHCRITE.",""})
aadd(aSX1,{ "APDM20","03","Integra ?","ø ?","Integrate ?","MV_CH3","N",1,0,2,"C","","MV_PAR03","1-Sim","","1-Yes","","","2-Nao","","2-No","","","","","","","","","","","","","","","","",""," ","",".RHINTEG.",""})
aadd(aSX1,{ "APDM30","01","Tipo de Objetivo ?","ø ?","Objective type ?","MV_CH1","C",6,0,0,"G","APDM30SX101VLD()","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","RDI"," ","","",""})
aadd(aSX1,{ "APDM30","02","Periodo ?","ø ?","Period ?","MV_CH2","C",6,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","RDU"," ","","",""})
aadd(aSX1,{ "APDM30","03","Criterio ?","ø ?","Criterion ?","MV_CH3","C",6,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","RDS"," ","","",""})

aLog:={}
aAdd(aLog,"Atualizacao Perguntes(SX1)...")
ProcRegua(Len(aSX1))
dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	aAdd(aLog,"      Pergunte.............:"+aSX1[i][1]+" "+aSX1[i][2])
	If !Empty(aSX1[i][1])
		If !dbSeek(Padr(aSX1[i,1], Len(SX1->X1_GRUPO))+aSX1[i,2])
			lSX1 := .T.
			RecLock("SX1",.T.)
			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
					aAdd(aLog,"            Atualizado.... :"+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSX1[i,j]))
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			IncProc(STR0046) // //"Atualizando Perguntas de Relatorios..."
		Else
			For j:=1 To Len(aSX1[i])
				If FieldPos(aEstrut[j]) > 0.AND.Alltrim(ValXType(FieldGet(FieldPos(aEstrut[j]))))<>Alltrim(ValXType(aSX1[i,j])).AND.!(FieldName(FieldPos(aEstrut[j]))$"X2_PATH#X2_ARQUIVO#X2_MODO")
					aAdd(aLog,"      Campo Nao Atualizado.:"+FieldName(FieldPos(aEstrut[j])))
					aAdd(aLog,"                            Dicionario..:"+ ValXType(FieldGet(FieldPos(aEstrut[j]))))
					aAdd(aLog,"                            Atualizador.:"+ ValXType(aSX1[i,j]))
				EndIf
			Next j
		EndIf
	EndIf
	aAdd(aLog,"Processamento Finalizado...:"+aSX1[i][1]+" "+aSX1[i][2]+" - OK")
Next i
aAdd(aLog,"--------------------------------------------Final----------------------------------------------------------------------------------")
aAdd(aLog,"                                                                                                                                   ")
If lSX1
	//cTexto += STR0047+CHR(13)+CHR(10) //"Incluidas novas perguntas no SX1."
EndIf
For i := 1 to Len(aLog)
	cTexto+=aLog[i]+chr(13)+CHR(10)
Next i
Return cTexto

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥APDAtuSX2 ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SX2                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao APD                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function APDAtuSX2()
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

Aadd(aSX2,{"RBN","\DATA\","RBN010","ATIVIDADES DO FUNCIONARIO","ACTIVIDADES DEL EMPLEADO","EMPLOYEE ACTIVITIES","","E",0," ","","N"})
Aadd(aSX2,{"RBO","\DATA\","RBO010","Cadastro Mapa de Conhecimento","Archivo mapas de conocimiento","Record of Knowledge Maps","","E",0," ","RBO_FILIAL+RBO_CODIGO+RBO_PERIOD","S"})
Aadd(aSX2,{"RBP","\DATA\","RBP010","Mapa de Conhec. x Avaliados","Mapa de Conoc. vs. Evaluados","Knowledge Map vs. Appraised","","E",0," ","RBP_FILIAL+RBP_CODMAP+RBP_CODADO","S"})
Aadd(aSX2,{"RBQ","\DATA\","RBQ010","Habilidades do Participante","Habilidades del Participante","Abilities of the participant","","E",0," ","RBQ_FILIAL+RBQ_CODMAP+RBQ_CODADO+RBQ_CODCOM+RBQ_ITECOM+RBQ_VERSAO+RBQ_HABIL","S"})
Aadd(aSX2,{"RDW","\DATA\","RDW010","Itens de Objetivos","Items de Objetivos","Objective items","","C",0," ","RDW_FILIAL+RDW_CODOBJ+RDW_ITEM","N"})
Aadd(aSX2,{"SQX","\DATA\","SQX010","Tipo de Curso","Tipo de Curso","Course type","","C",0," ","QX_FILIAL+QX_CODIGO","N"})
Aadd(aSX2,{"RDJ","\DATA\","RDJ010","Itens Objetivos/Participantes","Items Objetivos/Participantes","Objectives/Participants Items","","C",0,"","RDJ_FILIAL+RDJ_CODPAR+RDJ_CODOBJ+RDJ_PERIOD+RDJ_CODDOR+RDJ_ITEM+RDJ_ITOBJ+DTOS(RDJ_DATITM)+RDJ_STATUS+STR(RDJ_VERITM,5,2)","N"})

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)

APDUpdField('SX2',1,'RDJ','X2_UNICO',"RDJ_FILIAL+RDJ_CODPAR+RDJ_CODOBJ+RDJ_PERIOD+RDJ_CODDOR+RDJ_ITEM+RDJ_ITOBJ+DTOS(RDJ_DATITM)+RDJ_STATUS+STR(RDJ_VERITM,5,2)")

dbSeek("RD0") 

aLog:={}
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo	:= SX2->X2_MODO
aAdd(aLog,"Atualizacao Arquivos(SX2)...")
For i:= 1 To Len(aSX2)
	aAdd(aLog,"      Tabela...............:"+aSX2[i][1])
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
					aAdd(aLog,"            Atualizado.... :"+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSX2[i,j]))
				EndIf
			Next j
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			SX2->X2_MODO    := cModo
			dbCommit()
			MsUnLock()
			IncProc(STR0049) // //"Atualizando Dicionario de Arquivos..."
		Else
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0.AND.Alltrim(ValXType(FieldGet(FieldPos(aEstrut[j]))))<>Alltrim(ValXType(aSX2[i,j])).AND.!(FieldName(FieldPos(aEstrut[j]))$"X2_PATH#X2_ARQUIVO#X2_MODO")
					aAdd(aLog,"      Campo Nao Atualizado.:"+FieldName(FieldPos(aEstrut[j])))
					aAdd(aLog,"                            Dicionario..:"+ ValXType(FieldGet(FieldPos(aEstrut[j]))))
					aAdd(aLog,"                            Atualizador.:"+ ValXType(aSX2[i,j]))
				EndIf
			Next j
		EndIf
		aAdd(aLog,"Processamento Finalizado...:"+aSX2[i][1]+" - OK")
		EndIf
Next i
aAdd(aLog,"--------------------------------------------Final----------------------------------------------------------------------------------")
aAdd(aLog,"                                                                                                                                   ")
For i := 1 to Len(aLog)
	cTexto+=aLog[i]+chr(13)+CHR(10)
Next i
Return cTexto

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥APDAtuSX3 ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SX3                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao APD                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function APDAtuSX3()
//	X3_ARQUIVO X3_ORDEM   X3_CAMPO   X3_TIPO    X3_TAMANHO X3_DECIMAL X3_TITULO  X3_TITSPA  X3_TITENG
//  X3_DESCRIC X3_DESCSPA X3_DESCENG X3_PICTURE X3_VALID   X3_USADO   X3_RELACAO X3_F3      X3_NIVEL
//  X3_RESERV  X3_CHECK   X3_TRIGGER X3_PROPRI  X3_BROWSE  X3_VISUAL  X3_CONTEXT X3_OBRIGAT X3_VLDUSER
//  X3_CBOX    X3_CBOXSPA X3_CBOXENG X3_PICTVAR X3_WHEN    X3_INIBRW  X3_GRPSXG  X3_FOLDER

Local aSX3   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX3	 := .F.
Local cTexto := ''
//Local cAlias := ''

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

Aadd(aSX3,{"RA1","11","RA1_TIPOPP","C",3,0,"Tp Curso Ext","Tp Curso Ext","Ext.Cour.Tp.","Tipo de Curso Externo","Tipo de Curso Externo","External Course Type","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","SQX",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                                })
Aadd(aSX3,{"RA4","24","RA4_NIVEL","C",2,0,"Nivel","Nivel","Level","Nivel","Nivel","Level","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                                                                                                        })
Aadd(aSX3,{"RA4","25","RA4_STATUS","C",2,0,"Status","Estatus","Status","Status","Estatus","Status","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                                                                                               })
Aadd(aSX3,{"RA4","26","RA4_DTALT","D",8,0,"Dt ult alter","Fch. ult alt","Lst.Mod.Date","Data da ultima alteracao","Fecha ultima alteracion","Last Modification Date","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                             })
Aadd(aSX3,{"RA4","27","RA4_CODCOM","C",6,0,"Cod comentar","Cod comentar","Comment Code","Codigo do comentario","Codigo de comentario","Comment Code","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                                             })
Aadd(aSX3,{"RA4","28","RA4_CONTEU","M",10,0,"Conteudo","Contenido","Content","Conteudo","Contenido","Content","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                                                                                    })
Aadd(aSX3,{"RBN","01","RBN_FILIAL","C",2,0,"Filial","Sucursal","Branch","Filial","Sucursal","Branch","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","",1,"ÑÄ"," "," "," ","N"," "," "," ","","","","","","","",""," ","N","",""                                                                                                                                                                           })
Aadd(aSX3,{"RBN","02","RBN_MAT","C",6,0,"Matricula","Matricula","Reg.Number","Matricula do funcionario","Matricula del funcionario","Employee Regist.Number","@!","ExistCpo('SRA')","ÄÄÇÑÄÑÄÄÄÄÄÄÄÄê","","SRA",1,"Ö¿"," "," "," "," "," "," "," ","","","","","","","",""," ","N","",""                                                                                                 })
Aadd(aSX3,{"RBN","03","RBN_DEPTO","C",30,0,"Area / Depto","Area / Depto","Area / Dept.","Area / Depto.","Area / Depto.","Area / Dept.","@!","","ÄÄÇÑÄÑÄÄÄÄÄÄÄÄÄ","","",1,"ñÄ"," "," "," "," "," "," "," ","","","","","","","",""," ","N","",""                                                                                                                                         })
Aadd(aSX3,{"RBN","04","RBN_FUNCAO","C",30,0,"Func‰o","Funcion","Function","Func‰o / Cargo","Funcion / Cargo","Function / Position","@!","","ÄÄÇÑÄÑÄÄÄÄÄÄÄÄÄ","","",1,"ñÄ"," "," "," "," "," "," "," ","","","","","","","",""," ","N","",""                                                                                                                                             })
Aadd(aSX3,{"RBN","05","RBN_DTINI","D",8,0,"Dt.Inicio","Fch.Inicial","Ini.Date","Data de Inicio","Fecha Inicial","Initial Date","","","ÄÄÇÑÄÑÄÄÄÄÄÄÄÄÄ","Ctod('//')","",1,"ÜÄ"," "," "," "," "," "," "," ","","","","","","","",""," ","N","",""                                                                                                                                         })
Aadd(aSX3,{"RBN","06","RBN_DTFIM","D",8,0,"Dt.Final","Fch.Final","Final Date","Data de Termino","Fecha Final","Final Date","","","ÄÄÇÑÄÑÄÄÄÄÄÄÄÄÄ","Ctod('//')","",1,"ÜÄ"," "," "," "," "," "," "," ","","","","","","","",""," ","N","",""                                                                                                                                             })
Aadd(aSX3,{"RBN","07","RBN_MEMO1","M",80,0,"Atividades","Actividades","Functions","Atividades","Actividades","Functions","","","ÄÄÇÑÄÑÄÄÄÄÄÄÄÄÄ","If(Inclui,'',Msmm(RBN->RBN_ATIVID,80))","",1,"ÑÄ"," "," "," "," "," ","V"," ","","","","","","","",""," ","N","",""                                                                                                                   })
Aadd(aSX3,{"RBN","08","RBN_ATIVID","C",6,0,"Atividades","Actividades","Functions","Atividades","Actividades","Functions","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","",1,"ÑÄ"," "," "," "," "," "," "," ","","","","","","","",""," ","N","",""                                                                                                                                                         })
Aadd(aSX3,{"RBN","09","RBN_DTALT","D",8,0,"Dt ult alter","Fcf. ult alt","Last.Mod.Dt.","Data da ultima alteracao","Fecha de ultima alterac.","Last Modification Date","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                            })
Aadd(aSX3,{"RBO","01","RBO_FILIAL","C",2,0,"Filial","Sucursal","Branch","Filial do Sistema","Sucursal del Sistema","System Branch","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","",1,"ÑÄ"," "," "," ","N"," "," "," ","","","","","","","",""," ","N","",""                                                                                                                                               })
Aadd(aSX3,{"RBO","02","RBO_CODIGO","C",6,0,"Codigo Mapa","Codigo Mapa","Map Code","Codigo do Mapa","Codigo del Mapa","Map Code","@!","NaoVazio() .And. FreeForUse('RBO',M->RBO_CODIGO) .And. Existchav('RBO',M->RBO_CODIGO) .And. Val(M->RBO_CODIGO) > 0","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","GetSx8Num('RBO','RBO_CODIGO')","",1,"ÖÄ"," "," "," ","S","V","R"," ","","","","","","","",""," ","N","","" })
Aadd(aSX3,{"RBO","03","RBO_DESC","C",60,0,"Descricao","Descripcion","Descript.","Descricao do Mapa","Descripcion del mapa","Map Description","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                                                   })
Aadd(aSX3,{"RBO","04","RBO_PERIOD","C",6,0,"Periodo","Periodo","Period","Cod. Periodo Mapa","Cod. periodo mapa","Map Period Code","@!","M->RBO_DESCPE:=FDesc('RDU',M->RBO_PERIOD,'RDU_DESC')","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","RDU",1,"ÖÄ"," "," "," ","S","A"," "," ","","","","","","","",""," ","N","",""                                                                                       })
Aadd(aSX3,{"RBO","05","RBO_DESCPE","C",60,0,"Desc.Periodo","Desc.Periodo","Period Descr","Descricao do Periodo","Descripcion del Periodo","Period Description","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(Inclui,'',FDesc('RDU',RBO->RBO_PERIOD,'RDU_DESC'))","",1,"ÑÄ"," "," "," ","S","V","V"," ","","","","","","","FDesc('RDU',RBO->RBO_PERIOD,'RDU_DESC')",""," ","N","",""                     })
Aadd(aSX3,{"RBP","01","RBP_FILIAL","C",2,0,"Filial","Sucursal","Branch","Filial do Sistema","Sucursal de Sistema","System Branch","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","",1,"ÑÄ"," "," "," ","N","V","R"," ","","","","","","","",""," ","N","",""                                                                                                                                              })
Aadd(aSX3,{"RBP","02","RBP_CODADO","C",6,0,"Avaliado","Evaluado","Appraised","Codigo do Avaliado","Codigo de Evaluado","Appraised Code","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbpCodAdoInit()","RD0",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                                      })
Aadd(aSX3,{"RBP","03","RBP_CODMAP","C",6,0,"Codigo","Codigo","Code","Cod. Mapa de Conhecimento","Cod. Mapa de Conocimiento","Knowledge Map Code","@!","RbpCodMapVld()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","RBO",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                              })
Aadd(aSX3,{"RBP","04","RBP_DESMAP","C",60,0,"Desc.Mapa","","","DescriÁ„o do Mapa","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbpDesMapInit()","",1,"ñÄ"," "," "," ","N","V","V"," ","","","","","","","",""," ","N","",""                                                                                                                                                                         })
Aadd(aSX3,{"RBP","05","RBP_CODDOR","C",6,0,"Avaliador","Evaluador","Appraiser","Codigo do Avaliador","Codigo de Evaluador","Appraiser Code","@!","RbpCodDorVld()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbpCodDorInit()","RD0",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                    })
Aadd(aSX3,{"RBP","06","RBP_DESDOR","C",30,0,"Nome","","","Nome do Avaliador","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbpDesDorInit()","",1,"ñÄ"," "," "," ","N","V","V"," ","","","","","","","",""," ","N","",""                                                                                                                                                                              })
Aadd(aSX3,{"RBP","07","RBP_VERSAO","C",5,0,"Versao","Version","Version","Versao do Mapa","Version de Mapa","Map Vision","@!","RbpVersaoVld()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbpVersaoInit()","",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                                           })
Aadd(aSX3,{"RBP","08","RBP_DTAPRO","D",8,0,"Dt Aprovacao","Fch. Aprobac","Approval Dt.","Data de Aprovacao Mapa","Fecha de Aprovacion Mapa","Map approval date","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                                  })
Aadd(aSX3,{"RBP","09","RBP_STATUS","C",1,0,"Status Mapa","Estatus Mapa","Map Status","Status do Mapa","Estatus de Mapa","Map Status","@!","RbpStatusVld()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbpStatusInit()","",1,"ÑÄ"," "," "," ","S","A","R"," ","","#RbpStatusBox()","","","","","",""," ","N","",""                                                                                               })
Aadd(aSX3,{"RBP","10","RBP_AUTOR","C",1,0,"Autor Mapa","Autor Mapa","Map Author","Autor Atual Mapa","Autor Actual Mapa","Map Current Author","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'1'","",1,"ÑÄ"," "," "," ","S","A","R"," ","","1=Avaliado;2=Avaliador;","1=Evaluado;2=Evaluador;","1=Appriased;2=Appraiser;","","","",""," ","N","",""})
Aadd(aSX3,{"RBQ","01","RBQ_FILIAL","C",2,0,"Filial","Sucursal","Branch","Filial do Sistema","Sucursal del Sistema","Branch system","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","",1,"ÑÄ"," "," "," ","N"," "," "," ","","","","","","","",""," ","N","",""                                                                                                                                             })
Aadd(aSX3,{"RBQ","02","RBQ_CODADO","C",6,0,"Avaliado","Evaluado","Appraiser","Codigo do Avaliado","Codigo de Evaluado","Appraiser Code","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbqCodAdoInit()","RD0",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                                      })
Aadd(aSX3,{"RBQ","03","RBQ_CODMAP","C",6,0,"Codigo Mapa","Codigo Mapa","Map Code","Codigo do Mapa","Codigo de Mapa","Map Code","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbqCodMapInit()","RBO",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                                               })
Aadd(aSX3,{"RBQ","04","RBQ_DESMAP","C",60,0,"Desc.Mapa","","","DescriÁ„o do Mapa","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbqDesMapInit()","",1,"ñÄ"," "," "," "," ","V","V"," ","","","","","","","",""," ","N","",""                                                                                                                                                                         })
Aadd(aSX3,{"RBQ","05","RBQ_CODDOR","C",6,0,"Avaliador","Evaluador"," Appraiser","Codigo do Avaliador","Codigo de Evaluador","Appraiser code","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbqCodDorInit()","RD0",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                                 })
Aadd(aSX3,{"RBQ","06","RBQ_DESDOR","C",30,0,"Nome","","","Nome do Avaliador","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbqDesDorInit()","",1,"ñÄ"," "," "," "," ","V","V"," ","","","","","","","",""," ","N","",""                                                                                                                                                                              })
Aadd(aSX3,{"RBQ","07","RBQ_VERSAO","C",5,0,"Versao","Version","Version","Versao do Mapa","Version de Mapa","Map Version","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbqVersaoInit()","",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                                                        })
Aadd(aSX3,{"RBQ","08","RBQ_CODCOM","C",6,0,"Competencia","Competencia","Competence","Codigo da Competencia","Codigo de la Competencia","Code of Competence","@!","RbqCodComVld()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","RDM001",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                   })
Aadd(aSX3,{"RBQ","09","RBQ_DESCOM","C",30,0,"Desc.Compet.","","","DescriÁ„o da Competencia","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbqDesComInit()","",1,"ñÄ"," "," "," "," ","V","V"," ","","","","","","","",""," ","N","",""                                                                                                                                                               })
Aadd(aSX3,{"RBQ","10","RBQ_ITECOM","C",6,0,"Item Compet","Item Compet","Compet. Item","Codigo Item Competencia","Codigo Item Competencia","Competence Item Code","@!","RbqIteComVld()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","RD2",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                              })
Aadd(aSX3,{"RBQ","11","RBQ_DITCOM","C",30,0,"Desc.It.Comp","","","Desc.Item Competencia","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbqDesItComInit()","",1,"ñÄ"," "," "," "," ","V","V"," ","","","","","","","",""," ","N","",""                                                                                                                                                                })
Aadd(aSX3,{"RBQ","12","RBQ_HABIL","C",6,0,"Habilidade","Habilidad","Ability","Habilidade do Participant","Habilidad de Participante","Participant Ability","@!","RbqHabilVld()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","RBJ",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                     })
Aadd(aSX3,{"RBQ","13","RBQ_DESHAB","C",30,0,"Desc.Habil.","","","DescriÁ„o da Habilidade","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbqDesHabilInit()","",1,"ñÄ"," "," "," "," ","V","V"," ","","","","","","","",""," ","N","",""                                                                                                                                                               })
Aadd(aSX3,{"RBQ","14","RBQ_ESCALA","C",2,0,"Cod. Esc/Imp","Cod. Esc/Imp","Sca/Imp Cod.","Codigo Escala/Importancia","Codigo Escala/Importancia","Scale/Importance Code","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbqEscalaInit()","RBK",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                      })
Aadd(aSX3,{"RBQ","15","RBQ_DESESC","C",30,0,"Desc.Escala","","","DescriÁ„o da Escala","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbqDesEscalInit()","",1,"ñÄ"," "," "," "," ","V","V"," ","","","","","","","",""," ","S","",""                                                                                                                                                                   })
Aadd(aSX3,{"RBQ","16","RBQ_ITEESC","C",2,0,"Item Esc/Imp","Item Esc/Imp","Sca/Imp Item","Item Escala/Importancia","Item Escala/Importancia","Scale/Importance Item","@!","RbqIteEscVld()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","RBL",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                           })
Aadd(aSX3,{"RBQ","17","RBQ_DITESC","C",30,0,"Desc.It.Esc.","","","DescriÁ„o Item de Escala","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbqDesItEscalInit()","",1,"ñÄ"," "," "," "," ","V","V"," ","","","","","","","",""," ","N","",""                                                                                                                                                           })
Aadd(aSX3,{"RBQ","18","RBQ_CMADO","C",6,0,"Cod. Obs Ado","Cod. Obs Evd","App.Note Cd.","Cod. Observacoes Avaliado","Cod. Observaciones Evalua","Appraised Notes Code","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","N","A","R"," ","","","","","","","",""," ","N","",""                                                                                                          })
Aadd(aSX3,{"RBQ","19","RBQ_MMADO","M",10,0,"Obs Avaliado","Obs Evaluado","Apprai. Note","Observacoes do avaliado","Observaciones de evaluado","Appraiser Notes","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","V","V"," ","","","","","","","",""," ","N","",""                                                                                                                })
Aadd(aSX3,{"RBQ","20","RBQ_CMADOR","C",6,0,"Cod Obs Ador","Cod Obs Evld","Appr.Note.Cd","Cod Observacao Avaliador","Cod Observacion Evaluador","Appraiser Note Code","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                           })
Aadd(aSX3,{"RBQ","21","RBQ_MMADOR","M",10,0,"Ob Avaliador","Ob Evaluador","Appraiser Nt","Observacoes do Avaliador","Observaciones de Evaluado","Notes of the Appraiser","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","V","V"," ","","","","","","","",""," ","N","",""                                                                                                       })
Aadd(aSX3,{"RBQ","22","RBQ_STATUS","C",1,0,"Status Habil","Estatus Habi","Skill status","Status Habil. Participant","Estatus Habil. Participan","Participant Skill Status","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","1=Vazio;2=Pendente;3=Aprovado","1=Vacio;2=Pendiente;3=Aprobado","1=Empty;2=Pending;3=Approved","","","",""," ","N","",""                })
Aadd(aSX3,{"RBQ","23","RBQ_AUTOR","C",1,0,"Autor","Autor","Author","Responsavel pela habilida","Resp. por la habilidad","Responsible for the skill","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","1=Avaliado;2=Avaliador","1=Evaluado;2=Evaluador","1=Appraisee;2=Appraiser","","","",""," ","N","",""                                                           })
Aadd(aSX3,{"RBQ","24","RBQ_DATITM","D",8,0,"Data Alterac","Fecha Altera","Modific.Date","Data Alteracao Item","Fecha Alteracion Item","Item Modification Date","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RbqDatItmInit()","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                    })
Aadd(aSX3,{"RDW","01","RDW_FILIAL","C",2,0,"Filial","Sucursal","Branch","Filial","Sucursal","Branch","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","",1,"ÑÄ"," "," "," ","N","V","R"," ","","","","","","","",""," ","N","",""                                                                                                                                                                           })
Aadd(aSX3,{"RDW","02","RDW_CODOBJ","C",6,0,"Cod.Objetivo","Cod.Objetivo","Objective Co","Codigo do Objetivo","Codigo del Objetivo","Objective Code","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","RdwCodObjInit()","RDI",1,"ÖÄ"," "," "," ","S","V","R"," ","","","","","","","",""," ","N","",""                                                                                                          })
Aadd(aSX3,{"RDW","03","RDW_ITEM","C",4,0,"Item do Obj","Item del Obj","Objective It","Item do Objetivo","Item del Objetivo","Objective Item","@!","RdwItemVld()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","RdwItemInit()","",1,"ÖÄ"," "," "," ","S","V","R"," ","","","","","","","",""," ","N","",""                                                                                                          })
Aadd(aSX3,{"RDW","04","RDW_DESCIT","C",80,0,"Desc.do Item","Desc.de Item","Item Descr.","Descricao do Item","Descripcion del Item","Item Description","@!","RdwDescVld()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÖÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                              })
Aadd(aSX3,{"RDW","05","RDW_TIPO","C",1,0,"Tipo do Item","Tipo de Item","Item type","Tipo do Item","Tipo de Item","Item type","9","RdwTipoVld()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÖÄ"," "," "," ","S","A","R"," ","","#RdwTipoBox()","#RdwTipoBox()","#RdwTipoBox()","","RdwTipoWhen()","",""," ","N","",""                                                                                    })
Aadd(aSX3,{"RDW","06","RDW_TPCURS","C",3,0,"Cod.Tp.Curso","Cod.Tp.Curso","Cou.Typ.Cod","Codigo do Tipo de Curso","Codigo del Tipo de Curso","Course Type Code","@!","RdwTpCursVld()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","SQX",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","RdwTpCursWhen()","",""," ","N","",""                                                                                 })
Aadd(aSX3,{"RDW","07","RDW_DESCTP","C",30,0,"Dsc.Tp.Curso","Dsc.Tp.Curso","Cours.Tp.Des","Desc. Tipo de Curso","Desc. Tipo de Curso","Course type description","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RdwDescTpInit()","",1,"ÑÄ"," "," "," ","S","A","V"," ","","","","","","","",""," ","N","",""                                                                                                    })
Aadd(aSX3,{"SQX","01","QX_FILIAL","C",2,0,"Filial","Sucursal","Branch","Filial","Sucursal","Branch","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","",1,"ÑÄ"," "," "," ","N","A","R"," ","","","","","","","",""," ","N","",""                                                                                                                                                                            })
Aadd(aSX3,{"SQX","02","QX_CODIGO","C",3,0,"Cod. Tipo","Cod. Tipo","Type Code","Codigo do tipo de curso","Codigo del tipo de curso","Course Type Code","@!","NaoVazio() .And. ExistChav('SQX') .And. Val(M->QX_CODIGO) > 0 .And. FreeForUse('SQX', M->QX_CODIGO)","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∏","GetSx8Num('SQX', 'QX_CODIGO')","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""})
Aadd(aSX3,{"SQX","03","QX_DESC","C",30,0,"Desc. Tipo","Desc. Tipo","Type Descr.","Desc. tipo de curso","Desc. Tipo de curso","Course type description","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                                           })
Aadd(aSX3,{"SQX","04","QX_NIVEL","C",2,0,"Escala Nivel","Escala Nivel","Level Scale","Cod. Escala do Nivel","Cod. Escala del Nivel","Level Scale Code","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","RBK",1,"ÑÄ"," "," "," ","N"," "," "," ","","","","","","","",""," ","N","",""                                                                                                                      })
Aadd(aSX3,{"SQX","05","QX_STATUS","C",2,0,"Escal.Status","Esca.Estatus","Scale Status","Cod. Escala do Status","Cod. Escala del Estatus","Scale Status code","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","RBK",1,"ÑÄ"," "," "," ","N"," "," "," ","","","","","","","",""," ","N","",""                                                                                                                })
Aadd(aSX3,{"SQX","06","QX_TIPO","C",1,0,"Tela CVE","Pant. CVE","ECV Screen","Tela do Curriculo Eletron","Pant. Curric. Elec.","Electr. Curriculum Screen","@!","NaoVazio()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'1'","",1,"ÑÄ"," "," "," ","N","A","R"," ","","0=Outros;1=Historico;2=Cap Mercado;3=Cap Microsiga;4=Certif Mercado;5=Filiacao;6=Idiomas;7=Comentarios","0=Otros;1=Historial;2=Cap Mercado;3=Cap Microsiga;4=Certif Mercado;5=Filiacion;6=Idiomas;7=Comentarios","0=Others;1=History;2=Market Qualif;3=Microsiga Qualif;4=Market Certif;5=Filiation;6=Languages;7=Comments","","","",""," ","S","",""})
Aadd(aSX3,{"RBI","09","RBI_TIPGRV","C",1,0,"Origem Regis","","Reg. Origin","Origem do Registro","","Registration Origin","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","V","R"," ","","","","","","","",""," ","S","",""                                                                                                                                                         })
Aadd(aSX3,{"RD0","38","RD0_DTALT","D",8,0,"Dt Ult alter","Fch. Ult alt","Lst.Mod.Date","Data da ultima alteracao","Fecha de ultima alterac.","Last Modification Date","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                            })
Aadd(aSX3,{"RD6","28","RD6_DTCALC","D",8,0,"Dt.Calc","Fc.Calc","Dt.Calc","Data do calculo","Fecha del calculo","Calculation Date","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÜÄ"," "," "," ","N"," "," "," ","","","","","","","",""," ","N","",""                                                                                                                                              })
Aadd(aSX3,{"RDJ","30","RDJ_DSCITO","C",30,0,"Dsc Item Obj","Dsc Item Obj","Dsc Item Obj","Descricao Item Objetivo","Descripcion Item Objetivo","Description Item Objectiv","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RdjDscITOInit()","",1,"ñ¿"," "," "," "," ","V","V"," ","","","","","","","",""," ","S","",""                                                                                      })
Aadd(aSX3,{"RDJ","31","RDJ_VALOR","C",12,0,"Valor","Valor","Value","Valor","Valor","Value","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"∂¿"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                                                                                      })
Aadd(aSX3,{"RDM","04","RDM_TIPO","C",1,0,"Apres. Compe","","Pres. compet","Apresenta Competencia","","Present Competence","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","1=Nao apresenta;2=Permite alteracao;3=Permite visualizacao","","1=Do not present;2=Allow edition;3=Allow viewing","","","",""," ","N","",""                                              })
Aadd(aSX3,{"RDU","06","RDU_INIPLA","N",3,0,"Dias Ini Pla","Dias Ini Pla","Pla.Ini.Days","Dias para Inicio Plano","Dias para Inicio Plan","Plan Initial Days","999","Positivo()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","N","A","R"," ","","","","","","","",""," ","N","",""                                                                                                        })
Aadd(aSX3,{"RDU","07","RDU_FIMPLA","N",3,0,"Dias Fim Pla","Dias Fin Pla","Pla.Fin.Days","Dias final do plano","Dias final del plan","Plan Final Days","999","Positivo()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","N","A","R"," ","","","","","","","",""," ","N","",""                                                                                                               })
Aadd(aSX3,{"RDU","08","RDU_EDTPLA","N",3,0,"Dias Edt.Pla","Dias Edt.Pl.","Pla.Edi.Days","Dias edita plano","Dias edita plan","Plan Edit Days","999","Positivo()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","N","A","R"," ","","","","","","","",""," ","N","",""                                                                                                                       })
Aadd(aSX3,{"RDU","09","RDU_MSGPLA","C",6,0,"Cod.Mens.Fim","Cod.Mens.Fin","End Mess.Cod","Codigo Mensag. fim plano]","Codigo Mensaje. fin plan","Plan end message code","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","N","A","R"," ","","","","","","","",""," ","N","",""                                                                                                         })
Aadd(aSX3,{"RDU","10","RDU_MSGMEM","M",80,0,"Mensagem","Mensaje","Message","Mensagem","Mensaje","Message","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","IIF(!INCLUI,APDMSMM(RDU->RDU_MSGPLA),'')","",1,"ÑÄ"," "," "," ","N","V","V"," ","","","","","","","",""," ","N","",""                                                                                                                              })
Aadd(aSX3,{"RDV","13","RDV_DTAPRO","D",8,0,"Dt. Ult. Apr","Dt. Ult. Apr","Lst.Appr.Dt.","Data da ultima aprovaÁ„o","Fecha ultima aprovacion","Last Approval Date","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                                })
Aadd(aSX3,{"RE8","10","RE8_DTALT","D",8,0,"Dt ult alter","Fch. ult alt","Last.Mod.Dt.","Data da ultima alteracao","Fecha ultima alteracion","Last Modification Date","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                             })
Aadd(aSX3,{"REU","08","REU_DTALT","D",8,0,"Dt Ult alter","Dt Ult alt.","Lst.Mod.Date","Data da ultima alteracao","Fecha ultima alteracion","Last Modification Date","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                              })
Aadd(aSX3,{"REU","09","REU_CODDES","C",6,0,"Outra Filiac","Otra porced;","Anoth.Filia.","Cod Outra filiacao","Cod Otra procedencia","Another Filiation","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","N","A","R"," ","","","","","","","",""," ","S","",""                                                                                                                          })
Aadd(aSX3,{"SQ9","09","Q9_DTINI","D",8,0,"Dt. Inicio","Fch. Inicio","Start Dt","Data de inicio do Curso","Fecha  inicio del Curso","Course Start Date","99/99/99","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","N"," "," "," ","","","","","","","",""," ","N","",""                                                                                                                   })
Aadd(aSX3,{"SQ9","10","Q9_DATA","D",8,0,"Data Termino","Fecha","Conc.Date","Data do Termino","Fecha del Evento","Conclusion Date","","","ÅÄäÑÄÑÄÄÄÄÄÄÄÄÄ","Ctod('//')","",1,"ìÄ"," "," "," "," "," "," "," ","","","","","","","",""," ","S","",""                                                                                                                                      })
Aadd(aSX3,{"SQ9","11","Q9_NIVEL","C",2,0,"Nivel","Nivel","Level","Nivel do Curso","Nivel del Curso","Course level","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"Ñ¿"," "," "," ","N"," "," "," ","","","","","","","",""," ","N","",""                                                                                                                                                             })
Aadd(aSX3,{"SQ9","12","Q9_STATUS","C",2,0,"Status","Estatus","Status","Status do Curso","Estatus del Curso","Course Status","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"Ñ¿"," "," "," "," "," "," "," ","","","","","","","",""," ","N","",""                                                                                                                                                    })
Aadd(aSX3,{"SQ9","13","Q9_DURACAO","N",7,2,"Carga Horar","Carga Horar","Work hours","Carga Horaria","Carga Horaria","Work Hours","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                                                                 })
Aadd(aSX3,{"SQ9","14","Q9_CODCONT","C",6,0,"Cod Conteudo","Cod Contenid","Content Code","Codigo do conteudo","Codigo de contenido","Content Code","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","N","A","R"," ","","","","","","","",""," ","S","",""                                                                                                                                })
Aadd(aSX3,{"SQ9","15","Q9_CONTEUD","M",10,0,"Conteudo","Contenido","Content","Conteudo","Contenido","Content","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","V","V"," ","","","","","","","",""," ","S","",""                                                                                                                                                                    })
Aadd(aSX3,{"SQ9","16","Q9_DTALTER","D",8,0,"Dt ult alter","Fch ult alte","Last.Mod.Dt.","Data da ultima ateracao","Fecha de ultima ateracion","Last Modification Date","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                           })
Aadd(aSX3,{"SQ9","17","Q9_VERSAO","C",60,0,"Versao/Nivel","Vers/Nivel","Vers./Level","Versao/Nivel","Version/Nivel","Version/Level","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                                                              })
Aadd(aSX3,{"SQ9","18","Q9_CODCOM","C",6,0,"Cod Comentar","Cod Comentar","Comment Code","Codigo do Comentario","Codigo de Comentario","Comment Code","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                                              })
Aadd(aSX3,{"SQ9","19","Q9_COMENT","M",10,0,"Comentario","Comentario","Comment","Comentario","Comentario","Comment","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","V","V"," ","","","","","","","",""," ","S","",""                                                                                                                                                               })
Aadd(aSX3,{"SQ9","20","Q9_CODQUA","C",6,0,"Cod Qualific","Cod calific","Qualif. Code","Cod descr qualificacao","Cod descr calificacion","Qualific. Descr. Code","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                                  })
Aadd(aSX3,{"SQ9","21","Q9_QUADESC","M",10,0,"Descr Qualif","Descr Calif","Qualif. Desc","Descricao da qualificacao","Descripcion calificacion","Qualification Description","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","V","V"," ","","","","","","","",""," ","S","",""                                                                                                       })
Aadd(aSX3,{"SQ9","22","Q9_CODCERT","C",6,0,"Outra Certif","Otra Certif.","Other Certif","Cod Outra Certificacao","Cod Otra Certificacion","Other Certification Code","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","",1,"ÄÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                             })
Aadd(aSX3,{"SQC","07","QC_MEMO1","M",80,0,"Atividade","Actividad","Function","Atividade","Actividad","Function","","","ÄÄÇÑÄÑÄÄÄÄÄÄÄÄÄ","If(Inclui,'',Msmm(SQC->QC_ATIVIDA,80))","",1,"ÑÄ"," "," "," "," "," ","V"," ","","","","","","","",""," ","N","",""                                                                                                                            })
Aadd(aSX3,{"SQC","08","QC_ATIVIDA","C",6,0,"Atividade","Actividad","Function","Atividade","Actividad","Function","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","","",1,"ÑÄ"," "," "," "," "," "," "," ","","","","","","","",""," ","N","",""                                                                                                                                                                 })
Aadd(aSX3,{"SQC","09","QC_CARGOIN","C",30,0,"Cargo Inicia","Cargo Inicia","Init. Posit.","Cargo Inicial","Cargo Inicial","Initial Position","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                                                      })
Aadd(aSX3,{"SQC","10","QC_DTALTER","D",8,0,"Dt Ult alter","Fch. Ult alt","Lst.Mod.Date","Data da ultima alteracao","Fecha de ultima alterac.","Last Modification Date","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","","",1,"ÑÄ"," "," "," ","S","A","R"," ","","","","","","","",""," ","S","",""                                                                                                           })
Aadd(aSX3,{"SQT","04","QT_TIPO","C",3,0,"Tipo","Tipo","Type","Tipo de curso","Tipo de Curso","Course type","@!","VAZIO() .OR. EXISTCPO('SQX')","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","",'SQX',1,"ÑÄ"," ","S"," ","S","A","R"," ","","","","","","","",""," ","N","",""                                                                                                                                      })
Aadd(aSX3,{"SQT","05","QT_DESTIPO","C",30,0,"Desc.Tipo","Desc.Tipo","Type Descr.","Desc. do tipo de curso","Desc. del Tipo de curso","Course type description","","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(Inclui,'',FDesc('SQX',SQT->QT_TIPO,'QX_DESC'))","",1,"ÑÄ"," "," "," ","S","V","V"," ","","","","","","","FDesc('SQX',SQT->QT_TIPO,'QX_DESC')",""," ","N","",""                               })
Aadd(aSX3,{"SR3","04","R3_SEQ","C",1,0,"Sequencia","Secuencia","Sequence","Sequencia do Aumento","Secuencia del Aumento","Increase sequence","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","R3SeqInit()","",1,"ÖÄ"," "," "," ","S","V","R"," ","","","","","","","",""," ","S","",""                                                                                                                        })
Aadd(aSX3,{"SR7","04","R7_SEQ"    ,"C",1,0,"Sequencia" ,"Secuencia","Sequence","Sequencia do Aumento","Secuencia del Aumento","Increase sequence","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∞","",""   ,1,"ÖÄ"," "," "," ","S","V","R"," ","","","","","","","",""," ","S","",""})
Aadd(aSX3,{"SRA","10","RA_CLASSE" ,"C",3,0,"Nivel Car.",""         ,""        ,"Nivel de Carreira"   ,""                     ,""                 ,"@!","","ÄÄÄÄÄÑÄÄÄÄÄÄÄÄÄ","","RBF",1,"ÑÄ"," "," "," ","N"," "," "," ","","","","","","","","","6","S","",""})
Aadd(aSX3,{"SRA","02","RA_GRUPO","C",2,0,"Perf. Func.","","","Perfil da FunÁ„o","","","99","ExistCpo('SQ0')","ˇˇ˙§ÅèÒ¿ÄÄÄÄÄÉÄ","","SQ0",1,"û¿"," "," "," ","N"," "," "," ","","","","","","","","","6","S","",""})
Aadd(aSX3,{"RDJ","16","RDJ_DESCRE","C",30,0,"Desc. Relev.","","","Desc. Escala Relevancia","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RdjDEscReInit()","",1,"ÖÄ","","","","N","V","V","","","","","","","","","","","N","",""})
Aadd(aSX3,{"RDJ","18","RDJ_DITESR","C",30,0,"D.It.Esc.Rel","","","Desc. Item Escala Relev.","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RdjDItEsRInit()","",1,"ÖÄ","","","","N","V","V","","","","","","","","","","","N","",""})
Aadd(aSX3,{"RDJ","20","RDJ_DESCAT","C",30,0,"D.Esc.Ating.","","","Desc. Escala Atingimento","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RdjDEscAtInit()","",1,"ÖÄ","","","","N","V","V","","","","","","","","","","","N","",""})
Aadd(aSX3,{"RDJ","22","RDJ_DITESA","C",30,0,"D.It.Esc.Ati","","","Desc. Item Escala Atingim","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RdjDItEsAInit()","",1,"ÖÄ","","","","N","V","V","","","","","","","","","","","N","",""})
Aadd(aSX3,{"RDJ","24","RDJ_DITCON","C",30,0,"D.It.Esc.Con","","","Desc. Item Escala Conhec.","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","RdjDItConInit()","",1,"ÑÄ","","","","N","V","V","","","","","","","","","","","N","",""})
Aadd(aSX3,{"RDJ","26","RDJ_DESCCO","C",30,0,"Desc.Esc.Con","","","Desc. Escala Conhecimento","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RdjDEscCoInit()","",1,"ÖÄ","","","","N","V","V","","","","","","","","","","","N","",""})
Aadd(aSX3,{"RDJ","28","RDJ_DITCOA","C",30,0,"Desc.Niv.Atu","","","Desc. Nivel Conhec. Atual","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RdjDItCoAInit()","",1,"ÖÄ","","","","N","V","V","","","","","","","","","","","N","",""})
Aadd(aSX3,{"RDJ","30","RDJ_DITCOP","C",30,0,"Desc.Niv.Pre","","","Desc. Nivel Conhec. Pret.","","","@!","","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","RdjDItCoPInit()","",1,"ÖÄ","","","","N","V","V","","","","","","","","","","","N","",""})
Aadd(aSX3,{"RDJ","42","RDJ_TIPO","C",1,0,"Tipo item","","","Tipo do item","","","9","RdjTipoVld()","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","RdjTipoInit()","",1,"ÑÄ","","","","N","A","R","","","#RdjTipoBox()","","","","","","","","N","",""})

//Campos para delecao
aSxDel:={}
Aadd(aSxDel,{"RDU","RDU_EDITIN"})
Aadd(aSxDel,{"RDU","RDU_APRVIN"})
Aadd(aSxDel,{"RDU","RDU_APRVFM"})
Aadd(aSxDel,{"RDU","RDU_PARTIN"})
Aadd(aSxDel,{"RDU","RDU_PARTFM"})
Aadd(aSxDel,{"RDU","RDU_AVALIN"})
Aadd(aSxDel,{"RDU","RDU_AVAM"})
Aadd(aSxDel,{"RDU","RDU_EDITFM"})

aLog:={}
aLog2:={}
aAdd(aLog,"Atualizacao Dicionario(SX3)...")

APDUpdField("SX3",2,"RBQ_HABIL","X3_F3","RBJ")
APDUpdField("SX3",2,"RBQ_CODCOM","X3_F3","RDM001")
APDUpdField('SX3',2,'RDJ_DSCITO','X3_ORDEM','07') 
APDUpdField('SX3',2,'RDJ_DSCITO','X3_TITULO','Dsc Item Obj')
APDUpdField('SX3',2,'RDJ_DSCITO','X3_TITSPA','Dsc Item Obj')
APDUpdField('SX3',2,'RDJ_DSCITO','X3_TITENG','Dsc Item Obj')
APDUpdField('SX3',2,'RDJ_DSCITO','X3_DESCSPA','Descripcion Item Objetivo')
APDUpdField('SX3',2,'RDJ_DSCITO','X3_DESCENG','Description Item Objectiv')
APDUpdField('SX3',2,'RDJ_DSCITO','X3_USADO','ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†')
APDUpdField('SX3',2,'RDJ_DSCITO','X3_RESERV','ñ¿')
APDUpdField('SX3',2,'RDJ_DSCITO','X3_BROWSE',' ')
APDUpdField('SX3',2,'RDJ_DSCITO','X3_VISUAL','V')
APDUpdField('SX3',2,'RDJ_VALOR','X3_TIPO','C') 
APDUpdField('SX3',2,'RDJ_VALOR','X3_DECIMAL',0) 
APDUpdField('SX3',2,'RDJ_VALOR','X3_ORDEM',"38")
APDUpdField('SX3',2,'RDJ_VALOR','X3_TITULO','Valor')
APDUpdField('SX3',2,'RDJ_VALOR','X3_TITSPA','Valor')
APDUpdField('SX3',2,'RDJ_VALOR','X3_TITENG','Value')
APDUpdField('SX3',2,'RDJ_VALOR','X3_DESCRIC','Valor')
APDUpdField('SX3',2,'RDJ_VALOR','X3_DESCSPA','Valor')
APDUpdField('SX3',2,'RDJ_VALOR','X3_DESCENG','Value')
APDUpdField('SX3',2,'RDJ_VALOR','X3_PICTURE','@!') 
APDUpdField('SX3',2,'RDJ_VALOR','X3_USADO','ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†')
APDUpdField('SX3',2,'RDJ_VALOR','X3_NIVEL', 1)
APDUpdField('SX3',2,'RDJ_VALOR','X3_RESERV','∂¿')
APDUpdField('SX3',2,'RDJ_VALOR','X3_PROPRI',' ')
APDUpdField('SX3',2,'RDJ_VALOR','X3_PYME','S')
APDUpdField('SX3',2,'Q9_DATA','X3_ORDEM','10')
APDUpdField('SX3',2,'Q9_DATA','X3_TITULO','Data Termino')
APDUpdField('SX3',2,'Q9_DATA','X3_TITENG','Conc.Date')
APDUpdField('SX3',2,'Q9_DATA','X3_DESCRIC','Data do Termino')
APDUpdField('SX3',2,'Q9_DATA','X3_DESCENG','Conclusion Date')
APDUpdField('SX3',2,'Q9_DATA','X3_VALID','')
APDUpdField('SX3',2,'Q9_DATA','X3_RELACAO',"Ctod('//')")

APDUpdField('SX3',2,'RDJ_ITEM','X3_ORDEM',"08")
APDUpdField('SX3',2,'RDJ_ITOBJ','X3_ORDEM',"06") 
APDUpdField('SX3',2,'RDJ_SEQITM','X3_ORDEM',"10") 
APDUpdField('SX3',2,'RDJ_STATUS','X3_ORDEM',"11") 
APDUpdField('SX3',2,'RDJ_DATITM','X3_ORDEM',"12") 
APDUpdField('SX3',2,'RDJ_CODDOR','X3_ORDEM',"05") 
APDUpdField('SX3',2,'RDJ_DTINI','X3_ORDEM',"13") 
APDUpdField('SX3',2,'RDJ_DTFIM','X3_ORDEM',"14") 
APDUpdField('SX3',2,'RDJ_ESCREA','X3_ORDEM',"15") 
APDUpdField('SX3',2,'RDJ_ITESCR','X3_ORDEM',"17") 
APDUpdField('SX3',2,'RDJ_ESCATG','X3_ORDEM',"19") 
APDUpdField('SX3',2,'RDJ_ITESAT','X3_ORDEM',"21")
APDUpdField('SX3',2,'RDJ_ITATCN','X3_ORDEM',"23") 
APDUpdField('SX3',2,'RDJ_ITATCN','X3_TITULO',"It.Atg.Conh.") 
APDUpdField('SX3',2,'RDJ_ITATCN','X3_TITSPA',"It.Alc.Conoc") 
APDUpdField('SX3',2,'RDJ_ITATCN','X3_TITENG',"It.Ach.Know.") 
APDUpdField('SX3',2,'RDJ_ITATCN','X3_DESCRIC',"Item Ating. Conhecimento") 
APDUpdField('SX3',2,'RDJ_ITATCN','X3_DESCSPA',"Item Alcan. Conocimiento") 
APDUpdField('SX3',2,'RDJ_ITATCN','X3_DESCENG',"Item Achieved knowledge") 

APDUpdField('SX3',2,'RDJ_ESCCON','X3_ORDEM',"25") 
APDUpdField('SX3',2,'RDJ_ITECOA','X3_ORDEM',"27") 
APDUpdField('SX3',2,'RDJ_ITECOP','X3_ORDEM',"29") 
APDUpdField('SX3',2,'RDJ_DESMEM','X3_ORDEM',"31")
APDUpdField('SX3',2,'RDJ_CODMEM','X3_ORDEM',"32") 
APDUpdField('SX3',2,'RDJ_TPCURS','X3_ORDEM',"33")
APDUpdField('SX3',2,'RDJ_DESCTP','X3_ORDEM',"34") 
APDUpdField('SX3',2,'RDJ_DURACA','X3_ORDEM',"37") 
APDUpdField('SX3',2,'RDJ_CURSO','X3_ORDEM',"35") 
APDUpdField('SX3',2,'RDJ_DSCURS','X3_ORDEM',"36") 
APDUpdField('SX3',2,'RDJ_AUTOR','X3_ORDEM',"39")  
APDUpdField('SX3',2,'RDJ_VERITM','X3_ORDEM',"43") 
APDUpdField('SX3',2,'RDJ_VERITM','X3_USADO',"ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†") 
APDUpdField('SX3',2,'RDJ_VERITM','X3_RESERV',"ÑÄ") 
APDUpdField('SX3',2,'RDJ_DSCITO','X3_ORDEM',"07")
APDUpdField('SX3',2,'RDJ_DESDOR','X3_ORDEM',"40")
APDUpdField('SX3',2,'RDJ_DESDOR','X3_RELACAO',"RdjDesDorInit()") 
APDUpdField('SX3',2,'RDJ_CODDER','X3_ORDEM',"41") 
APDUpdField('SX3',2,'RDJ_TIPO','X3_ORDEM',"42")

APDUpdField('SX3',2,'RDV_PAPEL','X3_RESERV',"ÑÄ")
APDUpdField('SX3',2,'RDV_STATUS','X3_RELACAO',"RdvStatusInit()")
APDUpdField('SX3',2,'RDV_STATUS','X3_CBOX',"#RdvStatusBox()")
APDUpdField('SX3',2,'RDV_STATUS','X3_CBOXSPA',"#RdvStatusBox()")
APDUpdField('SX3',2,'RDV_STATUS','X3_CBOXENG',"#RdvStatusBox()")
APDUpdField('SX3',2,'RDV_STATUS','X3_CHKSQL',"#RdvStatus<>' '") 

APDUpdField('SX3',2,'RA_GRUPO','X3_USADO',"ˇˇ˙§ÅèÒ¿ÄÄÄÄÄÉÄ") 
APDUpdField('SX3',2,'RA_GRUPO','X3_RESERV',"û¿")

//aAdd(aArqUpd,"RDJ")

ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)
For i:= 1 To Len(aSX3)
	aAdd(aLog,"      Campo......................:"+aSX3[i][3])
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
					aAdd(aLog,"            Atualizado.... :"+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSX3[i,j]))
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			IncProc(STR0090) // //"Atualizando Dicionario de Dados..."
		Else
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j]) > 0.AND.Alltrim(ValXType(FieldGet(FieldPos(aEstrut[j]))))<>Alltrim(ValXType(aSX3[i,j])).AND.!(FieldName(FieldPos(aEstrut[j]))$"X2_PATH#X2_ARQUIVO#X2_MODO")
					aAdd(aLog,"      Campo Nao Atualizado.:"+FieldName(FieldPos(aEstrut[j])))
					aAdd(aLog,"                            Dicionario..:"+ ValXType(FieldGet(FieldPos(aEstrut[j]))))
					aAdd(aLog,"                            Atualizador.:"+ ValXType(aSX3[i,j]))
					aAdd(aLog2,"APDUpdField('SX3',2,'"+aSX3[i][3]+"','"+FieldName(FieldPos(aEstrut[j]))+"','"+ValXType(aSX3[i,j])+"')")					
				EndIf
			Next j
		EndIf
	EndIf
	aAdd(aLog,"      Processamento Finalizado...:"+aSX3[i][3]+" - OK")
Next i
If Len(aSxDel)>0
	aAdd(aLog," Exclusao de Campos........:")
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
//APDX3Field("AE8_TPREAL", "X3_CBOX" , cVar + ";5=Valor Fixo Mensal", cVar)

// para provocar alteracao na estrutura da base por Tabela
aAdd(aArqUpd,"RDJ")
If lSX3
	//cTexto := STR0091+cAlias+CHR(13)+CHR(10) //'Tabelas atualizadas : '
EndIf
aAdd(aLog,"--------------------------------------------Final----------------------------------------------------------------------------------")
aAdd(aLog,"                                                                                                                                   ")
For i := 1 to Len(aLog)
	cTexto+=aLog[i]+chr(13)+CHR(10)
Next i
For i := 1 to Len(aLog2)
	cTexto+=aLog2[i]+chr(13)+CHR(10)
Next i

Return cTexto

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥APDAtuSX5 ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SX5                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao APD                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function APDAtuSX5()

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
			IncProc(STR0092) // // //"Atualizando Tabelas..."
		EndIf
	EndIf
Next i

Return(.T.)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥APDAtuSX6 ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SX6                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao APD                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function APDAtuSX6()
//  X6_FIL   X6_VAR     X6_TIPO    X6_DESCRIC X6_DSCSPA  X6_DSCENG  X6_DESC1 X6_DSCSPA1 X6_DSCENG1
//  X6_DESC2 X6_DSCSPA2 X6_DSCENG2 X6_CONTEUD X6_CONTSPA X6_CONTENG X6_PROPRI

Local aSX6   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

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
aadd(aSX6,{"  ","MV_APDVIS","C","Codigo da visao atual do participante. Modulo de a","Codigo de vision actual del participante. Modulo","Code of current vision of participant. Module of","avaliacao de performance","de evaluacion de desempeno","performance appraisal","","","","","","","S","S"})
aadd(aSX6,{"  ","MV_CVMAIL","C","E-mail para onde ser„o enviadas as alteraÁıes de","E-mail para donde seran enviadas alteraciones de","E-mail to which will be sent changes in","cadastro de dados pessoais do curriculo eletrÙnico","archivo datos personales de curriculo eletronico","records of personal details in electronic resume","","","","","","","S","S"})
aadd(aSX6,{"  ","MV_MPC2CSA","C","Permite ou n„o a copia dos dados da tabela RBQ par","","","a a tabela RBI. 0= n„o integra; 1=Integra valores;","",""," 2=Integra valores e cadastro.","","","","","","S","N"})
aadd(aSX6,{"  ","MV_MSGMC","C","Codigo da mensagem de abertura do mapa de conhecim","Codigo de mensaje de apertura mapa de conocimiento","Message code of opening of knowledge map.","ento. Mensagem est· cadastrada no cadastro de msg"," Mensaje est· registrada en el archivo de msg","Message is registered in the messages file.","","","","","","","S","S"})
aadd(aSX6,{"  ","MV_MSGPC","C","DescriÁ„o dos objetivos da pesquisa de clima","","Description of objectives of the climate survey","","","","","","","","","","S","N"})
aadd(aSX6,{"  ","MV_MSGPDP","C","codigo da mensagem de abertura do plano de desenvo","codigo de mensaje de apertura de plan de desarro","message code of opening of personal development","lvimento pessoal. Msg est· no cadastro de msgs.","llo personal. Msge. est· en archivo de msgs.","plan. Message is in the messages file.","","","","","","","S","S"})
aadd(aSX6,{"  ","MV_MSGCE","C","DescriÁ„o dos objetivos do currÌculo eletrÙnico","","Description of e-resumee objectives","","","","","","","","","","S","N"})

aLog:={}
aAdd(aLog,"Atualizacao Parametros(SX6)...")
ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	aAdd(aLog,"      Parametro.....................:"+aSX6[i][2])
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
					aAdd(aLog,"            Atualizado.... :"+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSX6[i,j]))
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			IncProc(STR0093) // //"Atualizando Parametros..."
		Else
			For j:=1 To Len(aSX6[i])
				If FieldPos(aEstrut[j]) > 0.AND.Alltrim(ValXType(FieldGet(FieldPos(aEstrut[j]))))<>Alltrim(ValXType(aSX6[i,j])).AND.!(FieldName(FieldPos(aEstrut[j]))$"X2_PATH#X2_ARQUIVO#X2_MODO")
					aAdd(aLog,"      Campo Nao Atualizado.:"+FieldName(FieldPos(aEstrut[j])))
					aAdd(aLog,"                            Dicionario..:"+ ValXType(FieldGet(FieldPos(aEstrut[j]))))
					aAdd(aLog,"                            Atualizador.:"+ ValXType(aSX6[i,j]))
				EndIf
			Next j
		EndIf
	EndIf
	aAdd(aLog,"Processamento Finalizado...:"+aSX6[i][2]+" - OK")
Next i
aAdd(aLog,"--------------------------------------------Final----------------------------------------------------------------------------------")
aAdd(aLog,"                                                                                                                                   ")
If lSX6
	//cTexto := STR0094+cAlias+CHR(13)+CHR(10) //'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '
EndIf
For i := 1 to Len(aLog)
	cTexto+=aLog[i]+chr(13)+CHR(10)
Next i
Return cTexto

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥APDAtuSX7 ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SX7                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao APD                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function APDAtuSX7()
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
			IncProc(STR0095) // //"Atualizando Gatilhos..."
		EndIf
	EndIf
Next i

If lSX7
	cTexto := STR0106+cAlias+CHR(13)+CHR(10) //'Gatilhos atualizados : '
EndIf

Return cTexto

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥APDAtuSX9 ≥ Autor ≥Marcos Alves           ≥ Data ≥15/10/05  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SX9                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao APD                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function APDAtuSX9()

Local aSX9   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSX9	 := .F.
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

Aadd(aSX9,{"RBO","001","RBP","RBO_CODIGO","RBP_CODMAP","S","1","N","","S","S"})
Aadd(aSX9,{"RBP","001","RBQ","RBP_CODMAP+RBP_CODADO+RBP_CODDOR","RBQ_CODMAP+RBQ_CODADO+RBQ_CODDOR","S","1","N","","S","S"})
Aadd(aSX9,{"RD0","002","RBP","RD0_CODIGO","RBP_CODADO","S","1","N","","S","S"})
Aadd(aSX9,{"RD0","003","RBP","RD0_CODIGO","RBP_CODDOR","S","1","N","","S","S"})
Aadd(aSX9,{"RDI","001","RDW","RDI_CODIGO","RDW_CODOBJ","S","1","N","","S"," "})
Aadd(aSX9,{"RDU","001","RBO","RDU_CODIGO","RBO_PERIOD","S","1","N","","S","S"})
Aadd(aSX9,{"RDW","014","RDJ","RDW_CODOBJ+RDW_ITEM","RDJ_CODOBJ+RDJ_ITOBJ","S","1","N","","S","S"})

aLog2:={}
aLog:={}
aAdd(aLog,"Atualizacao dos relacionamentos(SX9)...")

APDUpdField('SX9',2,'RBPRD0','X9_IDENT','003')
APDUpdField('SX9',2,'RBPRD0','X9_EXPCDOM','RBP_CODDOR')
ProcRegua(Len(aSX9))

dbSelectArea("SX9")
dbSetOrder(2)
For i:= 1 To Len(aSX9)
	aAdd(aLog,"      Relacionamento.......:"+aSX9[i][1])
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
					aAdd(aLog,"            Atualizado.... :"+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSX9[i,j]))
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			IncProc("Atualizando Relacionamentos...") //
		Else
			For j:=1 To Len(aSX9[i])
				If FieldPos(aEstrut[j]) > 0.AND.Alltrim(ValXType(FieldGet(FieldPos(aEstrut[j]))))<>Alltrim(ValXType(aSX9[i,j]))
					aAdd(aLog,"      Campo Nao Atualizado.:"+FieldName(FieldPos(aEstrut[j])))
					aAdd(aLog,"                            Dicionario..:"+ ValXType(FieldGet(FieldPos(aEstrut[j]))))
					aAdd(aLog,"                            Atualizador.:"+ ValXType(aSX9[i,j]))
					aAdd(aLog2,"APDUpdField('SX9',2,'"+aSX9[i,3]+aSX9[i,1]+"','"+FieldName(FieldPos(aEstrut[j]))+"','"+ValXType(aSX9[i,j])+"')")					
				EndIf
			Next j
		EndIf
	EndIf
	aAdd(aLog,"Processamento Finalizado...:"+aSX9[i][1]+" - OK")
Next i
aAdd(aLog,"--------------------------------------------Final----------------------------------------------------------------------------------")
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥APDAtuSXA ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SXA                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao APD                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function APDAtuSXA()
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
			IncProc(STR0096) // // //"Atualizando Folder de Cadastro..."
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥APDAtuSXB ≥ Autor ≥Fabio Rogerio Pereira  ≥ Data ≥19/02/02  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao do SXB                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Implantacao APD                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function APDAtuSXB()
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM 

Local aSXB   := {}
Local aAjSXB := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSXB   := .F.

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
Aadd(aSXB,{"RBO","1","01","DB","Mapa de Conhecimento","","","RBO",""})
Aadd(aSXB,{"RBO","2","01","01","Codigo do Mapa","","","",""})
Aadd(aSXB,{"RBO","2","02","02","Descricao do Mapa","","","",""})
Aadd(aSXB,{"RBO","3","01","01","Cadastra Novo","Incluye Nuevo","Add New","01",""})
Aadd(aSXB,{"RBO","4","01","01","Cod. Mapa","","","RBO->RBO_CODIGO",""})
Aadd(aSXB,{"RBO","4","01","02","Descricao","","","RBO->RBO_DESC",""})
Aadd(aSXB,{"RBO","4","02","03","Descricao","","","RBO_DESC",""})
Aadd(aSXB,{"RBO","4","02","04","Cod. Mapa","","","RBO_CODIGO",""})
Aadd(aSXB,{"RBO","5","01","","","","","RBO->RBO_CODIGO",""})
Aadd(aSXB,{"RDW","1","01","DB","TÛpicos de Objetivos","TÛpicos de Objetivos","Objective Topics","RDW",""})
Aadd(aSXB,{"RDW","2","01","01","Codigo","Codigo","Code","",""})
Aadd(aSXB,{"RDW","2","02","02","Descricao","Descripcion","Description","",""})
Aadd(aSXB,{"RDW","4","01","01","Codigo","Codigo","Code","RDW->RDW_CODOBJ",""})
Aadd(aSXB,{"RDW","4","01","02","Item","Item","Item","RDW->RDW_ITEM",""})
Aadd(aSXB,{"RDW","4","01","03","Descricao","Descripcion","Description","RDW->RDW_DESCIT",""})
Aadd(aSXB,{"RDW","4","01","04","Desc. Curso","Desc. Curso","Course Desc.","POSICIONE('SQX',1,xFilial('SQX')+RDW->RDW_TPCURS,'SQX->QX_DESC')",""})
Aadd(aSXB,{"RDW","4","02","05","Descricao","Descripcion","Description","RDW->RDW_DESCIT",""})
Aadd(aSXB,{"RDW","4","02","06","Desc. Curso","Desc. Curso","Course Desc.","POSICIONE('SQX',1,xFilial('SQX')+RDW->RDW_TPCURS,'SQX->QX_DESC')",""})
Aadd(aSXB,{"RDW","4","02","07","Codigo","Codigo","Code","RDW->RDW_CODOBJ",""})
Aadd(aSXB,{"RDW","4","02","08","Item","Item","Item","RDW->RDW_ITEM",""})
Aadd(aSXB,{"RDW","5","01","","","","","RDW->RDW_ITEM",""})
Aadd(aSXB,{"RDW","6","01","","","","","RdwSxbFilt()",""})
Aadd(aSXB,{"SQX","1","01","DB","Tipo de Curso","Tipo de Curso","Course Type","SQX",""})
Aadd(aSXB,{"SQX","2","01","01","Codigo","Codigo","Code","",""})
Aadd(aSXB,{"SQX","2","02","02","Descric‰o","Descripcion","Description","",""})
Aadd(aSXB,{"SQX","3","01","01","Cadastra Novo","Registra Nuevo","New Record","01",""})
Aadd(aSXB,{"SQX","4","01","01","Codigo","Codigo","Code","QX_CODIGO",""})
Aadd(aSXB,{"SQX","4","01","02","Descric‰o","Descripcion","Description","QX_DESC",""})
Aadd(aSXB,{"SQX","4","02","03","Descric‰o","Descripcion","Description","QX_DESC",""})
Aadd(aSXB,{"SQX","4","02","04","Codigo","Codigo","Code","QX_CODIGO",""})
Aadd(aSXB,{"SQX","5","01","","","","","SQX->QX_CODIGO",""})
//
Aadd(aSXB,{"RBJ","1","01","DB","Competencia x Habil.","","","RBJ",""})
Aadd(aSXB,{"RBJ","2","01","01","Habilidade","","","",""})
Aadd(aSXB,{"RBJ","4","01","01","Habilidade","","","RBJ->RBJ_HABIL",""})
Aadd(aSXB,{"RBJ","4","01","02","Descricao","","","FDESC('RBG',RBJ->RBJ_HABIL,'RBG_DESC')",""})
Aadd(aSXB,{"RBJ","5","01","","","","","RBJ->RBJ_HABIL",""})
Aadd(aSXB,{"RBJ","6","01","","","","","@#Ap210F3Rbj()",""})
Aadd(aSXB,{"RDM001","1","01","DB","Competencias","Competencias","Competences","RDM",""})
Aadd(aSXB,{"RDM001","2","01","01","Codigo","Codigo","Code","",""})
Aadd(aSXB,{"RDM001","2","02","02","Descricao","Descripcion","Description","",""})
Aadd(aSXB,{"RDM001","3","01","01","Cadastra Novo","Registra Nuevo","New Record","01#Apda050Inc#Apda050Vis('RDM',RDM->(RECNO()))",""})
Aadd(aSXB,{"RDM001","4","01","01","Codigo","Codigo","Code","RDM->RDM_CODIGO",""})
Aadd(aSXB,{"RDM001","4","01","02","Descricao","Descripcion","Description","RDM->RDM_DESC",""})
Aadd(aSXB,{"RDM001","4","02","03","Descricao","Descripcion","Description","RDM->RDM_DESC",""})
Aadd(aSXB,{"RDM001","4","02","04","Codigo","Codigo","Code","RDM->RDM_CODIGO",""})
Aadd(aSXB,{"RDM001","5","01","","","","","RDM->RDM_CODIGO",""})
Aadd(aSXB,{"RDM001","6","","","","","","RDM->RDM_TIPO $'23'",""})

aLog:={}
aLog2:={}
aAdd(aLog,"Atualizacao Consulta Padrao(SXB)...")

APDUpdField('SXB',1,'RDW   101DB','XB_DESCSPA','TÛpicos de Objetivos')
APDUpdField('SXB',1,'RDW   101DB','XB_DESCENG','Objective Topics')
APDUpdField('SXB',1,'RDW   20101','XB_DESCSPA','Codigo')
APDUpdField('SXB',1,'RDW   20101','XB_DESCENG','Code')
APDUpdField('SXB',1,'RDW   20202','XB_DESCSPA','Descripcion')
APDUpdField('SXB',1,'RDW   20202','XB_DESCENG','Description')
APDUpdField('SXB',1,'RDW   40101','XB_DESCSPA','Codigo')
APDUpdField('SXB',1,'RDW   40101','XB_DESCENG','Code')
APDUpdField('SXB',1,'RDW   40102','XB_DESCSPA','Item')
APDUpdField('SXB',1,'RDW   40102','XB_DESCENG','Item')
APDUpdField('SXB',1,'RDW   40103','XB_DESCSPA','Descripcion')
APDUpdField('SXB',1,'RDW   40103','XB_DESCENG','Description')
APDUpdField('SXB',1,'RDW   40104','XB_DESCSPA','Desc. Curso')
APDUpdField('SXB',1,'RDW   40104','XB_DESCENG','Course Desc.')
APDUpdField('SXB',1,'RDW   40104','XB_CONTEM',"POSICIONE('SQX',1,xFilial('SQX')+RDW->RDW_TPCURS,'SQX->QX_DESC')")
APDUpdField('SXB',1,'RDW   40205','XB_DESCSPA','Descripcion')
APDUpdField('SXB',1,'RDW   40205','XB_DESCENG','Description')
APDUpdField('SXB',1,'RDW   40206','XB_DESCSPA','Desc. Curso')
APDUpdField('SXB',1,'RDW   40206','XB_DESCENG','Course Desc.')
APDUpdField('SXB',1,'RDW   40206','XB_CONTEM',"POSICIONE('SQX',1,xFilial('SQX')+RDW->RDW_TPCURS,'SQX->QX_DESC')")
APDUpdField('SXB',1,'RDW   40207','XB_DESCSPA','Codigo')
APDUpdField('SXB',1,'RDW   40207','XB_DESCENG','Code')
APDUpdField('SXB',1,'RDW   40208','XB_DESCSPA','Item')
APDUpdField('SXB',1,'RDW   40208','XB_DESCENG','Item')

ProcRegua(Len(aSXB))
//Documentar as situacoes em troca de cordem
dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	aAdd(aLog,"      Consulta.............:"+aSXB[i][1]+"|"+aSXB[i][2])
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
					aAdd(aLog,"            Atualizado.... :"+FieldName(FieldPos(aEstrut[j]))+ "->"+ ValXType(aSXB[i,j]))
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			IncProc(STR0100) // //"Atualizando Consultas Padroes..."
		Else
			For j:=1 To Len(aSXB[i])
				If FieldPos(aEstrut[j]) > 0.AND.Alltrim(ValXType(FieldGet(FieldPos(aEstrut[j]))))<>Alltrim(ValXType(aSXB[i,j])).AND.!(FieldName(FieldPos(aEstrut[j]))$"X2_PATH#X2_ARQUIVO#X2_MODO")
					aAdd(aLog,"      Campo Nao Atualizado.:"+FieldName(FieldPos(aEstrut[j])))
					aAdd(aLog,"                            Dicionario..:"+ ValXType(FieldGet(FieldPos(aEstrut[j]))))
					aAdd(aLog,"                            Atualizador.:"+ ValXType(aSXB[i,j]))
					aAdd(aLog2,"APDUpdField('SXB',1,'"+Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]+"','"+FieldName(FieldPos(aEstrut[j]))+"','"+ValXType(aSXB[i,j])+"')")					
				EndIf
			Next j
		EndIf
	EndIf
	aAdd(aLog,"Processamento Finalizado...:"+aSXB[i][1]+"|"+aSXB[i][2]+" - OK")
Next i
aAdd(aLog,"--------------------------------------------Final----------------------------------------------------------------------------------")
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
			IncProc(STR0100) // //"Atualizando Consultas Padroes..."
		EndIf
	EndIf
Next i
If lSXB
//	cTexto := STR0107+cAlias+CHR(13)+CHR(10) //'Consultas Padroes Atualizadas : '
EndIf
For i := 1 to Len(aLog)
	cTexto+=aLog[i]+chr(13)+CHR(10)
Next i
For i := 1 to Len(aLog2)
	cTexto+=aLog2[i]+chr(13)+CHR(10)
Next i
Return cTexto


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥UpdSIGAAPD≥ Autor ≥ Wagner Mobile Costa   ≥ Data ≥ 31.07.02 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Refaz a sequencia de lancamentos                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ UpdSeqLan - Para execucao a partir do Ap6Rmt               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ SigaCtb                                                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Nenhum                                                     ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function UpdSIGAAPD()
Local nOp:=1
cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE aLog	 := {}
PRIVATE cTexto	 := ''
Public cEmpAt	 :="  "


#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

OpenSm0()
DbGoTop()

lHistorico 	:= MsgNoYes(STR0101 + APD_LAST_UPDATED + "? Esta rotina deve ser utilizada em modo exclusivo ! Recomendamos a execuÁ„o de um backup completo ( Dicionarios e Base de Dados ) antes desta atualizacao !", STR0102)  //"Deseja efetuar a atualizacao do Dicionario do SIGAAPD v."###"AtenÁ„o"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE MSDIALOG oMainWnd TITLE "SeleÁao da empresa"  From 3,0 to 100,417 PIXEL //"Atualizacao concluida."
@ 10,5 SAY "Empresa" OF oMainWnd PIXEL 
@ 18,5 GET cEmpAt  SIZE 15,10 OF oMainWnd PIXEL 

DEFINE SBUTTON  FROM 35,120 TYPE 1 ACTION (nOp:=1,oMainWnd:End()) ENABLE OF oMainWnd PIXEL //Apaga
DEFINE SBUTTON  FROM 35,150 TYPE 2 ACTION (nOp:=2,oMainWnd:End()) ENABLE OF oMainWnd PIXEL 

ACTIVATE MSDIALOG oMainWnd CENTER
If nOp=2
   Return nil
EndIf   

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,1 TITLE STR0103 //"Atualizacao do Dicionario"

ACTIVATE WINDOW oMainWnd ;
			ON INIT If(lHistorico,(Processa({|lEnd| APDProc(@lEnd)},STR0010,STR0011,.F.) , oMainWnd:End()),oMainWnd:End()) //### //"Processando"###"Aguarde , processando preparacao dos arquivos"
Return


User Function UPDAPD()
	UPDSIGAAPD()
Return

//            PMSXField("SX1",1          , "APD10001", "X1_DEF04"   , "Espec.Campos")

Function APDUpdField(cAlias, nOrder    , cIndexKey , cField       , cNewValue     , cTestValue, bBlockValue,cLog)
Local aArea := (cAlias)->(GetArea())
Local lRet := .F.
Local nFieldPos := 0
Local aLog		:={}
Local i			:=0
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
aAdd(aLog,"      Modificacao de Dicionario Forcada:"+cAlias+" "+cField)
aAdd(aLog,"                             Antes.....:"+AllTrim(Upper(ValXType((cAlias)->(FieldGet(nFieldPos))))))
aAdd(aLog,"                             Depois....:"+AllTrim(Upper(ValXType(cNewValue))))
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

Function ValXType(cVar,cRetTip)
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
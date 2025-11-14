#include "Protheus.ch"
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdFilPMS ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 31.07.02 ³±±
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
Function UpdFilPMS()

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 := {}                     
PRIVATE aREOPEN	 := {}

Static lFWCodFil := FindFunction("FWCodFil")


BlockUpd12()


Return

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

OpenSm0()
DbGoTop()

lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do campo MSFIL dos relacionamentos do SIGAPMS ? Um backup completo devera ser efetuada e esta rotina devera ser utilizada em modo exclusivo!!", "Atenção") 
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualizacao do compartilhamento de Filiais"
	
ACTIVATE 	WINDOW oMainWnd ;
			ON INIT If(lHistorico,(Processa({|lEnd| FilPMSProc(@lEnd)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) , oMainWnd:End()),oMainWnd:End()) //###
																		
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FilPMSPROC³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FilPMSProc(lEnd)
Local cTexto	:= ''
Local cFile    :=""
Local cMask    := "Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo  := "DM"
Local nRecno := 0
Local nX     := 0

ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")

OpenSm0Excl()
dbSelectArea("SM0")
dbGotop()
While !Eof()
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
		RpcSetType(2)
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+"Filial : "+SM0->M0_CODFIL+SM0->M0_FILIAL+CHR(13)+CHR(10)
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)

		ProcRegua(1)	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario de dados.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("Analisando Dicionario de Dados...") 
		cTexto += AtuSX3()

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
		RpcSetType(2)
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+"Filial : "+SM0->M0_CODFIL+SM0->M0_FILIAL+CHR(13)+CHR(10)
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza as tabelas            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTexto += ATUAFG()
		cTexto += ATUAFH()
		cTexto += ATUAFI()
		cTexto += ATUAFL()
		cTexto += ATUAFM()		
		cTexto += ATUAFN()
		cTexto += ATUAFR()		
		cTexto += ATUAFS()		
		cTexto += ATUAFT()
		cTexto += ATUAJE()

		SM0->(dbSkip())
		nRecno := SM0->(Recno())
		SM0->(dbSkip(-1))
		RpcClearEnv()
		OpenSm0Excl()
		SM0->(DbGoTo(nRecno))
EndDo

dbSelectArea("SM0")
dbGotop()
RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,,, { "AE1" })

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


Return(.T.)


Static Function ATUAFI()
Local cTexto	:= ""
Local nProc		:= 0
Local nProcTot:= 0

dbSelectARea("AFI")
If AFI->(FieldPos("AFI_MSFIL")) > 0 
	dbSeek(xFilial())
	ProcRegua(LastRec())	
	While !Eof()		
		IncProc("Analisando AFI ...")
		dbSelectArea("SD3")
		dbSetOrder(7)
		If Empty(AFI->AFI_MSFIL).And.SD3->(dbSeek(xFilial("SD3")+AFI->AFI_COD+AFI->AFI_LOCAL+DTOS(AFI->AFI_EMISSA)+AFI->AFI_NUMSEQ))
			RecLock("AFI",.F.)
			AFI->AFI_MSFIL := xFilial("SD3")
			MsUnlock()
			nProc++
		EndIf
		nProcTot++
		dbSelectArea("AFI")
		dbSkip()
	End
	cTexto := "Tabela AFI atualizada . "+Str(nProcTot,8,2)+"Resgistros processados . "+Str(nProc,8,2)+" Registros atualizados."+CHR(13)+CHR(10)	
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSX3 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSX3()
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
Local cAlias := ''
Local nx     := 0
Local nTamFilial:= IIf( lFWCodFil, FWGETTAMFILIAL, 2 )
Local aTabelas := {"AFG","AFH","AFI","AFL","AFM","AFN","AFP","AFR","AFS","AFT","AJE"}
	aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
				"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
				"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
				"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as tabelas            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//AFG-PROJETO X SOLIC. DE COMPRAS   
//AFH-PROJETO X SOLIC. AO ARMAZEM   
//AFI-REQUISICOES DO PROJETO        
//AFL-PROJETO X CONTRATO DE PARCERIA
//AFM-PROJETO X ORDENS DE PRODUCAO  
//AFN-PROJETO X N.F. ENTRADA        
//AFP-MARCOS DO PROJETO             
//AFR-PROJETO X DESPESAS FINANCEIRAS
//AFS-PROJETO X N.F. SAIDA          
//AFT-PROJETO X RECEITAS FINANCEIRAS

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("AF8")
If X2_MODO == "C"
	For nx := 1 to Len(aTabelas)
		dbSelectArea("SX2")
		dbSetOrder(1)
		dbSeek(aTabelas[nx])
		If X2_MODO == "C"
			Aadd(aSX3,{aTabelas[nx],"ZZ",aTabelas[nx]+"_MSFIL","C",nTamFilial,0,"Fil.Origem","Fil.Origem","Fil.Origem","Filial Origem do Mov.","Filial Origem do Mov.","Filial Origem do Mov.","@!","","€€€€€€€€€€€€€€ ","","",1,"ƒ€","","","","S","V","","","","","","","","","","","1"})
		EndIf
	Next nx
EndIf

ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])	
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])		
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			IncProc("Atualizando Dicionario de Dados...") 
		EndIf
	EndIf
Next i

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto


Static Function ATUAFG()
Local cTexto	:= ""
Local nProc		:= 0
Local nProcTot:= 0

dbSelectARea("AFG")
If AFG->(FieldPos("AFG_MSFIL")) > 0 
	dbSeek(xFilial())
	ProcRegua(LastRec())	
	While !Eof()		
		IncProc("Analisando AFG ...")
		dbSelectArea("SC1")
		dbSetOrder(1)
		If Empty(AFG->AFG_MSFIL).And. SC1->(dbSeek(xFilial("SC1")+AFG->AFG_NUMSC))
			RecLock("AFG",.F.)
			AFG->AFG_MSFIL := xFilial("SC1")
			MsUnlock()
			nProc++
		EndIf
		nProcTot++
		dbSelectArea("AFG")
		dbSkip()
	End
	cTexto := "Tabela AFG atualizada . "+Str(nProcTot,8,2)+"Resgistros processados . "+Str(nProc,8,2)+" Registros atualizados."+CHR(13)+CHR(10)	
EndIf

Return cTexto

Static Function ATUAFH()
Local cTexto	:= ""
Local nProc		:= 0
Local nProcTot:= 0

dbSelectARea("AFH")
If AFH->(FieldPos("AFH_MSFIL")) > 0 
	dbSeek(xFilial())
	ProcRegua(LastRec())	
	While !Eof()		
		IncProc("Analisando AFH ...")
		dbSelectArea("SCP")
		dbSetOrder(1)
		If Empty(AFH->AFH_MSFIL).And.SCP->(dbSeek(xFilial("SCP")+AFH->AFH_NUMSA))
			RecLock("AFH",.F.)
			AFH->AFH_MSFIL := xFilial("SCP")
			MsUnlock()
			nProc++
		EndIf
		nProcTot++
		dbSelectArea("AFH")
		dbSkip()
	End
	cTexto := "Tabela AFH atualizada . "+Str(nProcTot,8,2)+"Resgistros processados . "+Str(nProc,8,2)+" Registros atualizados."+CHR(13)+CHR(10)	
EndIf

Return cTexto



Static Function ATUAFL()
Local cTexto	:= ""
Local nProc		:= 0
Local nProcTot:= 0

dbSelectARea("AFL")
If AFL->(FieldPos("AFL_MSFIL")) > 0 
	dbSeek(xFilial())
	ProcRegua(LastRec())	
	While !Eof()		
		IncProc("Analisando AFL ...")
		dbSelectArea("SC3")
		dbSetOrder(1)
		If Empty(AFL->AFL_MSFIL).And.SC3->(dbSeek(xFilial("SC3")+AFL->AFL_NUMCP))
			RecLock("AFL",.F.)
			AFL->AFL_MSFIL := xFilial("SC3")
			MsUnlock()
			nProc++
		EndIf
		nProcTot++
		dbSelectArea("AFL")
		dbSkip()
	End
	cTexto := "Tabela AFL atualizada . "+Str(nProcTot,8,2)+"Resgistros processados . "+Str(nProc,8,2)+" Registros atualizados."+CHR(13)+CHR(10)	
EndIf

Return cTexto




Static Function ATUAFM()
Local cTexto	:= ""
Local nProc		:= 0
Local nProcTot:= 0

dbSelectARea("AFM")
If AFM->(FieldPos("AFM_MSFIL")) > 0 
	dbSeek(xFilial())
	ProcRegua(LastRec())	
	While !Eof()		
		IncProc("Analisando AFM ...")
		dbSelectArea("SC2")
		dbSetOrder(1)
		If Empty(AFM->AFM_MSFIL).And.SC2->(dbSeek(xFilial("SC2")+AFM->AFM_NUMOP+AFM->AFM_ITEMOP+AFM->AFM_SEQOP))
			RecLock("AFM",.F.)
			AFM->AFM_MSFIL := xFilial("SC2")
			MsUnlock()
			nProc++
		EndIf
		nProcTot++
		dbSelectArea("AFM")
		dbSkip()
	End
	cTexto := "Tabela AFM atualizada . "+Str(nProcTot,8,2)+"Resgistros processados . "+Str(nProc,8,2)+" Registros atualizados."+CHR(13)+CHR(10)	
EndIf

Return cTexto



Static Function ATUAFN()
Local cTexto	:= ""
Local nProc		:= 0
Local nProcTot:= 0

dbSelectARea("AFN")
If AFN->(FieldPos("AFN_MSFIL")) > 0 
	dbSeek(xFilial())
	ProcRegua(LastRec())	
	While !Eof()		
		IncProc("Analisando AFN ...")
		dbSelectArea("SD1")
		dbSetOrder(1)
		If Empty(AFN->AFN_MSFIL).And.SD1->(dbSeek(xFilial()+AFN->AFN_DOC+AFN->AFN_SERIE+AFN->AFN_FORNECE+AFN->AFN_LOJA+AFN->AFN_COD+AFN->AFN_ITEM))
			RecLock("AFN",.F.)
			AFN->AFN_MSFIL := xFilial("SD1")
			MsUnlock()
			nProc++
		EndIf
		nProcTot++
		dbSelectArea("AFN")
		dbSkip()
	End
	cTexto := "Tabela AFN atualizada . "+Str(nProcTot,8,2)+"Resgistros processados . "+Str(nProc,8,2)+" Registros atualizados."+CHR(13)+CHR(10)	
EndIf

Return cTexto


Static Function ATUAFS()
Local cTexto	:= ""
Local nProc		:= 0
Local nProcTot:= 0

dbSelectARea("AFS")
If AFS->(FieldPos("AFS_MSFIL")) > 0 
	dbSeek(xFilial())
	ProcRegua(LastRec())	
	While !Eof()		
		IncProc("Analisando AFS ...")
		dbSelectArea("SD2")
		dbSetOrder(6)
		If Empty(AFS->AFS_MSFIL).And.SD2->(dbSeek(xFilial("SD2")+AFS->AFS_COD+AFS->AFS_LOCAL+DTOS(AFS->AFS_EMISSA)+AFS->AFS_NUMSEQ))
			RecLock("AFS",.F.)
			AFS->AFS_MSFIL := xFilial("SD2")
			MsUnlock()
			nProc++
		EndIf
		nProcTot++
		dbSelectArea("AFS")
		dbSkip()
	End
	cTexto := "Tabela AFS atualizada . "+Str(nProcTot,8,2)+"Resgistros processados . "+Str(nProc,8,2)+" Registros atualizados."+CHR(13)+CHR(10)	
EndIf

Return cTexto


Static Function ATUAFT()
Local cTexto	:= ""
Local nProc		:= 0
Local nProcTot:= 0

dbSelectARea("AFT")
If AFT->(FieldPos("AFT_MSFIL")) > 0 
	dbSeek(xFilial())
	ProcRegua(LastRec())	
	While !Eof()		
		IncProc("Analisando AFT ...")
		dbSelectArea("SE1")
		dbSetOrder(1)
		If Empty(AFT->AFT_MSFIL).And.SE1->(dbSeek(xFilial("SE1")+AFT->AFT_PREFIXO+AFT->AFT_NUM+AFT->AFT_PARCELA+AFT->AFT_TIPO+AFT->AFT_CLIENT+AFT->AFT_LOJA))
			RecLock("AFT",.F.)
			AFT->AFT_MSFIL := xFilial("SE1")
			MsUnlock()
			nProc++
		EndIf
		nProcTot++
		dbSelectArea("AFT")
		dbSkip()
	End
	cTexto := "Tabela AFT atualizada . "+Str(nProcTot,8,2)+"Resgistros processados . "+Str(nProc,8,2)+" Registros atualizados."+CHR(13)+CHR(10)	
EndIf

Return cTexto



Static Function ATUAJE()
Local cTexto	:= ""
Local nProc		:= 0
Local nProcTot:= 0

dbSelectARea("AJE")
If AJE->(FieldPos("AJE_MSFIL")) > 0 
	dbSeek(xFilial())
	ProcRegua(LastRec())	
	While !Eof()		
		IncProc("Analisando AJE ...")
		dbSelectArea("SE5")
		dbSetOrder(9)
		If Empty(AJE->AJE_MSFIL).And.SE5->(dbSeek(xFilial("SE5")+AJE->AJE_ID))
			RecLock("AJE",.F.)
			AJE->AJE_MSFIL := xFilial("SE5")
			MsUnlock()
			nProc++
		EndIf
		nProcTot++
		dbSelectArea("AJE")
		dbSkip()
	End
	cTexto := "Tabela AJE atualizada . "+Str(nProcTot,8,2)+"Resgistros processados . "+Str(nProc,8,2)+" Registros atualizados."+CHR(13)+CHR(10)	
EndIf

Return cTexto

Static Function ATUAFR()
Local cTexto	:= ""
Local nProc		:= 0
Local nProcTot:= 0

dbSelectARea("AFR")
If AFR->(FieldPos("AFR_MSFIL")) > 0 
	dbSeek(xFilial())
	ProcRegua(LastRec())	
	While !Eof()		
		IncProc("Analisando AFR ...")
		dbSelectArea("SE2")
		dbSetOrder(1)
		If Empty(AFR->AFR_MSFIL).And.SE2->(dbSeek(xFilial("SE2")+AFR->AFR_PREFIXO+AFR->AFR_NUM+AFR->AFR_PARCELA+AFR->AFR_TIPO+AFR->AFR_FORNEC+AFR->AFR_LOJA))
			RecLock("AFR",.F.)
			AFR->AFR_MSFIL := xFilial("SE2")
			MsUnlock()
			nProc++
		EndIf
		nProcTot++
		dbSelectArea("AFR")
		dbSkip()
	End
	cTexto := "Tabela AFR atualizada . "+Str(nProcTot,8,2)+"Resgistros processados . "+Str(nProc,8,2)+" Registros atualizados."+CHR(13)+CHR(10)	
EndIf

Return cTexto

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPPMSFil  ³ Autor ³ Reynaldo Miyashita    ³ Data ³ 18.04.2006±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Desenvolvida a rotina para executar atraves do REMOTE      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_UPPMSFIL - Para execucao a partir do MP8Rmt              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPMS                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPPMSFil()

	UpdFilPMS()
	
Return( .T. )
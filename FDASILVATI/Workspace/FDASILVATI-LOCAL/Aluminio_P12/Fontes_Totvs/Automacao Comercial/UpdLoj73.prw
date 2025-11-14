#INCLUDE "Protheus.ch"
#INCLUDE "UpdLoj73.ch"

#DEFINE X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "  
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€€" 
#DEFINE X3_USADO_OBRIGATO 		"€€€€€€€€€€€€€€ฐ"   
#DEFINE X3_NAOOBRIGAT 			"ม€" 
#DEFINE X3_RESER 				"þภ"  
#DEFINE X3_RESEROBRIG 			"€"  
#DEFINE X3_RESER_NUMERICO 		"๘ว" 
#DEFINE X3_RES					"€€"

Static cRotina		:= "UpdLoj73"
Static nTamDiv		:= 125

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdLoja73  บAutor  ณVendas Clientes       บ Data ณ  04/01/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para ajuste de SX2, SX3, SX6, SX1 e SIX                 บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLOJA e SigaFRT                                             บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
                   
User Function UpdLoj73()

Local lRet			:= .T.

Private oMainWnd
Private aArq  		:= {}
Private aAjUnico	:= {}
Private lSIX		:= .F.

//Desligar refresh no lock do TOP
#IFDEF TOP
	TCInternal(5,'*OFF')
#ENDIF
Set Deleted On
//Interface para viabilizar o emprego da barra de progressao e da funcao Aviso
DEFINE WINDOW oMainWnd FROM 0,0 TO 01,1 TITLE OemToAnsi(STR0001) //"Ajustes de dicionแrio"
ACTIVATE WINDOW oMainWnd ICONIZED ON INIT (lRet := PergProc(),oMainWnd:End())
If 	!lRet
	Return Nil
Endif
Processa({|| ProcAtua()},cRotina,STR0002,.F.) //"Processando ajustes..."

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPergProc   บAutor  ณVendas Clientes       บ Data ณ  04/01/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                               บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PergProc()

Local lRet			:= .T.
Local cMens			:= ""

cMens := STR0003 + CRLF //"Atencao !"
cMens += STR0004 + CRLF //"Esta rotina irแ atualizar os dicionแrios de dados para a utiliza็ใo de "
cMens += STR0113 + CRLF //"novas funcionalidades do SIGALOJA/FRT, referente ao Estorno de Vendas."
cMens += STR0006 + CRLF //"Importante : "
cMens += STR0007 //"1. Nใo devem existir usuแrios utilizando o sistema durante a "
cMens += STR0008 + CRLF //"atualiza็ใo!"
cMens += STR0009 + CRLF //"2. Indices customizados que estejam em conflito com ํndices que "
cMens += STR0010 + CRLF //"serใo criados, se possuirem nickname serใo deslocados, caso "
cMens += STR0011 //"contrแrio serใo sobreescritos."
If Aviso(STR0012,cMens,{STR0013,STR0014},3) # 1 //"Ajustes de dicionแrio-SIGALOJA/FRT"###"Confirmar"###"Cancelar"
	Return !lRet
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAtua   บAutor  ณVendas Clientes       บ Data ณ  12/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes                          บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAtua()

Local lRet			:= .T.
Local aEmp			:= ConectaSM0()
Local ni			:= 0
Local nx			:= 0
Local cLOG			:= ""
Local cLOGArq		:= ""
Local cTipoArq    	:= STR0015 //"Arquivos Texto (*.TXT) |*.txt|"
Local oTela	
Local oMemo
Local oFont

Private nEtapas	:= 7

If Len(aEmp) == 0
	Return Nil
Endif
ProcRegua(1)
IncProc(STR0016) //"Processando ajustes (iniciando)"
//Avaliar os ambientes
For ni := 1 to Len(aEmp)
	RpcSetType(3)
	RpcSetEnv(aEmp[ni][1],aEmp[ni][2])
	RpcClearEnv()	
	OpenSm0Excl()	
Next ni

//Processar as empresas e filiais
For ni := 1 to Len(aEmp)
	RpcSetType(3)
	RpcSetEnv(aEmp[ni][1],aEmp[ni][2]) 
	cLog += Replicate("-",nTamDiv) + CRLF +STR0105+ AllTrim(aEmp[ni][1]) + space(2) + STR0106 + Alltrim(aEmp[ni][2]) +CRLF
	ProcRegua(nEtapas)

	IncProc(STR0107) //"Ajustando o SX1"
	cLOG += ProcAjSX1()
		
	IncProc(STR0017) //"Ajustando o SX2"
	cLOG += ProcAjSX2()
	
	IncProc(STR0018) //"Ajustando o SX3"
	cLOG += ProcAjSX3()


	//Atualizar as estruturas consolidadas
	If Len(aArq) # 0
		__SetX31Mode(.F.)
		For nx := 1 To Len(aArq)
			IncProc(STR0021 + aArq[nx] + "]") //"Atualizando estruturas ["
			If Select(aArq[nx]) > 0
				dbSelectArea(aArq[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArq[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0003,STR0021 + aArq[nx] + STR0022,{STR0023},2) //"Aten็ใo!"###"Ocorreu um erro desconhecido durante a atualiza็ใo da tabela "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cLOG += STR0024 + aArq[nx] + CRLF //"Ocorreu um erro durante a atualizacao da estrutura da tabela : "
			EndIf
			//Caso o arquivo tenha sofrido alteracoes em sua chave unica, executar os procedimentos abaixo para atualizar o indice UNQ
			If aScan(aAjUnico,{|x| AllTrim(x) == AllTrim(aArq[nx])}) # 0
   				TcRefresh(aArq[nx])
                dbSelectArea(aArq[nx])
                (aArq[nx])->(dbSetOrder(1))
                (aArq[nx])->(dbCloseArea())
                dbSelectArea(aArq[nx])
			Endif
		Next nx
	Endif	
	
	aArq := {}
	IncProc(STR0025) //"Ajustando o SIX"
	cLOG += ProcAjSIX()
	//Recriando indices das tabelas atualizadas
	If Len(aArq) # 0 .AND. lSIX
		__SetX31Mode(.F.)
		For nx := 1 To Len(aArq)
			IncProc(STR0026 + aArq[nx] + "]") //"Atualizando estruturas ["
			If Select(aArq[nx]) > 0
				dbSelectArea(aArq[nx])
				(aArq[nx])->(dbCloseArea())
			Endif
			X31UpdTable(aArq[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0003,STR0021 + aArq[nx] + STR0022,{STR0023},2) //"Aten็ใo!"###"Ocorreu um erro desconhecido durante a atualiza็ใo da tabela "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cLOG += STR0024 + aArq[nx] + CRLF //"Ocorreu um erro durante a atualizacao da estrutura da tabela : "
			EndIf			
		Next nX	
	Endif
		
	RpcClearEnv()
	OpenSm0Excl()	
Next ni
RpcSetEnv(aEmp[1][1],aEmp[1][2],,,,,{"SL1"})
cLOG := STR0027 + CRLF + IIf(Empty(cLOG),Replicate("-",nTamDiv) + CRLF + STR0028,cLOG) //"LOG DA ATUALIZAวรO :"###"NENHUM AJUSTE EFETUADO"
DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
DEFINE MSDIALOG oTela TITLE STR0029 FROM 3,0 to 500,658 PIXEL //"Ajustes concluํdos"
@05,05 GET oMemo VAR cLOG MEMO SIZE 320,230 OF oTela PIXEL
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont := oFont
DEFINE SBUTTON  FROM 237,300 TYPE 1 ACTION oTela:End() ENABLE OF oTela PIXEL
DEFINE SBUTTON  FROM 237,265 TYPE 13 ACTION (cArqLOG := cGetFile(cTipoArq,""),IIf(Empty(cArqLOG),.T.,MemoWrite(cArqLOG,cLOG))) ENABLE OF oTela PIXEL
ACTIVATE MSDIALOG oTela CENTER

Return lRet
 /*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAjSX2  บAutor  ณVendas Clientes       บ Data ณ  12/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes no SX2                   บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAjSX2()

Local cRet			:= ""
Local aEstru		:= {}
Local aSX2			:= {}
Local cPath			:= ""
Local ni			:= 0
Local nx			:= 0
Local cAlias		:= ""
Local cEmp			:= ""

If (cPaisLoc == "BRA")
	aEstru	:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO"}
Else
	aEstru	:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO"}
EndIf
dbSelectArea("SX2")
SX2->(dbSetOrder(1))


aAdd(aSX2,{"MBZ",; //X2_CHAVE
			"",; //X2_PATH
			"",;  //X2_ARQUIVO
			"Pagamentos Estornados",; //X2_NOME
			"Pagtos Invertidos",;      //X2_NOMESPA
			"Reversed Payments",;    //X2_NOMEENG
			0,;     //X2_DELET
			"E",;    //X2_MODO
			"N",;   //X2_TTS
			"",;     //X2_ROTINA
			"S",;    //X2_PYE
			"MBZ_FILIAL+MBZ_CUPOM+MBZ_SERIE+MBZ_FORMA+MBZ_PARCEL"})     //X2_UNICO






ProcRegua(Len(aSX2))
SX2->(dbSeek("SL1"))
cPath 	:= SX2->X2_PATH
cEmp	:= Substr(SX2->X2_ARQUIVO,4,5)
For ni := 1 To Len(aSX2)
	IncProc()
	If !Empty(aSX2[ni][1])
		If !SX2->(dbSeek(aSX2[ni,1]))
			If !aSX2[ni,1] $ cAlias
				cAlias += aSX2[ni,1] + "/"
			EndIf
			cRet += "- " + STR0030+ " : " + aSX2[ni][1] + CRLF //"Inclusใo da tabela" 
			RecLock("SX2",.T.)
			For nx := 1 To Len(aSX2[ni])
				If FieldPos(aEstru[nx]) > 0
					FieldPut(FieldPos(aEstru[nx]),aSX2[ni,nx])
				EndIf
			Next nx
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2[ni,1] + cEmp
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next ni
If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0031+ " : " + CRLF + cRet  //"AJUSTES NO SX2"
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAjSX3  บAutor  ณVendas Clientes       บ Data ณ  13/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes no SX3                   บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAjSX3()

Local cRet			:= ""
Local aSX3			:= {}
Local aEstru		:= {}
Local ni			:= 0
Local nx			:= 0
Local cAlias		:= ""
Local cSeq			:= ""
Local aTam          := {}  
Local aHelpSpa 		:= {}
Local aHelpEng 		:= {}
Local aHelpPor		:= {}  
Local cHelpCampo    := ""



aEstru := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
"X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT",;
"X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME","X3_CHKSQL"}

//Tamanho padrao do campo e do grupo de campos
aAdd(aTam,FWGETTAMFILIAL)     //02 #1
aAdd(aTam,RetTamCmp("018","L1_DOC"))     	//02 #1  
aAdd(aTam,RetTamCmp("011","E1_PARCELA"))     //02 #1
aAdd(aTam,RetTamCmp("001","A1_COD"))         //4 Cliente
aAdd(aTam,RetTamCmp("002","A1_LOJA"))        //5 Loja 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMBZ - Pagamentos Estornados  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
  

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC				,X3_DESCSPA				,X3_DESCENG							,X3_PICTURE	   							,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"MBZ"		,"01"		,"MBZ_FILIAL"	,"C"	,aTam[1]	,00			,STR0032		,STR0032		,STR0032		,STR0033	   			,STR0033				,STR0033							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //Filial#Filial do Sistema
aAdd(aSX3,{"MBZ"		,"02"		,"MBZ_CUPOM"	,"C"	,aTam[2]	,00			,STR0034		,STR0034		,STR0034		,STR0035				,STR0035				,STR0035							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"018"		,""			,"S"	,""}) //Cupom#Numero do Cupom Fiscal
aAdd(aSX3,{"MBZ"		,"03"		,"MBZ_SERIE"	,"C"	,03			,00			,STR0036		,STR0036		,STR0036		,STR0037				,STR0037				,STR0037							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""	   		,""			,"S"	,""}) //Serie#Serie do Cupom Fiscal
aAdd(aSX3,{"MBZ"		,"04"		,"MBZ_FORMA"	,"C"	,15			,00			,STR0038		,STR0038		,STR0038		,STR0039				,STR0039				,STR0039							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""	   		,""			,"S"	,""}) //Forma Pagto#Forma de Pagamento
aAdd(aSX3,{"MBZ"		,"05"		,"MBZ_NUM"		,"C"	,06			,00			,STR0040		,STR0040		,STR0040		,STR0041				,STR0041				,STR0041							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""	  		,""			,"S"	,""}) //Num. Orcamto#Numero do Orcamento
aAdd(aSX3,{"MBZ"		,"06"		,"MBZ_VALOR"	,"N"	,16			,02			,STR0042		,STR0042		,STR0042		,STR0043				,STR0043				,STR0043							,"@E 9,999,999,999,999.99 "  			,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""	  		,""			,"S"	,""}) //Valor Parc.#Valor da Parcela
aAdd(aSX3,{"MBZ"		,"07"		,"MBZ_PORTE"	,"C"	,01			,00			,STR0044		,STR0044		,STR0044		,STR0045		   		,STR0045				,STR0045							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Porte#Porte do Titulo
aAdd(aSX3,{"MBZ"		,"08"		,"MBZ_CHEQID"	,"C"	,01			,00			,STR0046		,STR0046		,STR0046		,STR0047				,STR0047				,STR0047							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //ID Cheque#Identificacao do Cheque
aAdd(aSX3,{"MBZ"		,"09"		,"MBZ_NUMCAR"	,"C"	,30			,00			,STR0048		,STR0048		,STR0048		,STR0049				,STR0049				,STR0049							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Num. Cartao#Numero do Cartao
aAdd(aSX3,{"MBZ"		,"10"		,"MBZ_ADMIN"	,"C"	,20			,00			,STR0050		,STR0050		,STR0050		,STR0051				,STR0051				,STR0051							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Administrad.#Administradora do Cartao
aAdd(aSX3,{"MBZ"		,"11"		,"MBZ_AGENCI"	,"C"	,08			,00			,STR0052		,STR0052		,STR0052		,STR0052				,STR0052				,STR0052							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Agencia#Agencia
aAdd(aSX3,{"MBZ"		,"12"		,"MBZ_CONTA"	,"C"	,20			,00			,STR0053		,STR0053		,STR0053		,STR0054				,STR0054				,STR0054							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Conta#Conta do Cheque
aAdd(aSX3,{"MBZ"		,"13"		,"MBZ_COMP"		,"C"	,03			,00			,STR0055		,STR0055		,STR0055		,STR0055				,STR0055				,STR0055							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Compensacao#Compensacao
aAdd(aSX3,{"MBZ"		,"14"		,"MBZ_DOCTEF"	,"C"	,09			,00			,STR0056		,STR0056		,STR0056		,STR0057				,STR0057				,STR0057							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Document.TEF#Numero do Documento TEF
aAdd(aSX3,{"MBZ"		,"15"		,"MBZ_FORMID"	,"C"	,01			,00			,STR0058		,STR0058		,STR0058		,STR0059				,STR0059				,STR0059							,""										,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //ID Cartao#Identific. Cartao
aAdd(aSX3,{"MBZ"		,"16"		,"MBZ_ESTORN"	,"C"	,01			,00			,STR0060		,STR0060		,STR0060		,STR0061				,STR0061				,STR0061							,"@!" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Pagto Estorn#Pagamento Estornado
aAdd(aSX3,{"MBZ"		,"17"		,"MBZ_NSUTEF"	,"C"	,12			,00			,STR0062		,STR0062		,STR0062		,STR0062				,STR0062				,STR0062							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //NSU TEF#NSU TEF
aAdd(aSX3,{"MBZ"		,"18"		,"MBZ_DOCCAN"	,"C"	,09			,00			,STR0063 		,STR0063		,STR0063		,STR0064				,STR0064				,STR0064							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Doc.Canc.TEF#Documento Cancelado TEF
aAdd(aSX3,{"MBZ"		,"19"		,"MBZ_HORCAN"	,"C"	,06			,00			,STR0065		,STR0065		,STR0065		,STR0066				,STR0066				,STR0066							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Hor.Canc.TEF#Hora do Cancelamento TEF
aAdd(aSX3,{"MBZ"		,"20"		,"MBZ_REG"		,"N"	,17			,00			,STR0067		,STR0067		,STR0067		,STR0068				,STR0068				,STR0068  							,""										,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Recno SL4#Numero do Registro do SL4
aAdd(aSX3,{"MBZ"		,"21"		,"MBZ_OPERA"	,"C"	,03			,00			,STR0069		,STR0069		,STR0069		,STR0070				,STR0070				,STR0070							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Caixa Estorn#Caixa do Estorno
aAdd(aSX3,{"MBZ"		,"22"		,"MBZ_SITUA"	,"C"	,02			,00			,STR0071		,STR0071		,STR0071		,STR0072				,STR0072				,STR0072							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Situacao#Situacao da Integracao
aAdd(aSX3,{"MBZ"		,"23"		,"MBZ_PARCEL"	,"C"	,aTam[3]	,00			,STR0073		,STR0073		,STR0073		,STR0074				,STR0074				,STR0074							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"011"		,""			,"S"	,""}) //Parcela#Parcela do Titulo
aAdd(aSX3,{"MBZ"		,"24"		,"MBZ_MOEDA"	,"N"	,02			,00			,STR0075		,STR0075		,STR0075		,STR0076				,STR0076				,STR0076							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Moeda#Moeda da Fatura
aAdd(aSX3,{"MBZ"		,"25"		,"MBZ_DTCAN"	,"C"	,08			,00			,STR0077		,STR0077		,STR0077		,STR0078				,STR0078				,STR0078							,"" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //Dat.Canc.TEF#Data do Cancelamento TEF
aAdd(aSX3,{"MBZ"		,"26"		,"MBZ_CLIENT"	,"C"	,aTam[4]	,00			,STR0109		,STR0109		,STR0109		,STR0111				,STR0111 				,STR0111							,"@!" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"001"		,""			,"S"	,""}) //Cliente#Cliente para estorno
aAdd(aSX3,{"MBZ"		,"27"		,"MBZ_LOJA"		,"C"	,aTam[5]	,00			,STR0110		,STR0110		,STR0110		,STR0112				,STR0112				,STR0112							,"@!" 									,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"002"		,""			,"S"	,""}) //Loja#Loja para estorno


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSL1 - Orcamento  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE		,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"SL1"		,"ZZ"		,"L1_STATUES"	,"C"	,001		,00			,STR0079		,STR0079		,STR0079		,STR0080					,STR0080					,STR0080					,"@!"  			,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Stat.Estorno"###"Status do Estorno"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSLQ - Orcamento  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
aAdd(aSX3,{"SLQ"		,"ZZ"		,"LQ_STATUES"	,"C"	,001		,00			,STR0079		,STR0079		,STR0079		,STR0080					,STR0080					,STR0080					,"@!"  			,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Stat.Estorno"###"Status do Estorno"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSL4 - Condicao Negociada     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู   
aAdd(aSX3,{"SL4"		,"ZZ"		,"L4_ESTORN"	,"C"	,001		,00			,STR0081		,STR0081		,STR0081		,STR0082					,STR0082					,STR0082					,"@!"  			,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Pagto Estorn"###"Pagamento Estornado"   
aAdd(aSX3,{"SL4"		,"ZZ"		,"L4_OPERAES"	,"C"	,003		,00			,STR0070		,STR0070		,STR0070		,STR0070					,STR0070					,STR0070					,""  			,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Caixa Estorn"###"Caixa Estorno"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSD1 - Itens NF Entrada       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aSX3,{"SD1"		,"ZZ"		,"D1_OPERADO"	,"C"	,003	,00			,STR0083		,STR0083		,STR0083		,STR0084					,STR0084					,STR0084					,"@!"  			,""								,X3_USADO_EMUSO	,	""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Pagto Estorn"###"Pagamento Estornado"

aHelpSpa :=  aHelpEng := aHelpPor := FormataHelp(STR0100)   //"A venda associada a este cupom foi estornada."   
PutHelp("PCUPESTORN"	,aHelpPor,aHelpEng,aHelpSpa,.T.)    

cHelpCampo :=  "- " + STR0104 + " : " + "CUPESTORN" + CRLF //"Inclusใo/Alter็ใo do Help" 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcessamento de Help de campos   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For ni := 1 To Len(aSX3)
	If !Empty(aSX3[ni][3]) .and. !Empty(aSX3[ni][10])  
		aHelpSpa := aHelpEng := aHelpPor := FormataHelp(aSX3[ni][10]) //Descri็ใo do campo  
		PutHelp("P"+AllTrim(aSX3[ni][3]),aHelpPor,aHelpEng,aHelpSpa,.T.)    
		cHelpCampo := cHelpCampo +  "- " + STR0104 + " : " + aSX3[ni][3] + CRLF //"Inclusใo/Alter็ใo do Help" 
	Endif
Next nI
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcessamento dos campos no SX3   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua(Len(aSX3))
dbSelectArea("SX3")
SX3->(dbSetOrder(2))
For ni := 1 To Len(aSX3)
	IncProc()
	If !Empty(aSX3[ni][1])
		SX3->(dbSetOrder(2))
		If !SX3->(dbSeek(aSX3[ni,3]))
			cRet += STR0085 + aSX3[ni][3] + CRLF //"- Inclusใo do campo : "
			cAliasAtu	:= ""
			If !aSX3[ni,1] $ cAlias .AND. aScan(aArq,{|x| AllTrim(x) == AllTrim(aSX3[ni,1])}) == 0
				cAlias += aSX3[ni,1] + "/"
				aAdd(aArq,aSX3[ni,1])
			Endif
			cSeq := ProxSX3(aSX3[ni][1],aSX3[ni][3])	//Sequencia da ordem
			RecLock("SX3",.T.)
			For nx := 1 To Len(aSX3[ni])
				If nx == 2	//Ordem
					FieldPut(FieldPos(aEstru[nx]),cSeq)
				Elseif SX3->(FieldPos(aEstru[nx])) > 0
					FieldPut(FieldPos(aEstru[nx]),aSX3[ni,nx])
				Endif
			Next nx
			dbCommit()
			MsUnLock()
		Endif
	Endif
Next ni
If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0086 + CRLF + cRet //"AJUSTES NO SX3 : "
Endif


cRet := Replicate("-",nTamDiv) + CRLF + STR0103 + " : " +  CRLF+ ;//"AJUSTES NO CADASTRO DE HELP"
	  cHelpCampo+;	
	  cRet   

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAjSIX  บAutor  ณVendas Clientes       บ Data ณ  12/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes no SIX                   บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAjSIX()

Local cRet			:= ""
Local aSIX			:= {}
Local aEstru		:= {}
Local ni			:= 0
Local nx			:= 0
Local lNovo			:= .T.
Local cAlias		:= ""
Local nPos			:= 0
Local cArq			:= ""

aEstru := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}


//			INDICE	,ORDEM	,CHAVE																							,DESCRICAO		,DESCSPA		,DESCENG	,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"MBZ"	,"1"	,"MBZ_FILIAL+MBZ_CUPOM+MBZ_SERIE+MBZ_PARCEL"													,STR0092		,STR0092	   	,STR0092	,"S"	,""	,""			,"S"}) //"Cupom + Serie + Forma + Parcela"
aAdd(aSIX,{"MBZ"	,"2"	,"MBZ_FILIAL+MBZ_SITUA+MBZ_CUPOM+MBZ_SERIE"														,STR0093		,STR0093   		,STR0093	,"S"	,""	,""			,"S"}) //"Situacao + Cupom + Serie"

ProcRegua(Len(aSIX))
dbSelectArea("SIX")
SIX->(dbSetOrder(1))
For ni := 1 To Len(aSIX)
	IncProc()
	If !Empty(aSIX[ni,1])
		If !SIX->(dbSeek(aSIX[ni,1] + aSIX[ni,2]))
			lNovo := .T.
		Else

			lNovo := .F.

		Endif
		//Caso seja um novo indice e/ou a chave de indice esteja diferente
		If lNovo .OR. Upper(AllTrim(SIX->CHAVE)) # Upper(Alltrim(aSIX[ni,3]))
			lSIX := .T.
			cRet += IIf(lNovo,STR0094,STR0095) + aSIX[ni][1] + " (" + aSIX[ni][2] + ") " + aSIX[ni][3] + CRLF //"- Inclusใo do ํndice : "###"- Altera็ใo do ํndice : "
			If !aSIX[ni,1] $ cAlias .AND. aScan(aArq,{|x| AllTrim(x) == AllTrim(aSIX[ni][1])}) == 0
				cAlias += aSIX[ni,1] + "/"
				aAdd(aArq,aSIX[ni,1])
			Endif
			RecLock("SIX",lNovo)
			For nx := 1 To Len(aEstru)
				If (nPos := SIX->(FieldPos(aEstru[nx]))) # 0
					SIX->(FieldPut(nPos,aSIX[ni][nx]))
				Endif
			Next nx
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next ni
//Apagando os indices atualizados para recria-los posteriormente
cAlias := ""
For ni := 1 To Len(aArq)
	If SX2->(dbSeek(aArq[ni])) .AND. !aArq[ni] $ cAlias
		cAlias	+=	aArq[ni] + "/"
		cArq := AllTrim(SX2->X2_PATH) + AllTrim(SX2->X2_ARQUIVO)
		If Select(aArq[ni]) > 0
			(aArq[ni])->(dbCloseArea())
		EndIf
		ChkFile(aArq[ni],.T.)
		dbSelectArea(aArq[ni])
		//Dropar os indices
		X31IndErase(aArq[ni], cArq, __cRDD)
		(aArq[ni])->(dbCloseArea())
	EndIf
Next ni
If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0096 + CRLF + cRet //"AJUSTES NO SIX : "
Endif

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณConectaSM0 บAutor  ณVendas Clientes       บ Data ณ  12/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para conectar em modo exclusivo o SIGAMAT.EMP           บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ConectaSM0()

Local aRet			:= {}
Local cArq			:= "SIGAMAT.EMP"
Local cArqInd		:= "SIGAMAT.IND"
Local nTenta		:= 0
Local lOk			:= .F.
Local lFWLoadSM0	:= FindFunction("FWLoadSM0")
Local lFWCodFilSM0 	:= FindFunction("FWCodFil")
	
Static nTentativas	:= 10
Static nIntervalo	:= 1000

Do While nTenta <= nTentativas
	dbUseArea(.T.,,cArq,"SM0",.T.,.F.) 
	If Select("SM0") # 0
		SM0->(dbSetIndex(cArqInd))
		SM0->(dbGoTop())
		lOk := .T.
		Exit
	Endif
	Sleep(nIntervalo)
EndDo
If !lOk
	MsgAlert(STR0097 + CRLF + STR0098,cRotina) //"O arquivo de empresas nใo pode ser aberta em modo exclusivo!"###"Processo de atualiza็ใo cancelado!"
	Break
Endif
If lFWLoadSM0
	aRet := FWLoadSM0()
Else
	Do While !SM0->(Eof())
		aAdd(aRet,{SM0->M0_CODIGO,IIf(lFWCodFilSM0,FWGETCODFILIAL,SM0->M0_CODFIL),"","","",SM0->M0_NOME,SM0->M0_FILIAL})
		SM0->(dbSkip())
	EndDo
Endif
SM0->(dbGoTop())

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ ProxSX3  ณ Autor ณ                       ณ Data ณ 23/05/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Retorna a pr๓xima ordem disponivel no SX3 para o ALIAS     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProxSX3(cAlias,cCpo)
Local aArea 		:= GetArea()
Local aAreaSX3 		:= SX3->(GetArea())
Local nOrdem		:= 0
Local nPosOrdem		:= 0

Static aOrdem		:= {}

Default cCpo		:= ""

If !Empty(cCpo)
	SX3->(DbSetOrder(2))
	If SX3->(MsSeek(cCpo))
		nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
	Endif
Endif
If Empty(cCpo) .OR. nOrdem == 0
	If (nPosOrdem := aScan(aOrdem, {|aLinha| aLinha[1] == cAlias})) == 0
		SX3->(dbSetOrder(1))
		SX3->(MsSeek(cAlias))
		While !SX3->(Eof()) .AND. SX3->X3_ARQUIVO == cAlias
			nOrdem++
			SX3->(dbSkip())
		EndDo
		nOrdem++
		aAdd(aOrdem,{cAlias,nOrdem})
	Else
    	aOrdem[nPosOrdem][2]++
		nOrdem := aOrdem[nPosOrdem][2]
    Endif
Endif
RestArea(aAreaSX3)
RestArea(aArea)

Return RetAsc(Str(nOrdem),2,.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetTamCmp  บAutor  ณVendas Clientes       บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para retornar o tamanho padrao de um determinado campo  บฑฑ
ฑฑบ          ณpesquisando o seu tamanho na tabela de grupo de campos.        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function RetTamCmp(cGrupo,cCampo,nTamPad)

Local aAreaSXG		:= SXG->(GetArea())
Local nTam			:= 0

Default nTamPad	:= TamSX3(cCampo)[1]

If Empty(cGrupo) .OR. Empty(cCampo) .OR. Empty(nTamPad)
	Return nTam
Endif
dbSelectArea("SXG")
SXG->(dbSetOrder(1))
If SXG->(dbSeek(cGrupo))
	If SXG->XG_SIZE < nTamPad
		nTam := nTamPad
	Else
		nTam := SXG->XG_SIZE
	Endif
Else
	nTam := nTamPad
Endif
RestArea(aAreaSXG)

Return nTam
                    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFormataHelpบAutor  ณVendas Clientes       บ Data ณ  13/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para formatar uma string em uma array respeitando       บฑฑ
ฑฑบ          ณum tamanho maximo para visualizacao de help de campo           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FormataHelp(cTexto,nLimite)

Local aRet			:= {}
Local ni			:= 0
Local nTam			:= 0
Local nCont			:= 1
Local nPos			:= 0
Local cVogais		:= "AEIOUมษอำฺยสฮิÛภศฬาูรีฤหฯึÜ"
Local cConsoa		:= "BCDFGHJKLMNPQRSTVXWYZวั"
Local cPontua		:= "(){}[]:.,;"
Local cNum			:= "0123456789"
Local cEspaco		:= " " + Chr(13) + Chr(10)
Local lPontua 		:= .F.
Local lUltVog		:= .F.
Local lEncVoc		:= .F.
Local lEncCon		:= .F.
Local lTritongo 	:= .F.
Local lEspaco		:= .F.
Local lConEsp		:= .F.
Local lPalDuas		:= .F.
Local lPalTres		:= .F.

Default cTexto 	:= ""
Default nLimite	:= 35

If Empty(cTexto)
	Return aRet
Endif
cTexto	:= AllTrim(cTexto)
nTam 	:= Len(cTexto)
aRet	:= Array(1)
nPos	:= Len(aRet)
If nTam > nLimite
	aRet[nPos] := ""
	For ni := 1 to nTam 
		If ni > 1
			lPontua := Upper(Substr(cTexto,ni,1)) $ (cPontua + cNum)
			lUltVog	:= Upper(Right(aRet[nPos],1)) $ cVogais
			lEncVoc	:= Upper(Substr(cTexto,ni,1)) $ cVogais .AND. lUltVog
			lEncCon	:= Upper(Substr(cTexto,ni,1)) $ cConsoa .AND. Upper(Substr(cTexto,ni + 1,1)) $ cConsoa
			If lEncCon
				If Upper(Substr(cTexto,ni + 2,1)) $ "LR"
					lTritongo := .T.
				Else
					lTritongo := .F.
				Endif
			Else
				lTritongo := .F.
			Endif
			lEspaco	:= Upper(Substr(cTexto,ni,1)) $ cEspaco
			lConEsp	:= Upper(Substr(cTexto,ni,1)) $ cConsoa .AND. Upper(Substr(cTexto,ni + 1,1)) $ cEspaco 
			//Palavra duas letras, que nao deve ser quebrada
			If ni > 2
				lPalDuas := Upper(Substr(cTexto,ni - 2,1)) $ cEspaco .AND. Upper(Substr(cTexto,ni,1)) $ (cConsoa + cVogais) .AND. ;
					Upper(Substr(cTexto,ni + 2,1)) $ (cEspaco + cPontua)
			Else
				lPalDuas := .F.
			Endif			
			//Palavra tres letras, que nao deve ser quebrada
			If !lPalDuas .AND. ni > 2
				lPalTres := Upper(Substr(cTexto,ni - 2,1)) $ cEspaco .AND. Upper(Substr(cTexto,ni,1)) $ (cConsoa + cVogais) .AND. ;
					Upper(Substr(cTexto,ni + 1,1)) $ (cConsoa + cVogais) .AND. Upper(Substr(cTexto,ni + 2,1)) $ (cEspaco + cPontua)
			Else
				lPalTres := .F.
			Endif
			If nCont > nLimite .AND. ((!lPontua .AND. lUltVog .AND. !lEncVoc .AND. (!lEncCon .OR. lTritongo) .AND. !lConEsp .AND. !lPalDuas .AND. !lPalTres) .OR. (lEspaco))
				nCont := 0
				//Se nao for o ultimo caracter
				If ni < nTam
					//Se o caracter processado for uma consoante ou vogal e nao for um tritongo inserir o separador
					If Upper(Substr(cTexto,ni,1)) $ (cVogais + cConsoa)
						If lTritongo
							aRet[nPos] += Substr(cTexto,ni,1) + "-"
						Else
							aRet[nPos] += "-"
						Endif
					Endif
				Endif
				aAdd(aRet,"")
				nPos := Len(aRet)
			Else
				//Negar o tritongo, pois nao havera necessidade de quebra e a letra precisa ser adicionada
				lTritongo := .F.
			Endif
		Endif
		If !lTritongo
			aRet[nPos] += Substr(cTexto,ni,1)
		Endif
		nCont++
	Next ni
	For ni := 1 to Len(aRet)
		aRet[ni] := LTrim(aRet[ni])
	Next ni	
Else
	aRet[nPos] := cTexto
Endif

Return aRet   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAjSX1  บAutor  ณVendas Clientes       บ Data ณ  10/12/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes no SX1                   บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAjSX1()

Local aSX1   			:= {}
Local aEstru			:= {}
Local ni      			:= 0
Local nx      			:= 0
Local lSX1	 			:= .F.
Local cRet				:= ""    
Local nTamGrupo         := 0
Local nTamOrdem         := 0

 

aEstru := { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA"	,"X1_PERENG"}


//			"X1_GRUPO"  ,"X1_ORDEM"	,"X1_PERGUNT"	,"X1_PERSPA"	,"X1_PERENG" 
aAdd(aSX1, {"LJR780"	,"09"		,STR0099		,STR0099		,STR0099		}) //"Cons. Devolucoes/Estornos ?"###"Cons. Devolucoes/Estornos ?"###"Cons. Devolucoes/Estornos ?"




ProcRegua(Len(aSX1))
dbSelectArea("SX1")
SX1->(DbGoTop())
nTamGrupo := Len(SX1->X1_GRUPO)
nTamOrdem := Len(SX1->X1_ORDEM)
SX1->(dbSetOrder(1))

For ni := 1 To Len(aSX1)
	If !Empty(aSX1[ni][1])
		If SX1->(dbSeek(PadR(aSX1[ni,1], nTamGrupo) + PadR(aSX1[ni,2],nTamOrdem)))
			lSX1 := .T.
			cRet += "- " + STR0101 + ":" + aSX1[ni][1] + " " + aSX1[ni][2] + " " + aSX1[ni][3] + CRLF //"Altera็ใo da pergunta"
			RecLock("SX1",.F.)
			For nx := 3 To Len(aSX1[ni]) //Alterado para atualizar somente a apatir do campo 3
				If !Empty(FieldName(FieldPos(aEstru[nx])))
					FieldPut(FieldPos(aEstru[nx]),aSX1[ni,nx])
				EndIf
			Next nx
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next ni
If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF +STR0102 + " : " + CRLF + cRet  //AJUSTES NO SX1
Endif       

Return cRet

/*

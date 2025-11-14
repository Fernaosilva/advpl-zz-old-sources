#INCLUDE "Protheus.ch"
#INCLUDE "UPDLOJ98.ch"

#DEFINE X3_USADO_EMUSO 			"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€€" 
#DEFINE X3_USADO_OBRIGATO 		"€€€€€€€€€€€€€€ฐ"   
#DEFINE X3_NAOOBRIGAT 			"ม€" 
#DEFINE X3_RESER 				"þภ"  
#DEFINE X3_RESEROBRIG 			"€"  
#DEFINE X3_RESER_NUMERICO 		"๘ว" 
#DEFINE X3_RES					"€€"
#DEFINE X3_OBRIGAT				"€"

Static cRotina		   		:= "UpdLoj98"
Static nTamDiv		  		:= 125

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdLoja98  บAutor  ณVendas Clientes       บ Data ณ  22/02/12   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para ajuste de SX3,SX6                                  บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGALOJA/SIGAFRT/SIGAFAT	                                     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPDLOJ98()
Local lRet				:= .T.
Local lSIX				:= .F.
Local aAjUnico			:= {}
Local aArq  			:= {}

Private oMainWnd

//Desligar refresh no lock do TOP
#IFDEF TOP
	TCInternal(5,"*OFF")
#ENDIF
Set Deleted On
//Interface para viabilizar o emprego da barra de progressao e da funcao Aviso
DEFINE WINDOW oMainWnd FROM 000,000 TO 001,001 TITLE OemToAnsi(STR0001)  //"Ajustes de dicionแrio"
ACTIVATE WINDOW oMainWnd ICONIZED ON INIT (lRet := PergProc(),oMainWnd:End())
If 	!lRet
	Return Nil
Endif
Processa({|| ProcAtua(@aArq,@aAjUnico,@lSIX)},cRotina,STR0002,.F.)  //"Processando ajustes..."

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPergProc   บAutor  ณVendas Clientes       บ Data ณ  22/02/12   บฑฑ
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
Local lRet				:= .T.
Local cMens				:= ""

cMens := STR0003 + CRLF //"Aten็ใo!"
cMens += STR0004 + CRLF //"Esta rotina irแ atualizar os dicionแrios de dados para a utiliza็ใo de "
cMens += STR0005 + CRLF //"RPS - Recibo Provis๓rio de Servi็o."
cMens += STR0006 + CRLF  //"Importante : "
cMens += STR0007 //"1. Nใo devem existir usuแrios utilizando o sistema durante a "
cMens += STR0008 + CRLF  //"atualiza็ใo!"
cMens += STR0009 + CRLF  //"2. Indices customizados que estejam em conflito com ํndices que "
cMens += STR0010 + CRLF  //"serใo criados, se possuirem nickname serใo deslocados, caso "
cMens += STR0011  //"contrแrio serใo sobreescritos."
If Aviso( STR0012 ,cMens,{STR0013,STR0014},3) # 1 //"Ajustes de dicionแrio: SIGALOJA/SIGAFRT/SIGAFAT"###"Confirmar"###"Cancelar" 
	Return !lRet
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAtua   บAutor  ณVendas Clientes       บ Data ณ 22/02/12    บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes                          บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAtua(aArq,aAjUnico,lSIX)

Local lRet				:= .T.
Local aEmp				:= ConectaSM0()
Local ni				:= 0
Local nx				:= 0
Local cLOG				:= ""
Local cLOGArq			:= ""
Local cTipoArq    		:= STR0015 //"Arquivos Texto (*.TXT) |*.txt|"
Local oTela	
Local oMemo
Local oFont
Local nEtapas			:= 7
Local aCampos			:= {}
Local aCamposBrw		:= {}
Local cAlias			:= "TRB"
Local cArqTrab			:= ""
Local cArqTrab02		:= ""
Local nOpca				:= 0
Local lInverte			:= .F.
Local cMarca			:= ""
Local aAreaSM0			:= {}
Local oDlg
Local oEtq01

Default aArq			:= {}
Default aAjUnico        := {}
Default lSIX            := .T.

If Len(aEmp) == 0
	Return Nil
Endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTela de selecao de empresas  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAreaSM0 := SM0->(GetArea())
aEmp := Array(0)
SM0->(DbGoTop())
RpcSetType(3) //Nao consome licenca
RpcSetEnv(SM0->M0_CODIGO,SM0->M0_CODFIL)
RpcClearEnv()	
OpenSm0Excl()
FechaArqT(cAlias)
cMarca := "2e"
//Estrutura do arquivo
aAdd(aCampos,{"SEL","C",2,0})
aAdd(aCampos,{"CODIGO","C",Len(SM0->M0_CODIGO),0})
aAdd(aCampos,{"FILIAL","C",Len(SM0->M0_CODFIL),0})
aAdd(aCampos,{"NOME","C",Len(SM0->M0_NOME),0})
//Campos para o browse
aAdd(aCamposBrw,{"SEL",,"",""})
aAdd(aCamposBrw,{"CODIGO",,STR0016,"@!"}) 	//"Codigo"
aAdd(aCamposBrw,{"FILIAL",,STR0017,"@!"})	//"Filial"
aAdd(aCamposBrw,{"NOME"	 ,,STR0018,"@!"})	//"Nome"
//Montando e indexando o arquivo temporario
cArqTrab := CriaTrab(aCampos,.T.)
DbUseArea(.T.,,cArqTrab,cAlias,Nil,.F.)
cArqTrab := CriaTrab(Nil,.F.)
IndRegua(cAlias,cArqTrab,"CODIGO+FILIAL",,.F.,"",STR0019) 	//"Processando"
While !SM0->(Eof())
	If aScan(aEmp,{|x| x == SM0->M0_CODIGO}) == 0
		RecLock(cAlias,.T.)
		(cAlias)->SEL 		:= Space(Len((cAlias)->SEL))
		(cAlias)->CODIGO 	:= SM0->M0_CODIGO
		(cAlias)->FILIAL 	:= SM0->M0_CODFIL
		(cAlias)->NOME 		:= SM0->M0_NOME
		aAdd(aEmp,SM0->M0_CODIGO)
		MsUnlock(cAlias) 
	Endif
	SM0->(DbSkip())
End   
aEmp := Array(0)
(cAlias)->(DGoTop())       
RestArea(aAreaSM0)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMontando a tela para selecao de empresas.  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlg := tDialog():New(200,200,500,600,STR0020,,,,,CLR_WHITE,CLR_WHITE,,,.T.) //"Empresas"
oEtq01 := tSay():New(003,003,{||STR0021},oDlg,,,,,,.T.,CLR_BLACK,CLR_WHITE,200,20) //"Selecione as empresas desejadas :"
oMarca := MsSelect():New(cAlias,"SEL",,aCamposBrw,@lInverte,@cMarca,{13,03,135,198})
oMarca:oBrowse:lCanAllmark := .T.
oMarca:oBrowse:lHasMark = .T.
oMarca:bAval := {||	InverteSel(cAlias,1,cMarca),oMarca:oBrowse:Refresh(.T.)}
oMarca:oBrowse:bAllMark := {|| InverteSel(cAlias,2,cMarca),oMarca:oBrowse:Refresh(.T.)}
oMarca:oBrowse:Align := CONTROL_ALIGN_NONE
Define SButton From 138,003 Type 1 Enable Of oDlg Action (nOpca := 1, oDlg:End())
Define SButton From 138,033 Type 2 Enable Of oDlg Action (nOpca := 2, oDlg:End())
oDlg:Activate(,,,.T.,Nil)
If nOpca # 1
	MsgAlert(STR0022) //"Opera็ใo cancelada!"
	FechaArqT(cAlias)
	Return Nil
Endif
(cAlias)->(DbGoTop())
While !(cAlias)->(Eof())
	If IsMark("SEL",cMarca)
		aCampos := Array(0)
		For ni := 2 to FCount()
			aAdd(aCampos,(cAlias)->(FieldGet(ni)))
		Next ni         
		aAdd(aCampos,.F.)
		aAdd(aEmp,aCampos)
	Endif
	(cAlias)->(DbSkip())
End               
FechaArqT(cAlias)
If Len(aEmp) == 0
	MsgAlert(STR0022) //"Opera็ใo cancelada!"
	Return Nil
Endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcessamento dos ajustes  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua(1)
IncProc(STR0023) //"Processando ajustes (iniciando)"
//Avaliar os ambientes
For ni := 1 to Len(aEmp)
	RpcSetType(3)
	RpcSetEnv(aEmp[ni][1],aEmp[ni][2])
	RpcClearEnv()
	OpenSm0Excl()	
Next ni
If cPaisLoc <>"BRA"
	MsgAlert(STR0024,cRotina)  //"Esta rotina destina-se somente para a localidade Brasil."
	Return Nil
Endif
//Processar as empresas e filiais
For ni := 1 to Len(aEmp)
	RpcSetType(3)
	RpcSetEnv(aEmp[ni][1],aEmp[ni][2])
	ProcRegua(nEtapas)                                        

	IncProc(STR0025 + " SX3")  //"Ajustando"### SX3
	cLOG += ProcAjSX3(@aArq)

	IncProc(STR0025 + " SX6")  //"Ajustando"### SX6"
	cLOG += ProcAjSX6()

	//Atualizar as estruturas consolidadas
	If Len(aArq) # 0
		__SetX31Mode(.F.)
		For nx := 1 To Len(aArq)
			IncProc(STR0026 + " [" + aArq[nx] + "]")  //"Atualizando estruturas"### [ ]
			If Select(aArq[nx]) > 0
				DbSelectArea(aArq[nx])
				DbCloseArea()
			EndIf
			X31UpdTable(aArq[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0003,STR0027 + aArq[nx] + ". " + STR0028,{STR0029},2) //"Aten็ใo!"###"Ocorreu um erro desconhecido durante a atualiza็ใo da tabela "###". "Verifique a integridade do dicionแrio e da tabela."###"Continuar"
				cLOG += STR0030 + aArq[nx] + CRLF  //"Ocorreu um erro durante a atualiza็ใo da estrutura da tabela: "
			EndIf
			//Caso o arquivo tenha sofrido alteracoes em sua chave unica, executar os procedimentos abaixo para atualizar o indice UNQ
			If aScan(aAjUnico,{|x| AllTrim(x) == AllTrim(aArq[nx])}) # 0
   				TcRefresh(aArq[nx])
                DbSelectArea(aArq[nx])
                (aArq[nx])->(DbSetOrder(1))
                (aArq[nx])->(DbCloseArea())
                DbSelectArea(aArq[nx])
			Endif
		Next nx
	Endif	
	aArq := {}
	IncProc()
	
	//Recriando indices das tabelas atualizadas
	If Len(aArq) # 0 .AND. lSIX
		__SetX31Mode(.F.)
		For nx := 1 To Len(aArq)
			IncProc(STR0026 + " [" + aArq[nx] + "]")  //"Atualizando estruturas"### [ ]
			If Select(aArq[nx]) > 0
				DbSelectArea(aArq[nx])
				(aArq[nx])->(DbCloseArea())
			Endif
			X31UpdTable(aArq[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0003,STR0027 + aArq[nx] + ". " + STR0028,{STR0029},2) //"Aten็ใo!"###"Ocorreu um erro desconhecido durante a atualiza็ใo da tabela "###". "Verifique a integridade do dicionแrio e da tabela."###"Continuar"
				cLOG += STR0030 + aArq[nx] + CRLF  //"Ocorreu um erro durante a atualiza็ใo da estrutura da tabela: "
			EndIf			
		Next nX	
	Endif
	RpcClearEnv()
	OpenSm0Excl()	
Next ni
RpcSetEnv(aEmp[1][1],aEmp[1][2],,,,,{"SL1"})
cLOG := STR0031 + CRLF + IIf(Empty(cLOG),Replicate("-",nTamDiv) + CRLF + STR0032,cLOG) //"LOG DA ATUALIZAวรO :"###"NENHUM AJUSTE EFETUADO"
DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
DEFINE MSDIALOG oTela TITLE STR0033 FROM 3,0 to 500,658 PIXEL //"Ajustes concluํdos"
@05,05 GET oMemo VAR cLOG MEMO SIZE 320,230 OF oTela PIXEL
oMemo:bRClicked := {|| AllwaysTrue()}
oMemo:oFont := oFont
DEFINE SBUTTON  FROM 237,300 TYPE 1 ACTION oTela:End() ENABLE OF oTela PIXEL
DEFINE SBUTTON  FROM 237,265 TYPE 13 ACTION (cArqLOG := cGetFile(cTipoArq,""),IIf(Empty(cArqLOG),.T.,MemoWrite(cArqLOG,cLOG))) ENABLE OF oTela PIXEL
ACTIVATE MSDIALOG oTela CENTER

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAjSX3  บAutor  ณVendas Clientes       บ Data ณ  22/02/12   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes no SX3                   บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAjSX3(aArq)

Local cRet				:= ""
Local aSX3				:= {}
Local aEstru			:= {}
Local ni				:= 0
Local nx				:= 0
Local cAlias			:= ""
Local cSeq				:= ""
Local aHelpPor 			:= {}
Local aHelpEng 			:= {}
Local aHelpSpa			:= {}
Local nTamFil			:= IIf(FindFunction("FWSIZEFILIAL"),FWSizeFilial(),2)
Local aTam				:= {}
Local nTamDoc   		:= TamSX3("L1_DOC")[1]
Local nTamSerie   		:= TamSX3("L1_SERIE")[1]
Local nTamOrc   		:= TamSX3("L1_NUM")[1]
Local nTamItem 			:= TamSX3("L2_ITEM")[1]


Default aArq :={}
						
aEstru := { "X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
			"X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT",;
			"X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME","X3_CHKSQL"}



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSLQ - Orcamento 	                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO	,X3_TITSPA	,X3_TITENG	,X3_DESCRIC	,X3_DESCSPA	,X3_DESCENG	,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN ,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME	,X3_CHKSQL
aAdd(aSX3,{"SLQ"		,"90"		,"LQ_DOCRPS"	,"C"	,nTamDoc    ,00			,STR0034	,STR0034	,STR0034	,STR0035	,STR0035	,STR0035	,"@!"	   			,""								,X3_USADO_EMUSO 	,""						 		,""		,1			,X3_RES			,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		 ,""		,"018"		,""			,"S"		,""			})   //"N.F. Servic." ### "Numero da N.F. de Servico"
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0036) //"N๚mero da Nota Fiscal referente aos itens de servi็o."
PutHelp("LQ_DOCRPS",aHelpPor,aHelpEng,aHelpSpa,.T.)


//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO	,X3_TITSPA	,X3_TITENG	,X3_DESCRIC	,X3_DESCSPA	,X3_DESCENG	,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN ,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME	,X3_CHKSQL
aAdd(aSX3,{"SLQ"		,"91"		,"LQ_SERRPS"	,"C"	,nTamSerie  ,00			,STR0037	,STR0037	,STR0037	,STR0038	,STR0038	,STR0038	,"@!"	   			,""								,X3_USADO_EMUSO 	,""						 		,""		,1			,X3_RES			,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		 ,""		,""	   		,""			,"S"		,""			}) //"Ser. NF Serv" ### "Serie da N.F. de Servico"
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0039) //"S้rie da Nota Fiscal referente aos itens de servi็o."
PutHelp("LQ_SERRPS",aHelpPor,aHelpEng,aHelpSpa,.T.)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSL1 - Orcamento 	                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO	,X3_TITSPA	,X3_TITENG	,X3_DESCRIC	,X3_DESCSPA	,X3_DESCENG	,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN ,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME	,X3_CHKSQL
aAdd(aSX3,{"SL1"		,"90"		,"L1_DOCRPS"	,"C"	,nTamDoc    ,00			,STR0034	,STR0034	,STR0034	,STR0035	,STR0035	,STR0035	,"@!"	   			,""								,X3_USADO_EMUSO 	,""						 		,""		,1			,X3_RES			,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		 ,""		,"018"		,""			,"S"		,""			})   //"N.F. Servic." ### "Numero da N.F. de Servico"
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0036) //"N๚mero da Nota Fiscal referente aos itens de servi็o."
PutHelp("L1_DOCRPS",aHelpPor,aHelpEng,aHelpSpa,.T.)


//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO	,X3_TITSPA	,X3_TITENG	,X3_DESCRIC	,X3_DESCSPA	,X3_DESCENG	,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN ,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME	,X3_CHKSQL
aAdd(aSX3,{"SL1"		,"91"		,"L1_SERRPS"	,"C"	,nTamSerie  ,00			,STR0037	,STR0037	,STR0037	,STR0038	,STR0038	,STR0038	,"@!"	   			,""								,X3_USADO_EMUSO 	,""						 		,""		,1			,X3_RES			,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		 ,""		,""	   		,""			,"S"		,""			}) //"Ser. NF Serv" ### "Serie da N.F. de Servico"
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0039) //"S้rie da Nota Fiscal referente aos itens de servi็o."
PutHelp("L1_SERRPS",aHelpPor,aHelpEng,aHelpSpa,.T.)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSLR - Itens do Orcamento 	    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO	,X3_TITSPA	,X3_TITENG	,X3_DESCRIC	,X3_DESCSPA	,X3_DESCENG	,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN ,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME	,X3_CHKSQL
aAdd(aSX3,{"SLR"		,"90"		,"LR_ITEMNF"	,"C"	,nTamItem   ,00			,STR0040	,STR0040	,STR0040	,STR0041   	,STR0041   	,STR0041	,"@!"	   			,""								,X3_USADO_NAOUSADO 	,""						 		,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		 ,""		,""			,""			,"S"		,""			}) //"Num Item NF" ### "Numero Item da NF"
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0042) //"N๚mero do Item da Nota Fiscal."
PutHelp("LR_ITEMNF",aHelpPor,aHelpEng,aHelpSpa,.T.)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSL2 - Itens do Orcamento 	    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO	,X3_TITSPA	,X3_TITENG	,X3_DESCRIC	,X3_DESCSPA	,X3_DESCENG	,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN ,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME	,X3_CHKSQL
aAdd(aSX3,{"SL2"		,"90"		,"L2_ITEMNF"	,"C"	,nTamItem   ,00			,STR0040	,STR0040	,STR0040	,STR0041   	,STR0041   	,STR0041	,"@!"	   			,""								,X3_USADO_NAOUSADO 	,""						 		,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		 ,""		,""			,""			,"S"		,""			}) //"Num Item NF" ### "Numero Item da NF"
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0042) //"N๚mero do Item da Nota Fiscal."
PutHelp("L2_ITEMNF",aHelpPor,aHelpEng,aHelpSpa,.T.)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSF2 - Cabecalho das NF de Saida	ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO	,X3_TITSPA	,X3_TITENG	,X3_DESCRIC	,X3_DESCSPA	,X3_DESCENG	,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN ,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME	,X3_CHKSQL
aAdd(aSX3,{"SF2"		,"90"		,"F2_NUMORC"	,"C"	,nTamOrc    ,00			,STR0043	,STR0043	,STR0043	,STR0044	,STR0044	,STR0044	,"@!"	   			,""								,X3_USADO_NAOUSADO 	,""						 		,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		 ,""		,""	   		,""			,"S"   		,""			}) //"No Orcamento" ### "Numero do Orcamento"
//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0045) //"N๚mero do Or็amento vinculado (L1_NUM). Gravado apenas quando o or็amento possui itens de servi็o."
PutHelp("F2_NUMORC",aHelpPor,aHelpEng,aHelpSpa,.T.)



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcessamento dos campos no SX3   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua(Len(aSX3))
DbSelectArea("SX3")
SX3->(DbSetOrder(2))
For ni := 1 To Len(aSX3)
	IncProc()
	If !Empty(aSX3[ni][1])
		If !SX3->(DbSeek(PadR(aSX3[ni][3],Len(SX3->X3_CAMPO))))
			cRet += STR0046 + aSX3[ni][3] + CRLF //"- Inclusใo do campo : "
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
			DbCommit()
			MsUnLock()
		Else
			//Verificar os campos
			For nx := 1 To Len(aSX3[ni])
				If aEstru[nx] == SX3->(FieldName(nx)) .AND. AllTrim(SX3->(FieldName(nx))) # "X3_ORDEM" .AND. ;
					PadR(StrTran(AllToChar(SX3->(FieldGet(nx)))," ",""),250) # PadR(StrTran(AllToChar(aSX3[ni][nx])," ",""),250)

					cRet += STR0047 + aSX3[ni][3] + " [" + AllTrim(SX3->(FieldName(nx))) + "] " + ; //"- Alteracao do campo : "
						STR0048 + IIf(Empty(AllToChar(SX3->(FieldGet(nx)))),STR0050,AllTrim(AllToChar(SX3->(FieldGet(nx))))) + ; 	//" DE : "   ###   "VAZIO"
						STR0049 + IIf(Empty(AllToChar(aSX3[ni][nx])),STR0050,AllTrim(AllToChar(aSX3[ni][nx]))) + CRLF 			//" PARA : "   ###   "VAZIO"
					RecLock("SX3",.F.)
					FieldPut(FieldPos(aEstru[nx]),aSX3[ni][nx])
					DbCommit()
					MsUnLock()
					If !aSX3[ni,1] $ cAlias .AND. aScan(aArq,{|x| AllTrim(x) == AllTrim(aSX3[ni,1])}) == 0
						cAlias += aSX3[ni,1] + "/"
						aAdd(aArq,aSX3[ni,1])
					Endif
				Endif
			Next nx
		Endif
	Endif
Next ni
If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0051 + CRLF + cRet  //"AJUSTES NO SX3 : "
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAjSX6  บAutor  ณVendas Clientes       บ Data ณ  22/02/12   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes no SX6                   บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAjSX6()

Local cRet				:= ""
Local aSX6				:= {}
Local aEstru			:= {}
Local cFil				:= Space(RetTamCmp("033","L1_FILIAL"))
Local ni				:= 0
Local nx				:= 0
						
aEstru := {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD",;
			"X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

//		   X6_FIL	,X6_VAR			,X6_TIPO	,X6_DESCRIC		,X6_DSCSPA	,X6_DSCENG	,X6_DESC1	,X6_DSCSPA1	,X6_DSCENG1	,X6_DESC2	,X6_DSCSPA2	,X6_DSCENG2	,X6_CONTEUD	,X6_CONTSPA	,X6_CONTENG	,X6_PROPRI	,X6_PYME
aAdd(aSX6,{cFil		,"MV_LJPRDSV"	,"L"		,STR0053		,STR0053	,STR0053	,STR0054	,STR0054	,STR0054	,""			,""			,""			,".F."   	,".F."		,".F."		,"S"		,"S"	})  //"Habilita a gera็ใo de nota fiscal separadamente"	### "para venda com itens de produto e itens de servi็o"

//		   X6_FIL	,X6_VAR			,X6_TIPO	,X6_DESCRIC		,X6_DSCSPA	,X6_DSCENG	,X6_DESC1	,X6_DSCSPA1	,X6_DSCENG1	,X6_DESC2	,X6_DSCSPA2	,X6_DSCENG2	,X6_CONTEUD	,X6_CONTSPA	,X6_CONTENG	,X6_PROPRI	,X6_PYME
aAdd(aSX6,{cFil		,"MV_LOJARPS"	,"C"		,STR0055		,STR0055	,STR0055	,""			,""			,""			,""			,""			,""			,"RPS"   	,"RPS"		,"RPS"		,"S"		,"S"	})  ///"Serie da Nota Fiscal de Servico (RPS)"


ProcRegua(Len(aSX6))
DbSelectArea("SX6")
SX6->(DbSetOrder(1))
For ni := 1 to Len(aSX6)
	IncProc()
	If !SX6->(DbSeek(aSX6[ni][1] + PadR(aSX6[ni][2],Len(SX6->X6_VAR))))
		cRet += STR0056 + aSX6[ni][2] + CRLF //"- Inclusใo do parโmetro : "
		RecLock("SX6",.T.)
		For nx := 1 to Len(aEstru)
			If SX6->(FieldPos(aEstru[nx])) > 0
				SX6->&(aEstru[nx]) := aSX6[ni][nx]
			Endif
		Next nx
		DbCommit()
		MsUnlock()
	Endif
Next ni
If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0052 + CRLF + cRet //"AJUSTES NO SX6 : "
Endif

Return cRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณConectaSM0 บAutor  ณVendas Clientes       บ Data ณ  22/02/12   บฑฑ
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
Local nCont			:= 0
Local lOk			:= .F.
Local lFWLoadSM0	:= FindFunction("FWLoadSM0")
Local lFWCodFilSM0 	:= FindFunction("FWCodFil")
	
Static nTentativas	:= 10
Static nIntervalo	:= 100

While nCont <= nTentativas                                  	
	DbUseArea(.T.,/*DbSetDriver()*/,cArq,"SM0",.F.,.F.)
	If Select("SM0") # 0
		SM0->(DbSetIndex(cArqInd))
		SM0->(DbGoTop())
		lOk := .T.
		Exit
	Endif
	nCont++
	Sleep(nIntervalo)
End
If !lOk
	MsgAlert(STR0057 + CRLF + STR0058,cRotina) //"O arquivo de empresas nใo pode ser aberta em modo exclusivo!"###"Processo de atualiza็ใo cancelado!"
	Break
Endif
If lFWLoadSM0
	aRet := FWLoadSM0()
Else
	While !SM0->(Eof())
		aAdd(aRet,{SM0->M0_CODIGO,IIf(lFWCodFilSM0,FWCodFil(),SM0->M0_CODFIL),"","","",SM0->M0_NOME,SM0->M0_FILIAL})
		SM0->(DbSkip())
	End
Endif
SM0->(DbGoTop())

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณProxSX3   ณ Autor ณVendas Clientes        ณ Data ณ 22/02/12 ณฑฑ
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
Default cAlias		:= ""

If !Empty(cCpo)
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek(cCpo))
		nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
	Endif
Endif
If Empty(cCpo) .OR. nOrdem == 0
	If (nPosOrdem := aScan(aOrdem, {|aLinha| aLinha[1] == cAlias})) == 0
		SX3->(DbSetOrder(1))
		SX3->(DbSeek(cAlias))
		While !SX3->(Eof()) .AND. SX3->X3_ARQUIVO == cAlias
			nOrdem++
			SX3->(DbSkip())
		End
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
ฑฑบPrograma  ณFormataHelpบAutor  ณVendas Clientes       บ Data ณ  22/02/12   บฑฑ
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
ฑฑบPrograma  ณRetTamCmp  บAutor  ณVendas Clientes       บ Data ณ  22/02/12   บฑฑ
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
Default cGrupo	:= ""
Default cCampo	:= ""

If Empty(cGrupo) .OR. Empty(cCampo) .OR. Empty(nTamPad)
	Return nTam
Endif
DbSelectArea("SXG")
SXG->(DbSetOrder(1))
If SXG->(DbSeek(cGrupo))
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
ฑฑบPrograma  ณInverteSel บAutor  ณVendas Clientes       บ Data ณ  22/02/12   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para inversao de selecao.                               บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function InverteSel(cAlias,nOpc,cMarca)

Local nPosREG			:= (cAlias)->(Recno())

Default cAlias	:= ""
Default nOpc	:= 0
Default cMarca	:= ""

Do Case
	Case nOpc == 1
		RecLock(cAlias,.F.) 
		If !IsMark("SEL",cMarca)        //"SEL"
			(cAlias)->SEL := cMarca	
		Else
			(cAlias)->SEL := Space(Len((cAlias)->SEL))
		Endif
		MsUnlock(cAlias)
	Otherwise
		(cAlias)->(DbGoTop())
		While !(cAlias)->(Eof())
			RecLock(cAlias,.F.)
			If !IsMark("SEL",cMarca)    ///"SEL"
				(cAlias)->SEL := cMarca
			Else 
				(cAlias)->SEL := Space(Len((cAlias)->SEL))
			Endif          
			MsUnlock(cAlias)
			(cAlias)->(DbSkip())
		End
		(cAlias)->(DbGoTo(nPosREG))
EndCase

Return Nil

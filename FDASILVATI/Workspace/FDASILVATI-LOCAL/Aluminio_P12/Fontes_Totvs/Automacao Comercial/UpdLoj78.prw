#INCLUDE "Protheus.ch"
#INCLUDE "updloj78.ch"

#DEFINE X3_USADO_EMUSO 			"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€€" 
#DEFINE X3_USADO_OBRIGATO 		"€€€€€€€€€€€€€€°"   
#DEFINE X3_NAOOBRIGAT 			"Á€" 
#DEFINE X3_RESER 				"şÀ"  
#DEFINE X3_RESEROBRIG 			"ƒ€"  
#DEFINE X3_RESER_NUMERICO 		"øÇ" 
#DEFINE X3_RES					"€€"
#DEFINE X3_OBRIGAT				"€"

Static cRotina			:= "UpdLoj78"
Static nTamDiv			:= 125

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdLoja78  ºAutor  ³Vendas Clientes       º Data ³  10/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para ajuste de SX1,SX2,SX3,SX6,SX7,SXB e SIX            º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA / SIGAFRT                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function UpdLoj78()

Local lRet	:= .T.
Local lSIX	:= .F.
Local aAjUnico	:= {}
Local aArq  	:= {}

Private oMainWnd

//Desligar refresh no lock do TOP
#IFDEF TOP
	TCInternal(5,'*OFF')
#ENDIF
Set Deleted On
//Interface para viabilizar o emprego da barra de progressao e da funcao Aviso
DEFINE WINDOW oMainWnd FROM 000,000 TO 001,001 TITLE OemToAnsi(STR0001)  //"Ajustes de dicionário"
ACTIVATE WINDOW oMainWnd ICONIZED ON INIT (lRet := PergProc(),oMainWnd:End())
If 	!lRet
	Return Nil
Endif
Processa({|| ProcAtua(@aArq,@aAjUnico,@lSIX)},cRotina,STR0002,.F.)  //"Processando ajustes..."

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PergProc   ºAutor  ³Vendas Clientes       º Data ³  10/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                               º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PergProc()

Local lRet	:= .T.
Local cMens	:= ""

cMens := STR0003 + CRLF //"Atencao !"
cMens += STR0004 + CRLF //"Esta rotina irá atualizar os dicionários de dados para a utilização de "
cMens += STR0005 + CRLF  //"novas funcionalidades do SIGALOJA/FRT."
cMens += STR0006 + CRLF  //"Importante : "
cMens += STR0007 //"1. Não devem existir usuários utilizando o sistema durante a "
cMens += STR0008 + CRLF  //"atualização!"
cMens += STR0009 + CRLF  //"2. Indices customizados que estejam em conflito com índices que "
cMens += STR0010 + CRLF  //"serão criados, se possuirem nickname serão deslocados, caso "
cMens += STR0011  //"contrário serão sobreescritos."
If Aviso(STR0012,cMens,{STR0013,STR0014},3) # 1 //"Ajustes de dicionário-SIGALOJA/FRT"###"Confirmar"###"Cancelar"
	Return !lRet
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcAtua   ºAutor  ³Vendas Clientes       º Data ³ 10/02/11    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para processar as atualizacoes                          º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProcAtua(aArq,aAjUnico,lSIX)

Local lRet			:= .T.
Local aEmp			:= ConectaSM0()
Local ni			:= 0
Local nx			:= 0
Local cLOG			:= ""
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

If Len(aEmp) == 0
	Return Nil
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tela de selecao de empresas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAreaSM0 := SM0->(GetArea())
aEmp := Array(0)
SM0->(dbGoTop())
RpcSetType(3)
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
aAdd(aCamposBrw,{"CODIGO",,"Código","@!"})
aAdd(aCamposBrw,{"FILIAL",,"Filial","@!"})
aAdd(aCamposBrw,{"NOME",,"Empresa","@!"})
//Montando e indexando o arquivo temporario
cArqTrab := CriaTrab(aCampos,.T.)
dbUseArea(.T.,,cArqTrab,cAlias,Nil,.F.)
cArqTrab := CriaTrab(Nil,.F.)
IndRegua(cAlias,cArqTrab,"CODIGO+FILIAL",,.F.,"","Processando")
Do While !SM0->(Eof())
	If aScan(aEmp,{|x| x == SM0->M0_CODIGO}) == 0
		RecLock(cAlias,.T.)
		(cAlias)->SEL 		:= Space(Len((cAlias)->SEL))
		(cAlias)->CODIGO 	:= SM0->M0_CODIGO
		(cAlias)->FILIAL 	:= SM0->M0_CODFIL
		(cAlias)->NOME 		:= SM0->M0_NOME
		aAdd(aEmp,SM0->M0_CODIGO)
		MsUnlock(cAlias) 
	Endif
	SM0->(dbSkip())
EndDo   
aEmp := Array(0)
(cAlias)->(dbGoTop())       
RestArea(aAreaSM0)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando a tela para selecao de empresas.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDlg := tDialog():New(200,200,500,600,STR0299,,,,,CLR_WHITE,CLR_WHITE,,,.T.)
oEtq01 := tSay():New(003,003,{||STR0300},oDlg,,,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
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
	MsgAlert(STR0301)
	FechaArqT(cAlias)
	Return Nil
Endif
(cAlias)->(dbGoTop())
Do While !(cAlias)->(Eof())
	If IsMark("SEL",cMarca)
		aCampos := Array(0)
		For ni := 2 to FCount()
			aAdd(aCampos,(cAlias)->(FieldGet(ni)))
		Next ni         
		aAdd(aCampos,.F.)
		aAdd(aEmp,aCampos)
	Endif
	(cAlias)->(dbSkip())
EndDo               
FechaArqT(cAlias)
If Len(aEmp) == 0
	MsgAlert(STR0301)
	Return Nil
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processamento dos ajustes  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(1)
IncProc(STR0016) //"Processando ajustes (iniciando)"
//Avaliar os ambientes
For ni := 1 to Len(aEmp)
	RpcSetType(3)
	RpcSetEnv(aEmp[ni][1],aEmp[ni][2])
	RpcClearEnv()
	OpenSm0Excl()	
Next ni
If cPaisLoc # "BRA"
	MsgAlert(STR0017,cRotina)  //"Esta rotina destina-se somente para a localidade Brasil."
	Return Nil
Endif
//Processar as empresas e filiais
For ni := 1 to Len(aEmp)
	RpcSetType(3)
	RpcSetEnv(aEmp[ni][1],aEmp[ni][2])
	ProcRegua(nEtapas)

	IncProc(STR0018)  //"Ajustando o SX1"
	cLOG += ProcAjSX1()
	
	IncProc(STR0019)  //"Ajustando o SX2"
	cLOG += ProcAjSX2(@aAjUnico)
	
	IncProc(STR0020)  //"Ajustando o SX3"
	cLOG += ProcAjSX3(@aArq)

	IncProc(STR0021)  //"Ajustando o SX6"
	cLOG += ProcAjSX6()

	IncProc(STR0022) //"Ajustando o SX7"
	cLOG += ProcAjSX7()

	IncProc(STR0023)  //"Ajustando o SXB"
	cLOG += ProcAjSXB()

	IncProc(STR0368)  //"Ajustando o SX5"
	cLOG += ProcAjSX5()

	//Ajustando os helps de mensagens
	ProcAjHLP()

	//Atualizar as estruturas consolidadas
	If Len(aArq) # 0
		__SetX31Mode(.F.)
		For nx := 1 To Len(aArq)
			IncProc(STR0024 + aArq[nx] + "]")  //"Atualizando estruturas ["
			If Select(aArq[nx]) > 0
				dbSelectArea(aArq[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArq[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0025,STR0026 + aArq[nx] + STR0027,{STR0028},2) //"Atenção!"###"Ocorreu um erro desconhecido durante a atualização da tabela "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cLOG += STR0029 + aArq[nx] + CRLF  //"Ocorreu um erro durante a atualizacao da estrutura da tabela : "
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
	IncProc(STR0030)  //"Ajustando o SIX"
	cLOG += ProcAjSIX(@aArq,@lSIX)
	//Recriando indices das tabelas atualizadas
	If Len(aArq) # 0 .AND. lSIX
		__SetX31Mode(.F.)
		For nx := 1 To Len(aArq)
			IncProc(STR0024 + aArq[nx] + "]")  //"Atualizando estruturas ["
			If Select(aArq[nx]) > 0
				dbSelectArea(aArq[nx])
				(aArq[nx])->(dbCloseArea())
			Endif
			X31UpdTable(aArq[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0025,STR0026 + aArq[nx] + STR0027,{STR0028},2) //"Atenção!"###"Ocorreu um erro desconhecido durante a atualização da tabela "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cLOG += STR0029 + aArq[nx] + CRLF  //"Ocorreu um erro durante a atualizacao da estrutura da tabela : "
			EndIf			
		Next nX	
	Endif
	RpcClearEnv()
	OpenSm0Excl()	
Next ni
RpcSetEnv(aEmp[1][1],aEmp[1][2],,,,,{"SL1"})
cLOG := STR0031 + CRLF + IIf(Empty(cLOG),Replicate("-",nTamDiv) + CRLF + STR0032,cLOG) //"LOG DA ATUALIZAÇÃO :"###"NENHUM AJUSTE EFETUADO"
DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
DEFINE MSDIALOG oTela TITLE STR0033 FROM 3,0 to 500,658 PIXEL //"Ajustes concluídos"
@05,05 GET oMemo VAR cLOG MEMO SIZE 320,230 OF oTela PIXEL
oMemo:bRClicked := {|| AllwaysTrue()}
oMemo:oFont := oFont
DEFINE SBUTTON  FROM 237,300 TYPE 1 ACTION oTela:End() ENABLE OF oTela PIXEL
DEFINE SBUTTON  FROM 237,265 TYPE 13 ACTION (cArqLOG := cGetFile(cTipoArq,""),IIf(Empty(cArqLOG),.T.,MemoWrite(cArqLOG,cLOG))) ENABLE OF oTela PIXEL
ACTIVATE MSDIALOG oTela CENTER

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcAjSX1  ºAutor  ³Vendas Clientes       º Data ³  10/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para processar as atualizacoes no SX1                   º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProcAjSX1()

Local aSX1   			:= {}
Local aEstru			:= {}
Local ni      			:= 0
Local nx      			:= 0
Local lSX1	 			:= .F.
Local cRet				:= ""

If (cPaisLoc == "BRA")
	aEstru := { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
	"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
	"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
	"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME","X1_HELP","X1_PICTURE"}
Else
	aEstru := { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
	"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
	"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
	"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME","X1_HELP","X1_PICTURE"}
EndIf

//			X1_GRUPO,X1_ORDEM,X1_PERGUNT,X1_PERSPA  ,X1_PERENG  ,X1_VARIAVL,X1_TIPO,X1_TAMANHO,X1_DECIMAL,X1_PRESEL,X1_GSC,X1_VALID,X1_VAR01  ,X1_DEF01,X1_DEFSPA1,X1_DEFENG1,X1_CNT01,X1_VAR02,X1_DEF02,X1_DEFSPA2,X1_DEFENG2,X1_CNT02,X1_VAR03,X1_DEF03,X1_DEFSPA3,X1_DEFENG3,X1_CNT03,X1_VAR04,X1_DEF04,X1_DEFSPA4,X1_DEFENG4,X1_CNT04,X1_VAR05,X1_DEF05,X1_DEFSPA5,X1_DEFENG5,X1_CNT05,X1_F3,X1_GRPSXG,X1_PYME,X1_HELP,X1_PICTURE
aAdd(aSX1, {"LJA854","01"	 ,STR0352	,STR0352	,STR0352	,"MV_CH1"  ,"C"	   ,6		 ,0			,0		  ,"G"	 ,""	  ,"MV_PAR01",""	  ,""		 ,""		,""		 ,""	  ,""	   ,""		  ,""		 ,""	  ,""	   ,""		,""		   ,""		  ,""	   ,""		,""		 ,""		,""		   ,""		,""		 ,""	  ,""		 ,""		,""	     ,""   ,""		 ,"S"	 ,""	 ,""		})
aAdd(aSX1, {"LJA854","02"	 ,STR0353	,STR0353	,STR0353	,"MV_CH2"  ,"C"	   ,6		 ,0			,0		  ,"G"	 ,""	  ,"MV_PAR02",""	  ,""		 ,""		,""		 ,""	  ,""	   ,""		  ,""		 ,""	  ,""	   ,""		,""		   ,""		  ,""	   ,""		,""		 ,""		,""		   ,""		,""		 ,""	  ,""		 ,""		,""	     ,""   ,""		 ,"S"	 ,""	 ,""		})
aAdd(aSX1, {"LJA854","03"	 ,STR0354	,STR0354	,STR0354	,"MV_CH3"  ,"C"	   ,6		 ,0			,0		  ,"G"	 ,""	  ,"MV_PAR03",""	  ,""		 ,""		,""		 ,""	  ,""	   ,""		  ,""		 ,""	  ,""	   ,""		,""		   ,""		  ,""	   ,""		,""		 ,""		,""		   ,""		,""		 ,""	  ,""		 ,""		,""	     ,""   ,""		 ,"S"	 ,""	 ,""		})
aAdd(aSX1, {"LJA854","04"	 ,STR0355	,STR0355	,STR0355	,"MV_CH4"  ,"C"	   ,6		 ,0			,0		  ,"G"	 ,""	  ,"MV_PAR04",""	  ,""		 ,""		,""		 ,""	  ,""	   ,""		  ,""		 ,""	  ,""	   ,""		,""		   ,""		  ,""	   ,""		,""		 ,""		,""		   ,""		,""		 ,""	  ,""		 ,""		,""	     ,""   ,""		 ,"S"	 ,""	 ,""		})
aAdd(aSX1, {"LJA854","05"	 ,STR0356	,STR0356	,STR0356	,"MV_CH5"  ,"C"	   ,15		 ,0			,0		  ,"G"	 ,""	  ,"MV_PAR05",""	  ,""		 ,""		,""		 ,""	  ,""	   ,""		  ,""		 ,""	  ,""	   ,""		,""		   ,""		  ,""	   ,""		,""		 ,""		,""		   ,""		,""		 ,""	  ,""		 ,""		,""	     ,"SB1",""		 ,"S"	 ,""	 ,""		})
aAdd(aSX1, {"LJA854","06"	 ,STR0357	,STR0357	,STR0357	,"MV_CH6"  ,"C"	   ,15		 ,0			,0		  ,"G"	 ,""	  ,"MV_PAR06",""	  ,""		 ,""		,""		 ,""	  ,""	   ,""		  ,""		 ,""	  ,""	   ,""		,""		   ,""		  ,""	   ,""		,""		 ,""		,""		   ,""		,""		 ,""	  ,""		 ,""		,""	     ,"SB1",""		 ,"S"	 ,""	 ,""		})
aAdd(aSX1, {"LJA854","07"	 ,STR0358	,STR0358	,STR0358	,"MV_CH7"  ,"D"	   ,8		 ,0			,0		  ,"G"	 ,""	  ,"MV_PAR07",""	  ,""		 ,""		,""		 ,""	  ,""	   ,""		  ,""		 ,""	  ,""	   ,""		,""		   ,""		  ,""	   ,""		,""		 ,""		,""		   ,""		,""		 ,""	  ,""		 ,""		,""	     ,""   ,""		 ,"S"	 ,""	 ,"@D"		})
aAdd(aSX1, {"LJA854","08"	 ,STR0359	,STR0359	,STR0359	,"MV_CH8"  ,"D"	   ,8		 ,0			,0		  ,"G"	 ,""	  ,"MV_PAR08",""	  ,""		 ,""		,""		 ,""	  ,""	   ,""		  ,""		 ,""	  ,""	   ,""		,""		   ,""		  ,""	   ,""		,""		 ,""		,""		   ,""		,""		 ,""	  ,""		 ,""		,""	     ,""   ,""		 ,"S"	 ,""	 ,"@D"		})
aAdd(aSX1, {"LJA854","09"	 ,STR0360	,STR0360	,STR0360	,"MV_CH9"  ,"D"	   ,8		 ,0			,0		  ,"G"	 ,""	  ,"MV_PAR09",""	  ,""		 ,""		,""		 ,""	  ,""	   ,""		  ,""		 ,""	  ,""	   ,""		,""		   ,""		  ,""	   ,""		,""		 ,""		,""		   ,""		,""		 ,""	  ,""		 ,""		,""	     ,""   ,""		 ,"S"	 ,""	 ,"@D"		})
aAdd(aSX1, {"LJA854","10"	 ,STR0361	,STR0361	,STR0361	,"MV_CHA"  ,"D"	   ,8		 ,0			,0		  ,"G"	 ,""	  ,"MV_PAR10",""	  ,""		 ,""		,""		 ,""	  ,""	   ,""		  ,""		 ,""	  ,""	   ,""		,""		   ,""		  ,""	   ,""		,""		 ,""		,""		   ,""		,""		 ,""	  ,""		 ,""		,""	     ,""   ,""		 ,"S"	 ,""	 ,"@D"		})

ProcRegua(Len(aSX1))
dbSelectArea("SX1")
SX1->(dbSetOrder(1))
For ni := 1 To Len(aSX1)
	If !Empty(aSX1[ni][1])
		If !SX1->(dbSeek(PadR(aSX1[ni,1],Len(SX1->X1_GRUPO)) + RTrim(aSX1[ni,2])))
			lSX1 := .T.
			cRet += STR0034 + aSX1[ni][1] + " " + aSX1[ni][2] + " " + aSX1[ni][3] + CRLF  //"- Inclusão da pergunta : "
			RecLock("SX1",.T.)
			For nx := 1 To Len(aSX1[ni])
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
	cRet := Replicate("-",nTamDiv) + CRLF + STR0035 + CRLF + cRet //"AJUSTES NO SX1 : "
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcAjSX2  ºAutor  ³Vendas Clientes       º Data ³  10/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para processar as atualizacoes no SX2                   º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProcAjSX2(aAjUnico)

Local cRet			:= ""
Local aEstru		:= {}
Local aSX2			:= {}
Local cPath			:= ""
Local ni			:= 0
Local nx			:= 0
Local cAlias		:= ""
Local cEmp			:= ""

If (cPaisLoc == "BRA")
	aEstru	:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO"}
Else
	aEstru	:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO"}
EndIf
dbSelectArea("SX2")
SX2->(dbSetOrder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criação de tabelas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX2,{"ME1",;
			"\DADOSADV\",;
			"ME1990",;
			STR0036,; //"CABECALHO LISTA PRESENTE"
			STR0036,; //"CABECALHO LISTA PRESENTE"
			STR0036,; //"CABECALHO LISTA PRESENTE"
			0,;
			"C",;
			"C",;
			"C",;
			"N",;
			"",;
			"S",;
			"ME1_FILIAL+ME1_CODIGO"})

aAdd(aSX2,{"ME2",;
			"\DADOSADV\",;
			"ME2990",;
			STR0037,;  //"ITENS DA LISTA DE PRESENTE"
			STR0037,; //"ITENS DA LISTA DE PRESENTE"
			STR0037,; //"ITENS DA LISTA DE PRESENTE"
			0,;
			"C",;
			"C",;
			"C",;	
			"N",;
			"",;
			"S",;
			"ME2_FILIAL+ME2_CODIGO+ME2_ITEM"})

aAdd(aSX2,{"ME3",;
			"\DADOSADV\",;
			"ME3990",;
			STR0038,; //"TIPOS DE EVENTOS"
			STR0038,; //"TIPOS DE EVENTOS"
			STR0038,; //"TIPOS DE EVENTOS"
			0,;
			"C",;
			"C",;
			"C",;
			"N",;
			"",;
			"S",;
			"ME3_FILIAL+ME3_CODIGO"})

aAdd(aSX2,{"ME4",;
			"\DADOSADV\",;
			"ME4990",;
			STR0039,; //"CONTA CORRENTE"
			STR0039,; //"CONTA CORRENTE"
			STR0039,; //"CONTA CORRENTE"
			0,;
			"C",;
			"C",;
			"C",;
			"N",;
			"",;
			"S",;
			"ME4_FILIAL+ME4_CODIGO+ME4_ITLST+ME4_SEQ"})

aAdd(aSX2,{"ME5",;
			"\DADOSADV\",;
			"ME5990",;
			STR0040,; //"TIPOS DE ATORES"
			STR0040,; //"TIPOS DE ATORES"
			STR0040,; //"TIPOS DE ATORES"
			0,;
			"C",;
			"C",;
			"C",;
			"N",;
			"",;
			"S",;
			"ME5_FILIAL+ME5_CODIGO"})
			
aAdd(aSX2,{"ME7",;
			"\DADOSADV\",;
			"ME7990",;
			STR0386,; //"CABECALHO DA SUGESTAO"
			STR0386,; //"CABECALHO DA SUGESTAO"
			STR0386,; //"CABECALHO DA SUGESTAO"
			0,;
			"C",;
			"C",;
			"C",;
			"N",;
			"",;
			"S",;
			"ME7_FILIAL+ME7_CODIGO"})			
			
aAdd(aSX2,{"ME8",;
			"\DADOSADV\",;
			"ME8990",;
			STR0387,; //"ITENS DA SUGESTAO"
			STR0387,; //"ITENS DA SUGESTAO"
			STR0387,; //"ITENS DA SUGESTAO"
			0,;
			"C",;
			"C",;
			"C",;
			"N",;
			"",;
			"S",;
			"ME8_FILIAL+ME8_CODIGO+ME8_FACIL+ME8_GRPLIS+ME8_CODPRO"})

aAdd(aSX2,{"MED",;
			"\DADOSADV\",;
			"MED990",;
			STR0041,; //"CAD.MENSAGENS DE PRESENTES"
			STR0041,; //"CAD.MENSAGENS DE PRESENTES"
			STR0041,; //"CAD.MENSAGENS DE PRESENTES"
			0,;
			"C",;
			"C",;
			"C",;
			"N",;
			"",;
			"S",;
			"MED_FILIAL+MED_CODIGO"})

aAdd(aSX2,{"MEE",;
			"\DADOSADV\",;
			"MEE990",;
			STR0042,; //"CAD.ATORES LISTA PRESENTES"
			STR0042,; //"CAD.ATORES LISTA PRESENTES"
			STR0042,; //"CAD.ATORES LISTA PRESENTES"
			0,;
			"C",;
			"C",;
			"C",;
			"N",;
			"",;
			"S",;
			"MEE_FILIAL+MEE_CODLIS+MEE_CODATO"})

aAdd(aSX2,{"MEF",;
			"\DADOSADV\",;
			"MEF990",;
			STR0043,; //"PRAZO ENTREGA PROGRAMADA"
			STR0043,; //"PRAZO ENTREGA PROGRAMADA"
			STR0043,; //"PRAZO ENTREGA PROGRAMADA"
			0,;
			"C",;
			"C",;
			"C",;	
			"N",;
			"",;
			"S",;
			"MEF_FILIAL+MEF_CODIGO"})
			
aAdd(aSX2,{"MEG",;
			"\DADOSADV\",;
			"MEG990",;
			STR0044,; //"TIPO EVENTO X TIPO ATOR"
			STR0044,; //"TIPO EVENTO X TIPO ATOR"
			STR0044,; //"TIPO EVENTO X TIPO ATOR"
			0,;
			"C",;
			"C",;
			"C",;
			"N",;
			"",;
			"S",;
			"MEG_FILIAL+MEG_CODEVE+MEG_CODATO"})			

aAdd(aSX2,{"MEH",;
			"\DADOSADV\",;
			"MEH990",;
			STR0045,; //"PRAZO PROG. LISTA DE PRESENTE"
			STR0045,; //"PRAZO PROG. LISTA DE PRESENTE"
			STR0045,; //"PRAZO PROG. LISTA DE PRESENTE"
			0,;
			"C",;
			"C",;
			"C",;
			"N",;
			"",;
			"S",;
			"MEH_FILIAL+MEH_CODLIS+MEH_SEQ"})			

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
			cRet += STR0046 + aSX2[ni][1] + CRLF //"- Inclusão da tabela : "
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
		Else
			//Caso a chave unica seja diferente, editar.
			If PadR(AllTrim(SX2->X2_UNICO),250) # PadR(AllTrim(aTail(aSX2[ni])),250)
				aAdd(aAjUnico,aSX2[ni][1])
				cRet += STR0332 + aSX2[ni][1] + CRLF //"- Ajuste da chave única : "
				RecLock("SX2",.F.)
				SX2->X2_UNICO := aTail(aSX2[ni])
				MsUnlock()
			Endif		
		EndIf
	EndIf
Next ni
If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0047 + CRLF + cRet //"AJUSTES NO SX2 : "
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcAjSX3  ºAutor  ³Vendas Clientes       º Data ³  10/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para processar as atualizacoes no SX3                   º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
Local aLstAC			:= {"aVld","aCmb","aIni"}	//Lista de arrays de controle
Local nTamFil			:= IIf(FindFunction("FWSIZEFILIAL"),FWSizeFilial(),2)
Local aVld				:= {}
Local aCmb				:= {}
Local aIni				:= {}
Local aTam				:= {}
						
aEstru := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
"X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT",;
"X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME","X3_CHKSQL"}

//Tamanho padrao do campo e do grupo de campos
aAdd(aTam,TamSX3("E1_PREFIXO")[1])			//01
aAdd(aTam,RetTamCmp("015","E1_NUM"))		//02
aAdd(aTam,TamSX3("E1_PARCELA")[1])			//03
aAdd(aTam,TamSX3("E1_TIPO")[1])			//04
aAdd(aTam,RetTamCmp("001","A1_COD"))		//05
aAdd(aTam,RetTamCmp("002","A1_LOJA"))		//06
aAdd(aTam,RetTamCmp("030","B1_COD"))		//07
aAdd(aTam,TamSX3("C5_NUM")[1])				//08
aAdd(aTam,TamSX3("C6_ITEM")[1])			//09
aAdd(aTam,RetTamCmp("018","D1_COD"))		//10
aAdd(aTam,TamSX3("D1_SERIE")[1])			//11
aAdd(aTam,TamSX3("D1_ITEM")[1])			//12
aAdd(aTam,TamSX3("A1_NOME")[1])			//13
aAdd(aTam,TamSX3("YP_CHAVE")[1])        //14 Codigo - Campo Memo Virtual SL2\SLR (Mensagem)
aAdd(aTam,TamSX3("YP_TEXTO")[1])        //15 Texto  - Campo Memo Virtual SL2\SLR (Mensagem) 
 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ME1 - Cabecalho da lista de presentes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador padrao                                        	
aAdd(aIni,{"ME1_CODIGO",'GetSXENum("ME1","ME1_CODIGO")'})
aAdd(aIni,{"ME1_EMISSA",'dDataBase'})
aAdd(aIni,{"ME1_TIPO",'"1"'})
aAdd(aIni,{"ME1_ORIGEM",'"1"'})
aAdd(aIni,{"ME1_STATUS",'"1"'})
aAdd(aIni,{"ME1_DTREV",'dDataBase'})
aAdd(aIni,{"ME1_ALERTA",'"1"'})
aAdd(aIni,{"ME1_INSITE",'"2"'})
aAdd(aIni,{"ME1_EXTRA",'"1"'})
aAdd(aIni,{"ME1_DTVAL",'dDataBase'})
aAdd(aIni,{"ME1_DTDISP",'dDataBase'})
//Combobox
aAdd(aCmb,{"ME1_TIPO",{STR0048,STR0048,STR0048}}) //"1=Crédito;2=Entrega;3=Entrega programada;4=Retira"###"1=Crédito;2=Entrega;3=Entrega programada;4=Retira"###"1=Crédito;2=Entrega;3=Entrega programada;4=Retira"
aAdd(aCmb,{"ME1_ORIGEM",{STR0049,STR0049,STR0049}}) //"1=Loja;2=Web"###"1=Loja;2=Web"###"1=Loja;2=Web"
aAdd(aCmb,{"ME1_ALERTA",{STR0050,STR0050,STR0050}}) //"1=Enviar;2=Não enviar"###"1=Enviar;2=Não enviar"###"1=Enviar;2=Não enviar"
aAdd(aCmb,{"ME1_INSITE",{STR0051,STR0051,STR0051}}) //"1=Sim;2=Nao"###"1=Sim;2=Nao"###"1=Sim;2=Nao"
aAdd(aCmb,{"ME1_EXTRA",{STR0051,STR0051,STR0051}}) //"1=Sim;2=Nao"###"1=Sim;2=Nao"###"1=Sim;2=Nao"
aAdd(aCmb,{"ME1_STATUS",{STR0339,STR0339,STR0339}}) //"1=Ativa;2=Inativa"
//Validacoes de campo
aAdd(aVld,{"ME1_CODIGO"	,'NaoVazio() .AND. ExistChav("ME1") .AND. FreeForUse("ME1",M->ME1_CODIGO)'})
aAdd(aVld,{"ME1_NOME"	,'NaoVazio()'})
aAdd(aVld,{"ME1_LOJCLI"	,'NaoVazio() .AND. ExistCpo("SA1",M->ME1_CODCLI + M->ME1_LOJCLI)'})
aAdd(aVld,{"ME1_EMISSA",'NaoVazio()'}) 
aAdd(aVld,{"ME1_TPEVEN",'NaoVazio() .AND. ExistCpo("ME3")'})
aAdd(aVld,{"ME1_TIPO",'NaoVazio().And.Pertence("1234").And.Lj845VlTipo()'})
aAdd(aVld,{"ME1_CONTAT",'IIf(M->ME1_TIPO $ "2|3",NaoVazio() .AND. ExistCpo("SU5"),NaoVazio() .AND. ExistCpo("SU5"))'})
aAdd(aVld,{"ME1_ORIGEM",'Pertence("12")'})
aAdd(aVld,{"ME1_STATUS",'Pertence("12")'})
aAdd(aVld,{"ME1_ALERTA",'NaoVazio() .AND. Pertence("12")'})
aAdd(aVld,{"ME1_INSITE",'NaoVazio() .AND. Pertence("12")'})
aAdd(aVld,{"ME1_EXTRA",'NaoVazio() .AND. Pertence("12")'})
aAdd(aVld,{"ME1_DTVAL",'NaoVazio()'}) 
aAdd(aVld,{"ME1_VEND",'Vazio() .OR. ExistCpo("SA3")'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"ME1"		,"01"		,"ME1_FILIAL"	,"C"	,nTamFil	,00			,STR0052		,STR0052		,STR0052		,STR0053		   			,STR0053		   			,STR0053	  				,"@!"  				,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Filial"###"Filial"###"Filial"###"Codigo da filial"###"Codigo da filial"###"Codigo da filial"
aAdd(aSX3,{"ME1"		,"02"		,"ME1_CODIGO"	,"C"	,006		,00			,STR0054 		,STR0054 		,STR0054   		,STR0055  					,STR0055  					,STR0055 					,"@!"  				,RetElem(aVld,"ME1_CODIGO",1)	,X3_USADO_OBRIGATO	,RetElem(aIni,"ME1_CODIGO",1)	,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Codigo lista"###"Codigo lista"###"Codigo lista"###"Codigo da Lista Presente"###"Codigo da Lista Presente"###"Codigo da Lista Presente"
aAdd(aSX3,{"ME1"		,"03"		,"ME1_NOME"		,"C"	,080		,00			,STR0056  		,STR0056		,STR0056 		,STR0057		  			,STR0057	   				,STR0057  					,"@!"  				,RetElem(aVld,"ME1_NOME",1)		,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Nome evento"###"Nome evento"###"Nome evento"###"Nome do evento"###"Nome do evento"###"Nome do evento"
aAdd(aSX3,{"ME1"		,"04"		,"ME1_CODCLI"	,"C"	,aTam[5]	,00			,STR0058  		,STR0058		,STR0058 		,STR0059  					,STR0059 					,STR0059					,"@!"  				,RetElem(aVld,"ME1_CODCLI",1)	,X3_USADO_EMUSO		,""								,"SA1"	,1			,X3_RESER		,""			,"S"		,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,"001"		,""			,"S"	,""}) //"Organizador"###"Organizador"###"Organizador"###"Cód. cliente organizador"###"Cód. cliente organizador"###"Cód. cliente organizador"
aAdd(aSX3,{"ME1"		,"05"		,"ME1_LOJCLI"	,"C"	,aTam[6]	,00			,STR0060		,STR0060		,STR0060		,STR0061 					,STR0061  					,STR0061 					,"@!"  				,RetElem(aVld,"ME1_LOJCLI",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,"S"		,"S"		,"S"		,""			,"R"		,X3_OBRIGAT ,""			,""								,""								,""								,""			,""		,""			,"002"		,""			,"S"	,""}) //"Loja"###"Loja"###"Loja"###"Loja cliente organizador"###"Loja cliente organizador"###"Loja cliente organizador"
aAdd(aSX3,{"ME1"		,"06"		,"ME1_DESCCL"	,"C"	,030		,00			,STR0432		,STR0432		,STR0432		,STR0433					,STR0433					,STR0433					,"@!"  				,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,"Posicione('SA1',1,xFilial('SA1')+ME1->ME1_CODCLI+ME1->ME1_LOJCLI,'A1_NOME')"			,""			,""			,"S"	,""}) //"Desc.Org."##"Desc.Organizador"
aAdd(aSX3,{"ME1"		,"07"		,"ME1_EMISSA"	,"D"	,008		,00			,STR0062		,STR0062		,STR0062		,STR0063  					,STR0063		 			,STR0063	 				,"@D"  				,RetElem(aVld,"ME1_EMISSA",1)	,X3_USADO_EMUSO		,RetElem(aIni,"ME1_EMISSA",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Emissao"###"Emissao"###"Emissao"###"Emissao lista"###"Emissao lista"###"Emissao lista"
aAdd(aSX3,{"ME1"		,"08"		,"ME1_TPEVEN"	,"C"	,003		,00			,STR0064  		,STR0064		,STR0064 		,STR0065	  				,STR0063					,STR0063   					,"@!"  				,RetElem(aVld,"ME1_TPEVEN",1)	,X3_USADO_EMUSO		,""								,"ME3C"	,1			,X3_RESER		,""			,"S"		,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Tipo evento"###"Tipo evento"###"Tipo evento"###"Tipo do evento"###"Emissao lista"###"Emissao lista"
aAdd(aSX3,{"ME1"		,"09"		,"ME1_DTEVEN"	,"D"	,008		,00			,STR0066  		,STR0066		,STR0066 		,STR0067					,STR0067					,STR0067  					,"@D"  				,RetElem(aVld,"ME1_EMISSA",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Data evento"###"Data evento"###"Data evento"###"Data do evento"###"Data do evento"###"Data do evento"
aAdd(aSX3,{"ME1"		,"10"		,"ME1_DTDISP"	,"D"	,008		,00			,STR0068  		,STR0068  		,STR0068 		,STR0069 					,STR0069	 				,STR0069   					,"@D"  				,RetElem(aVld,"ME1_EMISSA",1)	,X3_USADO_EMUSO		,RetElem(aIni,"ME1_DTDISP",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Data dispon."###"Data dispon."###"Data dispon."###"Data disponibilidade"###"Data disponibilidade"###"Data disponibilidade"
aAdd(aSX3,{"ME1"		,"11"		,"ME1_TIPO"		,"C"	,001		,00			,STR0070		,STR0070   		,STR0070  		,STR0071  					,STR0071	  				,STR0071   					,"@!"  				,RetElem(aVld,"ME1_TIPO",1)		,X3_USADO_EMUSO		,RetElem(aIni,"ME1_TIPO",1)		,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,RetElem(aCmb,"ME1_TIPO",1)		,RetElem(aCmb,"ME1_TIPO",2)		,RetElem(aCmb,"ME1_TIPO",3)		,""			,""		,""			,""			,""			,"S"	,""}) //"Tipo lista"###"Tipo lista"###"Tipo lista"###"Tipo de lista"###"Tipo de lista"###"Tipo de lista"
aAdd(aSX3,{"ME1"		,"12"		,"ME1_LOCAL"	,"C"	,030		,00			,STR0072		,STR0072		,STR0072		,STR0073	  				,STR0073	   				,STR0073					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Local"###"Local"###"Local"###"Local do evento"###"Local do evento"###"Local do evento"
aAdd(aSX3,{"ME1"		,"13"		,"ME1_CONTAT"	,"C"	,006		,00			,STR0074		,STR0074   		,STR0074		,STR0075	 				,STR0075 					,STR0075					,"@!"  				,RetElem(aVld,"ME1_CONTAT",1)	,X3_USADO_EMUSO		,""								,"SU5"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Cont.Ent."###"Cont.Ent."###"Cont.Ent."###"Contato de entrega"###"Contato de entrega"###"Contato de entrega"
aAdd(aSX3,{"ME1"		,"14"		,"ME1_ORIGEM"	,"C"	,001		,00			,STR0076		,STR0076		,STR0076		,STR0077	   				,STR0077	   				,STR0077  					,"@!"  				,RetElem(aVld,"ME1_ORIGEM",1)	,X3_USADO_EMUSO		,RetElem(aIni,"ME1_ORIGEM",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,RetElem(aCmb,"ME1_ORIGEM",1)	,RetElem(aCmb,"ME1_ORIGEM",2)	,RetElem(aCmb,"ME1_ORIGEM",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Origem"###"Origem"###"Origem"###"Origem da lista"###"Origem da lista"###"Origem da lista"
aAdd(aSX3,{"ME1"		,"15"		,"ME1_STATUS"	,"C"	,001		,00			,STR0078		,STR0078		,STR0078		,STR0079	  				,STR0079		 			,STR0079  					,"@!"  				,RetElem(aVld,"ME1_STATUS",1)	,X3_USADO_EMUSO		,RetElem(aIni,"ME1_STATUS",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,RetElem(aCmb,"ME1_STATUS",1)	,RetElem(aCmb,"ME1_STATUS",2)	,RetElem(aCmb,"ME1_STATUS",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Status"###"Status"###"Status"###"Status da lista"###"Status da lista"###"Status da lista"
aAdd(aSX3,{"ME1"		,"16"		,"ME1_DTREV"	,"D"	,008		,00			,STR0080		,STR0080		,STR0080		,STR0081		 			,STR0081					,STR0081   					,"@D"  				,""								,X3_USADO_EMUSO		,RetElem(aIni,"ME1_DTREV",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Revisão"###"Revisão"###"Revisão"###"Data revisão"###"Data revisão"###"Data revisão"
aAdd(aSX3,{"ME1"		,"17"		,"ME1_PBONUS"	,"N"	,005		,02			,STR0082		,STR0082		,STR0082		,STR0083	   				,STR0083   					,STR0083  					,"@E 99.99"			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"% Bônus"###"% Bônus"###"% Bônus"###"Percentual de bônus"###"Percentual de bônus"###"Percentual de bônus"
aAdd(aSX3,{"ME1"		,"18"		,"ME1_ALERTA"	,"C"	,001		,00			,STR0084		,STR0084		,STR0084		,STR0085		  			,STR0085					,STR0085					,"@!"  				,RetElem(aVld,"ME1_ALERTA",1)	,X3_USADO_EMUSO		,RetElem(aIni,"ME1_ALERTA",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,RetElem(aCmb,"ME1_ALERTA",1)	,RetElem(aCmb,"ME1_ALERTA",2)	,RetElem(aCmb,"ME1_ALERTA",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Alerta?"###"Alerta?"###"Alerta?"###"Enviar alertas?"###"Enviar alertas?"###"Enviar alertas?"
aAdd(aSX3,{"ME1"		,"19"		,"ME1_INSITE"	,"C"	,001		,00			,STR0086 		,STR0086   		,STR0086  		,STR0087  					,STR0087   					,STR0087 					,"@!"  				,RetElem(aVld,"ME1_INSITE",1)	,X3_USADO_EMUSO		,RetElem(aIni,"ME1_INSITE",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,RetElem(aCmb,"ME1_INSITE",1)	,RetElem(aCmb,"ME1_INSITE",2)	,RetElem(aCmb,"ME1_INSITE",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Int.Website?"###"Int.Website?"###"Int.Website?"###"Integração com website"###"Integração com website"###"Integração com website"
aAdd(aSX3,{"ME1"		,"20"		,"ME1_EXTRA"	,"C"	,001		,00			,STR0088		,STR0088		,STR0088		,STR0089  					,STR0089 					,STR0089 					,"@!"  				,RetElem(aVld,"ME1_EXTRA",1)	,X3_USADO_EMUSO		,RetElem(aIni,"ME1_EXTRA",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,RetElem(aCmb,"ME1_EXTRA",1)	,RetElem(aCmb,"ME1_EXTRA",2)	,RetElem(aCmb,"ME1_EXTRA",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Extra?"###"Extra?"###"Extra?"###"Quantidade ou item extra"###"Quantidade ou item extra"###"Quantidade ou item extra"
aAdd(aSX3,{"ME1"		,"21"		,"ME1_DTVAL"	,"D"	,008		,00			,STR0090		,STR0090		,STR0090		,STR0091		  			,STR0091	   				,STR0091  					,"@D"  				,RetElem(aVld,"ME1_DTVAL",1)	,X3_USADO_EMUSO		,RetElem(aIni,"ME1_DTVAL",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Validade"###"Validade"###"Validade"###"Data de validade"###"Data de validade"###"Data de validade"
aAdd(aSX3,{"ME1"		,"22"		,"ME1_CODMEN"	,"C"	,006		,00			,STR0092  		,STR0092  		,STR0092  		,STR0093			 		,STR0093	  	   			,STR0093	  				,"@!"  				,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Cod. Memo"###"Cod. Memo"###"Cod. Memo"###"Código Memo"###"Código Memo"###"Código Memo"
aAdd(aSX3,{"ME1"		,"23"		,"ME1_MENSAG"	,"M"	,250		,00			,STR0094  		,STR0094  		,STR0094  		,STR0095					,STR0095					,STR0095					,"@!"  				,""								,X3_USADO_EMUSO		,RetElem(aIni,"ME1_MENSAG",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"V"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Mens.Agrad."###"Mens.Agrad."###"Mens.Agrad."###"Mensagem de agradecimento"###"Mensagem de agradecimento"###"Mensagem de agradecimento"
aAdd(aSX3,{"ME1"		,"24"		,"ME1_VEND"		,"C"	,006		,00			,STR0096  		,STR0096 		,STR0096 		,STR0097 	 				,STR0097  					,STR0097 	   				,"@!"   			,RetElem(aVld,"ME1_VEND",1)		,X3_USADO_EMUSO		,""								,"SA3"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Vendedor"###"Vendedor"###"Vendedor"###"Codigo vendedor"###"Codigo vendedor"###"Codigo vendedor"
aAdd(aSX3,{"ME1"		,"25"		,"ME1_FILORI"	,"C"	,nTamFil	,00			,STR0098 		,STR0098  		,STR0098  		,STR0099					,STR0099	 				,STR0099	  				,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Fil. origem"###"Fil. origem"###"Fil. origem"###"Filial origem"###"Filial origem"###"Filial origem"

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0100) //"Código da filial"
PutHelp("PME1_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0101) //"Código da Lista Presente"
PutHelp("PME1_CODIGO"	,aHelpPor,aHelpEng,aHelpSpa,.T.)   
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0102) //"Nome do evento - combinar descrição do evento e atores (protagonistas)"
PutHelp("PME1_NOME"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0103) //"Código do Cliente Proprietário da Lista"
PutHelp("PME1_CODCLI"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0104) //"Loja do Cliente Proprietário da Lista"
PutHelp("PME1_LOJCLI"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0105) //"Data de emissão da lista de presentes"
PutHelp("PME1_EMISSA"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0106) //"Tipo de evento da lista de presentes"
PutHelp("PME1_TPEVEN"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0107) //"Data da realização do evento da lista de presentes"
PutHelp("PME1_DTEVEN"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0108) //"Data de disponibilização da lista para início de movimentação"
PutHelp("PME1_DTDISP"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0109) //"Tipo da lista de presentes. 1 = Crédito, 2 = Entrega, 3 = Entrega programada"
PutHelp("PME1_TIPO"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0110) //"Nome do local do evento"
PutHelp("PME1_LOCAL"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0075) //"Contato de entrega"
PutHelp("PME1_CONTAT"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0111) //"Determina se a lista foi originada através da web ou através de atendimento direto, em uma loja. 1=Loja, 2=Web"
PutHelp("PME1_ORIGEM"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0112) //"Situação atual da lista, que podem ser duas : 1. Ativa (que determina que a lista foi aberta, porém sem o aceite do organizador), 2. Inativa (estado final da lista, quando a mesma tem o processamento de encerramento de lista realizado)."
PutHelp("PME1_STATUS"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0113) //"Data da última modificação da lista."
PutHelp("PME1_DTREV"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0114) //"Percentual de bônus,  que determina o percentual de bônus a ser creditado para todos os itens comercializados da lista. Seu valor é definido de acordo com o tipo de evento selecionado."
PutHelp("PME1_PBONUS"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0115) //"Indica se uma mensagem de alerta de compra e de agradecimento (para cada compra) deve ser enviada ao organizador, aos atores (protagonistas do evento) e aos compradores, desde que os e-mails estejam informados (SA1 - cadastro de clientes e MEE - cadastro de atores)."
PutHelp("PME1_ALERTA"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0116) //"Determina se haverá integração com o site de e-commerce da empresa com a lista em questão."
PutHelp("PME1_INSITE"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0293) //"Indica se compras 'extras' podem ser processadas nesta lista de casamento. Aplica-se para : 1. Comprar quantidade superior a definida para um determinado produto  indicado na lista de presentes, 2. Comprar um item que não constava na lista original de presentes."
PutHelp("PME1_EXTRA"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0117) //"Data de validade da lista, ela determina a sua vigência final para movimentações."
PutHelp("PME1_DTVAL"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0118) //"Código do campo memo"
PutHelp("PME1_CODMEN"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0119) //"Mensagem de agradecimento que será enviada aos compradores que possuam e-mail definido no cadastro de clientes."
PutHelp("PME1_MENSAG"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0120) //"Código do  vendedor principal da lista."
PutHelp("PME1_VEND",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0121) //"Filial de origem do registro."
PutHelp("PME1_FILORI",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0434) //"Descrição do Organizador da lista de presente."
PutHelp("PME1_DESCCL",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ME2 - Itens da lista de presente      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador padrao
aAdd(aIni,{"ME2_ORIGEM",STR0294}) //'"O"'
aAdd(aIni,{"ME2_SUGEST",'"2"'})
aAdd(aIni,{"ME2_FONTE",'"1"'})
aAdd(aIni,{"ME2_QTDSOL",'1'})
aAdd(aIni,{"ME2_STATUS",'"A"'})
//Combobox
aAdd(aCmb,{"ME2_ORIGEM",{STR0122,STR0122,STR0122}}) //"O=Organizador;C=Comprador"###"O=Organizador;C=Comprador"###"O=Organizador;C=Comprador"
aAdd(aCmb,{"ME2_SUGEST",{STR0051,STR0051,STR0051}}) //"1=Sim;2=Nao"###"1=Sim;2=Nao"###"1=Sim;2=Nao"
aAdd(aCmb,{"ME2_FONTE",{STR0123,STR0123,STR0123}}) //"1=Manual;2=Web;3=PDA"###"1=Manual;2=Web;3=PDA"###"1=Manual;2=Web;3=PDA"
aAdd(aCmb,{"ME2_STATUS",{STR0338,STR0338,STR0338}})
//Validacoes de campo                                     	
aAdd(aVld,{"ME2_CODIGO",'NaoVazio() .AND. ExistCpo("ME1")'})
aAdd(aVld,{"ME2_PRODUT",'NaoVazio() .AND. ExistCpo("SB1")'})
aAdd(aVld,{"ME2_DESCRI",'NaoVazio()'})
aAdd(aVld,{"ME2_UM",'NaoVazio() .AND. ExistCpo("SAH")'})
aAdd(aVld,{"ME2_QTDSOL",'NaoVazio()'})
aAdd(aVld,{"ME2_STATUS",'NaoVazio() .AND. Pertence("APE")'}) 
aAdd(aVld,{"ME2_ORIGEM",'NaoVazio() .AND. Pertence("OC")'}) 
aAdd(aVld,{"ME2_SUGEST",'NaoVazio() .AND. Pertence("12")'})
aAdd(aVld,{"ME2_FONTE",'NaoVazio() .AND. Pertence("123")'})
aAdd(aVld,{"ME2_VEND",'Vazio() .OR. ExistCpo("SA3")'})
aAdd(aVld,{"ME2_ITEM",'NaoVazio()'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"ME2"		,"01"		,"ME2_FILIAL"	,"C"	,nTamFil	,00			,STR0052		,STR0052		,STR0052		,STR0053		  			,STR0053					,STR0053		 			,"@!"  				,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Filial"###"Filial"###"Filial"###"Codigo da filial"###"Codigo da filial"###"Codigo da filial"
aAdd(aSX3,{"ME2"		,"02"		,"ME2_CODIGO"	,"C"	,006		,00			,STR0054 		,STR0054  		,STR0054  		,STR0055   					,STR0055  					,STR0055  					,"@!"  				,RetElem(aVld,"ME2_CODIGO",1)	,X3_USADO_OBRIGATO	,""								,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Codigo lista"###"Codigo lista"###"Codigo lista"###"Codigo da Lista Presente"###"Codigo da Lista Presente"###"Codigo da Lista Presente"
aAdd(aSX3,{"ME2"		,"03"		,"ME2_ITEM"		,"C"	,003		,00			,STR0306  		,STR0306  		,STR0306  		,STR0307  					,STR0307   					,STR0307 					,"@!"  				,RetElem(aVld,"ME2_ITEM",1)		,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"ME2"		,"04"		,"ME2_PRODUT"	,"C"	,aTam[7]	,00			,STR0124  		,STR0124  		,STR0124  		,STR0125  					,STR0125   					,STR0126 					,"@!"  				,RetElem(aVld,"ME2_PRODUT",1)	,X3_USADO_EMUSO		,""								,"SB1"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Cod.produto"###"Cod.produto"###"Cod.produto"###"Codigo Produto da Lista"###"Codigo Produto da Lista"###"Código Produto da Lista"
aAdd(aSX3,{"ME2"		,"05"		,"ME2_DESCRI"	,"C"	,030		,00			,STR0127  		,STR0127  		,STR0127  		,STR0128 					,STR0128  					,STR0128  					,"@!"  				,RetElem(aVld,"ME2_DESCRI",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Desc.Prod."###"Desc.Prod."###"Desc.Prod."###"Desc. Produto da Lista"###"Desc. Produto da Lista"###"Desc. Produto da Lista"
aAdd(aSX3,{"ME2"		,"06"		,"ME2_UM"		,"C"	,002		,00			,STR0129		,STR0129		,STR0130		,STR0131  					,STR0131  					,STR0131   					,"@!"  				,RetElem(aVld,"ME2_UM",1)		,X3_USADO_EMUSO		,""								,"SAH"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Unidade"###"Unidade"###"Unidade."###"Unidade de medida"###"Unidade de medida"###"Unidade de medida"
aAdd(aSX3,{"ME2"		,"07"		,"ME2_QTDSOL"	,"N"	,007		,02			,STR0132  		,STR0132 		,STR0132 		,STR0133 					,STR0133  					,STR0133 					,"@E 9,999.99"   	,RetElem(aVld,"ME2_QTDSOL",1)	,X3_USADO_EMUSO		,RetElem(aIni,"ME2_QTDSOL",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Qtde.solic."###"Qtde.solic."###"Qtde.solic."###"Quantidade solicitada"###"Quantidade solicitada"###"Quantidade solicitada"
aAdd(aSX3,{"ME2"		,"08"		,"ME2_STATUS"	,"C"	,001		,00			,STR0078  		,STR0078 		,STR0078 		,STR0134 					,STR0134  					,STR0134   					,"@!"   			,RetElem(aVld,"ME2_STATUS",1)	,X3_USADO_EMUSO		,RetElem(aIni,"ME2_STATUS",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,RetElem(aCmb,"ME2_STATUS",1)	,RetElem(aCmb,"ME2_STATUS",2)	,RetElem(aCmb,"ME2_STATUS",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Status"###"Status"###"Status"###"Status do item"###"Status do item"###"Status do item"
aAdd(aSX3,{"ME2"		,"09"		,"ME2_QTDATE"	,"N"	,007		,00			,STR0135  		,STR0135 		,STR0135 		,STR0136  					,STR0136  					,STR0136   					,"@E 9,999.99"		,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Atendida"###"Atendida"###"Atendida"###"Quantidade atendida"###"Quantidade atendida"###"Quantidade atendida"
aAdd(aSX3,{"ME2"		,"10"		,"ME2_ORIGEM"	,"C"	,001		,00			,STR0076  		,STR0076 		,STR0076 		,STR0137   					,STR0137   					,STR0137   					,"@!"   			,RetElem(aVld,"ME2_ORIGEM",1)	,X3_USADO_EMUSO		,RetElem(aIni,"ME2_ORIGEM",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,RetElem(aCmb,"ME2_ORIGEM",1)	,RetElem(aCmb,"ME2_ORIGEM",2)	,RetElem(aCmb,"ME2_ORIGEM",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Origem"###"Origem"###"Origem"###"Origem do item"###"Origem do item"###"Origem do item"
aAdd(aSX3,{"ME2"		,"11"		,"ME2_VALUNI"	,"N"	,014		,02			,STR0138  		,STR0138 		,STR0138  		,STR0139  					,STR0139   					,STR0139  			   		,"@E 999,999,999.99",""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Val.unitario"###"Val.unitario"###"Val.unitario"###"Valor unitario"###"Valor unitario"###"Valor unitario"
aAdd(aSX3,{"ME2"		,"12"		,"ME2_SUGEST"	,"C"	,001		,00			,STR0140  		,STR0140 		,STR0140 		,STR0141  					,STR0141   					,STR0141  					,"@!"   			,RetElem(aVld,"ME2_SUGEST",1)	,X3_USADO_EMUSO		,RetElem(aIni,"ME2_SUGEST",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,RetElem(aCmb,"ME2_SUGEST",1)	,RetElem(aCmb,"ME2_SUGEST",2)	,RetElem(aCmb,"ME2_SUGEST",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Sugestão"###"Sugestão"###"Sugestão"###"Item de sugestão"###"Item de sugestão"###"Item de sugestão"
aAdd(aSX3,{"ME2"		,"13"		,"ME2_FONTE"	,"C"	,001		,00			,STR0336  		,STR0336  		,STR0336 		,STR0337   					,STR0337  					,STR0337 					,"@!"   			,RetElem(aVld,"ME2_FONTE",1)	,X3_USADO_EMUSO		,RetElem(aIni,"ME2_FONTE",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,RetElem(aCmb,"ME2_FONTE",1)	,RetElem(aCmb,"ME2_FONTE",2)	,RetElem(aCmb,"ME2_FONTE",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Sugestão"###"Sugestão"###"Sugestão"###"Item de sugestão"###"Item de sugestão"###"Item de sugestão"
aAdd(aSX3,{"ME2"		,"14"		,"ME2_VEND"		,"C"	,006		,00			,STR0096  		,STR0096 		,STR0096 		,STR0097   					,STR0097  	 				,STR0097   					,"@!"   			,RetElem(aVld,"ME2_VEND",1)		,X3_USADO_EMUSO		,""								,"SA3"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Vendedor"###"Vendedor"###"Vendedor"###"Codigo vendedor"###"Codigo vendedor"###"Codigo vendedor"
aAdd(aSX3,{"ME2"		,"15"		,"ME2_FILORI"	,"C"	,nTamFil	,00			,STR0098  		,STR0098  		,STR0098 		,STR0099   					,STR0099					,STR0099					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Fil. origem"###"Fil. origem"###"Fil. origem"###"Filial origem"###"Filial origem"###"Filial origem"

aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0100) //"Código da filial"
PutHelp("PME2_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0101) //"Código da Lista Presente"
PutHelp("PME2_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0142) //"Código do Produto da Lista"
PutHelp("PME2_PRODUT",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0143) //"Descrição do produto"
PutHelp("PME2_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0144) //"Unidade de medida do produto"
PutHelp("PME2_UM",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0145) //"Quantidade solicitada originalmente."
PutHelp("PME2_QTDSOL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0146) //"Indica o status de movimentação do item, que pode ser : A=Aberto, P=Parcial, E=Esgotado."
PutHelp("PME2_STATUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0147) //"Quantidade atendida (comercializada) do item."
PutHelp("PME2_QTDATE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0296) //"Determina se o item é original da lista, identificado com a letra 'O' (organizador) ou se foi incluído por algum movimento originário do comprador, identificado com a letra 'C' (comprador). Itens originados pelo comprador são aqueles que tiveram a sua quantidade estipulada de compra excedida ou eram produtos que não constavam na lista original."
PutHelp("PME2_ORIGEM",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0148) //"Valor unitário original da lista de presentes."
PutHelp("PME2_VALUNI",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0149) //"Determina se o item foi originado de uma lista de sugestão de presentes."
PutHelp("PME2_SUGEST",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0150) //"Determina a fonte do registro, que podem ser : 1=MANUAL, 2=WEB, 3=PDA"
PutHelp("PME2_FONTE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0151) //"Código do  vendedor do item da lista."
PutHelp("PME2_VEND",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0121) //"Filial de origem do registro."
PutHelp("PME2_FILORI",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ME3 - Tipos de evento                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador padrao                                        	
aAdd(aIni,{"ME3_CODIGO",'GetSXENum("ME3","ME3_CODIGO")'})
//Validacoes de campo
aAdd(aVld,{"ME3_CODIGO",'NaoVazio() .AND. ExistChav("ME3")'})
aAdd(aVld,{"ME3_DESCRI",'NaoVazio()'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"ME3"		,"01"		,"ME3_FILIAL"	,"C"	,nTamFil	,00			,STR0052		,STR0052		,STR0052		,STR0053					,STR0053	  				,STR0053		  			,"@!"  				,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Filial"###"Filial"###"Filial"###"Codigo da filial"###"Codigo da filial"###"Codigo da filial"
aAdd(aSX3,{"ME3"		,"02"		,"ME3_CODIGO"	,"C"	,003		,00			,STR0152		,STR0152		,STR0152		,STR0297	   				,STR0297	   				,STR0297	  				,"@!"  				,RetElem(aVld,"ME3_CODIGO",1)	,X3_USADO_OBRIGATO	,RetElem(aIni,"ME3_CODIGO",1)	,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Codigo"###"Codigo"###"Codigo" //"Codigo tipo evento"###"Codigo tipo evento"###"Codigo tipo evento"
aAdd(aSX3,{"ME3"		,"03"		,"ME3_DESCRI"	,"C"	,040		,00			,STR0153  		,STR0153  		,STR0153  		,STR0298  	 				,STR0298   	  				,STR0298   					,"@!"  				,RetElem(aVld,"ME3_DESCRI",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Desc. tipo"###"Desc. tipo"###"Desc. tipo" //"Descrição do Tipo"###"Descrição do Tipo"###"Descrição do Tipo"
aAdd(aSX3,{"ME3"		,"04"		,"ME3_PBONUS"	,"N"	,005		,02			,STR0082		,STR0082		,STR0082		,STR0083	  				,STR0083	 				,STR0083  					,"@E 99.99"			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"% Bônus"###"% Bônus"###"% Bônus"###"Percentual de bônus"###"Percentual de bônus"###"Percentual de bônus"
aAdd(aSX3,{"ME3"		,"05"		,"ME3_CARENC"	,"N"	,003		,00			,STR0154  		,STR0154  		,STR0154  		,STR0155	  				,STR0155					,STR0155   					,"@E 999"			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Carên.bônus"###"Carên.bônus"###"Carên.bônus"###"Carência do bônus"###"Carência do bônus"###"Carência do bônus"
aAdd(aSX3,{"ME3"		,"06"		,"ME3_VENNCC"	,"N"	,003		,00			,STR0156  		,STR0156  		,STR0156  		,STR0157	  				,STR0157	   				,STR0157   			 		,"@E 999"			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Vencto.NCC"###"Vencto.NCC"###"Vencto.NCC"###"Vencimento NCC"###"Vencimento NCC"###"Vencimento NCC"

aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0100) //"Código da filial"
PutHelp("PME3_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0158) //"Código do tipo de evento"
PutHelp("PME3_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0159) //"Descrição do tipo de evento"
PutHelp("PME3_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0160) //"Percentual de bônus que será aplicado nas listas de presentes, que terá o bônus definido pelo tipo de evento."
PutHelp("PME3_PBONUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0161) //"Prazo em dias para o cálculo do prazo de liberação dos créditos de bônus."
PutHelp("PME3_CARENC",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0162) //"Número de dias para cálculo do vencimento da NCC"
PutHelp("PME3_VENNCC",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ME4 - Conta corrente                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})
//Combobox
aAdd(aCmb,{"ME4_TIPREG",{STR0435,STR0435,STR0435}}) //"1=Credito;2=Debito"###"1=Credito;2=Debito"###"1=Credito;2=Debito"

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"ME4"		,"01"		,"ME4_FILIAL"	,"C"	,nTamFil	,00			,STR0052		,STR0052		,STR0052		,STR0053		  			,STR0053		  			,STR0053					,"@!"  				,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Codigo da filial"###"Codigo da filial"###"Codigo da filial" //"Filial"###"Filial"###"Filial"
aAdd(aSX3,{"ME4"		,"02"		,"ME4_CODIGO"	,"C"	,006		,00			,STR0054  		,STR0054  		,STR0054 		,STR0165	  				,STR0165	   				,STR0165	 				,"@!"  				,""								,X3_USADO_OBRIGATO	,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Codigo Lista"###"Codigo Lista"###"Codigo Lista"###"Codigo da Lista"###"Codigo da Lista"###"Codigo da Lista"
aAdd(aSX3,{"ME4"		,"03"		,"ME4_ITLST"	,"C"	,003		,00			,STR0166  		,STR0166  		,STR0166 		,STR0167	 		 		,STR0167			 		,STR0167   			 		,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Item Lista"###"Item Lista"###"Item Lista"###"Item da Lista"###"Item da Lista"###"Item da Lista"
aAdd(aSX3,{"ME4"		,"04"		,"ME4_SEQ"		,"C"	,003		,00			,STR0168  		,STR0168 		,STR0168 		,STR0169   				  	,STR0169  					,STR0169  					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Sequencia"###"Sequencia"###"Sequencia"###"Seq. movimento item"###"Seq. movimento item"###"Seq. movimento item"
aAdd(aSX3,{"ME4"		,"05"		,"ME4_COD"		,"C"	,aTam[7]	,00			,STR0170		,STR0170		,STR0170		,STR0171   					,STR0171   					,STR0171  				 	,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Produto"###"Produto"###"Produto"###"Codigo do Produto"###"Codigo do Produto"###"Codigo do Produto"
aAdd(aSX3,{"ME4"		,"06"		,"ME4_QUANT"	,"N"	,007		,02			,STR0172  		,STR0172  		,STR0172 		,STR0172  			  		,STR0172 			  		,STR0172  		 			,"@E 999,999.99"  	,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Quantidade"###"Quantidade"###"Quantidade"###"Quantidade"###"Quantidade"###"Quantidade"
aAdd(aSX3,{"ME4"		,"07"		,"ME4_VALOR"	,"N"	,012		,02			,STR0173  		,STR0173  		,STR0173 		,STR0174 					,STR0174   					,STR0174  					,"@E 99,999,999.99"	,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Valor Mov"###"Valor Mov"###"Valor Mov"###"Valor da Movimentacao"###"Valor da Movimentacao"###"Valor da Movimentacao"
aAdd(aSX3,{"ME4"		,"08"		,"ME4_TIPREG"	,"C"	,001 		,00			,STR0175  		,STR0175 		,STR0175		,STR0176  			 		,STR0176   					,STR0176			 		,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,X3_OBRIGAT	,""			,RetElem(aCmb,"ME4_TIPREG",1)	,RetElem(aCmb,"ME4_TIPREG",2)	,RetElem(aCmb,"ME4_TIPREG",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Tp Registro"###"Tp Registro"###"Tp Registro"###"Tipo Registro"###"Tipo Registro"###"Tipo Registro"
aAdd(aSX3,{"ME4"		,"09"		,"ME4_TIPO"		,"C"	,001 		,00			,STR0177  		,STR0177  		,STR0177 		,STR0178  					,STR0178  					,STR0178  					,"@!"  				,""								,X3_USADO_EMUSO		,""								,"ZI"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Tp Cred/Deb"###"Tp Cred/Deb"###"Tp Cred/Deb"###"Tipo de Credito/Debito"###"Tipo de Credito/Debito"###"Tipo de Credito/Debito"
aAdd(aSX3,{"ME4"		,"10"		,"ME4_EMPMOV"	,"C"	,002 		,00			,STR0179   		,STR0179 		,STR0179		,STR0180 					,STR0180  					,STR0180 					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Emp Movimen."###"Emp Movimen."###"Emp Movimen."###"Empresa da Movimentacao"###"Empresa da Movimentacao"###"Empresa da Movimentacao"
aAdd(aSX3,{"ME4"		,"11"		,"ME4_FILMOV"	,"C"	,nTamFil	,00			,STR0181  		,STR0181 		,STR0181		,STR0182  					,STR0182  					,STR0182 					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Filial Mov."###"Filial Mov."###"Filial Mov."###"Filial da Movimentacao"###"Filial da Movimentacao"###"Filial da Movimentacao"
aAdd(aSX3,{"ME4"		,"12"		,"ME4_NUMORC"	,"C"	,006		,00			,STR0183  		,STR0183 		,STR0183 		,STR0184					,STR0184					,STR0184					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Orcamento"###"Orcamento"###"Orcamento"###"Orcamento da Movimentacao"###"Orcamento da Movimentacao"###"Orcamento da Movimentacao"
aAdd(aSX3,{"ME4"		,"13"		,"ME4_ITORC"	,"C"	,002		,00			,STR0185  		,STR0185		,STR0185 		,STR0186					,STR0186   					,STR0186					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"It Orcamento"###"It Orcamento"###"It Orcamento"###"Item Orcamento"###"Item Orcamento"###"Item Orcamento"
aAdd(aSX3,{"ME4"		,"14"		,"ME4_PEDIDO"	,"C"	,aTam[8]	,00			,STR0187		,STR0187		,STR0187		,STR0188					,STR0188					,STR0188					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Pedido"###"Pedido"###"Pedido"###"Numero do Pedido de Venda"###"Numero do Pedido de Venda"###"Numero do Pedido de Venda"
aAdd(aSX3,{"ME4"		,"15"		,"ME4_ITPED"	,"C"	,aTam[9]	,00			,STR0189 		,STR0189		,STR0189 		,STR0190  					,STR0190  					,STR0190   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Item Pedido"###"Item Pedido"###"Item Pedido"###"Item do Pedido de Venda"###"Item do Pedido de Venda"###"Item do Pedido de Venda"
aAdd(aSX3,{"ME4"		,"16"		,"ME4_DOC" 		,"C"	,009		,00			,STR0191 		,STR0191 		,STR0191 		,STR0192   					,STR0192  					,STR0192   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Documento"###"Documento"###"Documento"###"Numero do Documento"###"Numero do Documento"###"Numero do Documento"
aAdd(aSX3,{"ME4"		,"17"		,"ME4_SERIE"	,"C"	,003		,00			,STR0193  		,STR0193  		,STR0193		,STR0194	 				,STR0194   					,STR0194   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Serie"###"Serie"###"Serie"###"Serie do Documento"###"Serie do Documento"###"Serie do Documento"
aAdd(aSX3,{"ME4"		,"18"		,"ME4_EMISSA"	,"D"	,008		,00			,STR0195  		,STR0195  		,STR0195 		,STR0196					,STR0196					,STR0196					,"@D"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Dt Emissao"###"Dt Emissao"###"Dt Emissao"###"Data da Emissao Documento"###"Data da Emissao Documento"###"Data da Emissao Documento"
aAdd(aSX3,{"ME4"		,"19"		,"ME4_PRFTIT"	,"C"	,aTam[1]	,00			,STR0197		,STR0197 	 	,STR0197		,STR0198   					,STR0198   					,STR0198   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Prefixo"###"Prefixo"###"Prefixo"###"Prefixo do Titulo"###"Prefixo do Titulo"###"Prefixo do Titulo"
aAdd(aSX3,{"ME4"		,"20"		,"ME4_NUMTIT"	,"C"	,aTam[2]	,00			,STR0199 		,STR0199 		,STR0199 		,STR0200	 				,STR0200					,STR0200  					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Num. Titulo"###"Num. Titulo"###"Num. Titulo"###"Numero do Titulo"###"Numero do Titulo"###"Numero do Titulo"
aAdd(aSX3,{"ME4"		,"21"		,"ME4_PARTIT"	,"C"	,aTam[3]	,00			,STR0201 		,STR0201  		,STR0201		,STR0202	  				,STR0202   					,STR0202  					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Parcela Tit."###"Parcela Tit."###"Parcela Tit."###"Parcela do Titulo"###"Parcela do Titulo"###"Parcela do Titulo"
aAdd(aSX3,{"ME4"		,"22"		,"ME4_TIPTIT"	,"C"	,aTam[4]	,00			,STR0203 		,STR0203 		,STR0203		,STR0203					,STR0203   					,STR0203   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Tipo Titulo"###"Tipo Titulo"###"Tipo Titulo"###"Tipo Titulo"###"Tipo Titulo"###"Tipo Titulo"
aAdd(aSX3,{"ME4"		,"23"		,"ME4_CODCLI"	,"C"	,aTam[5]	,00			,STR0346  		,STR0346		,STR0346 		,STR0346  					,STR0346 					,STR0346					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,"001"		,""			,"S"	,""}) 
aAdd(aSX3,{"ME4"		,"24"		,"ME4_LOJCLI"	,"C"	,aTam[6]	,00			,STR0060		,STR0060		,STR0060		,STR0061 					,STR0061  					,STR0061 					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,X3_OBRIGAT ,""			,""								,""								,""								,""			,""		,""			,"002"		,""			,"S"	,""}) //"Loja"###"Loja"###"Loja"###"Loja cliente organizador"###"Loja cliente organizador"###"Loja cliente organizador"
aAdd(aSX3,{"ME4"		,"25"		,"ME4_NOMCLI"	,"C"	,aTam[13]	,00			,STR0347		,STR0347		,STR0347		,STR0347 					,STR0347  					,STR0347 					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,X3_OBRIGAT ,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"ME4"		,"26"		,"ME4_OBS"	,"C"	,100     	,00			,STR0416		,STR0416		,STR0416		,STR0416 					,STR0416  					,STR0416 					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"R"		,X3_OBRIGAT ,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})

aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0204) //"Filial do Sistema"
PutHelp("PME4_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0165) //"Codigo da Lista"
PutHelp("PME4_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0167) //"Item da Lista"
PutHelp("PME4_ITLST",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0205) //"Sequencia de movimentacao do item"
PutHelp("PME4_SEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0171) //"Codigo do Produto"
PutHelp("PME4_COD",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0172) //"Quantidade"
PutHelp("PME4_QUANT",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0174) //"Valor da Movimentacao"
PutHelp("PME4_VALOR",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0176) //"Tipo Registro"
PutHelp("PME4_TIPREG",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0178) //"Tipo de Credito/Debito"
PutHelp("PME4_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0180) //"Empresa da Movimentacao"
PutHelp("PME4_EMPMOV",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0182) //"Filial da Movimentacao"
PutHelp("PME4_FILMOV",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0184) //"Orcamento da Movimentacao"
PutHelp("PME4_NUMORC",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0186) //"Item Orcamento"
PutHelp("PME4_ITORC",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0188) //"Numero do Pedido de Venda"
PutHelp("PME4_PEDIDO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0190) //"Item do Pedido de Venda"
PutHelp("PME4_ITPED",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0192) //"Numero do Documento"
PutHelp("PME4_DOC",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0194) //"Serie do Documento"
PutHelp("PME4_SERIE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0196) //"Data da Emissao Documento"
PutHelp("PME4_EMISSA",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0198) //"Prefixo do Titulo"
PutHelp("PME4_PRFTIT",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0200) //"Numero do Titulo"
PutHelp("PME4_NUMTIT",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0202) //"Parcela do Titulo"
PutHelp("PME4_PARTIT",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0203) //"Tipo Titulo"
PutHelp("PME4_TIPTIT",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0348) //"Código de cliente"
PutHelp("PME4_CODCLI"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0349) //"Loja do cliente"
PutHelp("PME4_LOJCLI"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0350) //"Nome do cliente"
PutHelp("PME4_NOMCLI"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0417) //"Observação para Cancelamento de crédito"
PutHelp("PME4_OBS"   	,aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ME5 - Tipo de atores                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador padrao                                        	
aAdd(aIni,{"ME5_CODIGO",'GetSXENum("ME5","ME5_CODIGO")'})
//Validacoes de campo
aAdd(aVld,{"ME5_CODIGO",'NaoVazio() .AND. ExistChav("ME5")'})
aAdd(aVld,{"ME5_DESCRI",'NaoVazio()'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"ME5"		,"01"		,"ME5_FILIAL"	,"C"	,nTamFil	,00			,STR0052		,STR0052		,STR0052		,STR0053					,STR0053		  			,STR0053	 				,"@!"  				,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Filial"###"Filial"###"Filial"###"Codigo da filial"###"Codigo da filial"###"Codigo da filial"
aAdd(aSX3,{"ME5"		,"02"		,"ME5_CODIGO"	,"C"	,002		,00			,STR0152 		,STR0152  		,STR0152 		,STR0206  					,STR0206   					,STR0206 					,"@!"  				,RetElem(aVld,"ME5_CODIGO",1)	,X3_USADO_OBRIGATO	,RetElem(aIni,"ME5_CODIGO",1)	,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Codigo"###"Codigo"###"Codigo"###"Codigo do tipo de ator"###"Codigo do tipo de ator"###"Codigo do tipo de ator"
aAdd(aSX3,{"ME5"		,"03"		,"ME5_DESCRI"	,"C"	,020		,00			,STR0207  		,STR0207  		,STR0207  		,STR0208 	  				,STR0208	   				,STR0208 					,"@!"  				,RetElem(aVld,"ME5_DESCRI",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Tipo ator"###"Tipo ator"###"Tipo ator"###"Descrição tipo ator"###"Descrição tipo ator"###"Descrição tipo ator"

aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0100) //"Código da filial"
PutHelp("PME5_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0209) //"Código do tipo de ator"
PutHelp("PME5_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0210) //"Descrição do tipo do ator"
PutHelp("PME5_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ME7 - Cabecalho da Sugestão da lista de presentes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})

//Inicializador padrao                                        	
aAdd(aIni,{"ME7_STATUS",'"1"'})

//Combobox
aAdd(aCmb,{"ME7_STATUS",{STR0339,STR0339,STR0339}}) //"1=Ativa;2=Inativa"

//Validacoes de campo
aAdd(aVld,{"ME7_CODIGO"	,'NaoVazio() .AND. ExistChav("ME7")'})
aAdd(aVld,{"ME7_STATUS"	,'Pertence("12")'})
aAdd(aVld,{"ME7_TIPLIS" ,'NaoVazio() .AND. ExistCpo("ME3")'}) 

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN ,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"ME7"		,"01"		,"ME7_FILIAL"	,"C"	,nTamFil	,00			,STR0052		,STR0052		,STR0052		,STR0053		   			,STR0053		   			,STR0053	  				,"@!"  				,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		 ,""		,""			,""			,"S"	,""}) //"Filial"###"Filial"###"Filial"###"Codigo da filial"###"Codigo da filial"###"Codigo da filial"
aAdd(aSX3,{"ME7"		,"02"		,"ME7_CODIGO"	,"C"	,006		,00			,STR0388 		,STR0388 		,STR0388   		,STR0388  					,STR0388  					,STR0388 					,"@!"  				,RetElem(aVld,"ME7_CODIGO",1)	,X3_USADO_OBRIGATO	,""								,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		 ,""		,""			,""			,"S"	,""}) //"Código Sugestão Lista"###"Código Sugestão Lista"###"Código Sugestão Lista"###"Código Sugestão Lista" ###"Código Sugestão Lista"###"Código Sugestão Lista"
aAdd(aSX3,{"ME7"		,"03"		,"ME7_DESCRI"	,"C"	,040		,00			,STR0389  		,STR0389		,STR0389 		,STR0389		  			,STR0389	   				,STR0389  					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_OBRIGAT 	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		 ,""		,""			,""			,"S"	,""}) //"Descricao"###"Descricao"###"Descricao"###"Descricao"###"Descricao"###"Descricao"
aAdd(aSX3,{"ME7"		,"04"		,"ME7_STATUS"	,"C"	,001		,00			,STR0390  		,STR0390		,STR0390 		,STR0390  					,STR0390 					,STR0390					,"@!"  				,RetElem(aVld,"ME7_STATUS",1)	,X3_USADO_EMUSO		,RetElem(aIni,"ME7_STATUS",1)	,""		,1			,X3_OBRIGAT     ,""			,""			,"S"		,"S"		,"V"		,"R"		,""			,""			,RetElem(aCmb,"ME7_STATUS",1)	,RetElem(aCmb,"ME7_STATUS",2)	,""								,""			,""		 ,""		,""			,""			,"S"	,""}) //"Status"###"Status"###"Status"###"Status"###"Status"###"Status"
aAdd(aSX3,{"ME7"		,"05"		,"ME7_TIPLIS"	,"C"	,003		,00			,STR0391  		,STR0391		,STR0391 		,STR0391  					,STR0391 					,STR0391					,"@!"  				,RetElem(aVld,"ME7_TIPLIS",1)	,X3_USADO_EMUSO		,""								,"ME3C"	,1			,X3_OBRIGAT     ,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,"INCLUI",""		,""			,""			,"S"	,""}) //"Tipo de Evento"###"Tipo de Evento"###"Tipo de Evento"###"Tipo de Evento"###"Tipo de Evento"###"Tipo de Evento"
aAdd(aSX3,{"ME7"		,"06"		,"ME7_DESCTP"	,"C"	,040		,00			,STR0392		,STR0392		,STR0392		,STR0392 					,STR0392  					,STR0061 					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_OBRIGAT     ,""			,""			,"S"		,"S"		,""			,"R"		,""		 	,""			,""								,""								,""								,""			,""		 ,""		,""			,""			,"S"	,""}) //"Descrição do Evento"###"Descrição do Evento"###"Descrição do Evento"###"Descrição do Evento"###"Descrição do Evento"###"Descrição do Evento"

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0100) //"Código da filial"
PutHelp("PME7_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0388) //"Código da Sugestão Lista Presente"
PutHelp("PME7_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)   
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0389) //Descrição da Sugestão da Lista de Presente"
PutHelp("PME7_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0390) //"Status da Lista"
PutHelp("PME7_STATUS",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0391) //"Código do Tipo de Evento"
PutHelp("PME7_TIPLIS",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0392) //"Descrição do Tipo de Evento"
PutHelp("PME7_DESCTP",aHelpPor,aHelpEng,aHelpSpa,.T.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ME8 - Itens da Sugestão da lista de presentes 	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})

//Validacoes de campo
aAdd(aVld,{"ME8_CODIGO"	,'NaoVazio() .AND. ExistChav("ME8")'})
aAdd(aVld,{"ME8_FACIL"	,'NaoVazio() .AND. ExistCpo("ACU")'}) 
aAdd(aVld,{"ME8_GRPLIS" ,'NaoVazio() .AND. ExistCpo("ACU")'}) 
aAdd(aVld,{"ME8_CODPRO" ,'NaoVazio() .AND. ExistCpo("SB1")'}) 

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN ,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"ME8"		,"01"		,"ME8_FILIAL"	,"C"	,nTamFil	,00			,STR0052		,STR0052		,STR0052		,STR0053		   			,STR0053		   			,STR0053	  				,"@!"  				,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		 ,""			,""			,""			,"S"	,""}) //"Filial"###"Filial"###"Filial"###"Codigo da filial"###"Codigo da filial"###"Codigo da filial"
aAdd(aSX3,{"ME8"		,"02"		,"ME8_CODIGO"	,"C"	,006		,00			,STR0388 		,STR0388 		,STR0388   		,STR0388  					,STR0388  					,STR0388 					,"@!"  				,RetElem(aVld,"ME8_CODIGO",1)	,X3_USADO_OBRIGATO	,""								,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		 ,""			,""			,""			,"S"	,""}) //"Código Sugestão Lista"###"Código Sugestão Lista"###"Código Sugestão Lista"###"Código Sugestão Lista" ###"Código Sugestão Lista"###"Código Sugestão Lista"
aAdd(aSX3,{"ME8"		,"03"		,"ME8_FACIL"	,"C"	,006		,00			,STR0393  		,STR0393		,STR0393 		,STR0393		  			,STR0393	   				,STR0393  					,"@!"  				,RetElem(aVld,"ME8_FACIL",1)	,X3_USADO_EMUSO		,""								,"ME3C"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		 ,""			,""			,""			,"S"	,""}) //"Facilitador"###"Facilitador"###"Facilitador"###"Facilitador"###"Facilitador"###"Facilitador"
aAdd(aSX3,{"ME8"		,"04"		,"ME8_DESFAC"	,"C"	,030		,00			,STR0394  		,STR0394		,STR0394 		,STR0394  					,STR0394 					,STR0394					,"@!"  				,""                           	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		 ,""			,""			,""			,"S"	,""}) //"Descrição do Facilitador"###"Descrição do Facilitador"###"Descrição do Facilitador"###"Descrição do Facilitador"###"Descrição do Facilitador"###"Descrição do Facilitador"
aAdd(aSX3,{"ME8"		,"05"		,"ME8_GRPLIS"	,"C"	,006		,00			,STR0395  		,STR0395		,STR0395 		,STR0395  					,STR0395 					,STR0395					,"@!"  				,RetElem(aVld,"ME8_GRPLIS",1)	,X3_USADO_EMUSO		,""								,"ME3C"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		 ,""			,""			,""			,"S"	,""}) //"Grupo da Lista"###"Grupo da Lista"###"Grupo da Lista"###"Grupo da Lista"###"Grupo da Lista"###"Grupo da Lista"
aAdd(aSX3,{"ME8"		,"06"		,"ME8_DESGRP"	,"C"	,030		,00			,STR0396		,STR0396		,STR0396		,STR0396 					,STR0396  					,STR0066 					,"@!"  				,""                            	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT ,""			,""								,""								,""								,""			,""		 ,""			,""			,""			,"S"	,""}) //"Descrição do Grupo"###"Descrição do Grupo"###"Descrição do Grupo"###"Descrição do Grupo"###"Descrição do Evento"###"Descrição do Grupo"
aAdd(aSX3,{"ME8"		,"07"		,"ME8_CODPRO"	,"C"	,015		,00			,STR0397		,STR0397		,STR0397		,STR0397 					,STR0397  					,STR0067 					,"@!"  				,RetElem(aVld,"ME8_CODPRO",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT ,""			,""								,""								,""								,""			,""		 ,""			,""			,""			,"S"	,""}) //"Código do Produto"###"Código do Produto"###"Código do Produto"###"Código do Produto"###"Código do Produto"###"Código do Produto"
aAdd(aSX3,{"ME8"		,"08"		,"ME8_DESPRO"	,"C"	,040		,00			,STR0398		,STR0398		,STR0398		,STR0398 					,STR0398  					,STR0068 					,"@!"  				,""                            	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT ,""			,""								,""								,""								,""			,""		 ,""			,""			,""			,"S"	,""}) //"Descrição do Produto"###"Descrição do Produto"###"Descrição do Produto"###"Descrição do Produto"###"Descrição do Produto"###"Descrição do Produto"

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0100) //"Código da filial"
PutHelp("PME8_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0388) //"Código da Sugestão Lista Presente"
PutHelp("PME8_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)   
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0393) //"Facilitador"
PutHelp("PME8_FACIL" ,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0394) //"Descrição do Facilitador"
PutHelp("PME8_DESFAC",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0395) //"Grupo da Lista"
PutHelp("PME8_GRPLIS",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0396) //"Descrição do Grupo"
PutHelp("PME8_DESGRP",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0397) //"Código do Produto"
PutHelp("PME8_CODPRO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0398) //"Descrição do Produto"
PutHelp("PME8_DESPRO",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MED - Cadastro de mensagens para presentes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador padrao                                        	
aAdd(aIni,{"MED_CODIGO",'GetSXENum("MED","MED_CODIGO")'})
//Validacoes de campo
aAdd(aVld,{"MED_CODIGO",'NaoVazio() .AND. ExistChav("MED")'})
aAdd(aVld,{"MED_DESCRI",'NaoVazio()'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"MED"		,"01"		,"MED_FILIAL"	,"C"	,nTamFil	,00			,STR0052		,STR0052		,STR0052		,STR0053					,STR0053	  				,STR0053	 				,"@!"  				,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Filial"###"Filial"###"Filial"###"Codigo da filial"###"Codigo da filial"###"Codigo da filial"
aAdd(aSX3,{"MED"		,"02"		,"MED_CODIGO"	,"C"	,002		,00			,STR0152 		,STR0152  		,STR0152 		,STR0211	   				,STR0211	 				,STR0211 	  				,"@!"  				,RetElem(aVld,"MED_CODIGO",1)	,X3_USADO_OBRIGATO	,RetElem(aIni,"MED_CODIGO",1)	,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Codigo"###"Codigo"###"Codigo"###"Codigo da mensagem"###"Codigo da mensagem"###"Codigo da mensagem"
aAdd(aSX3,{"MED"		,"03"		,"MED_DESCRI"	,"M"	,250		,00			,STR0212  		,STR0212   		,STR0212  		,STR0213 					,STR0213   					,STR0213  					,"@!"  				,RetElem(aVld,"ME5_DESCRI",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Descriçao"###"Descriçao"###"Descriçao"###"Descriçao da mensagem"###"Descriçao da mensagem"###"Descriçao da mensagem"

aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0100) //"Código da filial"
PutHelp("PMED_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0214) //"Código da mensagem pré-definida"
PutHelp("PMED_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0215) //"Descrição da mensagem pré-definida"
PutHelp("PMED_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MEE - Cadastro de atores da lista de presentes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})
//Validacoes de campo
aAdd(aVld,{"MEE_CODLIS",'NaoVazio() .AND. ExistCpo("ME1")'})
aAdd(aVld,{"MEE_CODATO",'NaoVazio() .AND. ExistCpo("ME5")'})
aAdd(aVld,{"MEE_NOME",'NaoVazio()'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"MEE"		,"01"		,"MEE_FILIAL"	,"C"	,nTamFil	,00			,STR0052		,STR0052		,STR0052		,STR0053					,STR0053	 				,STR0053					,"@!"  				,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Filial"###"Filial"###"Filial"###"Codigo da filial"###"Codigo da filial"###"Codigo da filial"
aAdd(aSX3,{"MEE"		,"02"		,"MEE_CODLIS"	,"C"	,006		,00			,STR0054 		,STR0054  		,STR0054  		,STR0055  					,STR0055   					,STR0055  					,"@!"  				,RetElem(aVld,"MEE_CODLIS",1)	,X3_USADO_OBRIGATO	,""								,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Codigo Lista"###"Codigo Lista"###"Codigo Lista"###"Codigo da Lista Presente"###"Codigo da Lista Presente"###"Codigo da Lista Presente"
aAdd(aSX3,{"MEE"		,"03"		,"MEE_CODATO"	,"C"	,002		,00			,STR0216   		,STR0216  		,STR0216  		,STR0206  					,STR0206  					,STR0206   					,"@!"  				,RetElem(aVld,"MEE_CODATO",1)	,X3_USADO_EMUSO		,""								,"ME5C"	,1			,X3_RESER		,""			,"S"		,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Codigo ator"###"Codigo ator"###"Codigo ator"###"Codigo do tipo de ator"###"Codigo do tipo de ator"###"Codigo do tipo de ator"
aAdd(aSX3,{"MEE"		,"04"		,"MEE_TPATOR"	,"C"	,020		,00			,STR0207  		,STR0207  		,STR0207  		,STR0208 	  				,STR0208   					,STR0208 					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,"V"		,"V"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Tipo ator"###"Tipo ator"###"Descrição tipo ator"###"Descrição tipo ator"###"Descrição tipo ator"
aAdd(aSX3,{"MEE"		,"05"		,"MEE_NOME"		,"C"	,030		,00			,STR0217		,STR0217		,STR0217		,STR0218	   				,STR0218	  				,STR0218	 				,"@!"  				,RetElem(aVld,"MEE_NOME",1)		,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Nome"###"Nome"###"Nome"###"Nome do ator"###"Nome do ator"###"Nome do ator"
aAdd(aSX3,{"MEE"		,"06"		,"MEE_EMAIL"	,"C"	,040		,00			,STR0219		,STR0219		,STR0219		,STR0220	  				,STR0220	  				,STR0220					,"@&"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"E-mail"###"E-mail"###"E-mail"###"E-mail do ator"###"E-mail do ator"###"E-mail do ator"

aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0100) //"Código da filial"
PutHelp("PMEE_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0101) //"Código da Lista Presente"
PutHelp("PMEE_CODLIS",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0209) //"Código do tipo de ator"
PutHelp("PMEE_CODATO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0210) //"Descrição do tipo do ator"
PutHelp("PMEE_TPATOR",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0221) //"Nome do ator do evento (protagonista)"
PutHelp("PMEE_NOME",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0222) //"Endereço de e-mail do ator (protagonista) do evento"
PutHelp("PMEE_EMAIL",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MEF - Prazo entrega programada             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})  
//Inicializador padrao                                        	
aAdd(aIni,{"MEF_CODIGO",'GetSXENum("MEF","MEF_CODIGO")'})
aAdd(aIni,{"MEF_ENTFDS",'"1"'})  
//Combobox
aAdd(aCmb,{"MEF_PONTO",{STR0223,STR0223,STR0223}}) //'1=Antes;2=Depois'###'1=Antes;2=Depois'###'1=Antes;2=Depois'
aAdd(aCmb,{"MEF_ENTFDS",{STR0224,STR0224,STR0224}}) //'1=Sim;2=Nao'###'1=Sim;2=Nao'###'1=Sim;2=Nao'
//Validacoes de campo
aAdd(aVld,{"MEF_CODIGO",'NaoVazio() .AND. ExistChav("MEF")'})
aAdd(aVld,{"MEF_DESCRI",'NaoVazio()'})
aAdd(aVld,{"MEF_DIAS",'NaoVazio()'})
aAdd(aVld,{"MEF_PONTO",'NaoVazio() .AND. Pertence("12")'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"MEF"		,"01"		,"MEF_FILIAL"	,"C"	,nTamFil	,00			,STR0052		,STR0052		,STR0052		,STR0053		 			,STR0053					,STR0053	   				,"@!"  				,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Filial"###"Filial"###"Filial"###"Codigo da filial"###"Codigo da filial"###"Codigo da filial"
aAdd(aSX3,{"MEF"		,"02"		,"MEF_CODIGO"	,"C"	,002		,00			,STR0152		,STR0152  		,STR0152		,STR0225  					,STR0225   					,STR0225  					,"@!"  				,RetElem(aVld,"MEF_CODIGO",1)	,X3_USADO_OBRIGATO	,RetElem(aIni,"MEF_CODIGO",1)	,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Codigo"###"Codigo"###"Codigo"###"Codigo do PE programado"###"Codigo do PE programado"###"Codigo do PE programado"
aAdd(aSX3,{"MEF"		,"03"		,"MEF_DESCRI"	,"C"	,015		,00			,STR0212  		,STR0212  		,STR0212  		,STR0226  					,STR0226   					,STR0226  					,"@!"  				,RetElem(aVld,"MEF_DESCRI",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Descriçao"###"Descriçao"###"Descriçao"###"Desc. do PE programado"###"Desc. do PE programado"###"Desc. do PE programado"
aAdd(aSX3,{"MEF"		,"04"		,"MEF_DIAS"		,"N"	,003		,00			,STR0227  		,STR0227  		,STR0227   		,STR0228					,STR0228	   				,STR0228					,"@E 999"  			,RetElem(aVld,"MEF_DIAS",1)		,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Dias calc."###"Dias calc."###"Dias calc."###"Dias cálculo"###"Dias cálculo"###"Dias cálculo"
aAdd(aSX3,{"MEF"		,"05"		,"MEF_PONTO"	,"C"	,001		,00			,STR0229  		,STR0229  		,STR0229  		,STR0230   					,STR0230					,STR0230					,"@!"  				,RetElem(aVld,"MEF_PONTO",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,RetElem(aCmb,"MEF_PONTO",1)	,RetElem(aCmb,"MEF_PONTO",2)	,RetElem(aCmb,"MEF_PONTO",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Ponto calc."###"Ponto calc."###"Ponto calc."###"Ponto calculo"###"Ponto calculo"###"Ponto calculo"
aAdd(aSX3,{"MEF"		,"06"		,"MEF_QTDMIN"	,"N"	,008		,02			,STR0231 		,STR0231  		,STR0231  		,STR0232					,STR0232					,STR0232   					,"@E 99,999.99"  	,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Qtd.Min.Ent."###"Qtd.Min.Ent."###"Qtd.Min.Ent."###"Qtde. minima entrega"###"Qtde. minima entrega"###"Qtde. minima entrega"
aAdd(aSX3,{"MEF"		,"07"		,"MEF_VALMIN"	,"N"	,014		,02			,STR0233  		,STR0233  		,STR0233  		,STR0234   					,STR0234   					,STR0234					,"@E 999,999,999.99",""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Val.Min.Ent."###"Val.Min.Ent."###"Val.Min.Ent."###"Valor minimo entrega"###"Valor minimo entrega"###"Valor minimo entrega"
aAdd(aSX3,{"MEF"		,"08"		,"MEF_ENTFDS"	,"C"	,001		,00			,STR0235		,STR0235		,STR0235		,STR0236  					,STR0236   					,STR0236  					,"@!"  				,""								,X3_USADO_EMUSO		,RetElem(aIni,"MEF_ENTFDS",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,RetElem(aCmb,"MEF_ENTFDS",1)	,RetElem(aCmb,"MEF_ENTFDS",2)	,RetElem(aCmb,"MEF_ENTFDS",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Ent.FDS?"###"Ent.FDS?"###"Ent.FDS?"###"Entrega final de semana"###"Entrega final de semana"###"Entrega final de semana"

aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0100) //"Código da filial"
PutHelp("PMEF_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0237) //"Código do prazo de entrega programado"
PutHelp("PMEF_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0238) //"Descrição do prazo de entrega programado"
PutHelp("PMEF_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0331) //"Número de dias para o cálculo do prazo de entrega programado."
PutHelp("PMEF_DIAS",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0239) //"Ponto (momento) para o cálculo de dias, que podem ser dois : ANTES (1) ou DEPOIS(2) da data de evento."
PutHelp("PMEF_PONTO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0240) //"Quantidade mínima de itens para entrega. Este item não será válido para a última data de entrega definida."
PutHelp("PMEF_QTDMIN",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0241) //"Valor mínimo que deve ser atingido para que a entrega seja efetuada. Este item não será válido para a última data de entrega definida."
PutHelp("PMEF_VALMIN",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0242) //"Determina se a data de entrega a ser calculada, pode cair em um dia de final de semana, caso contrário a data a ser calculada deverá utilizar uma próxima data válida."
PutHelp("PMEF_ENTFDS",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MEG - Tipo evento x Tipo ator              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})  
//Validacoes de campo
aAdd(aVld,{"MEG_CODEVE",'NaoVazio() .AND. ExistCpo("ME3")'})
aAdd(aVld,{"MEG_CODATO",'NaoVazio() .AND. ExistCpo("ME5")'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"MEG"		,"01"		,"MEG_FILIAL"	,"C"	,nTamFil	,00			,STR0052		,STR0052		,STR0052		,STR0053	   				,STR0053	  				,STR0053					,"@!"  				,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Filial"###"Filial"###"Filial"###"Codigo da filial"###"Codigo da filial"###"Codigo da filial"
aAdd(aSX3,{"MEG"		,"02"		,"MEG_CODEVE"	,"C"	,003		,00			,STR0243  		,STR0243  		,STR0243  		,STR0244					,STR0244   					,STR0244 	 				,"@!"  				,RetElem(aVld,"MEG_CODEVE",1)	,X3_USADO_OBRIGATO	,""								,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Cod.evento"###"Cod.evento"###"Cod.evento"###"Cod. tipo de evento"###"Cod. tipo de evento"###"Cod. tipo de evento"
aAdd(aSX3,{"MEG"		,"03"		,"MEG_CODATO"	,"C"	,002		,00			,STR0245  		,STR0245   		,STR0245  		,STR0246	  				,STR0246	 				,STR0246	 				,"@!"  				,RetElem(aVld,"MEG_CODATO",1)	,X3_USADO_EMUSO		,""								,"ME5C"	,1			,X3_RESER		,""			,"S"		,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Cod.ator"###"Cod.ator"###"Cod.ator"###"Codigo tipo ator"###"Codigo tipo ator"###"Codigo tipo ator"
aAdd(aSX3,{"MEG"		,"04"		,"MEG_DESCRI"	,"C"	,020		,00			,STR0207  		,STR0207  		,STR0207  		,STR0247	 				,STR0247					,STR0247	 				,"@!"  				,""								,X3_USADO_EMUSO		,RetElem(aIni,"MEG_DESCRI",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,"V"		,"V"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Tipo ator"###"Tipo ator"###"Tipo ator"###"Descriçao tipo ator"###"Descriçao tipo ator"###"Descriçao tipo ator"

aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0100) //"Código da filial"
PutHelp("PMEG_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0158) //"Código do tipo de evento"
PutHelp("PMEG_CODEVE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0209) //"Código do tipo de ator"
PutHelp("PMEG_CODATO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0210) //"Descrição do tipo do ator"
PutHelp("PMEG_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MEH - Prazo prog. lista de presente          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})  
//Inicializador padrao                                        	
aAdd(aIni,{"MEH_ENTFDS",'"1"'})
//Combobox
aAdd(aCmb,{"MEH_ENTFDS",{STR0224,STR0224,STR0224}}) //'1=Sim;2=Nao'###'1=Sim;2=Nao'###'1=Sim;2=Nao'
//Validacoes de campo
aAdd(aVld,{"MEH_CODLIS",'NaoVazio() .AND. ExistCpo("ME1")'})
aAdd(aVld,{"MEH_SEQ",'NaoVazio()'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"MEH"		,"01"		,"MEH_FILIAL"	,"C"	,nTamFil	,00			,STR0052		,STR0052		,STR0052		,STR0053					,STR0053		  			,STR0053		   			,"@!"  				,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RES			,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Filial"###"Filial"###"Filial"###"Codigo da filial"###"Codigo da filial"###"Codigo da filial"
aAdd(aSX3,{"MEH"		,"02"		,"MEH_CODLIS"	,"C"	,006		,00			,STR0054  		,STR0054  		,STR0054  		,STR0101 					,STR0101   					,STR0101   					,"@!"  				,RetElem(aVld,"MEH_CODLIS",1)	,X3_USADO_OBRIGATO	,""								,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Codigo Lista"###"Codigo Lista"###"Codigo Lista"###"Código da Lista Presente"###"Código da Lista Presente"###"Código da Lista Presente"
aAdd(aSX3,{"MEH"		,"03"		,"MEH_SEQ" 		,"C"	,002		,00			,STR0168  		,STR0168  		,STR0168 		,STR0168  					,STR0168  			  		,STR0168 		   			,"@!"  				,RetElem(aVld,"MEH_SEQ",1)		,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Sequencia"###"Sequencia"###"Sequencia"###"Sequencia"###"Sequencia"###"Sequencia"
aAdd(aSX3,{"MEH"		,"04"		,"MEH_PRAZO" 	,"D"	,008		,00			,STR0248  		,STR0248  		,STR0248 		,STR0249 					,STR0249 					,STR0249   					,"@D"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"P.Entrega"###"P.Entrega"###"P.Entrega"###"Prazo entrega programado"###"Prazo entrega programado"###"Prazo entrega programado"
aAdd(aSX3,{"MEH"		,"05"		,"MEH_QTDMIN" 	,"N"	,008		,02			,STR0231  		,STR0231  		,STR0231 		,STR0232  					,STR0232					,STR0232  					,"@E 99,999.99"		,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Qtd.Min.Ent."###"Qtd.Min.Ent."###"Qtd.Min.Ent."###"Qtde. minima entrega"###"Qtde. minima entrega"###"Qtde. minima entrega"
aAdd(aSX3,{"MEH"		,"06"		,"MEH_VALMIN" 	,"N"	,014		,02			,STR0233  		,STR0233  		,STR0233 		,STR0234   					,STR0234	 				,STR0234   					,"@E 999,999,999.99",""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Val.Min.Ent."###"Val.Min.Ent."###"Val.Min.Ent."###"Valor minimo entrega"###"Valor minimo entrega"###"Valor minimo entrega"
aAdd(aSX3,{"MEH"		,"07"		,"MEH_ENTFDS"	,"C"	,001		,00			,STR0235		,STR0235		,STR0235		,STR0236  					,STR0236					,STR0236   					,"@!"  				,""								,X3_USADO_EMUSO		,RetElem(aIni,"MEH_ENTFDS",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,X3_OBRIGAT	,""			,RetElem(aCmb,"MEH_ENTFDS",1)	,RetElem(aCmb,"MEH_ENTFDS",2)	,RetElem(aCmb,"MEH_ENTFDS",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Ent.FDS?"###"Ent.FDS?"###"Ent.FDS?"###"Entrega final de semana"###"Entrega final de semana"###"Entrega final de semana"

aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0100) //"Código da filial"
PutHelp("PMEH_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0101) //"Código da Lista Presente"
PutHelp("PMEH_CODLIS",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0250) //"Sequencia de prazos de entrega"
PutHelp("PMEH_SEQ",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0251) //"Prazo de entrega programado"
PutHelp("PMEH_PRAZO",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0240) //"Quantidade mínima de itens para entrega. Este item não será válido para a última data de entrega definida."
PutHelp("PMEH_QTDMIN",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0241) //"Valor mínimo que deve ser atingido para que a entrega seja efetuada. Este item não será válido para a última data de entrega definida."
PutHelp("PMEH_VALMIN",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0242) //"Determina se a data de entrega a ser calculada, pode cair em um dia de final de semana, caso contrário a data a ser calculada deverá utilizar uma próxima data válida."
PutHelp("PMEH_ENTFDS",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SL2 - Itens do orcamento                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador padrao
aAdd(aIni,{"L2_MSGLPRE",'IIf(SuperGetMV("MV_LJLSPRE",.T.,.F.) .AND. !(FunName () $ "LOJA720|FATA720") .AND. !INCLUI,Lj843RtSYP(SL2->L2_MSMLPRE),"")'})
aAdd(aIni,{"L2_REVLPRE",'IIf(SuperGetMV("MV_LJLSPRE",.T.,.F.) .AND. !(FunName () $ "LOJA720|FATA720") .AND. !INCLUI,Lj843RtSYP(SL2->L2_REMLPRE),"")'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"SL2"		,"01"		,"L2_CODLPRE"	,"C"	,006		,00			,STR0303		,STR0303		,STR0303		,STR0304  					,STR0304					,STR0304   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SL2"		,"02"		,"L2_ITLPRE"	,"C"	,003		,00			,STR0306		,STR0306		,STR0306		,STR0307  					,STR0307					,STR0307   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SL2"		,"03"		,"L2_MSMLPRE"	,"C"	,aTam[14]	,00			,STR0309		,STR0309		,STR0309		,STR0313  					,STR0313					,STR0313   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SL2"		,"04"		,"L2_MSGLPRE"	,"M"	,aTam[15]	,00			,STR0312		,STR0312		,STR0312		,STR0310  					,STR0310					,STR0310   					,"@!"  				,""								,X3_USADO_EMUSO		,RetElem(aIni,"L2_MSGLPRE",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"V"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SL2"		,"05"		,"L2_REMLPRE"	,"C"	,006		,00			,STR0315		,STR0315		,STR0315		,STR0316  					,STR0316					,STR0316   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SL2"		,"06"		,"L2_REVLPRE"	,"C"	,030		,00			,STR0318		,STR0318		,STR0318		,STR0319  					,STR0319					,STR0319   					,"@!"  				,""								,X3_USADO_EMUSO		,RetElem(aIni,"L2_REVLPRE",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"V"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})

aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0305)
PutHelp("PL2_CODLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0308)
PutHelp("PL2_ITLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0311)
PutHelp("PL2_MSMLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0314)
PutHelp("PL2_MSGLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0317)
PutHelp("PL2_REMLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0320)
PutHelp("PL2_REVLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SLR - Itens do orcamento                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador padrao                                        	
aAdd(aIni,{"LR_MSGLPRE",'IIf(SuperGetMV("MV_LJLSPRE",.T.,.F.) .AND. !(FunName () $ "LOJA720|FATA720") .AND. !INCLUI,MSMM(M->LR_MSMLPRE),"")'})  
aAdd(aIni,{"LR_REVLPRE",'IIf(SuperGetMV("MV_LJLSPRE",.T.,.F.) .AND. !(FunName () $ "LOJA720|FATA720") .AND. !INCLUI,MSMM(M->LR_REMLPRE),"")'})  

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"SLR"		,"01"		,"LR_CODLPRE"	,"C"	,006		,00			,STR0303		,STR0303		,STR0303		,STR0304  					,STR0304					,STR0304   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SLR"		,"02"		,"LR_ITLPRE"	,"C"	,003		,00			,STR0306		,STR0306		,STR0306		,STR0307  					,STR0307					,STR0307   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SLR"		,"03"		,"LR_MSMLPRE"	,"C"	,aTam[14]	,00			,STR0309		,STR0309		,STR0309		,STR0313  					,STR0313					,STR0313   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SLR"		,"04"		,"LR_MSGLPRE"	,"M"	,aTam[15]	,00			,STR0312		,STR0312		,STR0312		,STR0310  					,STR0310					,STR0310   					,"@!"  				,""								,X3_USADO_EMUSO		,RetElem(aIni,"LR_MSGLPRE",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"V"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SLR"		,"05"		,"LR_REMLPRE"	,"C"	,006		,00			,STR0315		,STR0315		,STR0315		,STR0316  					,STR0316					,STR0316   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SLR"		,"06"		,"LR_REVLPRE"	,"C"	,030		,00			,STR0318		,STR0318		,STR0318		,STR0319  					,STR0319					,STR0319   					,"@!"  				,""								,X3_USADO_EMUSO		,RetElem(aIni,"LR_REVLPRE",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"V"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})

aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0305)
PutHelp("PLR_CODLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0308)
PutHelp("PLR_ITLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0311)
PutHelp("PLR_MSMLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0314)
PutHelp("PLR_MSGLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0317)
PutHelp("PLR_REMLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0320)
PutHelp("PLR_REVLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SD2 - Itens de Venda da Nota Fiscal          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"SD2"		,"01"		,"D2_CODLPRE"	,"C"	,006		,00			,STR0303		,STR0303		,STR0303		,STR0304  					,STR0304					,STR0304   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SD2"		,"02"		,"D2_ITLPRE"	,"C"	,003		,00			,STR0306		,STR0306		,STR0306		,STR0307  					,STR0307					,STR0307   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})

aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0305)
PutHelp("PD2_CODLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0308)
PutHelp("PD2_ITLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SC6 - Itens do Pedido de Venda               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval(aLstAC,{|x| &(x) := Array(0)})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"SC6"		,"01"		,"C6_CODLPRE"	,"C"	,006		,00			,STR0303		,STR0303		,STR0303		,STR0304  					,STR0304					,STR0304   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SC6"		,"02"		,"C6_ITLPRE"	,"C"	,003		,00			,STR0306		,STR0306		,STR0306		,STR0307  					,STR0307					,STR0307   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SC6"		,"03"		,"C6_D1DOC"		,"C"	,aTam[10]	,00			,STR0321		,STR0321		,STR0321		,STR0322  					,STR0322					,STR0322   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SC6"		,"04"		,"C6_D1ITEM"	,"C"	,aTam[12]	,00			,STR0324		,STR0324		,STR0324		,STR0325  					,STR0325					,STR0325   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})
aAdd(aSX3,{"SC6"		,"05"		,"C6_D1SERIE"	,"C"	,aTam[11]	,00			,STR0327		,STR0327		,STR0327		,STR0328  					,STR0328					,STR0328   					,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""})

aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0305)
PutHelp("PC6_CODLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0308)
PutHelp("PC6_ITLPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0323)
PutHelp("PC6_D1DOC",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0326)
PutHelp("PC6_D1ITEM",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0329)
PutHelp("PC6_D1SERIE",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processamento dos campos no SX3   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(Len(aSX3))
dbSelectArea("SX3")
SX3->(dbSetOrder(2))
For ni := 1 To Len(aSX3)
	IncProc()
	If !Empty(aSX3[ni][1])
		If !SX3->(dbSeek(PadR(aSX3[ni][3],Len(SX3->X3_CAMPO))))
			cRet += STR0252 + aSX3[ni][3] + CRLF //"- Inclusão do campo : "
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
		Else
			//Verificar os campos
			For nx := 1 To Len(aSX3[ni])
				If aEstru[nx] == SX3->(FieldName(nx)) .AND. AllTrim(SX3->(FieldName(nx))) # "X3_ORDEM" .AND. ;
					PadR(StrTran(AllToChar(SX3->(FieldGet(nx)))," ",""),250) # PadR(StrTran(AllToChar(aSX3[ni][nx])," ",""),250)

					cRet += STR0367 + aSX3[ni][3] + " [" + AllTrim(SX3->(FieldName(nx))) + "] " + ;
						"DE : " + IIf(Empty(AllToChar(SX3->(FieldGet(nx)))),"VAZIO",AllTrim(AllToChar(SX3->(FieldGet(nx))))) + ;
						" PARA : " + IIf(Empty(AllToChar(aSX3[ni][nx])),"VAZIO",AllTrim(AllToChar(aSX3[ni][nx]))) + CRLF
					RecLock("SX3",.F.)
					FieldPut(FieldPos(aEstru[nx]),aSX3[ni][nx])
					dbCommit()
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
	cRet := Replicate("-",nTamDiv) + CRLF + STR0253 + CRLF + cRet  //"AJUSTES NO SX3 : "
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcAjSX5  ºAutor  ³Vendas Clientes       º Data ³  25/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para processar as atualizacoes no SX5                   º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProcAjSX5()

Local aSX5   			:= {}
Local aEstru			:= {}
Local ni      			:= 0
Local nx				:= 0
Local lSX5	 			:= .F.
Local cRet   			:= ""

If cPaisLoc == "BRA"
	aEstru := {"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
Else
	aEstru := {"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela ZI - Tipos de movimentos para lista de presentes.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//			X5_FILIAL		,X5_TABELA	,X5_CHAVE	,X5_DESCRI	,X5_DESCSPA	,X5_DESCENG
aAdd(aSX5,{xFilial("SX5")	,"00"		,"ZI"		,STR0371	,STR0371	,STR0371})
aAdd(aSX5,{xFilial("SX5")	,"ZI"		,"01"		,STR0372	,STR0372	,STR0372})
aAdd(aSX5,{xFilial("SX5")	,"ZI"		,"02"		,STR0373	,STR0373	,STR0373})
aAdd(aSX5,{xFilial("SX5")	,"ZI"		,"03"		,STR0374	,STR0374	,STR0374})
aAdd(aSX5,{xFilial("SX5")	,"ZI"		,"04"		,STR0375	,STR0375	,STR0375})
aAdd(aSX5,{xFilial("SX5")	,"ZI"		,"05"		,STR0376	,STR0376	,STR0376})
aAdd(aSX5,{xFilial("SX5")	,"ZI"		,"06"		,STR0384	,STR0384	,STR0384})
aAdd(aSX5,{xFilial("SX5")	,"ZI"		,"07"		,STR0385	,STR0385	,STR0385})

ProcRegua(Len(aSX5))
dbSelectArea("SX5")
SX5->(dbSetOrder(1))
For ni := 1 To Len(aSX5)
	If !Empty(aSX5[ni][2])
		If !SX5->(dbSeek(aSX5[ni,1] + aSX5[ni,2] + aSX5[ni,3]))
    		lSX5 := .T.
    		cRet += STR0377 + aSX5[ni][2] + " (" + aSX5[ni][3] + ") " + aSX5[ni][4] + CRLF	//"- Inclusão da chave : "
			RecLock("SX5",.T.)
			For nx := 1 To Len(aSX5[ni])
				If !Empty(SX5->(FieldName(FieldPos(aEstru[nx]))))
					FieldPut(FieldPos(aEstru[nx]),aSX5[ni,nx])
				EndIf
			Next nx
			dbCommit()
			MsUnLock()
			IncProc(STR0369) //"Atualizando SX5"
		EndIf
	EndIf
Next ni
If !Empty(cRet) .AND. lSX5
	cRet := Replicate("-",nTamDiv) + CRLF + STR0370 + CRLF + cRet //"AJUSTES NO SX5 : "
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcAjSX6  ºAutor  ³Vendas Clientes       º Data ³  11/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para processar as atualizacoes no SX6                   º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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

//		   X6_FIL	,X6_VAR			,X6_TIPO,X6_DESCRIC												,X6_DSCSPA								   				,X6_DSCENG												,X6_DESC1												,X6_DSCSPA1												,X6_DSCENG1												,X6_DESC2										   		,X6_DSCSPA2												,X6_DSCENG2												,X6_CONTEUD	,X6_CONTSPA	,X6_CONTENG	,X6_PROPRI	,X6_PYME
aAdd(aSX6,{cFil		,"MV_LJLSPRE"	,"L"	,STR0254			  									,STR0254												,STR0254  												,""														,""														,""														,""														,""														,""														,".F."		,".F."		,".F."		,"S"		,"S"}) //"Ativa o processo de Lista de Presente."###"Ativa o processo de Lista de Presente."###"Ativa o processo de Lista de Presente."
aAdd(aSX6,{cFil		,"MV_LJLPTSV"	,"C"	,STR0255												,STR0255												,STR0255	 											,STR0256			 									,STR0256						   						,STR0256												,""														,""														,""														,""			,""			,""			,"S"		,"S"}) //"Código da TES a ser utilizada para operações de"###"Código da TES a ser utilizada para operações de"###"Código da TES a ser utilizada para operações de"###"venda na lista de presentes."###"venda na lista de presentes."###"venda na lista de presentes."
aAdd(aSX6,{cFil		,"MV_LJLPTSR"	,"C"	,STR0255	   											,STR0255  												,STR0255	   											,STR0257					   							,STR0257												,STR0257					   							,""														,""														,""														,""			,""			,""			,"S"		,"S"}) //"Código da TES a ser utilizada para operações de"###"Código da TES a ser utilizada para operações de"###"Código da TES a ser utilizada para operações de"###"remessa na lista de presentes."###"remessa na lista de presentes."###"remessa na lista de presentes."
aAdd(aSX6,{cFil		,"MV_LJLPTIV"	,"C"	,STR0258   												,STR0258												,STR0258												,STR0259   												,STR0259												,STR0259												,STR0260												,STR0260	   											,STR0260	   											,""			,""			,""			,"S"		,"S"}) //"Cod. TES inteligente a ser utilizada p/ opera. de "###"Cod. TES inteligente a ser utilizada p/ opera. de "###"Cod. TES inteligente a ser utilizada p/ opera. de "###"venda na lista de presentes. Caso preenchida, esta"###"venda na lista de presentes. Caso preenchida, esta"###"venda na lista de presentes. Caso preenchida, esta"###"opcao prioriza a TES def. pelo param.MV_LJLPTSV."###"opcao prioriza a TES def. pelo param.MV_LJLPTSV."###"opcao prioriza a TES def. pelo param.MV_LJLPTSV."
aAdd(aSX6,{cFil		,"MV_LJLPTIR"	,"C"	,STR0258   												,STR0258   												,STR0258												,STR0261												,STR0261   												,STR0261												,STR0262												,STR0262	   											,STR0262	  											,""			,""			,""			,"S"		,"S"}) //"Cod. TES inteligente a ser utilizada p/ opera. de "###"Cod. TES inteligente a ser utilizada p/ opera. de "###"Cod. TES inteligente a ser utilizada p/ opera. de "###"reme. na lista de presentes. Caso preenchida, esta"###"reme. na lista de presentes. Caso preenchida, esta"###"reme. na lista de presentes. Caso preenchida, esta"###"opcao prioriza a TES def. pelo param.MV_LJLPTSR."###"opcao prioriza a TES def. pelo param.MV_LJLPTSR."###"opcao prioriza a TES def. pelo param.MV_LJLPTSR."
aAdd(aSX6,{cFil		,"MV_LJLPDBL"	,"N"	,STR0333												,STR0333												,STR0333												,STR0334												,STR0334												,STR0334												,""														,""														,""														,"7"		,"7"		,"7"		,"S"		,"S"})
aAdd(aSX6,{cFil		,"MV_ACVBYPS"	,"L"	,STR0401												,STR0401												,STR0401												,""														,""														,""														,""														,""														,""														,".F."		,".F."		,".F."		,"S"		,"S"})	//"Indica se faz by-pass da tabela ACV"
aAdd(aSX6,{cFil		,"MV_RELSUG"	,"C"	,STR0402												,STR0402												,STR0402												,""														,""														,""														,""														,""														,""														,""			,""			,""			,"S"		,"S"})	//"Indica a rotina de impressão da sugestão de lista"
aAdd(aSX6,{cFil		,"MV_LINKLOG"	,"C"	,STR0403												,STR0403												,STR0403												,""														,""														,""														,""			 											,""														,""														,""			,""			,""			,"S"		,"S"})	//"URL completa do logo da empresa"
aAdd(aSX6,{cFil		,"MV_ATLSNED"	,"L"	,STR0404												,STR0404												,STR0404												,STR0405												,STR0405												,STR0405												,""			 											,""														,""														,".T."		,".T."		,".T."		,"S"		,"S"})	//"Determina se itens da lista de presente devem ser "###"salvos em uma alteração se não sofreram alterações."
aAdd(aSX6,{cFil		,"MV_LJDRPDA"	,"C"	,STR0407												,STR0407												,STR0407												,""														,""														,""														,""														,""														,""														,""			,""			,""			,"S"		,"S"})	//"Diretírio de armazena. das listas geradas por PDA"

ProcRegua(Len(aSX6))
dbSelectArea("SX6")
SX6->(dbSetOrder(1))
For ni := 1 to Len(aSX6)
	IncProc()
	If !SX6->(dbSeek(aSX6[ni][1] + PadR(aSX6[ni][2],Len(SX6->X6_VAR))))
		cRet += STR0263 + aSX6[ni][2] + CRLF //"- Inclusão do parâmetro : "
		RecLock("SX6",.T.)
		For nx := 1 to Len(aEstru)
			If SX6->(FieldPos(aEstru[nx])) > 0
				SX6->&(aEstru[nx]) := aSX6[ni][nx]
			Endif
		Next nx
		dbCommit()
		MsUnlock()
	Endif
Next ni
If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0264 + CRLF + cRet //"AJUSTES NO SX6 : "
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcAjSX7  ºAutor  ³Vendas Clientes       º Data ³  11/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para processar as atualizacoes no SX7                   º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProcAjSX7()

Local aSX7   			:= {}
Local aEstru           	:= {}
Local ni      			:= 0
Local nx      			:= 0
Local cRet	 			:= ""
Local cTMP     			:= ""
Local lSX7	 			:= .F.

If cPaisLoc == "BRA"
	aEstru := {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
Else
	aEstru := {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
Endif

//			X7_CAMPO	,X7_SEQUENC	,X7_REGRA															,X7_CDOMIN		,X7_TIPO	,X7_SEEK	,X7_ALIAS	,X7_ORDEM	,X7_CHAVE	,X7_PROPRI	,X7_CONDIC
aAdd(aSX7,{"MEE_CODATO"	,"001"		,"GetAdvfVal('ME5','ME5_DESCRI',xFilial('ME5') + M->MEE_CODATO,1)"	,"MEE_TPATOR"	,"P"		,"N"		,""			,0			,""			,"S"		,""})

//			X7_CAMPO	,X7_SEQUENC	,X7_REGRA															,X7_CDOMIN		,X7_TIPO	,X7_SEEK	,X7_ALIAS	,X7_ORDEM	,X7_CHAVE	,X7_PROPRI	,X7_CONDIC
aAdd(aSX7,{"MEG_CODATO"	,"001"		,"GetAdvfVal('ME5','ME5_DESCRI',xFilial('ME5') + M->MEG_CODATO,1)"	,"MEG_DESCRI"	,"P"		,"N"		,""			,0			,""			,"S"		,""})

//			X7_CAMPO	,X7_SEQUENC	,X7_REGRA															,X7_CDOMIN		,X7_TIPO	,X7_SEEK	,X7_ALIAS	,X7_ORDEM	,X7_CHAVE	,X7_PROPRI	,X7_CONDIC
aAdd(aSX7,{"ME1_TPEVEN"	,"001"		,"GetAdvfVal('ME3','ME3_PBONUS',xFilial('ME3') + M->ME1_TPEVEN,1)"	,"ME1_PBONUS"	,"P"		,"N"		,""			,0			,""			,"S"		,""})

//			X7_CAMPO	,X7_SEQUENC	,X7_REGRA															,X7_CDOMIN		,X7_TIPO	,X7_SEEK	,X7_ALIAS	,X7_ORDEM	,X7_CHAVE	                   ,X7_PROPRI	,X7_CONDIC
aAdd(aSX7,{"ME7_TIPLIS"	,"001"		,"GetAdvfVal('ME3','ME3_DESCRI',xFilial('ME3') + M->ME7_TIPLIS,1)"	,"ME7_DESCTP"	,"P"		,"S"		,"ME3"		,1			,'xFilial("ME3")+M->ME7_TIPLIS',"S"		    ,""})

ProcRegua(Len(aSX7))
dbSelectArea("SX7")
SX7->(dbSetOrder(1))
For ni := 1 To Len(aSX7)
	If !Empty(aSX7[ni][1])
		If !SX7->(dbSeek(aSX7[ni,1] + aSX7[ni,2]))
			lSX7 := .T.
			cTMP := STR0265 + aSX7[ni][1] + "-" + aSX7[ni][2] //"- Inclusão do gatilho : "
			If !cTMP $ cRet 
				cRet += cTMP + CRLF
			Endif			
			RecLock("SX7",.T.)
			For nx := 1 To Len(aSX7[ni])
				If !Empty(FieldName(FieldPos(aEstru[nx])))
					FieldPut(FieldPos(aEstru[nx]),aSX7[ni,nx])
				EndIf
			Next nx
			dbCommit()
			MsUnLock()
			IncProc(STR0266)  //"Atualizando Gatilhos..."
		EndIf
	EndIf
Next ni
If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0302 + CRLF + cRet  //"AJUSTES NO SX7 : "
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcAjSXB  ºAutor  ³Vendas Clientes       º Data ³  11/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para processar as atualizacoes no SXB                   º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProcAjSXB()

Local cRet				:= ""
Local aSXB				:= {}
Local aEstru			:= {}
Local cTMP				:= ""
Local ni				:= 0
Local nx				:= 0
						
aEstru := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

//ÚÄÄÄÄÄ¿
//³ME1  ³
//ÀÄÄÄÄÄÙ
//			XB_ALIAS,XB_TIPO,XB_SEQ,XB_COLUNA	,XB_DESCRI				,XB_DESCSPA				,XB_DESCENG				,XB_CONTEM
aAdd(aSXB,{"ME1C"	,"1"	,"01"	,"DB"		,STR0268  				,STR0268   				,STR0268   				,"ME1"}) //"Lista de presente"###"Lista de presente"###"Lista de presente"
aAdd(aSXB,{"ME1C"	,"2"	,"01"	,"02"		,STR0054				,STR0054				,STR0054	 			,""}) //"Codigo lista"###"Codigo lista"###"Codigo lista"
aAdd(aSXB,{"ME1C"	,"4"	,"01"	,"01"		,STR0054	   			,STR0054	  			,STR0054		 		,"ME1_CODIGO"}) //"Codigo Lista"###"Codigo Lista"###"Codigo Lista"
aAdd(aSXB,{"ME1C"	,"4"	,"01"	,"02"		,STR0070	  			,STR0070	 			,STR0070		 		,"ME1_TIPO"}) //"Tipo lista"###"Tipo lista"###"Tipo lista"
aAdd(aSXB,{"ME1C"	,"4"	,"01"	,"03"		,STR0058	   			,STR0058				,STR0058		   		,"ME1_CODCLI"}) //"Organizador"###"Organizador"###"Organizador"
aAdd(aSXB,{"ME1C"	,"4"	,"01"	,"04"		,STR0060	   			,STR0060	  			,STR0060				,"ME1_LOJCLI"}) //"Loja"###"Loja"###"Loja"
aAdd(aSXB,{"ME1C"	,"4"	,"01"	,"05"		,STR0062	 			,STR0062	  			,STR0062				,"ME1_EMISSA"}) //"Emissao"###"Emissao"###"Emissao"
aAdd(aSXB,{"ME1C"	,"4"	,"01"	,"06"		,STR0066	   			,STR0066	  	 		,STR0066		   		,"ME1_DTEVEN"}) //"Data evento"###"Data evento"###"Data evento"
aAdd(aSXB,{"ME1C"	,"5"	,"01"	,""			,""						,""	  					,""		  				,"ME1->ME1_CODIGO"}) 

//ÚÄÄÄÄÄ¿
//³ME3  ³
//ÀÄÄÄÄÄÙ
//			XB_ALIAS,XB_TIPO,XB_SEQ,XB_COLUNA	,XB_DESCRI				,XB_DESCSPA				,XB_DESCENG				,XB_CONTEM
aAdd(aSXB,{"ME3C"	,"1"	,"01"	,"DB"		,STR0038				,STR0038	   			,STR0038	   			,"ME3"}) //"Tipos de eventos"###"Tipos de eventos"###"Tipos de eventos"
aAdd(aSXB,{"ME3C"	,"2"	,"01"	,"01"		,STR0064		   		,STR0064		   		,STR0064		   		,""}) //"Tipo evento"###"Tipo evento"###"Tipo evento"
aAdd(aSXB,{"ME3C"	,"4"	,"01"	,"01"		,STR0152				,STR0152		  		,STR0152		   		,"ME3_CODIGO"}) //"Codigo"###"Codigo"###"Codigo"
aAdd(aSXB,{"ME3C"	,"4"	,"01"	,"02"		,STR0153		   		,STR0153	  	   		,STR0153	   	   		,"ME3_DESCRI"}) //"Desc. tipo"###"Desc. tipo"###"Desc. tipo"
aAdd(aSXB,{"ME3C"	,"4"	,"01"	,"02"		,STR0082	   			,STR0082	  	 		,STR0082	   	 		,"ME3_PBONUS"}) //"% Bônus"###"% Bônus"###"% Bônus"
aAdd(aSXB,{"ME3C"	,"4"	,"01"	,"02"		,STR0154		   		,STR0154	  	   		,STR0154	   	   		,"ME3_CARENC"}) //"Carên.bônus"###"Carên.bônus"###"Carên.bônus"
aAdd(aSXB,{"ME3C"	,"4"	,"01"	,"02"		,STR0156		  		,STR0156	  	   		,STR0156	   	   		,"ME3_VENNCC"}) //"Vencto.NCC"###"Vencto.NCC"###"Vencto.NCC"
aAdd(aSXB,{"ME3C"	,"5"	,"01"	,""			,""		  				,""		  				,""		   				,"ME3->ME3_CODIGO"}) 

//ÚÄÄÄÄÄ¿
//³ME5  ³
//ÀÄÄÄÄÄÙ
//			XB_ALIAS,XB_TIPO,XB_SEQ,XB_COLUNA	,XB_DESCRI				,XB_DESCSPA				,XB_DESCENG				,XB_CONTEM
aAdd(aSXB,{"ME5C"	,"1"	,"01"	,"DB"		,STR0040	   			,STR0040				,STR0040				,"ME5"}) //"Tipos de atores"###"Tipos de atores"###"Tipos de atores"
aAdd(aSXB,{"ME5C"	,"2"	,"01"	,"01"		,STR0207		   		,STR0207		   		,STR0207		   		,""}) //"Tipo ator"###"Tipo ator"###"Tipo ator"
aAdd(aSXB,{"ME5C"	,"4"	,"01"	,"01"		,STR0152				,STR0152		  		,STR0152		   		,"ME5_CODIGO"}) //"Codigo"###"Codigo"###"Codigo"
aAdd(aSXB,{"ME5C"	,"4"	,"01"	,"02"		,STR0207		   		,STR0207	  			,STR0207	   	   		,"ME5_DESCRI"}) //"Tipo ator"###"Tipo ator"###"Tipo ator"
aAdd(aSXB,{"ME5C"	,"5"	,"01"	,""			,""						,""						,""						,"ME5->ME5_CODIGO"}) 

//ÚÄÄÄÄÄ¿
//³MED  ³
//ÀÄÄÄÄÄÙ
//			XB_ALIAS,XB_TIPO,XB_SEQ,XB_COLUNA	,XB_DESCRI				,XB_DESCSPA				,XB_DESCENG				,XB_CONTEM
aAdd(aSXB,{"MEDC"	,"1"	,"01"	,"DB"		,STR0269				,STR0269   				,STR0269   				,"MED"}) //"Mens.lista presentes"###"Mens.lista presentes"###"Mens.lista presentes"
aAdd(aSXB,{"MEDC"	,"2"	,"01"	,"01"		,STR0270		 		,STR0270				,STR0270		 		,""}) //"Mensagem"###"Mensagem"###"Mensagem"
aAdd(aSXB,{"MEDC"	,"4"	,"01"	,"01"		,STR0152				,STR0152		  		,STR0152		   		,"MED_CODIGO"}) //"Codigo"###"Codigo"###"Codigo"
aAdd(aSXB,{"MEDC"	,"4"	,"01"	,"02"		,STR0212		  		,STR0212	  	 		,STR0212	  	 		,"MED_DESCRI"}) //"Descriçao"###"Descriçao"###"Descriçao"
aAdd(aSXB,{"MEDC"	,"5"	,"01"	,""			,""						,""						,""						,"MED->MED_CODIGO"}) 

//ÚÄÄÄÄÄ¿
//³MEF  ³
//ÀÄÄÄÄÄÙ
//			XB_ALIAS,XB_TIPO,XB_SEQ,XB_COLUNA	,XB_DESCRI				,XB_DESCSPA				,XB_DESCENG				,XB_CONTEM
aAdd(aSXB,{"MEFC"	,"1"	,"01"	,"DB"		,STR0271   				,STR0271   				,STR0271   				,"MEF"}) //"Prazo ent. programa."###"Prazo ent. programa."###"Prazo ent. programa."
aAdd(aSXB,{"MEFC"	,"2"	,"01"	,"01"		,STR0270		 		,STR0270				,STR0270		 		,""}) //"Mensagem"###"Mensagem"###"Mensagem"
aAdd(aSXB,{"MEFC"	,"4"	,"01"	,"01"		,STR0152				,STR0152		  		,STR0152		   		,"MEF_CODIGO"}) //"Codigo"###"Codigo"###"Codigo"
aAdd(aSXB,{"MEFC"	,"4"	,"01"	,"02"		,STR0212		  		,STR0212	   			,STR0212	 	  		,"MEF_DESCRI"}) //"Descriçao"###"Descriçao"###"Descriçao"
aAdd(aSXB,{"MEFC"	,"4"	,"01"	,"03"		,STR0231	 			,STR0231	  			,STR0231	 	  		,"MEF_QTDMIN"}) //"Qtd.Min.Ent."###"Qtd.Min.Ent."###"Qtd.Min.Ent."
aAdd(aSXB,{"MEFC"	,"4"	,"01"	,"04"		,STR0233	  			,STR0233	  			,STR0233   		   		,"MEF_VALMIN"}) //"Val.Min.Ent."###"Val.Min.Ent."###"Val.Min.Ent."
aAdd(aSXB,{"MEFC"	,"4"	,"01"	,"05"		,STR0235				,STR0235	   			,STR0235	   	 		,"MEF_ENTFDS"}) //"Ent.FDS?"###"Ent.FDS?"###"Ent.FDS?"
aAdd(aSXB,{"MEFC"	,"5"	,"01"	,""			,""						,""						,""						,"MEF->MEF_CODIGO"}) 

ProcRegua(Len(aSXB))
dbSelectArea("SXB")
SXB->(dbSetOrder(1))
For ni := 1 to Len(aSXB)
	IncProc()
	If !SXB->(dbSeek(PadR(aSXB[ni][1],Len(SXB->XB_ALIAS)) + aSXB[ni][2] + aSXB[ni][3] + aSXB[ni][4]))
		cTMP := STR0272 + aSXB[ni][1]  //"- Inclusão da consulta padrão : "
		If !cTMP $ cRet 
			cRet += cTMP + CRLF
		Endif
		RecLock("SXB",.T.)
		For nx := 1 to Len(aEstru)
			If SXB->(FieldPos(aEstru[nx])) > 0
				SXB->&(aEstru[nx]) := aSXB[ni][nx]
			Endif
		Next nx
		dbCommit()
		MsUnlock()
	Endif
Next ni
If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0267 + CRLF + cRet  //"AJUSTES NO SXB : "
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcAjSIX  ºAutor  ³Vendas Clientes       º Data ³  11/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para processar as atualizacoes no SIX                   º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProcAjSIX(aArq,lSIX)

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

//ÚÄÄÄÄÄ¿
//³ME1  ³
//ÀÄÄÄÄÄÙ
//			INDICE	,ORDEM	,CHAVE															,DESCRICAO													,DESCSPA													,DESCENG													,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"ME1"	,"1"	,"ME1_FILIAL+ME1_TIPO+ME1_CODIGO+ME1_CODCLI+ME1_LOJCLI"			,STR0273	,STR0273	,STR0273	,"S"	,""	,""			,"S"}) //"Tipo lista + Codigo Lista + Organizador + Loja"###"Tipo lista + Codigo Lista + Organizador + Loja"###"Tipo lista + Codigo Lista + Organizador + Loja"
aAdd(aSIX,{"ME1"	,"2"	,"ME1_FILIAL+ME1_CODIGO+ME1_TIPO+ME1_CODCLI+ME1_LOJCLI"			,STR0274	,STR0274	,STR0274	,"S"	,""	,""			,"S"}) //"Codigo Lista + Tipo lista + Organizador + Loja"###"Codigo Lista + Tipo lista + Organizador + Loja"###"Codigo Lista + Tipo lista + Organizador + Loja"
aAdd(aSIX,{"ME1"	,"3"	,"ME1_FILIAL+ME1_CODCLI+ME1_LOJCLI+ME1_CODIGO+ME1_TIPO"			,STR0275	,STR0275	,STR0275	,"S"	,""	,""			,"S"}) //"Organizador + Loja + Codigo Lista + Tipo lista"###"Organizador + Loja + Codigo Lista + Tipo lista"###"Organizador + Loja + Codigo Lista + Tipo lista"
aAdd(aSIX,{"ME1"	,"4"	,"ME1_FILIAL+ME1_TPEVEN+ME1_CODCLI+ME1_LOJCLI+ME1_TIPO"			,STR0276	,STR0276	,STR0276	,"S"	,""	,""			,"S"}) //"Tipo evento + Organizador + Loja + Tipo lista"###"Tipo evento + Organizador + Loja + Tipo lista"###"Tipo evento + Organizador + Loja + Tipo lista"

//ÚÄÄÄÄÄ¿
//³ME2  ³
//ÀÄÄÄÄÄÙ
//			INDICE	,ORDEM	,CHAVE															,DESCRICAO											,DESCSPA											,DESCENG						  					,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"ME2"	,"1"	,"ME2_FILIAL+ME2_CODIGO+ME2_ITEM"								,STR0330											,STR0330											,STR0330					   						,"S"	,""	,""			,"S"})
aAdd(aSIX,{"ME2"	,"2"	,"ME2_FILIAL+ME2_CODIGO+ME2_PRODUT"								,STR0277											,STR0277											,STR0277					   						,"S"	,""	,""			,"S"}) //"Codigo Lista + Cod.produto"###"Codigo Lista + Cod.produto"###"Codigo Lista + Cod.produto"
aAdd(aSIX,{"ME2"	,"3"	,"ME2_FILIAL+ME2_CODIGO+ME2_ORIGEM+ME2_PRODUT"					,STR0278											,STR0278			   								,STR0278	 		   								,"S"	,""	,""			,"S"}) //"Codigo Lista + Origem + Cod.produto"###"Codigo Lista + Origem + Cod.produto"###"Codigo Lista + Origem + Cod.produto"
aAdd(aSIX,{"ME2"	,"4"	,"ME2_FILIAL+ME2_CODIGO+ME2_STATUS+ME2_PRODUT"					,STR0279			   								,STR0279											,STR0279	 		   								,"S"	,""	,""			,"S"}) //"Codigo Lista + Status + Cod.produto"###"Codigo Lista + Status + Cod.produto"###"Codigo Lista + Status + Cod.produto"
aAdd(aSIX,{"ME2"	,"5"	,"ME2_FILIAL+ME2_CODIGO+ME2_STATUS+ME2_ORIGEM+ME2_PRODUT"		,STR0280	   										,STR0280	   										,STR0280	  										,"S"	,""	,""			,"S"}) //"Codigo Lista + Status + Origem + Cod.produto"###"Codigo Lista + Status + Origem + Cod.produto"###"Codigo Lista + Status + Origem + Cod.produto"

//ÚÄÄÄÄÄ¿
//³ME3  ³
//ÀÄÄÄÄÄÙ
//			INDICE	,ORDEM	,CHAVE															,DESCRICAO											,DESCSPA											,DESCENG						  					,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"ME3"	,"1"	,"ME3_FILIAL+ME3_CODIGO"					  					,STR0152		  									,STR0152				  							,STR0152	   										,"S"	,""	,""			,"S"}) //"Codigo"###"Codigo"###"Codigo"

//ÚÄÄÄÄÄ¿
//³ME4  ³
//ÀÄÄÄÄÄÙ
//			INDICE	,ORDEM	,CHAVE															,DESCRICAO											,DESCSPA											,DESCENG						  					,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"ME4"	,"1"	,"ME4_FILIAL+ME4_CODIGO+ME4_ITLST+ME4_SEQ"					 	,STR0281			   								,STR0281			   								,STR0281			   								,"S"	,""	,""			,"S"}) //"Codigo Lista+Item Lista+Sequencia"###"Codigo Lista+Item Lista+Sequencia"###"Codigo Lista+Item Lista+Sequencia"
aAdd(aSIX,{"ME4"	,"2"	,"ME4_FILIAL+ME4_PRFTIT+ME4_NUMTIT+ME4_PARTIT+ME4_TIPTIT"		,STR0282	   										,STR0282	   										,STR0282	   										,"S"	,""	,""			,"S"}) //"Prefixo+Num. Titulo+Parcela Tit.+Tipo Titulo"###"Prefixo+Num. Titulo+Parcela Tit.+Tipo Titulo"###"Prefixo+Num. Titulo+Parcela Tit.+Tipo Titulo"
aAdd(aSIX,{"ME4"	,"3"	,"ME4_FILIAL+ME4_CODIGO+ME4_SEQ+ME4_ITLST"					 	,STR0283			  								,STR0283			   								,STR0283			   								,"S"	,""	,""			,"S"}) //"Codigo Lista+Sequencia+Item Lista"###"Codigo Lista+Sequencia+Item Lista"###"Codigo Lista+Sequencia+Item Lista"
aAdd(aSIX,{"ME4"	,"4"	,"ME4_FILIAL+ME4_CODIGO+ME4_PEDIDO+ME4_ITPED+ME4_ITLST"			,STR0351			  								,STR0351			   								,STR0351			   								,"S"	,""	,""			,"S"}) //"Codigo Lista + Pedido + Item Pedido + Item Lista"###"Codigo Lista + Pedido + Item Pedido + Item Lista"###"Codigo Lista + Pedido + Item Pedido + Item Lista"

//ÚÄÄÄÄÄ¿
//³ME5  ³
//ÀÄÄÄÄÄÙ
//			INDICE	,ORDEM	,CHAVE															,DESCRICAO											,DESCSPA											,DESCENG						  					,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"ME5"	,"1"	,"ME5_FILIAL+ME5_CODIGO"					  					,STR0152		  									,STR0152				  							,STR0152	   										,"S"	,""	,""			,"S"}) //"Codigo"###"Codigo"###"Codigo"

//ÚÄÄÄÄÄ¿
//³ME7  ³
//ÀÄÄÄÄÄÙ
//			INDICE	,ORDEM	,CHAVE															,DESCRICAO											,DESCSPA											,DESCENG						  					,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"ME7"	,"1"	,"ME7_FILIAL+ME7_CODIGO"					  					,STR0152		  									,STR0152				  							,STR0152	   										,"S"	,""	,""			,"S"}) //"Codigo"###"Codigo"###"Codigo"
aAdd(aSIX,{"ME7"	,"2"	,"ME7_FILIAL+ME7_TIPLIS"					  					,STR0389		  									,STR0389				  							,STR0389	   										,"S"	,""	,""			,"S"}) //"Descrição"###"Descrição"###"Descrição"

//ÚÄÄÄÄÄ¿
//³ME8  ³
//ÀÄÄÄÄÄÙ
//			INDICE	,ORDEM	,CHAVE															,DESCRICAO											,DESCSPA											,DESCENG						  					,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"ME8"	,"1"	,"ME8_FILIAL+ME8_CODIGO+ME8_FACIL+ME8_GRPLIS+ME8_CODPRO"		,STR0418		  									,STR0418				  							,STR0418	   										,"S"	,""	,""			,"S"}) //"Codigo"###"Codigo"###"Codigo"
aAdd(aSIX,{"ME8"	,"2"	,"ME8_FILIAL+ME8_CODIGO"										,STR0152		  									,STR0152				  							,STR0152	   										,"S"	,""	,""			,"S"}) //"Codigo"###"Codigo"###"Codigo"

//ÚÄÄÄÄÄ¿
//³MED  ³
//ÀÄÄÄÄÄÙ
//			INDICE	,ORDEM	,CHAVE															,DESCRICAO											,DESCSPA											,DESCENG						  					,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"MED"	,"1"	,"MED_FILIAL+MED_CODIGO"					  					,STR0152		  									,STR0152				  							,STR0152	   										,"S"	,""	,""			,"S"}) //"Codigo"###"Codigo"###"Codigo"

//ÚÄÄÄÄÄ¿
//³MEE  ³
//ÀÄÄÄÄÄÙ
//			INDICE	,ORDEM	,CHAVE															,DESCRICAO											,DESCSPA											,DESCENG						  					,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"MEE"	,"1"	,"MEE_FILIAL+MEE_CODLIS+MEE_CODATO"			  					,STR0419		  									,STR0419				  							,STR0419	   										,"S"	,""	,""			,"S"}) //"Codigo Lista + Codigo do Ator"###"Codigo Lista + Codigo do Ator"###"Codigo Lista + Codigo do Ator"
aAdd(aSIX,{"MEE"	,"2"	,"MEE_FILIAL+MEE_CODATO+MEE_CODLIS"			  					,STR0420		  									,STR0420				  							,STR0420	   										,"S"	,""	,""			,"S"}) //"Codigo Ator + Codigo Lista"###"Codigo Ator + Codigo Lista"###"Codigo Ator + Codigo Lista"

//ÚÄÄÄÄÄ¿
//³MEF  ³
//ÀÄÄÄÄÄÙ
//			INDICE	,ORDEM	,CHAVE															,DESCRICAO											,DESCSPA											,DESCENG						  					,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"MEF"	,"1"	,"MEF_FILIAL+MEF_CODIGO"					  					,STR0152		  									,STR0152				  							,STR0152	   										,"S"	,""	,""			,"S"}) //"Codigo"###"Codigo"###"Codigo"

//ÚÄÄÄÄÄ¿
//³MEG  ³
//ÀÄÄÄÄÄÙ
//			INDICE	,ORDEM	,CHAVE															,DESCRICAO											,DESCSPA											,DESCENG						  					,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"MEG"	,"1"	,"MEG_FILIAL+MEG_CODEVE+MEG_CODATO"								,STR0284		  	   								,STR0284						   					,STR0284	   										,"S"	,""	,""			,"S"}) //"Cod.evento + Cod.ator"###"Cod.evento + Cod.ator"###"Cod.evento + Cod.ator"
aAdd(aSIX,{"MEG"	,"2"	,"MEG_FILIAL+MEG_CODATO+MEG_CODEVE"								,STR0285		  									,STR0285						   					,STR0285	   					   					,"S"	,""	,""			,"S"}) //"Cod.ator + Cod.evento"###"Cod.ator + Cod.evento"###"Cod.ator + Cod.evento"

//ÚÄÄÄÄÄ¿
//³MEH  ³
//ÀÄÄÄÄÄÙ
//			INDICE	,ORDEM	,CHAVE															,DESCRICAO											,DESCSPA											,DESCENG						  					,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"MEH"	,"1"	,"MEH_FILIAL+MEH_CODLIS+MEH_SEQ+DTOS(MEH_PRAZO)"				,STR0286		  	   								,STR0286			   								,STR0286	   		   								,"S"	,""	,""			,"S"}) //"Codigo Lista + Sequencia + P.Entrega"###"Codigo Lista + Sequencia + P.Entrega"###"Codigo Lista + Sequencia + P.Entrega"

ProcRegua(Len(aSIX))
dbSelectArea("SIX")
SIX->(dbSetOrder(1))
For ni := 1 To Len(aSIX)
	IncProc()
	If !Empty(aSIX[ni,1])
		If !SIX->(dbSeek(aSIX[ni,1] + aSIX[ni,2]))
			lNovo := .T.
		Else
			//Verificar se a ordem do indice jah esta sendo utilizado pelo usuario e se o mesmo possui um nickname. Caso possua, empurrar o indice para a ultima posicao
			If !Empty(SIX->NICKNAME) .AND. SIX->PROPRI # "S"
				nPos := RetProxInd(aSIX[ni,1])
				cRet += STR0287 + AllTrim(SIX->NICKNAME) + ") : " + SIX->ORDEM + " -> " + nPos + CRLF  //"- Alteracao de posição do índice ("
				RecLock("SIX",.F.)
				SIX->ORDEM := nPos
				dbCommit()
				MsUnlock()
				lNovo := .T.
			Else
				lNovo := .F.
			Endif
		Endif
		//Caso seja um novo indice e/ou a chave de indice esteja diferente
		If lNovo .OR. Upper(AllTrim(SIX->CHAVE)) # Upper(Alltrim(aSIX[ni,3]))
			lSIX := .T.
			cRet += IIf(lNovo,STR0288,STR0289) + aSIX[ni][1] + " (" + aSIX[ni][2] + ") " + aSIX[ni][3] + CRLF //"- Inclusão do índice : "###"- Alteração do índice : "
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apagando os indices atualizados para recria-los posteriormente.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
	cRet := Replicate("-",nTamDiv) + CRLF + STR0290 + CRLF + cRet  //"AJUSTES NO SIX : "
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcAjSIX  ºAutor  ³Vendas Clientes       º Data ³  11/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para processar as atualizacoes de mensagens de help     º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProcAjHlp()

Local cRet				:= ""
Local aHelpPor 			:= {}
Local aHelpEng 			:= {}
Local aHelpSpa			:= {}

aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0335)
PutHelp("PLJ843NREC"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0340) //"O contato selecionado está inativo ou não possui os dados de entrega preenchidos!"
PutHelp("PLJ843PCNT"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0341) //"Inconsistência com as datas da lista de presentes."
PutHelp("PLJ843DTDP"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0342) //"O contato digitado não existe!"
PutHelp("PLJ843NCNT"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0343) //"O contato digitado está inativo e não pode ser utilizado."
PutHelp("PLJ843ICNT"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0344) //"O contato digitado não possui as informações necessárias para a entrega, para utilizá-lo corrija os dados."
PutHelp("PLJ843ECNT"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0345) //"O recurso de lista de presente não está ativo ou não foi devidamente aplicado e/ou configurado, impossível continuar!"
PutHelp("PLJLISPREA"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0362) //"Para lista do tipo entrega programada, é necessário programar as entregas futuras!"
PutHelp("PLJ843PEP"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0363) //"Erro na montagem da lista de prazos de entrega!"
PutHelp("PLJ843PE1"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0364) //"Para programar entregas futuras o tipo da lista deve ser de entrega programada (3)."
PutHelp("PLJ843PE2"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0365) //"Impossível efetuar o registros de entrega programada pois não há entregas programadas cadastradas."
PutHelp("PLJ843PE3"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0366) //"O organizador da lista não consta no cadastro de clientes."
PutHelp("PLJ843NCL"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0378) //"A lista de presente selecionada está sendo editada por outrem, impossível continuar."
PutHelp("PLJ843BLQ"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0379) //"Impossível abrir uma nova loja para o organizador em questão, por favor selecione outro código de organizador."
PutHelp("PLJ843SLD"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0380) //"Este produto não pode ser utilizado pois está bloqueado!"
PutHelp("PLJ843PBL"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0381) //"A lista de presentes não pode ser encontrada na base de dados!"
PutHelp("PLJ843LNE"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0382) //"Itens atendidos parcialmente ou integralmente não podem ser excluídos!"
PutHelp("PLJ843NA1"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0383) //"Itens atendidos parcialmente ou integralmente não podem ser alterados!"
PutHelp("PLJ843NA2"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0399+STR0409+STR0410+STR0411+STR0412+STR0413+STR0414+STR0415) //Texto explicativo do campo 'criterio de pesquisa' da rotina de busca de lista de presentes LOJA845
PutHelp("PCFILTROP"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0400) //"Esta lista não pode ser excluída pois já possui movimentações efetuadas!"
PutHelp("PLJ843NEX"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0406) //"A definição do vendedor é obrigatória!"
PutHelp("PLJ843VOB"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0408) //"Existem divergências nos prazos de entrega programado, por favor queira redefini-los."
PutHelp("PLJ843PEE"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ConectaSM0 ºAutor  ³Vendas Clientes       º Data ³  10/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para conectar em modo exclusivo o SIGAMAT.EMP           º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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

Do While nCont <= nTentativas                                  	
	dbUseArea(.T.,/*dbSetDriver()*/,cArq,"SM0",.F.,.F.)
	If Select("SM0") # 0
		SM0->(dbSetIndex(cArqInd))
		SM0->(dbGoTop())
		lOk := .T.
		Exit
	Endif
	nCont++
	Sleep(nIntervalo)
EndDo
If !lOk
	MsgAlert(STR0291 + CRLF + STR0292,cRotina) //"O arquivo de empresas não pode ser aberta em modo exclusivo!"###"Processo de atualização cancelado!"
	Break
Endif
If lFWLoadSM0
	aRet := FWLoadSM0()
Else
	Do While !SM0->(Eof())
		aAdd(aRet,{SM0->M0_CODIGO,IIf(lFWCodFilSM0,FWCodFil(),SM0->M0_CODFIL),"","","",SM0->M0_NOME,SM0->M0_FILIAL})
		SM0->(dbSkip())
	EndDo
Endif
SM0->(dbGoTop())

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProxSX3   ³ Autor ³Vendas Clientes        ³ Data ³ 10/02/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a próxima ordem disponivel no SX3 para o ALIAS     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxSX3(cAlias,cCpo)

Local aArea 		:= GetArea()
Local aAreaSX3 		:= SX3->(GetArea())
Local nOrdem		:= 0
Local nPosOrdem		:= 0

Static aOrdem		:= {}

Default cCpo		:= ""

If !Empty(cCpo)
	SX3->(dbSetOrder(2))
	If SX3->(dbSeek(cCpo))
		nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
	Endif
Endif
If Empty(cCpo) .OR. nOrdem == 0
	If (nPosOrdem := aScan(aOrdem, {|aLinha| aLinha[1] == cAlias})) == 0
		SX3->(dbSetOrder(1))
		SX3->(dbSeek(cAlias))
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FormataHelpºAutor  ³Vendas Clientes       º Data ³  10/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para formatar uma string em uma array respeitando       º±±
±±º          ³um tamanho maximo para visualizacao de help de campo           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FormataHelp(cTexto,nLimite)

Local aRet			:= {}
Local ni			:= 0
Local nTam			:= 0
Local nCont			:= 1
Local nPos			:= 0
Local cVogais		:= "AEIOUÁÉÍÓÚÂÊÎÔÛÀÈÌÒÙÃÕÄËÏÖÜ"
Local cConsoa		:= "BCDFGHJKLMNPQRSTVXWYZÇÑ"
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetElem	 ºAutor  ³Vendas Clientes       º Data ³  10/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para retornar um declarado elemento de uma array        º±±
±±º          ³mediante uma chave de pesquisa passada.                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RetElem(aArray,cChave,nElem)

Local nPos			:= 0
Local ni			:= 0
Local uRet			:= ""

Default nElem		:= 1

If ValType(aArray) # "A" .OR. Len(aArray) == 0 .OR. Empty(cChave)
	Return uRet
Endif
If (nPos := aScan(aArray,{|x| AllTrim(x[1]) == AllTrim(cChave)})) > 0
	//Verificar se o segundo elemento eh uma array
	If ValType(aArray[nPos][2]) # "A"
		uRet := aArray[nPos][2]
	Else
		If Len(aArray[nPos][2]) >= nElem
			uRet := aArray[nPos][2][nElem]
		Endif
	Endif
Endif

Return uRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetTamCmp  ºAutor  ³Vendas Clientes       º Data ³  10/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para retornar o tamanho padrao de um determinado campo  º±±
±±º          ³pesquisando o seu tamanho na tabela de grupo de campos.        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetProxInd ºAutor  ³Vendas Clientes       º Data ³  10/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para retornar o proximo indice (ordem) disponivel em    º±±
±±º          ³uma determinada tabela.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RetProxInd(cAlias)

Local aArea			:= SIX->(GetArea())
Local cOrdem		:= "1"
Local aOrdEx		:= {}	//Array contendo as ordens existentes
Local nTam			:= 0

If Empty(cAlias)
	Return cOrdem
Endif
dbSelectArea("SIX")
SIX->(dbSetOrder(1))
SIX->(dbSeek(cAlias))
nTam := Len(SIX->ORDEM)
Do While !SIX->(Eof()) .AND. AllTrim(SIX->INDICE) == AllTrim(cAlias)
	aAdd(aOrdEx,SIX->ORDEM)
	SIX->(dbSkip())
EndDo
If Len(aOrdEx) # 0
	aSort(aOrdEx,,,{|x,y| x < y}) //Ordem crescente
	cOrdem := Soma1(aTail(aOrdEx),nTam)
Endif
RestArea(aArea)

Return cOrdem

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³InverteSel ºAutor  ³Vendas Clientes       º Data ³  14/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para inversao de selecao.                               º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/




Static Function InverteSel(cAlias,nOpc,cMarca)

Local nPosREG			:= (cAlias)->(Recno())

Do Case
	Case nOpc == 1
		RecLock(cAlias,.F.) 
		If !IsMark("SEL",cMarca)
			(cAlias)->SEL := cMarca	
		Else
			(cAlias)->SEL := Space(Len((cAlias)->SEL))
		Endif
		MsUnlock(cAlias)
	Otherwise
		(cAlias)->(dbGoTop())
		Do While !(cAlias)->(Eof())
			RecLock(cAlias,.F.)
			If !IsMark("SEL",cMarca)
				(cAlias)->SEL := cMarca
			Else 
				(cAlias)->SEL := Space(Len((cAlias)->SEL))
			Endif          
			MsUnlock(cAlias)
			(cAlias)->(dbSkip())
		Enddo
		(cAlias)->(dbGoTo(nPosREG))
EndCase

Return Nil

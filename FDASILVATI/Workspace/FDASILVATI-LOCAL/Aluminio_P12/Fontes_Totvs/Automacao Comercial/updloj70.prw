#INCLUDE "Protheus.ch"
#INCLUDE "UpdLoj70.ch"

#DEFINE X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€€"  
#DEFINE X3_USADO_OBRIGATO 		"€€€€€€€€€€€€€€ฐ"   
#DEFINE X3_NAOOBRIGAT 			"ม€" 
#DEFINE X3_RESER 				"þภ"  
#DEFINE X3_RESEROBRIG 			"€"  
#DEFINE X3_RESER_NUMERICO 		"๘ว" 
#DEFINE X3_RES					"€€"

Static cRotina		:= "UpdLoj70"
Static nTamDiv		:= 125

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdLoja70  บAutor  ณVendas Clientes       บ Data ณ  12/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para ajuste de SX2, SX3, SX6, SXB e SIX                 บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaLOJA e SigaFRT                                             บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function UpdLoj70()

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
ฑฑบPrograma  ณPergProc   บAutor  ณVendas Clientes       บ Data ณ  12/08/10   บฑฑ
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
cMens += STR0005 + CRLF //"novas funcionalidades do SIGALOJA/FRT."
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
If cPaisLoc # "BRA"
	MsgAlert(STR0017,cRotina) //"Esta rotina destina-se somente para a localidade Brasil."
	Return Nil
Endif
//Processar as empresas e filiais
For ni := 1 to Len(aEmp)
	RpcSetType(3)
	RpcSetEnv(aEmp[ni][1],aEmp[ni][2])
	ProcRegua(nEtapas)

	IncProc(STR0248) //"Ajustando o SX1"
	cLOG += ProcAjSX1()
	
	IncProc(STR0018) //"Ajustando o SX2"
	cLOG += ProcAjSX2()
	
	IncProc(STR0019) //"Ajustando o SX3"
	cLOG += ProcAjSX3()

	IncProc(STR0020) //"Ajustando o SX6"
	cLOG += ProcAjSX6()

	IncProc(STR0021) //"Ajustando o SXB"
	cLOG += ProcAjSXB()

	IncProc(STR0235) //	
	cLOG += ProcAjSX5()

	//Atualizar as estruturas consolidadas
	If Len(aArq) # 0
		__SetX31Mode(.F.)
		For nx := 1 To Len(aArq)
			IncProc(STR0022 + aArq[nx] + "]") //"Atualizando estruturas ["
			If Select(aArq[nx]) > 0
				dbSelectArea(aArq[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArq[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0023,STR0024 + aArq[nx] + STR0025,{STR0026},2) //"Aten็ใo!"###"Ocorreu um erro desconhecido durante a atualiza็ใo da tabela "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cLOG += STR0027 + aArq[nx] + CRLF //"Ocorreu um erro durante a atualizacao da estrutura da tabela : "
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
	IncProc(STR0028) //"Ajustando o SIX"
	cLOG += ProcAjSIX()
	//Recriando indices das tabelas atualizadas
	If Len(aArq) # 0 .AND. lSIX
		__SetX31Mode(.F.)
		For nx := 1 To Len(aArq)
			IncProc(STR0022 + aArq[nx] + "]") //"Atualizando estruturas ["
			If Select(aArq[nx]) > 0
				dbSelectArea(aArq[nx])
				(aArq[nx])->(dbCloseArea())
			Endif
			X31UpdTable(aArq[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0023,STR0024 + aArq[nx] + STR0025,{STR0026},2) //"Aten็ใo!"###"Ocorreu um erro desconhecido durante a atualiza็ใo da tabela "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
				cLOG += STR0027 + aArq[nx] + CRLF //"Ocorreu um erro durante a atualizacao da estrutura da tabela : "
			EndIf			
		Next nX	
	Endif
		
	RpcClearEnv()
	OpenSm0Excl()	
Next ni
RpcSetEnv(aEmp[1][1],aEmp[1][2],,,,,{"SL1"})
cLOG := STR0029 + CRLF + IIf(Empty(cLOG),Replicate("-",nTamDiv) + CRLF + STR0030,cLOG) //"LOG DA ATUALIZAวรO :"###"NENHUM AJUSTE EFETUADO"
DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
DEFINE MSDIALOG oTela TITLE STR0031 FROM 3,0 to 500,658 PIXEL //"Ajustes concluํdos"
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

//			"X1_GRUPO"  ,"X1_ORDEM"	,"X1_PERGUNT"	,"X1_PERSPA"	,"X1_PERENG" 	,"X1_VARIAVL"	,"X1_TIPO"	,"X1_TAMANHO"				,"X1_DECIMAL"	,"X1_PRESEL"	,"X1_GSC"	,"X1_VALID"	,"X1_VAR01"  	,"X1_DEF01" ,"X1_DEFSPA1"	,"X1_DEFENG1"	,"X1_CNT01"	,"X1_VAR02"	,"X1_DEF02"	,"X1_DEFSPA2"	,"X1_DEFENG2"	,"X1_CNT02"	,"X1_VAR03" ,"X1_DEF03"	,"X1_DEFSPA3"	,"X1_DEFENG3"	,"X1_CNT03"	,"X1_VAR04"	,"X1_DEF04"	,"X1_DEFSPA4"	,"X1_DEFENG4"	,"X1_CNT04"	,"X1_VAR05"	,"X1_DEF05"	,"X1_DEFSPA5"	,"X1_DEFENG5"	,"X1_CNT05"  	,"X1_F3","X1_GRPSXG","X1_PYME"	,"X1_HELP"	,"X1_PICTURE"
aAdd(aSX1, {"LOJ057"	,"01"		,STR0249		,STR0249		,STR0249		,"MV_CH1"		,"D"		,8							,0				,0				,"G"		,""			,"MV_PAR01"		,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,"LW_DTABERT"	,""		,""			,"S"		,""			,"@D"}) //"Abertura De "###"Abertura De "###"Abertura De "
aAdd(aSX1, {"LOJ057"	,"02"		,STR0250		,STR0250		,STR0250		,"MV_CH2"		,"D"		,8							,0				,0				,"G"		,""			,"MV_PAR02"		,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,"LW_DTABERT"	,""		,""			,"S"		,""			,"@D"}) //"Abertura Ate"###"Abertura Ate"###"Abertura Ate"
aAdd(aSX1, {"LOJ057"	,"03"		,STR0251		,STR0251		,STR0251		,"MV_CH3"		,"C"		,1							,0				,0				,"C"		,""			,"MV_PAR03"		,STR0252	,STR0252		,STR0252		,""			,""			,STR0254	,STR0254		,STR0254		,""			,""			,STR0255	,STR0255		,STR0255		,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,"LW_CONFERE"	,""		,""			,"S"		,""			,""}) //"Listar"###"Listar"###"Listar"###"1=Todos"###"1=Todos"###"1=Todos"###"2=Conferido"###"2=Conferido"###"2=Conferido"###"3=Nao Conferido"###"3=Nao Conferido"###"3=Nao Conferido"
aAdd(aSX1, {"LOJ057"	,"04"		,STR0256		,STR0256		,STR0256		,"MV_CH4"		,"C"		,RetTamCmp("007","A6_COD")	,0				,0				,"G"		,""			,"MV_PAR04"		,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,"LW_OPERADO"	,"BCO"	,""			,"S"		,""			,"@!" }) //"Operador De"###"Operador De"###"Operador De"
aAdd(aSX1, {"LOJ057"	,"05"		,STR0257		,STR0257		,STR0257		,"MV_CH5"		,"C"		,RetTamCmp("007","A6_COD")	,0				,0				,"G"		,""			,"MV_PAR05"		,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,"LW_OPERADO"	,"BCO"	,""			,"S"		,""			,"@!" }) //"Operador Ate"###"Operador Ate"###"Operador Ate"
aAdd(aSX1, {"LOJ057"	,"06"		,STR0140		,STR0140		,STR0140		,"MV_CH6"		,"C"		,TamSX3("LG_CODIGO")[1]		,0				,0				,"G"		,""			,"MV_PAR06"		,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,"LW_ESTACAO"	,"SLG"	,""			,"S"		,""			,"@!" }) //"Estacao"###"Estacao"###"Estacao"
aAdd(aSX1, {"LOJ057"	,"07"		,STR0243		,STR0243		,STR0243		,"MV_CH7"		,"C"		,TamSX3("LG_SERIE")[1]		,0				,0				,"G"		,""			,"MV_PAR07"		,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,"LW_SERIE"		,""		,""			,"S"		,""			,"@!" }) //"Serie"###"Serie"###"Serie"
aAdd(aSX1, {"LOJ057"	,"08"		,STR0076		,STR0076		,STR0076		,"MV_CH8"		,"C"		,TamSX3("LG_PDV")[1]		,0				,0				,"G"		,""			,"MV_PAR08"		,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,"LW_PDV"		,""		,""			,"S"		,""			,"@!" }) //"PDV"###"PDV"###"PDV"
aAdd(aSX1, {"LOJ057"	,"09"		,STR0077		,STR0077		,STR0077		,"MV_CH9"		,"C"		,TamSX3("LW_NUMMOV")[1]		,0				,0				,"G"		,""			,"MV_PAR09"		,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,"LW_NUMMOV"	,""		,""			,"S"		,""			,"@!" }) //"Movimento"###"Movimento"###"Movimento"

ProcRegua(Len(aSX1))
dbSelectArea("SX1")
SX1->(dbSetOrder(1))
For ni := 1 To Len(aSX1)
	If !Empty(aSX1[ni][1])
		If !SX1->(dbSeek(PadR(aSX1[ni,1],Len(SX1->X1_GRUPO)) + RTrim(aSX1[ni,2])))
			lSX1 := .T.
			cRet += STR0258 + aSX1[ni][1] + " " + aSX1[ni][2] + " " + aSX1[ni][3] + CRLF //"- Inclusใo da pergunta : "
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
	cRet := Replicate("-",nTamDiv) + CRLF + "AJUSTES NO SX1 : " + CRLF + cRet
Endif

Return cRet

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
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAjustes de chave unica ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aSX2,{"SLT",;
			"",;
			"",;
			STR0032,; //"CONFERสNCIA DE CAIXA"
			STR0032,;
			STR0032,;
			0,;
			"E",;
			"N",;
			"",;
			"S",;
			"LT_FILIAL+LT_OPERADO+DTOS(LT_DTFECHA)+LT_FORMPG+LT_PDV+LT_NUMMOV+LT_ADMIFIN+DTOS(LT_DTMOV)"})

aAdd(aSX2,{"SLW",;
			"",;
			"",;
			"Movimento Processos de Venda",;
			"Movimiento Procesos de Venta",;
			"Sale processes transaction",;
			0,;
			"E",;
			"N",;
			"",;
			"S",;
			"LW_FILIAL+LW_PDV+LW_OPERADO+DTOS(LW_DTABERT)+LW_NUMMOV+LW_ESTACAO"})

For ni := 1 to Len(aSX2)
	If SX2->(dbSeek(aSX2[ni][1]))
		//Caso a chave unica seja diferente, editar
		If AllTrim(SX2->X2_UNICO) # AllTrim(aTail(aSX2[ni]))
			aAdd(aAjUnico,aSX2[ni][1])
			cRet += STR0033 + aSX2[ni][1] + CRLF //"- Ajuste da chave ๚nica : "
			RecLock("SX2",.F.)
			SX2->X2_UNICO := aTail(aSX2[ni])
			MsUnlock()
		Endif
	Endif
Next ni
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria็ใo de tabelas ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aSX2,{"MBH",;
			"\DADOSADV\",;
			"MBH990",;
			STR0216,;	//"FOLLOW-UP PEND. FECHAMENTO"
			STR0216,;
			STR0216,;
			0,;
			"E",;
			"N",;
			"",;
			"S",;
			"MBH_FILIAL+MBH_OPERAD+DTOS(MBH_DATA)+MBH_FORMPG+MBH_PDV+MBH_NUMMOV+MBH_ADMFIN"})

aAdd(aSX2,{"MBI",;
			"\DADOSADV\",;
			"MBI990",;
			STR0034,; //"ACOES CONFER. FECHA. CAIXA"
			STR0034,;
			STR0034,;
			0,;
			"E",;
			"N",;
			"",;
			"S",;
			"MBI_FILIAL+MBI_CODACA"})

aAdd(aSX2,{"FRA",;
			"\DADOSADV\",;
			"FRA990",;
			STR0035,; //"TRANSF.PORTADOR E SITUACAO"
			STR0035,;
			STR0035,;
			0,;
			"E",;
			"N",;
			"",;
			"S",;
			"FRA_FILIAL+FRA_NUM"})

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
			cRet += "- Inclusใo da tabela : " + aSX2[ni][1] + CRLF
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
	cRet := Replicate("-",nTamDiv) + CRLF + "AJUSTES NO SX2 : " + CRLF + cRet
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
Local aHelpPor 		:= {}
Local aHelpEng 		:= {}
Local aHelpSpa		:= {}
Local aLstAC		:= {"aVld","aCmb","aIni"}	//Lista de arrays de controle
Local nTamFil		:= FWGETTAMFILIAL

Private aVld		:= {}
Private aCmb		:= {}
Private aIni		:= {}
Private aTam		:= {}

aEstru := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
"X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT",;
"X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME","X3_CHKSQL"}

//Tamanho padrao do campo e do grupo de campos
aAdd(aTam,TamSX3("E1_PREFIXO")[1])			//03
aAdd(aTam,RetTamCmp("015","E1_NUM"))		//09
aAdd(aTam,TamSX3("E1_PARCELA")[1])			//01
aAdd(aTam,TamSX3("E1_TIPO")[1])			//03
aAdd(aTam,RetTamCmp("001","A1_COD"))		//06
aAdd(aTam,RetTamCmp("002","A1_LOJA"))		//02
aAdd(aTam,RetTamCmp("007","A6_COD"))		//03
aAdd(aTam,RetTamCmp("008","A6_AGENCIA"))	//05
aAdd(aTam,RetTamCmp("009","A6_NUMCON"))		//10

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSLT - Conferencia de caixa ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador padrao
aAdd(aIni,{"LT_CONFERE",'"2"'})
//Combobox
aAdd(aCmb,{"LT_CONFERE"	,{STR0036,STR0036,STR0036}}) //"1=Sim;2=Nao"
aAdd(aCmb,{"LT_TIPOLAN"	,{STR0037,STR0037,STR0037}}) //"D=Debito;C=Credito;X=Cancelado"
//Validacoes de campo
aAdd(aVld,{"LT_CONFERE"	,'Pertence("12")'})
aAdd(aVld,{"LT_ADMIFIN"	,'ExistCpo("SAE",M->LT_ADMIFIN)'})
aAdd(aVld,{"LT_TIPOLAN"	,'Pertence("DCX")'})
aAdd(aVld,{"LT_SITUA"	,'Pertence("00|TX|RX")'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC				,X3_DESCSPA				,X3_DESCENG				,X3_PICTURE			,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV	,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"SLT"		,"01"		,"LT_ESTACAO"	,"C"	,003		,00			,STR0038		,STR0038		,STR0038		,STR0039				,STR0039				,STR0039				,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Codigo Est."###"Codigo da estacao"
aAdd(aSX3,{"SLT"		,"02"		,"LT_PDV"		,"C"	,010		,00			,STR0040		,STR0040		,STR0040		,STR0041				,STR0041				,STR0041				,"@!"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Codigo ECF"###"Codigo do ECF"
aAdd(aSX3,{"SLT"		,"03"		,"LT_MOEDA"		,"N"	,002		,00			,STR0042		,STR0042		,STR0042		,STR0042				,STR0042				,STR0042				,"99"  				,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Moeda"###"Moeda"
aAdd(aSX3,{"SLT"		,"04"		,"LT_CONFERE"	,"C"	,001		,00			,STR0043		,STR0043		,STR0043		,STR0043				,STR0043				,STR0043				,"@!"  				,RetElem(aVld,"LT_CONFERE",1)	,X3_USADO_EMUSO		,RetElem(aIni,"LT_CONFERE",1)	,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,RetElem(aCmb,"LT_CONFERE",1)	,RetElem(aCmb,"LT_CONFERE",2)	,RetElem(aCmb,"LT_CONFERE",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Conferencia"###"Conferencia"
aAdd(aSX3,{"SLT"		,"05"		,"LT_ADMIFIN"	,"C"	,003		,00			,STR0044		,STR0044		,STR0044		,STR0045				,STR0045				,STR0045				,"@!"  				,RetElem(aVld,"LT_ADMIFIN",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""			   					,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Adm.Fin."###"Adm. financeira"
aAdd(aSX3,{"SLT"		,"06"		,"LT_QTDE"		,"N"	,006		,00			,STR0046		,STR0046		,STR0046		,STR0047				,STR0047				,STR0047				,"@E 999999"		,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Qtde.vendas"###"Quantidade de vendas"
aAdd(aSX3,{"SLT"		,"07"		,"LT_VLRAPU"	,"N"	,012		,02			,STR0048		,STR0048		,STR0048		,STR0049				,STR0049				,STR0049				,"@E 9,999,999.99"	,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Val.apurado"###"Valor apurado"
aAdd(aSX3,{"SLT"		,"08"		,"LT_TIPOLAN"	,"C"	,001		,00			,STR0050		,STR0050		,STR0050		,STR0051				,STR0051				,STR0051				,"@!"  				,RetElem(aVld,"LT_TIPOLAN",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,RetElem(aCmb,"LT_TIPOLAN",1)	,RetElem(aCmb,"LT_TIPOLAN",2)	,RetElem(aCmb,"LT_TIPOLAN",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Tipo Lanc."###"Tipo do lancamento"
aAdd(aSX3,{"SLT"		,"09"		,"LT_SITUA"		,"C"	,002		,00			,STR0052		,STR0052		,STR0052		,STR0052				,STR0052				,STR0052				,"@!"  				,RetElem(aVld,"LT_SITUA",1)		,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Situacao"###"Situacao"
aAdd(aSX3,{"SLT"		,"10"		,"LT_DTMOV"		,"D"	,008		,00			,STR0209		,STR0209		,STR0209		,STR0209				,STR0209				,STR0209				,""					,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Data Mov."###"Data Mov."

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0053) //"C๓digo da esta็ใo."
PutHelp("PLT_ESTACAO"	,aHelpPor,aHelpEng,aHelpSpa,.T.)   
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0054) //"C๓digo do ECF."
PutHelp("PLT_PDV"		,aHelpPor,aHelpEng,aHelpSpa,.T.)  
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0055) //"C๓digo da moeda."
PutHelp("PLT_MOEDA"		,aHelpPor,aHelpEng,aHelpSpa,.T.)  
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0056) //"Situa็ใo da confer๊ncia do fechamento."
PutHelp("PLT_CONFERE"	,aHelpPor,aHelpEng,aHelpSpa,.T.)  
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0057) //"C๓digo da administradora financeira."
PutHelp("PLT_ADMIFIN"	,aHelpPor,aHelpEng,aHelpSpa,.T.)  
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0058) //"Quantidade de vendas."
PutHelp("PLT_QTDE"		,aHelpPor,aHelpEng,aHelpSpa,.T.)  
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0059) //"Valor apurado atrav้s das movimenta็๕es contidas no sistema."
PutHelp("PLT_VLRAPU"	,aHelpPor,aHelpEng,aHelpSpa,.T.)  
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0060) //"O tipo do lan็amento poderแ ser : (D)้bito, (C)Cr้dito ou (X)Cancelamento"
PutHelp("PLT_TIPOLAN"	,aHelpPor,aHelpEng,aHelpSpa,.T.)  
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0061) //"Campo para controle da transmissใo da confer๊ncia. Para movimentos que nใo foram transmitidos เ retaguarda e jแ sofreram confer๊ncia, o status ้ '00'. No front-loja para os transmitidos o 'TX'. Na retaguarda, pode-se alterar o status para 'RX', para definir que o movimento foi recebido."
PutHelp("PLT_SITUA"		,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0210) //"Data do movimento que gerou a confer๊ncia"
PutHelp("PLT_DTMOV"		,aHelpPor,aHelpEng,aHelpSpa,.T.)  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSLW - Movimento processos de venda ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador padrao
aAdd(aIni,{"LW_CONFERE",'"2"'})
//Combobox
aAdd(aCmb,{"LW_CONFERE"	,{STR0036,STR0036,STR0036}}) //"1=Sim;2=Nao"
//Validacoes de campo
aAdd(aVld,{"LW_HRABERT",'AtVldHora(M->LW_HRABERT)'})
aAdd(aVld,{"LW_HRFECHA",'!Empty(M->LW_HRABERT) .AND. AtVldHora(M->LW_HRFECHA) .AND. AtVldDiaHr(M->LW_DTABERT,M->LW_DT_FECHA,M->LW_HRABERT,M->LW_HRFECHA)'})
aAdd(aVld,{"LW_SITUA"	,'Pertence("00|TX|RX")'})
aAdd(aVld,{"LW_TIPFECH"	,'Pertence("1|2")'})
aAdd(aVld,{"LW_CONFERE"	,'Pertence("12")'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC				,X3_DESCSPA				,X3_DESCENG				,X3_PICTURE		,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV	,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"SLW"		,"01"		,"LW_ESTACAO"	,"C"	,003		,00			,STR0038		,STR0038		,STR0038		,STR0039				,STR0039				,STR0039				,"@!"  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Codigo Est."###"Codigo da estacao"
aAdd(aSX3,{"SLW"		,"02"		,"LW_HRABERT"	,"C"	,005		,00			,STR0062		,STR0062		,STR0062		,STR0063				,STR0063				,STR0063				,"99:99" 		,RetElem(aVld,"LW_HRABERT",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Hora abertur"###"Hora abertura caixa"
aAdd(aSX3,{"SLW"		,"03"		,"LW_HRFECHA"	,"C"	,005		,00			,STR0064		,STR0064		,STR0064		,STR0065				,STR0065				,STR0065				,"99:99" 		,RetElem(aVld,"LW_HRFECHA",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Hora fecha."###"Hora fechamento caixa"
aAdd(aSX3,{"SLW"		,"04"		,"LW_SITUA"		,"C"	,002		,00			,STR0052		,STR0052		,STR0052		,STR0052				,STR0052				,STR0052				,"@!"  			,RetElem(aVld,"LW_SITUA",1)		,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Situacao"###"Situacao"
aAdd(aSX3,{"SLW"		,"05"		,"LW_TIPFECH"	,"C"	,001		,00			,STR0199		,STR0199		,STR0199		,STR0200				,STR0200				,STR0200				,"@!"  			,RetElem(aVld,"LW_TIPFECHA",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Tipo fecha."###"Tipo fechamento"
aAdd(aSX3,{"SLW"		,"06"		,"LW_ORIGEM"	,"C"	,003		,00			,STR0206		,STR0206		,STR0206		,STR0207				,STR0207				,STR0207				,"@!"  			,""                           	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Origem"###"Rotina de origem"
aAdd(aSX3,{"SLW"		,"07"		,"LW_OPCEXIB"	,"C"	,001		,00			,STR0227		,STR0227		,STR0227		,STR0228				,STR0228				,STR0228				,"@!"  			,""                           	,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RESER	,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Opc.Exibicao"###"Op็ใo de exibi็ใo"
aAdd(aSX3,{"SLW"		,"08"		,"LW_CONFERE"	,"C"	,001		,00			,STR0043		,STR0043		,STR0043		,STR0043				,STR0043				,STR0043				,"@!"  			,RetElem(aVld,"LW_CONFERE",1)	,X3_USADO_EMUSO		,RetElem(aIni,"LW_CONFERE",1)	,""		,1			,X3_RESER	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,RetElem(aCmb,"LW_CONFERE",1)	,RetElem(aCmb,"LW_CONFERE",2)	,RetElem(aCmb,"LW_CONFERE",3)	,""			,""		,""			,""			,""			,"S"	,""}) //"Conferencia"###"Conferencia"

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0053) //"C๓digo da esta็ใo."
PutHelp("PLW_ESTACAO"	,aHelpPor,aHelpEng,aHelpSpa,.T.)   
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0066) //"Hora de abertura do movimento."
PutHelp("PLW_HRABERT"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0067) //"Hora de fechamento do movimento."
PutHelp("PLW_HRFECHA"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0061) //"Campo para controle da transmissใo da confer๊ncia. Para movimentos que nใo foram transmitidos เ retaguarda e jแ sofreram confer๊ncia, o status ้ '00'. No front-loja para os transmitidos o 'TX'. Na retaguarda, pode-se alterar o status para 'RX', para definir que o movimento foi recebido."
PutHelp("PLW_SITUA"		,aHelpPor,aHelpEng,aHelpSpa,.T.)  
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0201) //"Tipo de fechamento. 1 - Simplificado 2 - Completo."
PutHelp("PLW_TIPFECH"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0211) //"M๓dulo que originou o movimento."
PutHelp("PLW_ORIGEM"		,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0229) //"Campo de controle que armazena as configura็๕es de exibi็ใo da tela de confer๊ncia no PDV, para que os dados da confer๊ncia se apresentem da mesma forma quando a confer๊ncia for realizada na retaguarda (em caso de fechamento simplificado). Valores : 0 - Padrใo, 1 - Exib. val. apurado, 2 - Exib. adm. financeira, 3 - Exib. val. apurado e adm. financeira"
PutHelp("PLW_OPCEXIB"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0056) //"Situa็ใo da confer๊ncia do fechamento."
PutHelp("PLW_CONFERE"	,aHelpPor,aHelpEng,aHelpSpa,.T.)  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMBH - Follow-up de pendencias de fechamento ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador
aAdd(aIni,{"MBH_ACDETA",'IF(!INCLUI,MSMM(MBH->MBH_CODMEM),"")'})
//Validacoes de campo
aAdd(aVld,{"MBH_ADMFIN"	,'ExistCpo("SAE",M->MBH_ADMFIN)'})
aAdd(aVld,{"MBH_ACAO"	,'ExistCpo("MBI",M->MBH_ACAO)'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC				,X3_DESCSPA				,X3_DESCENG				,X3_PICTURE		,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"MBH"		,"01"		,"MBH_FILIAL"	,"C"	,nTamFil	,00			,STR0068		,STR0068		,STR0068		,STR0069				,STR0069				,STR0069				,"@!"  			,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Filial"###"Filial do sistema"
aAdd(aSX3,{"MBH"		,"02"		,"MBH_OPERAD"	,"C"	,aTam[7]	,00			,STR0070		,STR0070		,STR0070		,STR0071				,STR0071				,STR0071				,"@!"  			,""								,X3_USADO_OBRIGATO	,""								,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"007"		,""			,"S"	,""}) //"Operador"###"Operador de caixa"
aAdd(aSX3,{"MBH"		,"03"		,"MBH_DATA"		,"D"	,008		,00			,STR0072		,STR0072		,STR0072		,STR0073				,STR0073				,STR0073				,""  			,""								,X3_USADO_OBRIGATO	,""								,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Data"###"Data do follow-up"
aAdd(aSX3,{"MBH"		,"04"		,"MBH_FORMPG"	,"C"	,003		,00			,STR0074		,STR0074		,STR0074		,STR0075				,STR0075				,STR0075				,"@!"  			,""								,X3_USADO_OBRIGATO	,""								,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Forma Pgto"###"Forma de pagamento"
aAdd(aSX3,{"MBH"		,"05"		,"MBH_PDV"		,"C"	,010		,00			,STR0076		,STR0076		,STR0076		,STR0041				,STR0041				,STR0041				,"@!"  			,""								,X3_USADO_OBRIGATO	,""								,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"PDV"###"Codigo do ECF"
aAdd(aSX3,{"MBH"		,"06"		,"MBH_NUMMOV"	,"C"	,002		,00			,STR0077		,STR0077		,STR0077		,STR0078				,STR0078				,STR0078				,"@!"  			,""								,X3_USADO_OBRIGATO	,""								,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Movimento"###"Movimento do dia"
aAdd(aSX3,{"MBH"		,"07"		,"MBH_ADMFIN"	,"C"	,003		,00			,STR0079		,STR0079		,STR0079		,STR0045				,STR0045				,STR0045				,"@!"  			,RetElem(aVld,"MBH_ADMFIN",1)	,X3_USADO_EMUSO		,""								,"SAE"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Adm.Finan."###"Adm. financeira"
aAdd(aSX3,{"MBH"		,"08"		,"MBH_ESTACA"	,"C"	,003		,00			,STR0038		,STR0038		,STR0038		,STR0039				,STR0039				,STR0039				,"@!"  			,""								,X3_USADO_EMUSO		,""								,"SLG"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Codigo Est."###"Codigo da estacao"
aAdd(aSX3,{"MBH"		,"09"		,"MBH_MOEDA"	,"N"	,002		,00			,STR0042		,STR0042		,STR0042		,STR0042				,STR0042				,STR0042				,"99"  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Moeda"###"Moeda"
aAdd(aSX3,{"MBH"		,"10"		,"MBH_ACAO"		,"C"	,002		,00			,STR0080		,STR0080		,STR0080		,STR0081				,STR0081				,STR0081				,"@!"  			,RetElem(aVld,"MBH_ACAO",1)		,X3_USADO_OBRIGATO	,""								,"MBI"	,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Acao"###"Acao a ser tomada"
aAdd(aSX3,{"MBH"		,"11"		,"MBH_CODMEM"	,"C"	,006		,00			,STR0212		,STR0212		,STR0212		,STR0213				,STR0213				,STR0213				,"@!"  			,""								,X3_USADO_NAOUSADO 	,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) 
aAdd(aSX3,{"MBH"		,"12"		,"MBH_ACDETA"	,"M"	,080		,00			,STR0082		,STR0082		,STR0082		,STR0083				,STR0083				,STR0083				,"@!"  			,""								,X3_USADO_EMUSO		,RetElem(aIni,"MBH_ACDETA",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,""			,"V"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Det. acao"###"Detalhe da acao"
aAdd(aSX3,{"MBH"		,"13"		,"MBH_ACRESP"	,"C"	,006		,00			,STR0084		,STR0084		,STR0084		,STR0085				,STR0085				,STR0085				,"@!"  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Resp. acao"###"Resp. pela acao"

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0086) //"Campo de armazenamento da filial onde ocorreu a pendencia"
PutHelp("PMBH_FILIAL"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0087) //"C๓digo do operador."
PutHelp("PMBH_OPERAD"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0088) //"Data do follow-up."
PutHelp("PMBH_DATA"		,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0089) //"C๓digo da forma de pagamento da confer๊ncia."
PutHelp("PMBH_FORMPG"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0054) //"C๓digo do ECF."
PutHelp("PMBH_PDV"		,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0090) //"N๚mero do movimento do dia."
PutHelp("PMBH_NUMMOV"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0091) //"Administradora financeira."
PutHelp("PMBH_ADMFIN"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0053) //"C๓digo da esta็ใo."
PutHelp("PMBH_ESTACA"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0055) //"C๓digo da moeda."
PutHelp("PMBH_MOEDA"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0092) //"Campo para controle de superiores para a confer๊ncia. Como o movimento engloba os apontamentos de confer๊ncia, ้ nesta tabela que o responsแvel terแ que determinar se uma a็ใo deverแ ser tomada."
PutHelp("PMBH_ACAO"		,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0213) //"Codigo do Campo Memo"
PutHelp("PMBH_CODMEM"	,aHelpPor,aHelpEng,aHelpSpa,.T.)  
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0093) //"Campo texto onde o responsแvel superior pela confer๊ncia poderแ fazer anota็๕es que serใo repassadas pelo relat๓rio de resumo de caixa, detalhando a a็ใo tomada."
PutHelp("PMBH_ACDETA"	,aHelpPor,aHelpEng,aHelpSpa,.T.)  
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0094) //"Campo para armazenar o responsแvel pela a็ใo tomada."
PutHelp("PMBH_ACRESP"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMBI - Acoes da conferencia do fechamento de caixa ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador padrao
aAdd(aIni,{"MBI_CODACA",'GetSX8Num("MBI","MBI_CODACA")'})
//Combobox
aAdd(aCmb,{"MBI_TIPACA"	,{STR0219,STR0219,STR0219}}) //"1=Abonar;2=Descontar;3=Ajustar;4=Aprovar"
//Validacao
aAdd(aVld,{"MBI_CODACA",'NaoVazio(M->MBI_CODACA) .AND. ExistChav("MBI",M->MBI_CODACA) .AND. FreeForUse("MBI",M->MBI_CODACA)'})
aAdd(aVld,{"MBI_TIPACA"	,'Pertence("1234")'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE		,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"MBI"		,"01"		,"MBI_FILIAL"	,"C"	,nTamFil	,00			,STR0068		,STR0068		,STR0068		,STR0069					,STR0069					,STR0069					,"@!"  			,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Filial"###"Filial do sistema"
aAdd(aSX3,{"MBI"		,"02"		,"MBI_CODACA"	,"C"	,002		,00			,STR0080		,STR0080		,STR0080		,STR0081					,STR0081					,STR0081					,"@!"  			,RetElem(aVld,"MBI_CODACA",1)	,X3_USADO_OBRIGATO	,RetElem(aIni,"MBI_CODACA",1)	,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Acao"###"Acao a ser tomada"
aAdd(aSX3,{"MBI"		,"03"		,"MBI_DESCRI"	,"C"	,020		,00			,STR0095		,STR0095		,STR0095		,STR0096					,STR0096					,STR0096					,"@!"  			,""								,X3_USADO_OBRIGATO	,""								,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Descricao"###"Descricao da acao"
aAdd(aSX3,{"MBI"		,"04"		,"MBI_FORCRI"	,"C"	,128		,00			,STR0097		,STR0097		,STR0097		,STR0098					,STR0098					,STR0098					,"@!"  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Form.critica"###"Form.p/crit.acao tomada"
aAdd(aSX3,{"MBI"		,"05"		,"MBI_FORGRV"	,"C"	,128		,00			,STR0099		,STR0099		,STR0099		,STR0100					,STR0100					,STR0100					,"@!"  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Form.grava"###"Form.executa gravacao"
aAdd(aSX3,{"MBI"		,"06"		,"MBI_TIPACA"	,"C"	,001		,00			,STR0217		,STR0217		,STR0217		,STR0218					,STR0218					,STR0218					,"@!"			,RetElem(aVld,"MBI_TIPACA",1)	,X3_USADO_OBRIGATO	,""								,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,RetElem(aCmb,"MBI_TIPACA",1)	,RetElem(aCmb,"MBI_TIPACA",1)	,RetElem(aCmb,"MBI_TIPACA",1)	,""			,""		,""			,""			,""			,"S"	,""}) //"Tipo acao"###"Tipo da a็ao"

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0101) //"Campo de armazenamento da filial."
PutHelp("PMBI_FILIAL"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0102) //"C๓digo da a็ใo."
PutHelp("PMBI_CODACA"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0103) //"Descri็ใo da a็ใo."
PutHelp("PMBI_DESCRI"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0104) //"Campo para cadastro de uma f๓rmula que poderแ ser utilizada para validar a a็ใo selecionada pelo supervisor, para aplicar crํtica เ a็ใo selecionada."
PutHelp("PMBI_FORCRI"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0105) //"Campo para cadastro de uma f๓rmula que poderแ ser utilizada para executar uma a็ใo ap๓s a defini็ใo e grava็ใo da a็ใo a ser tomada."
PutHelp("PMBI_FORGRV"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0220) //"Define o tipo da acao a ser tomada : Abonar, Descontar, Ajustar ou Aprovar"
PutHelp("PMBI_TIPACA"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFRA - Transferencia do portador e situacao ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador padrao
aAdd(aIni,{"FRA_NUM",'GetSX8Num("FRA","FRA_NUM")'})

//Validacoes de campo
aAdd(aVld,{"FRA_CLIENT",'ExistCpo("SA1",M->FRA_CLIENT)'})
aAdd(aVld,{"FRA_LOJA",'ExistCpo("SA1",M->FRA_CLIENT + M->FRA_LOJA)'})
aAdd(aVld,{"FRA_BCORIG",'ExistCpo("SA6",M->FRA_BCORIG)'})
aAdd(aVld,{"FRA_AGORIG",'ExistCpo("SA6",M->FRA_BCORIG + M->FRA_AGORIG)'})
aAdd(aVld,{"FRA_CTORIG",'ExistCpo("SA6",M->FRA_BCORIG + M->FRA_AGORIG + M->FRA_CTORIG)'})
aAdd(aVld,{"FRA_BCDEST",'ExistCpo("SA6",M->FRA_BCDEST)'})
aAdd(aVld,{"FRA_AGDEST",'ExistCpo("SA6",M->FRA_BCDEST + M->FRA_AGDEST)'})
aAdd(aVld,{"FRA_CTDEST",'ExistCpo("SA6",M->FRA_BCDEST + M->FRA_AGDEST + M->FRA_CTDEST)'})
aAdd(aVld,{"FRA_LJCXOR",'ExistCpo("SA6",M->FRA_LJCXOR)'})
aAdd(aVld,{"FRA_LJESTA",'ExistCpo("SLG",M->FRA_LJESTA)'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE		,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"FRA"		,"01"		,"FRA_FILIAL"	,"C"	,nTamFil	,00			,STR0068		,STR0068		,STR0068		,STR0069					,STR0069					,STR0069					,"@!"  			,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"033"		,""			,"S"	,""}) //"Filial"###"Filial do sistema"
aAdd(aSX3,{"FRA"		,"02"		,"FRA_NUM"		,"C"	,006		,00			,STR0106		,STR0106		,STR0106		,STR0107					,STR0107					,STR0107					,"@!"  			,""								,X3_USADO_OBRIGATO	,RetElem(aIni,"FRA_NUM",1)		,""		,1			,X3_RESEROBRIG	,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Numero"###"Num. da transferencia"
aAdd(aSX3,{"FRA"		,"03"		,"FRA_DATA"		,"D"	,008		,00			,STR0072		,STR0072		,STR0072		,STR0108					,STR0108					,STR0108					,""  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Data"###"Data de transferencia"
aAdd(aSX3,{"FRA"		,"04"		,"FRA_LOTE"		,"C"	,008		,00			,STR0109		,STR0109		,STR0109		,STR0109					,STR0109					,STR0109					,"@!"  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"031"		,""			,"S"	,""}) //"Num. do lote"###"Num. do lote"
aAdd(aSX3,{"FRA"		,"05"		,"FRA_ORIGEM"	,"C"	,008		,00			,STR0110		,STR0110		,STR0110		,STR0111					,STR0111					,STR0111					,"@!"  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Origem"###"Origem transferencia"
aAdd(aSX3,{"FRA"		,"06"		,"FRA_PREFIX"	,"C"	,aTam[1]	,00			,STR0112		,STR0112		,STR0112		,STR0113					,STR0113					,STR0113					,"@!"  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Prefixo"###"Prefixo do titulo"
aAdd(aSX3,{"FRA"		,"07"		,"FRA_NUMTIT"	,"C"	,aTam[2]	,00			,STR0114		,STR0114		,STR0114		,STR0115					,STR0115					,STR0115					,"@!"  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"015"		,""			,"S"	,""}) //"Titulo"###"Numero do titulo"
aAdd(aSX3,{"FRA"		,"08"		,"FRA_PARC"		,"C"	,aTam[3]	,00			,STR0116		,STR0116		,STR0116		,STR0117					,STR0117					,STR0117					,"@!"  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"011"		,""			,"S"	,""}) //"Parcela"###"Parcela do titulo"
aAdd(aSX3,{"FRA"		,"09"		,"FRA_TIPO"		,"C"	,aTam[4]	,00			,STR0118		,STR0118		,STR0118		,STR0119					,STR0119					,STR0119					,"@!"  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Tipo"###"Tipo do titulo"
aAdd(aSX3,{"FRA"		,"10"		,"FRA_CLIENT"	,"C"	,aTam[5]	,00			,STR0120		,STR0120		,STR0120		,STR0121					,STR0121					,STR0121					,"@!"  			,RetElem(aVld,"FRA_CLIENT",1)	,X3_USADO_EMUSO		,""								,"SA1"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"001"		,""			,"S"	,""}) //"Cliente"###"Codigo do cliente"
aAdd(aSX3,{"FRA"		,"11"		,"FRA_LOJA"		,"C"	,aTam[6]	,00			,STR0122		,STR0122		,STR0122		,STR0123					,STR0123					,STR0123					,"@!"  			,RetElem(aVld,"FRA_LOJA",1)		,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"002"		,""			,"S"	,""}) //"Loja"###"Loja do cliente"
aAdd(aSX3,{"FRA"		,"12"		,"FRA_BCORIG"	,"C"	,aTam[7]	,00			,STR0124		,STR0124		,STR0124		,STR0124					,STR0124					,STR0124					,"@!"  			,RetElem(aVld,"FRA_BCORIG",1)	,X3_USADO_EMUSO		,""								,"SA6"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"007"		,""			,"S"	,""}) //"Banco origem"###"Banco origem"
aAdd(aSX3,{"FRA"		,"13"		,"FRA_AGORIG"	,"C"	,aTam[8]	,00			,STR0125		,STR0125		,STR0125		,STR0126					,STR0126					,STR0126					,"@!"  			,RetElem(aVld,"FRA_AGORIG",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"008"		,""			,"S"	,""}) //"Agenc.origem"###"Agencia origem"
aAdd(aSX3,{"FRA"		,"14"		,"FRA_CTORIG"	,"C"	,aTam[9]	,00			,STR0127		,STR0127		,STR0127		,STR0127					,STR0127					,STR0127					,"@!"  			,RetElem(aVld,"FRA_CTORIG",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"009"		,""			,"S"	,""}) //"Conta origem"###"Conta origem"
aAdd(aSX3,{"FRA"		,"15"		,"FRA_CRORIG"	,"C"	,001		,00			,STR0128		,STR0128		,STR0128		,STR0129					,STR0129					,STR0129					,"@!"  			,""								,X3_USADO_EMUSO		,""								,"07"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Cart. orig."###"Carteira origem"
aAdd(aSX3,{"FRA"		,"16"		,"FRA_BCDEST"	,"C"	,aTam[7]	,00			,STR0130		,STR0130		,STR0130		,STR0131					,STR0131					,STR0131					,"@!"  			,RetElem(aVld,"FRA_BCDEST",1)	,X3_USADO_EMUSO		,""								,"SA6"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"007"		,""			,"S"	,""}) //"Banco dest."###"Banco de destino"
aAdd(aSX3,{"FRA"		,"17"		,"FRA_AGDEST"	,"C"	,aTam[8]	,00			,STR0132		,STR0132		,STR0132		,STR0133					,STR0133					,STR0133					,"@!"  			,RetElem(aVld,"FRA_AGDEST",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"008"		,""			,"S"	,""}) //"Agenc.dest."###"Agencia destino"
aAdd(aSX3,{"FRA"		,"18"		,"FRA_CTDEST"	,"C"	,aTam[9]	,00			,STR0134		,STR0134		,STR0134		,STR0135					,STR0135					,STR0135					,"@!"  			,RetElem(aVld,"FRA_CTDEST",1)	,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"009"		,""			,"S"	,""}) //"Conta dest."###"Conta destino"
aAdd(aSX3,{"FRA"		,"19"		,"FRA_CRDEST"	,"C"	,001		,00			,STR0136		,STR0136		,STR0136		,STR0137					,STR0137					,STR0137					,"@!"  			,""								,X3_USADO_EMUSO		,""								,"07"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Cart. dest."###"Carteira destino"
aAdd(aSX3,{"FRA"		,"20"		,"FRA_LJCXOR"	,"C"	,aTam[7]	,00			,STR0138		,STR0138		,STR0138		,STR0139					,STR0139					,STR0139					,"@!"  			,RetElem(aVld,"FRA_LJCXOR",1)	,X3_USADO_EMUSO		,""								,"BCO"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,"007"		,""			,"S"	,""}) //"Cx. origem"###"Caixa de origem"
aAdd(aSX3,{"FRA"		,"21"		,"FRA_LJESTA"	,"C"	,003		,00			,STR0140		,STR0140		,STR0140		,STR0140					,STR0140					,STR0140					,"@!"  			,RetElem(aVld,"FRA_LJESTA",1)	,X3_USADO_EMUSO		,""								,"SLG"	,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Estacao"###"Estacao"
aAdd(aSX3,{"FRA"		,"22"		,"FRA_LJPDV"	,"C"	,010		,00			,STR0076		,STR0076		,STR0076		,STR0076					,STR0076					,STR0076					,"@!"  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"PDV"###"PDV"
aAdd(aSX3,{"FRA"		,"23"		,"FRA_LJMOV"	,"C"	,002		,00			,STR0141		,STR0141		,STR0141		,STR0142					,STR0142					,STR0142					,"@!"  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Num. movim."###"Numero do movimento"
aAdd(aSX3,{"FRA"		,"24"		,"FRA_LJDTFE"	,"D"	,008		,00			,STR0143		,STR0143		,STR0143		,STR0144					,STR0144					,STR0144					,""  			,""								,X3_USADO_EMUSO		,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"S"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Fechamento"###"Dt.fechamento.movto."

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0101) //"Campo de armazenamento da filial."
PutHelp("PFRA_FILIAL"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0145) //"N๚mero sequencial da transfer๊ncia."
PutHelp("PFRA_NUM"		,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0146) //"Data da transfer๊ncia."
PutHelp("PFRA_DATA"		,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0147) //"N๚mero do lote."
PutHelp("PFRA_LOTE"		,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0148) //"Origem da transfer๊ncia."
PutHelp("PFRA_ORIGEM"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0149) //"Prefixo do tํtulo."
PutHelp("PFRA_PREFIX"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0150) //"N๚mero do tํtulo."
PutHelp("PFRA_NUMTIT"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0151) //"Parcela do tํtulo."
PutHelp("PFRA_PARC"		,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0152) //"Tipo do tํtulo."
PutHelp("PFRA_TIPO"		,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0153) //"C๓digo do cliente."
PutHelp("PFRA_CLIENT"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0154) //"Loja do cliente."
PutHelp("PFRA_LOJA"		,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0155) //"Banco de origem."
PutHelp("PFRA_BCORIG"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0156) //"Ag๊ncia de origem."
PutHelp("PFRA_AGORIG"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0157) //"Conta de origem."
PutHelp("PFRA_CTORIG"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0158) //"Carteira de origem."
PutHelp("PFRA_CRORIG"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0159) //"Banco de destino."
PutHelp("PFRA_BCDEST"	,aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0160) //"Ag๊ncia de destino."
PutHelp("PFRA_AGDEST"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0161) //"Conta de destino."
PutHelp("PFRA_CTDEST"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0162) //"Carteira de destino."
PutHelp("PFRA_CRDEST"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0163) //"Caixa de origem."
PutHelp("PFRA_LJCXOR"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0164) //"Esta็ใo."
PutHelp("PFRA_LJESTA"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0165) //"PDV."
PutHelp("PFRA_LJPDV"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0166) //"N๚mero do movimento."
PutHelp("PFRA_LJMOV"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0167) //"Data de fechamento do movimento."
PutHelp("PFRA_LJDTFE"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSL1 - Orcamento  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador padrao
aAdd(aIni,{"L1_TRCXGER",.F.})
aAdd(aIni,{"L1_TREFETI",.F.})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE		,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"SL1"		,"01"		,"L1_TRCXGER"	,"L"	,001		,00			,STR0193		,STR0193		,STR0193		,STR0194					,STR0194					,STR0194					,""  			,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Transf. Cx."###"Transf. Caixa Geral"
aAdd(aSX3,{"SL1"		,"02"		,"L1_TREFETI"	,"L"	,001		,00			,STR0195		,STR0195		,STR0195		,STR0196					,STR0196					,STR0196					,""  			,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Tr.Efetivada"###"Transf. efetivada"

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0214)
PutHelp("PL1_TRCXGER"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0215)
PutHelp("PL1_TREFETI"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSLQ - Orcamento/Espelho  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador padrao
aAdd(aIni,{"LQ_TRCXGER",.F.})
aAdd(aIni,{"LQ_TREFETI",.F.})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC					,X3_DESCSPA					,X3_DESCENG					,X3_PICTURE		,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"SLQ"		,"01"		,"LQ_TRCXGER"	,"L"	,001		,00			,STR0193		,STR0193		,STR0193		,STR0194					,STR0194					,STR0194					,""  			,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Transf. Cx."###"Transf. Caixa Geral"
aAdd(aSX3,{"SLQ"		,"02"		,"LQ_TREFETI"	,"L"	,001		,00			,STR0195		,STR0195		,STR0195		,STR0196					,STR0196					,STR0196					,""  			,""								,X3_USADO_NAOUSADO	,""								,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Tr.Efetivada"###"Transf. efetivada"

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0214)
PutHelp("PLQ_TRCXGER"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0215)
PutHelp("PLQ_TREFETI"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSLG - Estacoes                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEval(aLstAC,{|x| &(x) := Array(0)})
//Inicializador
aAdd(aIni,{"LG_LARGCOL",'IF(INCLUI .OR. EMPTY(SLG->LG_LARGCOL),40,SLG->LG_LARGCOL)'})
//Validacoes de campo
aAdd(aVld,{"LG_LARGCOL"	,'M->LG_LARGCOL >= 35 .AND. M->LG_LARGCOL <= 60'})

//          X3_ARQUIVO	,X3_ORDEM	,X3_CAMPO		,X3_TIPO,X3_TAMANHO	,X3_DECIMAL	,X3_TITULO		,X3_TITSPA		,X3_TITENG		,X3_DESCRIC				,X3_DESCSPA				,X3_DESCENG				,X3_PICTURE		,X3_VALID						,X3_USADO			,X3_RELACAO						,X3_F3	,X3_NIVEL	,X3_RESERV		,X3_CHECK	,X3_TRIGGER	,X3_PROPRI	,X3_BROWSE	,X3_VISUAL	,X3_CONTEXT	,X3_OBRIGAT	,X3_VLDUSER	,X3_CBOX						,X3_CBOXSPA						,X3_CBOXENG						,X3_PICTVAR	,X3_WHEN,X3_INIBRW	,X3_GRPSXG	,X3_FOLDER	,X3_PYME,X3_CHKSQL
aAdd(aSX3,{"SLG"		,"01"		,"LG_LARGCOL"	,"N"	,002		,00			,STR0245		,STR0245		,STR0245		,STR0246				,STR0246				,STR0246				,""  			,RetElem(aVld,"LG_LARGCOL",1)	,X3_USADO_EMUSO		,RetElem(aIni,"LG_LARGCOL",1)	,""		,1			,X3_RESER		,""			,""			,"S"		,"N"		,""			,"R"		,""			,""			,""								,""								,""								,""			,""		,""			,""			,""			,"S"	,""}) //"Col.Cupom"###"Num.colunas cupom fiscal"

//Help de campos
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0247)	//"Defina neste campo o n๚mero de colunas a ser considerado pela impressora ECF na impressใo de : 1. Complemento de sangria 2.Listagem de confer๊ncia de caixa (O range de impressใo ้ de 35 a 60 colunas)."
PutHelp("PLG_LARGCOL"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 
//Definir o help para a variavel que manipulara este campo na rotina LOJA121
PutHelp("PNLARGCOL"	,aHelpPor,aHelpEng,aHelpSpa,.T.) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGravar help para impedir uso dos titulos em carteira I e J  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHelpSpa := aHelpEng := aHelpPor := FormataHelp(STR0239)
PutHelp("PNOUSACLJ"	,aHelpPor,aHelpEng,aHelpSpa,.T.)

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
		If SX3->(dbSeek(aSX3[ni,3]))
			If aSX3[ni][3] == "MBH_ACAO" 
				If SX3->X3_F3 <> "MBI"   
					cAlias += aSX3[ni,1] + "/" 
					cSeq := ProxSX3(aSX3[ni][1],aSX3[ni][3])	//Sequencia da ordem
					RecLock("SX3",.F.) 
					Replace X3_F3 WITH "MBI" 
					aAdd(aArq,aSX3[ni,1])
					dbCommit()
					MsUnLock() 
				EndIf 
			EndIf
			If aSX3[ni][3] == "MBH_FILIAL"  
					cAlias += aSX3[ni,1] + "/" 
					cSeq := ProxSX3(aSX3[ni][1],aSX3[ni][3])	//Sequencia da ordem
					RecLock("SX3",.F.) 
					Replace X3_USADO WITH aSX3[ni][15] 
					aAdd(aArq,aSX3[ni,1])
					dbCommit()
					MsUnLock() 
			EndIf	
		EndIf		
		If !SX3->(dbSeek(aSX3[ni,3]))
			cRet += STR0168 + aSX3[ni][3] + CRLF //"- Inclusใo do campo : "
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
	cRet := Replicate("-",nTamDiv) + CRLF + STR0169 + CRLF + cRet //"AJUSTES NO SX3 : "
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAjSX6  บAutor  ณVendas Clientes       บ Data ณ  16/08/10   บฑฑ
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

Local cRet			:= ""
Local aSX6			:= {}
Local aEstru		:= {}
Local cFil			:= Space(RetTamCmp("033","L1_FILIAL"))
Local ni			:= 0
Local nx			:= 0

aEstru := {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD",;
	"X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

                                                                                ค
//		   X6_FIL	,X6_VAR			,X6_TIPO,X6_DESCRIC		,X6_DSCSPA		,X6_DSCENG		,X6_DESC1		,X6_DSCSPA1		,X6_DSCENG1		,X6_DESC2		,X6_DSCSPA2		,X6_DSCENG2		,X6_CONTEUD	,X6_CONTSPA	,X6_CONTENG	,X6_PROPRI	,X6_PYME
aAdd(aSX6,{cFil		,"MV_LJTRANS"	,"L"	,STR0170		,STR0170		,STR0170		,""				,""				,""				,""				,""				,""				,".F."		,".F."		,".F."		,"S"		,"S"}) //"Transfer๊ncia de carteira e portador - loja"
aAdd(aSX6,{cFil		,"MV_LJEXAPU"	,"L"	,STR0171		,STR0171		,STR0171		,STR0172		,STR0172		,STR0172		,""				,""				,""				,".F."		,".F."		,".F."		,"S"		,"S"}) //"Determina se a coluna de valores apurados deve ser"###"exibida no fechamento."
aAdd(aSX6,{cFil		,"MV_LJICMSA"	,"L"	,STR0173		,STR0173		,STR0173		,""				,""				,""				,""				,""				,""				,".F."		,".F."		,".F."		,"S"		,"S"}) //"Imprime complemento da sangria."
aAdd(aSX6,{cFil		,"MV_LJDESM"	,"L"	,STR0174		,STR0174		,STR0174		,STR0175		,STR0175		,STR0175		,""				,""				,""				,".F."		,".F."		,".F."		,"S"		,"S"}) //"Imprime relatorio desmembrado por administradora"###"financeira."
aAdd(aSX6,{cFil		,"MV_LJNRPEN"	,"N"	,STR0198		,STR0198		,STR0198		,""				,""				,""				,""				,""				,""				,"5"		,"5"		,"5"		,"S"		,"S"})	//"N๚mero de reprocessamento de pend๊ncias"
aAdd(aSX6,{cFil		,"MV_LJCONFF"	,"L"	,STR0202		,STR0202		,STR0202		,STR0203		,STR0203		,STR0203		,STR0204		,STR0204		,STR0204		,".F."		,".F."		,".F."		,"S"		,"S"})	//"Determina se a conf.de caixa serแ executada no fe-"###"cham.de caixa. Seu uso restringe a abert. de caixa"###"caso o mov.anterior nao tenha sido conferido."
aAdd(aSX6,{cFil		,"MV_LJTRNAT"	,"C"	,STR0236		,STR0236		,STR0236		,""				,""				,""				,""				,""				,""				,""			,""			,""			,"S"		,"S"})	//"Natureza para transferencia de portador"
aAdd(aSX6,{cFil		,"MV_LJTRMVD"	,"L"	,STR0237		,STR0237		,STR0237		,STR0238		,STR0238		,STR0238		,""				,""				,""				,".F."		,".F."		,".F."		,"S"		,"S"})	//"Determina se o mov. detalhado por transferencia de"###"portador e situacao sera utilizado."

ProcRegua(Len(aSX6))
dbSelectArea("SX6")
SX6->(dbSetOrder(1))
For ni := 1 to Len(aSX6)
	IncProc()
	If !SX6->(dbSeek(aSX6[ni][1] + aSX6[ni][2]))
		cRet += STR0176 + aSX6[ni][2] + CRLF //"- Inclusใo do parโmetro : "
		RecLock("SX6",.T.)
		For nx := 1 to Len(aEstru)
			SX6->&(aEstru[nx]) := aSX6[ni][nx]
		Next nx
		dbCommit()
		MsUnlock()
	Endif
Next ni
If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0177 + CRLF + cRet //"AJUSTES NO SX6 : "
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAjSXB  บAutor  ณVendas Clientes       บ Data ณ  12/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes no SXB                   บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ProcAjSXB()

Local cRet			:= ""
Local aSXB			:= {}
Local aEstru		:= {}
Local cTMP			:= ""
Local ni			:= 0
Local nx			:= 0

aEstru := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

//ฺฤฤฤฤฤฟ
//ณMBI  ณ
//ภฤฤฤฤฤู
//			XB_ALIAS,XB_TIPO,XB_SEQ,XB_COLUNA	,XB_DESCRI		,XB_DESCSPA		,XB_DESCENG		,XB_CONTEM
aAdd(aSXB,{"MBI"	,"1"	,"01"	,"DB"		,STR0178		,STR0178		,STR0178		,"MBI"}) //"Acoes conf.fecha.cx."
aAdd(aSXB,{"MBI"	,"2"	,"01"	,"01"		,STR0179		,STR0179		,STR0179		,""}) //"Cod. acao"
aAdd(aSXB,{"MBI"	,"3"	,"01"	,"01"		,STR0180		,STR0180		,STR0180		,"01"}) //"Cadastra novo"
aAdd(aSXB,{"MBI"	,"4"	,"01"	,"01"		,STR0179		,STR0179		,STR0179		,"MBI_CODACA"}) //"Cod. acao"
aAdd(aSXB,{"MBI"	,"4"	,"01"	,"02"		,STR0095		,STR0095		,STR0095		,"MBI_DESCRI"}) //"Descricao"
aAdd(aSXB,{"MBI"	,"5"	,"01"	,""			,""				,""				,""				,"MBI->MBI_CODACA"}) 

//ฺฤฤฤฤฤฟ
//ณSLW  ณ
//ภฤฤฤฤฤู
//			XB_ALIAS,XB_TIPO,XB_SEQ,XB_COLUNA	,XB_DESCRI		,XB_DESCSPA		,XB_DESCENG		,XB_CONTEM
aAdd(aSXB,{"SLWLJ"	,"1"	,"01"	,"DB"		,STR0240		,STR0240		,STR0240		,"SLW"})			//"Mov.Proc.Venda"
aAdd(aSXB,{"SLWLJ"	,"2"	,"01"	,"01"		,STR0241		,STR0241		,STR0241		,""}) 				//"Pdv + Operador + Abe"
aAdd(aSXB,{"SLWLJ"	,"4"	,"01"	,"01"		,STR0068		,STR0068		,STR0068		,"LW_FILIAL"})		//"Filial"
aAdd(aSXB,{"SLWLJ"	,"4"	,"01"	,"02"		,STR0242		,STR0242		,STR0242		,"LW_DTABERT"})		//"Abertura"
aAdd(aSXB,{"SLWLJ"	,"4"	,"01"	,"03"		,STR0077		,STR0077		,STR0077		,"LW_NUMMOV"})		//"Movimento"
aAdd(aSXB,{"SLWLJ"	,"4"	,"01"	,"04"		,STR0070		,STR0070		,STR0070		,"LW_OPERADO"})		//"Operador"
aAdd(aSXB,{"SLWLJ"	,"4"	,"01"	,"05"		,STR0038		,STR0038		,STR0038		,"LW_ESTACAO"})		//"Codigo Est."
aAdd(aSXB,{"SLWLJ"	,"4"	,"01"	,"06"		,STR0243		,STR0243		,STR0243		,"LW_SERIE"})		//"Serie"
aAdd(aSXB,{"SLWLJ"	,"4"	,"01"	,"07"		,STR0076		,STR0076		,STR0076		,"LW_PDV"})			//"PDV"
aAdd(aSXB,{"SLWLJ"	,"5"	,"01"	,""			,""				,""				,""				,"SLW->LW_DTABERT"})
aAdd(aSXB,{"SLWLJ"	,"5"	,"02"	,""			,""				,""				,""				,"SLW->LW_NUMMOV"})
aAdd(aSXB,{"SLWLJ"	,"5"	,"03"	,""			,""				,""				,""				,"SLW->LW_OPERADO"})
aAdd(aSXB,{"SLWLJ"	,"5"	,"04"	,""			,""				,""				,""				,"SLW->LW_ESTACAO"})
aAdd(aSXB,{"SLWLJ"	,"5"	,"05"	,""			,""				,""				,""				,"SLW->LW_SERIE"})
aAdd(aSXB,{"SLWLJ"	,"5"	,"06"	,""			,""				,""				,""				,"SLW->LW_PDV"})
aAdd(aSXB,{"SLWLJ"	,"6"	,"01"	,""			,""				,""				,""				,"SLW->LW_ORIGEM $ 'FRT|FAT|LOJ'"})

ProcRegua(Len(aSXB))
dbSelectArea("SXB")
SXB->(dbSetOrder(1))
For ni := 1 to Len(aSXB)
	IncProc()
	If !SXB->(dbSeek(PadR(aSXB[ni][1],Len(SXB->XB_ALIAS)) + aSXB[ni][2] + aSXB[ni][3] + aSXB[ni][4]))
		cTMP := STR0181 + aSXB[ni][1] //"- Inclusใo da consulta padrใo : "
		If !cTMP $ cRet 
			cRet += cTMP + CRLF
		Endif
		RecLock("SXB",.T.)
		For nx := 1 to Len(aEstru)
			SXB->&(aEstru[nx]) := aSXB[ni][nx]
		Next nx
		dbCommit()
		MsUnlock()
	Endif
	If  SXB->(dbSeek(PadR(aSXB[ni][1],Len(SXB->XB_ALIAS)) + aSXB[ni][2] + aSXB[ni][3] + aSXB[ni][4]))
		cTMP := STR0181 + aSXB[ni][1] //"- Inclusใo da consulta padrใo : "
		If !cTMP $ cRet 
			cRet += cTMP + CRLF
		Endif
		RecLock("SXB",.F.)                                                        
		For nx := 1 to Len(aEstru)
			SXB->&(aEstru[nx]) := aSXB[ni][nx]
		Next nx
		dbCommit()
		MsUnlock()
	Endif
Next ni
If !Empty(cRet)
	cRet := Replicate("-",nTamDiv) + CRLF + STR0182 + CRLF + cRet //"AJUSTES NO SXB : "
Endif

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

//			INDICE	,ORDEM	,CHAVE																				,DESCRICAO		,DESCSPA		,DESCENG	,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"MBH"	,"1"	,"MBH_FILIAL+MBH_OPERAD+DTOS(MBH_DATA)+MBH_FORMPG+MBH_PDV+MBH_NUMMOV+MBH_ADMFIN"	,STR0188		,STR0188		,STR0188	,"S"	,""	,""			,"S"}) //"Operador + Data + Forma Pgto + PDV + Movimento + Adm.Finan."

//			INDICE	,ORDEM	,CHAVE																							,DESCRICAO		,DESCSPA		,DESCENG	,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"MBI"	,"1"	,"MBI_FILIAL+MBI_CODACA"																		,STR0080		,STR0080		,STR0080	,"S"	,""	,""			,"S"}) //"Acao"

//			INDICE	,ORDEM	,CHAVE																							,DESCRICAO		,DESCSPA		,DESCENG	,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"SLT"	,"2"	,"LT_FILIAL+LT_SITUA+LT_OPERADO+DTOS(LT_DTFECHA)"												,STR0189		,STR0189		,STR0189	,"S"	,""	,""			,"S"}) //"Situacao + Operador + Data Fech."
aAdd(aSIX,{"SLT"	,"3"	,"LT_FILIAL+LT_OPERADO+DTOS(LT_DTFECHA)+LT_ADMIFIN+LT_FORMPG"									,STR0205		,STR0205		,STR0205	,"S"	,""	,""			,"S"}) //"Operador + Data Fech. + Forma Pgto + Adm. financeira"
aAdd(aSIX,{"SLT"	,"4"	,"LT_FILIAL+LT_OPERADO+DTOS(LT_DTFECHA)+LT_FORMPG+LT_PDV+LT_NUMMOV+LT_ADMIFIN+DTOS(LT_DTMOV)"	,STR0208		,STR0208		,STR0208	,"S"	,""	,""			,"S"}) //"Operador + Data Fech. + Forma Pgto + Codigo ECF + Movimento + Adm.Fin."
aAdd(aSIX,{"SLT"	,"5"	,"LT_FILIAL+DTOS(LT_DTFECHA)+LT_NUMMOV+LT_OPERADO+LT_ESTACAO+LT_PDV"							,STR0225		,STR0225		,STR0225	,"S"	,""	,""			,"S"}) //"Data Fech. + Movimento + Operador + Codigo Est. + Codigo ECF"

//			INDICE	,ORDEM	,CHAVE																							,DESCRICAO		,DESCSPA		,DESCENG	,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"SLW"	,"3"	,"LW_FILIAL+LW_PDV+LW_OPERADO+DTOS(LW_DTABERT)+LW_ESTACAO+LW_NUMMOV"							,STR0190		,STR0190		,STR0190	,"S"	,""	,""			,"S"}) //"PDV + Operador + Abertura + Movimento + Estacao"
aAdd(aSIX,{"SLW"	,"4"	,"LW_FILIAL+LW_SITUA+LW_PDV+LW_OPERADO+LW_ESTACAO+DTOS(LW_DTABERT)+LW_NUMMOV"					,STR0191		,STR0191		,STR0191	,"S"	,""	,""			,"S"}) //"Situacao + PDV + Operador + Estacao + Abertura + Movimento"
aAdd(aSIX,{"SLW"	,"5"	,"LW_FILIAL+LW_PDV+LW_OPERADO+LW_ESTACAO+DTOS(LW_DTABERT)+LW_NUMMOV"							,STR0192		,STR0192		,STR0192	,"S"	,""	,""			,"S"}) //"PDV + Operador + Estacao + Abertura + Movimento"
aAdd(aSIX,{"SLW"	,"6"	,"LW_FILIAL+LW_OPERADO+LW_TIPFECH"																,STR0197		,STR0197		,STR0197	,"S"	,""	,""			,"S"}) //"Operador + Tipo Fechamento"

//			INDICE	,ORDEM	,CHAVE																							,DESCRICAO		,DESCSPA		,DESCENG	,PROPRI	,F3	,NICKNAME	,SHOWPESQ
aAdd(aSIX,{"FRA"	,"1"	,"FRA_FILIAL+FRA_NUM"																			,STR0106		,STR0106		,STR0106	,"S"	,""	,""			,"S"}) //"Numero"
aAdd(aSIX,{"FRA"	,"2"	,"FRA_FILIAL+DTOS(FRA_DATA)"																	,STR0221		,STR0221		,STR0221	,"S"	,""	,""			,"S"}) //"Data"
aAdd(aSIX,{"FRA"	,"3"	,"FRA_FILIAL+FRA_LOTE+FRA_NUM"																	,STR0222		,STR0222		,STR0222	,"S"	,""	,""			,"S"}) //"Num. do lote + Numero"
aAdd(aSIX,{"FRA"	,"4"	,"FRA_FILIAL+FRA_ORIGEM+FRA_NUM"																,STR0223		,STR0223		,STR0223	,"S"	,""	,""			,"S"}) //"Origem + Numero"
aAdd(aSIX,{"FRA"	,"5"	,"FRA_FILIAL+FRA_PREFIX+FRA_NUMTIT+FRA_PARC+FRA_TIPO+FRA_CLIENT+FRA_LOJA+DTOS(FRA_DATA)"		,STR0224		,STR0224		,STR0224	,"S"	,""	,""			,"S"}) //"Prefixo + Titulo + Parcela + Tipo + Cliente + Loja + Data"
aAdd(aSIX,{"FRA"	,"6"	,"FRA_FILIAL+FRA_LJCXOR+FRA_LJESTA+FRA_LJPDV+FRA_LJMOV+DTOS(FRA_LJDTFE)+FRA_CRDEST"				,STR0244		,STR0244		,STR0244	,"S"	,""	,""			,"S"}) //"Cx. origem + Estacao + PDV + Num. movim. + Fechamento + Cart. dest." 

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
				cRet += STR0183 + AllTrim(SIX->NICKNAME) + ") : " + SIX->ORDEM + " -> " + nPos + CRLF //"- Alteracao de posi็ใo do ํndice ("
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
			cRet += IIf(lNovo,STR0184,STR0226) + aSIX[ni][1] + " (" + aSIX[ni][2] + ") " + aSIX[ni][3] + CRLF //"- Inclusใo do ํndice : "###"- Altera็ใo do ํndice : "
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
	cRet := Replicate("-",nTamDiv) + CRLF + STR0185 + CRLF + cRet //"AJUSTES NO SIX : "
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcAjSX5  บAutor  ณVendas Clientes       บ Data ณ  17/11/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para processar as atualizacoes no SX5                   บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
aAdd(aSX5,{xFilial("SX5"),"07","I",STR0230,STR0230,STR0230})
aAdd(aSX5,{xFilial("SX5"),"07","J",STR0231,STR0231,STR0231})
ProcRegua(Len(aSX5))
dbSelectArea("SX5")
SX5->(dbSetOrder(1))
For ni := 1 To Len(aSX5)
	If !Empty(aSX5[ni][2])
		If !SX5->(dbSeek(aSX5[ni,1] + aSX5[ni,2] + aSX5[ni,3]))
    		lSX5 := .T.
    		cRet += STR0233 + aSX5[ni][2] + " (" + aSX5[ni][3] + ") " + aSX5[ni][4] + CRLF	//"- Inclusใo da chave : "
			RecLock("SX5",.T.)
			For nx := 1 To Len(aSX5[ni])
				If !Empty(SX5->(FieldName(FieldPos(aEstru[nx]))))
					FieldPut(FieldPos(aEstru[nx]),aSX5[ni,nx])
				EndIf
			Next nx
			dbCommit()
			MsUnLock()
			IncProc(STR0232) //"Atualizando SX5"
		EndIf
	EndIf
Next ni
If !Empty(cRet) .AND. lSX5
	cRet := Replicate("-",nTamDiv) + CRLF + STR0234 + CRLF + cRet //"AJUSTES NO SX5 : "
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
	MsgAlert(STR0186 + CRLF + STR0187,cRotina) //"O arquivo de empresas nใo pode ser aberta em modo exclusivo!"###"Processo de atualiza็ใo cancelado!"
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
ฑฑบPrograma  ณRetElem	 บAutor  ณVendas Clientes       บ Data ณ  13/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para retornar um declarado elemento de uma array        บฑฑ
ฑฑบ          ณmediante uma chave de pesquisa passada.                        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
ฑฑบPrograma  ณRetProxInd บAutor  ณVendas Clientes       บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para retornar o proximo indice (ordem) disponivel em    บฑฑ
ฑฑบ          ณuma determinada tabela.                                        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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

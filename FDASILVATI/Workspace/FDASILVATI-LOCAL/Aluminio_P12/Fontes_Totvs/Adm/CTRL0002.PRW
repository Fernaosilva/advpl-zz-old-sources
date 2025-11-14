#include "protheus.ch"
#define NAME_PROC "Contabilidade Gerencial"
#define SPED_LAST_UPDATED "27/08/2013"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ CTRL0002 ³ Autor ³ TOTVS SA.             ³ Data ³ 21/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao dos campos referente ao Cadastro   ³±±
±±³          ³ de Contabilistas e Participantes.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTRL0002()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MP8                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function CTRL0002()

cArqEmp 			:= "SigaMat.Emp"
nModulo				:= 34
__cInterNet 		:= Nil
__lPyme     		:= Nil
PRIVATE cMessage
PRIVATE aArqUpd	 	:= {}
PRIVATE aREOPEN	 	:= {}
PRIVATE oMainWnd

cEmpAnt := ""

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

OpenSm0()
DbGoTop()

If Aviso("Atualização do Dicionario - "+NAME_PROC,"Deseja efetuar a atualização do dicionário de Dados?"+CHR(13)+CHR(10)+SPED_LAST_UPDATED+CHR(13)+CHR(10)+"Para maior segurança, é importante realizar um backup completo dos dicionários e base de dados do sistema antes da execução desta rotina. Esta rotina deverá será executada no modo exclusivo.",{"Continuar","Sair"})==1
	lEmpenho	:= .F.
	lAtuMnu		:= .F.

	DEFINE WINDOW oMainWnd FROM 0, 0 TO 1, 1 TITLE "Efetuando Atualizacao do Dicionario - "+NAME_PROC
	ACTIVATE WINDOW oMainWnd ICONIZED ON INIT (OpenSm0Excl(),lHistorico 	:= MsgYesNo("Sistema em modo exclusivo - Ok !"+CHR(13)+CHR(10)+"Deseja continuar com a atualizacao do Dicionario neste momento ? ", "Atenção"),If(lHistorico,(Processa({|lEnd| ProCTRL0002(@lEnd)},"Processando Atualizações em "+NAME_PROC,"Aguarde, processando preparacao dos arquivos",.F.) , oMainWnd:End()),oMainWnd:End()))
EndIf																		

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProCTRL0002  ³ Autor ³TOTVS SA.              ³ Data ³21/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao Contabilidade Gerencial                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ProCTRL0002(lEnd)
Local aFiltxt	:= {}
Local cTexto   	:= ''
Local cTrb
Local nLenTxt	:= 0
Local cFile  	:= ""
Local cMask    	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno   	:= 0
Local nX       	:= 0

ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")

dbSelectArea("SM0")
dbGotop()
While SM0->(!Eof())
	nRecno := SM0->(Recno())
	RpcSetType(3)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	SM0->(DbGoTo(nRecno))
	SM0->(dbSkip())
	nRecno := SM0->(Recno())
	SM0->(dbSkip(-1))
	RpcClearEnv()
	OpenSm0Excl()
	SM0->(DbGoTo(nRecno))
EndDo
IncProc("Verificando integridade dos dicionarios....")

dbSelectArea("SM0")
dbGotop()
While !Eof()
		// Adiciona Empresa no Vetor de Texto
		aAdd(aFiltxt,{SM0->M0_CODIGO,})
		nRecno := SM0->(Recno())
		RpcSetType(3)
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME+CHR(13)+CHR(10)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza perguntas.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando Dicionario de Arquivos...")		        
		cTexto += AtuSX1()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario de arquivos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando Dicionario de Arquivos...")		        
		cTexto += AtuSX2()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza indices                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando Indices...")		        
		cTexto += AtuSIX()			
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza SX9                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando SX9...")		        
		cTexto += AtuSX9()			
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza SXB                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando Consultas...")		        
		cTexto += AtuSXB()
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario de dados.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando Dicionario de Dados...")		        
		cTexto += AtuSX3()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o arquivo de parametros  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando o arquivo de tabelas")		        
		cTexto += AtuSX5()        

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o arquivo de parametros  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Atualizando o arquivo de parametros...")		        
		cTexto += AtuSX6()

		ProcRegua(Len(aArqUpd))
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]"+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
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
		aFiltxt[Len(aFiltxt),2] := cTexto
		cTexto := ''
		SM0->(DbGoTo(nRecno))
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

aEval(aFiltxt, {|x,y| nLenTxt += Len(x[2]) } )

If nLenTxt > 600000
    
	cTrb := Criatrab(,.f.)
	For nX:=1 To Len(aFiltxt)
		cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+aFiltxt[nX,2]
		__cFileLog := MemoWrite(cTrb+aFiltxt[nX,1]+".LOG",cTexto)
	Next
	nX := 1
	DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
	DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
	@ 5,5 GET oMemo  VAR aFiltxt[nX,2] MEMO SIZE 200,145 OF oDlg PIXEL 
	oMemo:bRClicked := {||AllwaysTrue()}
	oMemo:oFont:=oFont

	@ 153,055 BUTTON oVoltar PROMPT "Voltar" SIZE 27,12 ACTION If(nX==1,.F.,nX--) PIXEL
//	DEFINE BUTTON RESOURCE "VOLTAR"  OF oDlg ACTION If(nX==1,.F.,nX--)
	@ 153,085 BUTTON oAvanca PROMPT "Avançar" SIZE 27,12 ACTION If(nX==Len(aFiltxt),.F.,nX++) PIXEL
	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
	DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.T.,MemoWrite(cFile,aFiltxt[nX,2]))) ENABLE OF oDlg PIXEL 
	
	ACTIVATE MSDIALOG oDlg CENTER

Else

	cTexto := ''
	aEval(aFiltxt, {|x,y| cTexto += x[2] + CHR(13)+CHR(10) } )
	cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto

	__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
	DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
	DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
	@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL 
	oMemo:bRClicked := {||AllwaysTrue()}
	oMemo:oFont:=oFont
	
	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
	DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.T.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL 
	
	ACTIVATE MSDIALOG oDlg CENTER

EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX3 	³ Autor ³TOTVS SA.              ³ Data ³21/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTRL0002                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSX3()

Local aSXG      := {}
Local aSX3   		:= {}
Local aAjSX3        := {}
Local aSX3Alter 	:= {} // Campos que deverao ser alterados, caso existam
Local aSX3Copia 	:= {}
Local cOrdem    
Local aPHelpPor	    :={}
Local aPHelpEng	    :={}
Local aPHelpEsp	    :={}
Local aEstrut		:= {}
Local i      		:= 0
Local j      		:= 0
Local lSX3	 		:= .F.
Local cTexto 		:= ''
Local cAlias 		:= ''
Local nCVNLinha := 3

// Caso o usuário já tenha alterado o tamanho do campo
If AliasIndic("CVN")
	nCVNLinha 		:= TamSX3("CVN_LINHA")[1]	
	cPicCVNLinha 	:= Replicate("9",TamSx3("CVN_LINHA")[1])
Else
	nCVNLinha := 3
	cPicCVNLinha := "999"
EndIf

aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA"  ,"X3_TITENG", "X3_DESCRIC","X3_DESCSPA","X3_DESCENG"					,"X3_PICTURE"          	,"X3_VALID"			,"X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}

//Grupos de campos para definicao de tamanho
SXG->(DbGoTop())
While SXG->(!Eof())
	aAdd(aSXG	,{SXG->XG_GRUPO,SXG->XG_SIZE})
	SXG->(DbSkip())
End

// Campos do SX3 a terem copiados o X3_USADO e X3_RESERV
aSX3Copia := {	{"CT5_FILIAL"}, {"A2_NOME"}, {"CT5_HIST"}, {"CTS_CODPLA"}, {"CTS_CTASUP"}} // 1- campo filial, 2-campo obrigatorio, 3-campo nao visivel, 4-campo nao visivel obrigatorio

SX3->( DbSetOrder(2) )
For i := 1 to Len( aSX3Copia )
	SX3->( DbSeek(aSX3Copia[i,1]) )
	Aadd( aSX3Copia[i], SX3->X3_USADO )
	Aadd( aSX3Copia[i], SX3->X3_RESERV )
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd(aSX3, {"CT1","31","CT1_DTEXSF","D"	,8	,0	,"Dt Fim Exist"	,"Fch Fin Exis"	,"Fin.Exist.Dt"	,"Data Final de Existencia"	,"Fecha Final de Existencia","Final Existence Date"		,""						,""					,"€€€€€€€€€€€€€€¨"	,"",""		,1,"†A"	,""	,""	,"","N"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})

aAdd(aSX3, {"CT5","04","CT5_STATUS","C"	,1	,0	,"Status"		,"Estatus"		,"Status"		,"Status do Lanşamento"		,"Estatus del Asiento"		,"Entry Status"				,""						,"Pertence('12 ')"	,"€€€€€€€€€€€€€€ "	,"",""		,1,"†A"	,""	,""	,"","S"	,""	,""	,""	,"","1=Ativo;2=Inativo"					,"1=Activo;2=Inactivo"					,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CT5","31","CT5_ROTRAS","C"	,60	,0	,"Rot.Rastrear"	,"Rut.Rastrear"	,"Track Rout."	,"Rotina Vis. Rastreamento"	,"Rutina Vis. Rastreo"		,"Tracking Routine"			,""						,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"ÖA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CT5","32","CT5_TABORI","C"	,100,0	,"Tabela Orig."	,"Tabla Orig."	,"Src.Table"	,"Tabela de Origem Lancto."	,"Tabla de Origen Asiento"	,"Entry Source Table"		,""						,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"ÖA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CT5","33","CT5_RECORI","C"	,100,0	,"Reg. Origem"	,"Reg. Origen"	,"Source Reg."	,"Funcao Reg. na Tab.Origem","Funcion Reg. en Tab.Orig.","Reg.Func.in Src.Table"	,""						,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"ÖA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})

aAdd(aSX3, {"CTD","14","CTD_DTEXSF","D"	,8	,0	,"Dt Fim Exist"	,"Fch Fin Exis"	,"Fin.Exist.Dt"	,"Data Final de Existencia"	,"Fecha final de Existencia","Final Existence Date"		,""						,""					,"€€€€€€€€€€€€€€¨"	,"",""		,1,"†A"	,""	,""	,"","N"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CTD","25","CTD_ITVM"	,"C",9	,0	,"It.Var.Monet"	,"It.Var.Monet"	,"Index.Item"	,"Item de Var. Monetaria"	,"Item de Var. Monetaria"	,"Indexation Item"			,"@!"					,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"ÖA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","","005"	,"","S","",""	})
aAdd(aSX3, {"CTD","26","CTD_ITRED"	,"C",9	,0	,"It.Red.V.Mon"	,"It.Red.V.Mon"	,"Index.Red.It"	,"Item Redutor Var.Monet."	,"Item Reductor Var.Monet."	,"Indexation Red.Item"		,"@!"					,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"ÖA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","","005"	,"","S","",""	})

aAdd(aSX3, {"CTH","14","CTH_DTEXSF","D",8	,0	,"Dt Fim Exist"	,"Fch Fin Exis"	,"Fin.Exist.Dt"	,"Data Final de Existencia"	,"Fecha final de Existencia","Final Existence Date"		,""						,""					,"€€€€€€€€€€€€€€¨"	,"",""		,1,"†A"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CTH","23","CTH_CLVM"	,"C",9	,0	,"Cl.Var.Monet"	,"Cl.Var.Monet"	,"Indexat.Cat."	,"Classe Var. Monetaria"	,"Clase Var. Monetaria"		,""							,"@!"					,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"ÖA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","","006"	,"","S","",""	})
aAdd(aSX3, {"CTH","24","CTH_CLRED"	,"C",9	,0	,"Cl.Red.Var."	,"Cl.Red.Var."	,"Red.Cl.Var."	,"Classe Redutora Var. Mon.","Clase Reductora Var. Mon.","Red.Class MonetaryVariat.","@!"					,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"ÖA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","","006"	,"","S","",""	})

aAdd(aSX3, {"CTK","34","CTK_TABORI","C",3	,0	,"Tab.Origem"	,"Tab.Origen"	,"Tab.Origin"	,"Tabela Origem Lancamento"	,"Tabla Origen Asiento"		,"Tab. Origin Entry"		,""						,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"ÖA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CTK","35","CTK_RECORI","C",17	,0	,"Reg. Origem"	,"Reg. Origen"	,"Source Reg."	,"Registro na Tabela Origem","Registro en la Tabla Orig","Regist. in Source Table"	,""						,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"şA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CTK","36","CTK_RECDES","C",17	,0	,"Reg. Destino"	,"Reg. Destino"	,"Target Reg."	,"Registro destino Lancto."	,"Registro destino Asiento"	,"Entry Target Regist."		,""						,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"şA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CTK","37","CTK_RECCV3","C",17	,0	,"Reg. Rastro."	,"Reg. Rastr."	,"Track.Reg."	,"Registro Tab.Rastreamento","Registro Tab. Rastreo"	,"Tracking Table Registrati",""						,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"şA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})

aAdd(aSX3, {"CTQ","19","CTQ_UM"		,"C",2	,0	,"Unidade"		,"Unidad"		,"Unit"			,"Unidade de Medida"		,"Unidad de Medida"			,"Unit of Measurement"		,"@!"					,"ExistCpo('SAH')"	,"€€€€€€€€€€€€€€ "	,"","SAH"	,1,"†€"	,""	,""	,"","N"	,"A","R",""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CTQ","20","CTQ_VALOR"	,"N",12	,2	,"Valor"		,"Valor"		,"Value"		,"Valor"					,"Valor"					,"Value"					,"@E 999,999,999.99"	,""					,"€€€€€€€€€€€€€€€"	,"",""		,1,"€€"	,""	,""	,"","N"	,"A","R",""	,"",""									,""										,""											,"","","",""	,"","S","",""	})

aAdd(aSX3, {"CTT","14","CTT_DTEXSF"	,"D",8	,0	,"Dt Fim Exist"	,"Fch Fin Exis"	,"Fin.Exist.Dt"	,"Data Final de Existencia"	,"Fecha final de Existencia","Final Existence Date"		,""						,""					,"€€€€€€€€€€€€€€¨"	,"",""		,1,"†A"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CTT","44","CTT_CCVM"	,"C",9	,0	,"C.C.Var.Mon."	,"C.C.Var.Mon."	,"Index.C.C."	,"CCusto Variacao Monetaria","CCosto Variac. Monetaria"	,"Indexation Cost Center"	,"@!"					,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"ÖA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","","004"	,"","S","",""	})
aAdd(aSX3, {"CTT","45","CTT_CCRED"	,"C",9	,0	,"CC.Red. Var."	,"CC.Red. Var."	,"Index.R.CC"	,"C.Custo Redutor Var.Monet","C.Costo Reductor Var.Mon.","Indexation Red.C.Center"	,"@!"					,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"ÖA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","","004"	,"","S","",""	})

aAdd(aSX3, {"CV3","23","CV3_TABORI"	,"C",3	,0	,"Tab.Origem"	,"Tab.Origen"	,"Src.Table"	,"Tabela Origem Lancamento"	,"Tabla Origen Asiento"		,"Entry Source Table"		,""						,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"ÖA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV3","24","CV3_RECORI","C",17	,0	,"Reg.Origem"	,"Reg.Origen"	,"Source Reg."	,"Registro na Tabela Origem","Registro en Tabla Origen"	,"Registration in Src.Table",""						,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"şA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV3","25","CV3_RECDES","C",17	,0	,"Reg.Destino"	,"Reg. Destino"	,"Target Reg."	,"Registro Destino Lancto."	,"Registro Destino Asiento"	,"Entry Target Registration",""						,""					,"€€€€€€€€€€€€€€ "	,"",""		,1,"şA"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})

aAdd(aSX3, {"CV7","01","CV7_FILIAL"	,"C",2	,0	,"Filial"		,"Sucursal"		,"Branch"		,"Fililal do Sistema"		,"Sucursal del Sistema"		,"System branch"			,""						,""					,"€€€€€€€€€€€€€€€"	,""	,""		,1,"†À"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV7","02","CV7_DATA"	,"D",8	,0	,"Data"			,"Fecha"		,"Date"			,"Maior Data Atualizada"	,"Mayor Fecha Actualizada"	,"Highest updated date"		,""						,""					,"€€€€€€€€€€€€€€ "	,""	,""		,1,"‡À"	,""	,""	,"","S"	,"V",""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV7","03","CV7_MOEDA"	,"C",2	,0	,"Moeda"		,"Moneda"		,"Currency"		,"Moeda"					,"Moneda"					,"Currency"					,"@!"					,""					,"€€€€€€€€€€€€€€°"	,""	,""		,1,"‡À"	,""	,""	,"","S"	,"V",""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV7","04","CV7_TPSALD"	,"C",1	,0	,"Tipo Saldo"	,"Tipo Saldo"	,"Balance type"	,"Tipo de Saldo"			,"Tipo de Saldo"			,"Balance type"				,""						,""					,"€€€€€€€€€€€€€€°"	,""	,"SLW"	,1,"‡À"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})

aAdd(aSX3, {"CV8","01","CV8_FILIAL"	,"C",2	,0	,"Filial"		,"Sucursal"		,"Branch"		,"Filial"					,"Sucursal"					,"Branch"					,""						,""					,"€€€€€€€€€€€€€€€"	,""	,""		,1,"†À"	,""	,""	,"",""	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV8","02","CV8_DATA"	,"D",8	,0	,"Data"			,"Fecha"		,"Date"			,"Data da Ocorrencia"		,"Fecha de la Ocurrencia"	,"Occurrence Date"			,""						,""					,"€€€€€€€€€€€€€€°"	,""	,""		,1,"‡À"	,""	,""	,"","S"	,"V",""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV8","03","CV8_HORA"	,"C",5	,0	,"Hora"			,"Hora"			,"Occur.Time"	,"Hora da Ocorrencia"		,"Fecha de la Ocurrencia"	,"Occurrence Time"			,"99:99"				,""					,"€€€€€€€€€€€€€€°"	,""	,""		,1,"‡À"	,""	,""	,"","S"	,"V",""	,""	,"",""									,""										,""									   		,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV8","04","CV8_USER"	,"C",15	,0	,"Usuario"		,"Usuario"		,"User"			,"Usuario"					,"Usuario"					,"User"						,""						,""					,"€€€€€€€€€€€€€€°"	,""	,""		,1,"‡À"	,""	,""	,"","S"	,"V",""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV8","05","CV8_MSG"	,"C",100,0	,"Mensagem"		,"Mensaje"		,"Message"		,"Mensagem"					,"Mensaje"					,"Message"					,""						,""					,"€€€€€€€€€€€€€€ "	,""	,""		,1,"–À"	,""	,""	,"","S"	,"V",""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV8","06","CV8_DET"	,"M",10	,0	,"Detalhes"		,"Detalles"		,"Details"		,"Detalhes"					,"Detalles"					,"Details"					,""						,""					,"€€€€€€€€€€€€€€ "	,""	,""		,1,"†À"	,""	,""	,"","N"	,"V",""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV8","07","CV8_PROC"	,"C",15	,0	,"Processo"		,"Proceso"		,"Process"		,"Processo"					,"Proceso"					,"Process"					,""						,""					,"€€€€€€€€€€€€€€°"	,""	,""		,1,"‡À"	,""	,""	,"","S"	,"V",""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV8","08","CV8_INFO"	,"C",1	,0	,"Tipo Ocor."	,"Tipo Ocur."	,"Occur.Type"	,"Tipo de Ocorrencia"		,"Tipo de Ocurrencia"		,"Occurrence Type"			,""						,""					,"€€€€€€€€€€€€€€€"	,""	,""		,1,"‡À"	,""	,""	,"","N"	,"V",""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})

aAdd(aSX3, {"CV9","01","CV9_FILIAL"	,"C",2	,0	,"Filial"		,"Sucursal"		,"Branch"		,"Filial"					,"Sucursal"					,"Branch"					,"!!"					,""					,"€€€€€€€€€€€€€€€"	,""	,""		,1,"€€"	,""	,""	,"","N"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","02","CV9_RATEIO"	,"C",6	,0	,"Cod Rateio"	,"Cod.Prorrat."	,"Prorat.Code"	,"Codigo do Rateio"			,"Codigo de Prorrateo"		,"Proration Code"			,"@!"					,""					,"€€€€€€€€€€€€€€"	,""	,""		,1,"ƒ€"	,""	,""	,"","N"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","03","CV9_REVISA"	,"C",4	,0	,"Revisao"		,"Revision"		,"Revision"		,"Revisao do Rateio"		,"Revision de Prorrateo"	,"Proration Revision"		,"@!"					,""					,"€€€€€€€€€€€€€€"	,""	,""		,1,"ƒ€"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","04","CV9_DESC"	,"C",20	,0	,"Descricao"	,"Descripcion"	,"Description"	,"Descricao do Rateio"		,"Descripcion de Prorrateo"	,"Proration Description"	,"@!"					,""					,"€€€€‚€€€€€€€€€€"	,""	,""		,1,"ƒ€"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","05","CV9_TIPO"	,"C",1	,0	,"Tipo Rateio"	,"Tipo Prorrat"	,"Apport.Type"	,"Tipo do Rateio"			,"Tipo de Prorrateo"		,"Apportionment type"		,"!"					,""					,"€€€€‚€€€€€€€€€€"	,"1",""		,1,"ƒ€"	,""	,""	,"","S"	,""	,""	,""	,"","1=Movimento Mes;2=Saldo Acumulado"	,"1=Movimiento Mes;2=Saldo Acumulado"	,"1=Monthly Movement;2=Accumulated Balance"	,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","06","CV9_PERBAS"	,"N",6	,2	,"Perc Base"	,"Porc Base"	,"Base Percen."	,"Percentual a Ratear"		,"Porcentaje por Prorratear","Percentage to apportion"	,"@E 999.99"			,""					,"€€€€‚€€€€€€€€€€"	,"100",""	,1,"‚À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","07","CV9_CTORI"	,"C",20	,0	,"Conta Origem"	,"Cuenta Orig."	,"Src.Account"	,"Conta Origem"				,"Cuenta Origen"			,"Source Account"			,"@!"					,""					,"€€€€‚€€€€€€€€€€"	,""	,"CT1"	,1,"‚À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","","003"	,"","S","",""	})
aAdd(aSX3, {"CV9","08","CV9_CCORI"	,"C",9	,0	,"C Custo Ori"	,"C Costo Or."	,"Src.Cos.Cen."	,"Centro de Custo Origem"	,"Centro de Costo Origen"	,"Source Cost Center"		,"@!"					,""					,"€€€€‚€€€€€€€€€€"	,""	,"CTT"	,1,"‚À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","","004"	,"","S","",""	})
aAdd(aSX3, {"CV9","09","CV9_ITORI"	,"C",9	,0	,"Item Conta"	,"Item Cuenta"	,"Origin acct"	,"Item Origem"				,"Item Origen"				,"Origin Item"				,"@!"					,""					,"€€€€‚€€€€€€€€€€"	,""	,"CTD"	,1,"‚À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","","005"	,"","S","",""	})
aAdd(aSX3, {"CV9","10","CV9_CLORI"	,"C",9	,0	,"Cod.Cl Val"	,"Cl Origen"	,"Src.Val.Cat."	,"Cl Valor Origem"			,"Cl Valor Origen"			,"Source Value Category"	,"@!"					,""					,"€€€€‚€€€€€€€€€€"	,""	,"CTH"	,1,"‚À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","","006"	,"","S","",""	})
aAdd(aSX3, {"CV9","11","CV9_CTPAR"	,"C",20	,0	,"Conta Part"	,"Cuenta Part"	,"Entry Acc."	,"Conta Partida"			,"Cuenta Partida"			,"Entry Account"			,"@!"					,""					,"€€€€‚€€€€€€€€€€"	,""	,"CT1"	,1,"‚À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","","003"	,"","S","",""	})
aAdd(aSX3, {"CV9","12","CV9_CCPAR"	,"C",9	,0	,"C Custo Part"	,"C Costo Part"	,"Ent.Cos.Cen."	,"Centro de Custo Partida"	,"Centro de Costo Partida"	,"Entry Cost Center"		,"@!"					,""					,"€€€€‚€€€€€€€€€€"	,""	,"CTT"	,1,"‚À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","","004"	,"","S","",""	})
aAdd(aSX3, {"CV9","13","CV9_ITPAR"	,"C",9	,0	,"Item Conta"	,"Item Partida"	,"Entry Item"	,"Item Partida"				,"Item Partida"				,"Lot Item"					,"@!"					,""					,"€€€€‚€€€€€€€€€€"	,""	,"CTD"	,1,"‚À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","","005"	,"","S","",""	})
aAdd(aSX3, {"CV9","14","CV9_CLPAR"	,"C",9	,0	,"Cod.Cl Val"	,"Cl. Partida"	,"Ent.Val.Cl."	,"Cl Valor Partida"			,"Cl. Valor Partida"		,"Entry Value Class"		,"@!"					,""					,"€€€€‚€€€€€€€€€€"	,""	,"CTH"	,1,"‚À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","","006"	,"","S","",""	})
aAdd(aSX3, {"CV9","15","CV9_SEQUEN"	,"C",3	,0	,"Sequencial"	,"Secuencial"	,"Sequential"	,"Sequencial"				,"Secuencial"				,"Sequential"				,"@!"					,""					,"€€€€‚€€€€€€€€€€"	,""	,""		,1,"ƒ€"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","16","CV9_CTCPAR"	,"C",20	,0	,"Conta CPar"	,"Cuenta CPar"	,"Con.Ent.Acc."	,"Conta Contra-Partida"		,"Cuenta Contrapartida"		,"Contra Entry Account"		,"@!"					,""					,"€€€€‚€€€€€€€€€€"	,""	,"CT1"	,1,"‚À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","","003"	,"","S","",""	})
aAdd(aSX3, {"CV9","17","CV9_CCCPAR"	,"C",9	,0	,"CCusto CPar"	,"CCosto CPar"	,"C.Ent.C Cent"	,"C Custo Contra-Partida"	,"C Costo Contrapartida"	,"Contra Entry Cost Center"	,"@!"					,""					,"€€€€‚€€€€€€€€€€"	,""	,"CTT"	,1,"‚À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","","004"	,"","S","",""	})
aAdd(aSX3, {"CV9","18","CV9_ITCPAR"	,"C",9	,0	,"Item Conta"	,"Item Cuenta"	,"Con.Ent.Item"	,"Item Contra-Partida"		,"Item Contrapartida"		,"Contra Entry Item"		,"@!"					,""					,"€€€€‚€€€€€€€€€€"	,""	,"CTD"	,1,"‚À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","","005"	,"","S","",""	})
aAdd(aSX3, {"CV9","19","CV9_CLCPAR"	,"C",9	,0	,"Cod.Cl Val"	,"Cod.Cl Val"	,"Con.Ent.V.Ct"	,"Cl Valor Contra-Partida"	,"Cl Valor Contrapartida"	,"Contra Entry Value Cat."	,"@!"					,""					,"€€€€‚€€€€€€€€€€"	,""	,"CTH"	,1,"‚À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","","006"	,"","S","",""	})
aAdd(aSX3, {"CV9","20","CV9_UM"		,"C",2	,0	,"Unidade"		,"Unidad"		,"Measure Unit"	,"Unidade de Medida"		,"Unidad de Medida"			,"Measurement Unit"			,"@!"					,"ExistCpo('SAH')"	,"€€€€€€€€€€€€€€ "	,""	,"SAH"	,1,"‡€"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","21","CV9_VALOR"	,"N",12	,2	,"Valor"		,"Valor"		,"Value"		,"Valor do Lancamento"		,"Valor del asiento"		,"Entry Value"				,"@E 999,999,999.99"	,""					,"€€€€€€€€€€€€€€ "	,""	,""		,1,"‡€"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","22","CV9_PERCEN"	,"N",6	,2	,"Percen Ratei"	,"Porc.Prorrat"	,"Prorat.Perc."	,"Percentual de Rateio"		,"Porcentaje de Prorrateo"	,"Proration Percentage"		,"@E 999.99"			,""					,"€€€€‚€€€€€€€€€€"	,""	,""		,1,"À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","23","CV9_DATA"	,"D",8	,0	,"Data Lcto"	,"Fch.Asiento"	,"Entry Date"	,"Data do Lancamento Contab","Fch.de Asiento Contable"	,"Accounting Entry Date"	,"99/99/9999"			,""					,"€€€€€€€€€€€€€€°"	,""	,""		,1,"ƒ€"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","24","CV9_LOTE"	,"C",6	,0	,"Numero Lote"	,"Numero Lote"	,"Lot Number"	,"Numero do Lote"			,"Numero de Lote"			,"Lot Number"				,"@!"					,""					,"€€€€€€€€€€€€€€°"	,""	,""		,1,"ƒ€"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","25","CV9_SBLOTE"	,"C",3	,0	,"Sub Lote"		,"Sublote"		,"Sublot"		,"Sub Lote"					,"Sublote"					,"Sublot"					,"@!"					,""					,"€€€€€€€€€€€€€€°"	,""	,"SB"	,1,"ƒ€"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","26","CV9_DOC"	,"C",6	,0	,"Numero Doc"	,"Numero Doc"	,"Doc Number"	,"Numero do Documento"		,"Numero del Documento"		,"Document Number"			,"@!"					,""					,"€€€€€€€€€€€€€€°"	,""	,""		,1,"ƒ€"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","27","CV9_STATUS"	,"C",1	,0	,"Status"		,"Estatus"		,"Status"		,"Status do historico"		,"Estatus del historial"	,"History Status"			,"9"					,""					,"€€€€€€€€€€€€€€°"	,"1",""		,1,"ƒ€"	,""	,""	,"","S"	,""	,""	,""	,"","1=Cadastro;2=Processo"				,"1=Archivo;2=Proceso"					,"1=Record;2=Process"						,"","","",""	,"","S","",""	})
aAdd(aSX3, {"CV9","28","CV9_ROTINA"	,"C",10	,0	,"Rotina"		,"Rutina"		,"Routine"		,"Rotina Geradora"			,"Rutina Generadora"		,"Generator Routine"		,"@!"					,""					,"€€€€€€€€€€€€€€€"	,""	,""		,1,"’À"	,""	,""	,"","S"	,""	,""	,""	,"",""									,""										,""											,"","","",""	,"","S","",""	})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim dasTabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSX3, {"CVB","01","CVB_FILIAL"	,"C",02,0,"Filial"      ,"Sucursal"		,"Branch"		,"Filial do Sistema"		,"Filial do Sistema"			,"System branch"			,""						,""															,"€€€€€€€€€€€€€€€"	,"",""	,1,"","","","","N","","","" ,"","","","","","","","","","N","",""})
aAdd(aSX3, {"CVB","02","CVB_CODCTB"	,"C",06,0,"Cod.Signat." ,"Cod.Signat."	,"Cod.Signat."	,"Codigo do Signatario"		,"Codigo do Signatario"			,"Codigo Signatario"		,"@!"					,'ExistChav("CVB")'											,"€€€€€€€€€€€€€€ "	,"",""	,1,"","","","","S","","","€","","","","","","","","","","S","",""})
aAdd(aSX3, {"CVB","03","CVB_NOME"	,"C",40,0,"Nome"        ,"Nome"			,"Name"			,"Nome Contabilista/Escrit.","Nome Contabilista/Escrit."	,"Account./Office Name"		,"@!"					,""															,"€€€€€€€€€€€€€€ "	,"",""	,1,"","","","","S","","","€","","","","","","","","","","S","",""})
aAdd(aSX3, {"CVB","04","CVB_CGC"	,"C",14,0,"CNPJ"        ,"CNPJ"			,"CNPJ"			,"CNPJ do escritório"		,"CNPJ do escritório"			,"Accountant's Office CGC"	,"@R 99.999.999/9999-99",'Vazio().Or.(Cgc(M->CVB_CGC).And.A015CGC("J",M->CVB_CGC))'	,"€€€€€€€€€€€€€€ "	,"",""	,1,"","","","","N","","","" ,"","","","","","","","","","S","",""})
aAdd(aSX3, {"CVB","05","CVB_CPF"	,"C",11,0,"CPF"         ,"CPF"	 		,"CPF"			,"CPF do Contabilista"		,"CPF do Contabilista"			,"Accountant's CPF"			,"@R 999.999.999-99"	,'Vazio().Or.(Cgc(M->CVB_CPF).And.A015CGC("F",M->CVB_CPF))'	,"€€€€€€€€€€€€€€ "	,"",""	,1,"","","","","N","","","" ,"","","","","","","","","","S","",""})
aAdd(aSX3, {"CVB","06","CVB_CRC"	,"C",11,0,"N.Inscricao" ,"N.Inscricao"	,"Regist. Nbr."	,"N.Inscricao no Conselho"	,"N.Inscricao no Conselho"		,"Regist. Number in Council","@!"					,""															,"€€€€€€€€€€€€€€ "	,"",""	,1,"","","","","S","","","" ,"","","","","","","","","","S","",""})
aAdd(aSX3, {"CVB","07","CVB_ASSIN"	,"C",03,0,"Cod. Qualif.","Cod. Qualif."	,"Cod. Qualif."	,"Cod. Qualificacao Assin."	,"Cod. Qualificacao Assin."		,"Cod. Qualificacao Assin."	,"@!"					,""															,"€€€€€€€€€€€€€€ "	,"",""	,1,"","","","","N","","","" ,"","","","","","","","","","S","",""})
aAdd(aSX3, {"CVB","08","CVB_QUALIF"	,"C",30,0,"Qualificacao","Qualificacao"	,"Qualificacao"	,"Qualif. Assinante"		,"Qualif. Assinante"			,"Qualif. Assinante"		,"@!"					,""															,"€€€€€€€€€€€€€€ "	,"",""	,1,"","","","","N","","","" ,"","","","","","","","","","S","",""})
aAdd(aSX3, {"CVB","09","CVB_CEP"	,"C",08,0,"Cep"         ,"Cep"			,"ZIP code"		,"Cep"						,"Cep"							,"ZIP code"					,"@R 99999-999"			,""															,"€€€€€€€€€€€€€€ "	,"",""	,1,"","","","","N","","","" ,"","","","","","","","","","S","",""})
aAdd(aSX3, {"CVB","10","CVB_END"	,"C",40,0,"Endereco"    ,"Endereco"		,"Address"		,"Endereco"					,"Endereco"						,"Address"					,"@!"					,""															,"€€€€€€€€€€€€€€ "	,"",""	,1,"","","","","N","","","" ,"","","","","","","","","","S","",""})
aAdd(aSX3, {"CVB","11","CVB_BAIRRO"	,"C",30,0,"Bairro"      ,"Bairro"		,"District"		,"Bairro"					,"Bairro"						,"District"					,"@!"					,""															,"€€€€€€€€€€€€€€ "	,"",""	,1,"","","","","N","","","" ,"","","","","","","","","","S","",""})
aAdd(aSX3, {"CVB","12","CVB_UF"		,"C",02,0,"Estado"      ,"Estado"		,"State"		,"Estado do Contabilista"	,"Estado do Contabilista"		,"Accountant State"			,"@!"					,'ExistCpo("SX5","12"+M->CVB_UF)'							,"€€€€€€€€€€€€€€ "	,"","12",1,"","","","","N","","","" ,"","","","","","","","","","S","",""})
aAdd(aSX3, {"CVB","15","CVB_EMAIL"	,"C",40,0,"E-Mail"      ,"E-Mail"		,"E-Mail"		,"E-Mail"					,"E-Mail'"						,"E-Mail"					,""        				,""															,"€€€€€€€€€€€€€€ "	,"",""	,1,"","","","","N","","","" ,"","","","","","","","","","S","",""})

aAdd(aSX3, {"CVC","01","CVC_FILIAL"	,"C",02,0,"Filial"			,"Sucursal"		,"Branch"		,"Filial do Sistema"		,"Filial do Sistema"		,"System branch"			,""						,""																	,"€€€€€€€€€€€€€€€"	,"",""	 ,1,"","","","","N","","","" ,"",""								,""							,""							,""							,""				,"","","","N","",""})
aAdd(aSX3, {"CVC","02","CVC_CODPAR"	,"C",06,0,"Cod.Partic." 	,"Cod.Partic."	,"Participant"	,"Codigo do Participante"	,"Codigo do Participante"	,"Code of Participant"		,"@!"					,'ExistChav("CVC")'													,"€€€€€€€€€€€€€€ "	,"",""	 ,1,"","","","","S","","","€","",""								,""							,""							,""							,""				,"","","","S","",""})
aAdd(aSX3, {"CVC","03","CVC_CODREL"	,"C",02,0,"Cod.Relacion" 	,"Cod.Relacion"	,"Relat. Code"	,"Codigo do Relacionamento"	,"Codigo do Relacionamento"	,"Relationship Code"		,"@!"					,"Ctb016Valid()"													,"€€€€€€€€€€€€€€ "	,"","016",1,"","","","","S","","","€","",""								,""							,""							,""							,"a016TabRel()"	,"","","","S","",""})
aAdd(aSX3, {"CVC","04","CVC_NOME"	,"C",40,0,"Nome" 			,"Nombre"		,"Name"			,"Nome do Participante"		,"Nome do Participante"		,"Name of participant"		,"@!"					,""																	,"€€€€€€€€€€€€€€ "	,"",""	 ,1,"","","","","S","","","€","",""								,""							,""					  		,""							,""				,"","","","S","",""})
aAdd(aSX3, {"CVC","05","CVC_TIPO"	,"C",01,0,"Fisica/Jurid" 	,"Fisica/Jurid"	,"Indiv./Leg.E"	,"Pessoa Fisica/Juridica"	,"Pessoa Fisica/Juridica"	,"Individual/Legal entity"	,"@!"					,'Pertence(" FJ")'													,"€€€€€€€€€€€€€€ "	,"",""	 ,1,"","","","","N","","","" ,"","F=Fisica;J=Juridica"	,"F=Fisica;J=Juridica"	,"F=Fisica;J=Juridica"	,""				  								,""				,"","","","S","",""})
aAdd(aSX3, {"CVC","06","CVC_CGC"	,"C",14,0,"CNPJ/CPF" 		,"CNPJ/CPF"		,"CNPJ/CPF"		,"CNPJ/CPF do Participante"	,"CNPJ/CPF do Participante"	,"Participant's CNPJ/CPF"	,"@R 99.999.999/9999-99",'Vazio().Or.(Cgc(M->CVC_CGC).And.A016CGC(M->CVC_TIPO,M->CVC_CGC))'	,"€€€€€€€€€€€€€€ "	,"",""	 ,1,"","","","","N","","","" ,"",""								,""							,""							,"PicPes(M->CVC_TIPO)"		,""				,"","","","S","",""})
aAdd(aSX3, {"CVC","08","CVC_NUMRA"	,"C",06,0,"Ident.Trab." 	,"Ident.Trab."	,"Empl. Ident."	,"Identificacao Trabalhador","Identificacao Trabalhador","Employee Identification"	,"@!"					,'Vazio() .or. Existcpo("SRA")'										,"€€€€€€€€€€€€€€ "	,"","SRA",1,"","","","","N","","","" ,"",""								,""							,""							,""							,""				,"","","","S","",""})
aAdd(aSX3, {"CVC","09","CVC_UF"		,"C",02,0,"Estado" 			,"Estado"		,"State"		,"Estado do Participante"	,"Estado do Participante"	,"State"					,"@!"					,'ExistCpo("SX5","12"+M->CVC_UF)'									,"€€€€€€€€€€€€€€ "	,"","12" ,1,"","","","","N","","","" ,"",""								,""							,""							,""							,""				,"","","","S","",""})
aAdd(aSX3, {"CVC","10","CVC_IE"		,"C",18,0,"Inscr.Estad."	,"Inscr.Estat."	,"State Reg."	,"Inscricao Estadual"		,"Inscricao Estadual"		,"State Registration"		,"@!"					,"IE(M->CVC_IE,M->CVC_UF)"											,"€€€€€€€€€€€€€€ "	,"",""	 ,1,"","","","","N","","","" ,"",""								,""							,""							,""							,""				,"","","","S","",""})
aAdd(aSX3, {"CVC","11","CVC_IE_ST"	,"C",18,0,"Inscr.E.Subst"	,"Inscr.E.Subst","Subst.St.Reg"	,"Insr.Estadual Substituto"	,"Insr.Estadual Substituto"	,"Substitute State Regist."	,"@!"					,"IE(M->CVC_IE_ST,M->CVC_UF)"										,"€€€€€€€€€€€€€€ "	,"",""	 ,1,"","","","","N","","","" ,"",""								,""							,""							,""							,""				,"","","","S","",""})
aAdd(aSX3, {"CVC","13","CVC_IM"		,"C",25,0,"Inscr.Munic."	,"Inscr.Munic."	,"City Reg."	,"Inscricao Municipal"		,"Inscricao Municipal"		,"City Registration"		,"@!"					,""																	,"€€€€€€€€€€€€€€ "	,"",""	 ,1,"","","","","N","","","" ,"",""								,""							,""							,""							,""				,"","","","S","",""})
aAdd(aSX3, {"CVC","14","CVC_SUFRAM"	,"C",12,0,"Suframa" 		,"Suframa"		,"Suframa"		,"Codigo na Suframa"		,"Codigo na Suframa"		,"Suframa Code"				,""						,""																	,"€€€€€€€€€€€€€€ "	,"",""	 ,1,"","","","","N","","","" ,"",""								,""							,""							,""							,""				,"","","","S","",""})

// alterações
aAdd(aSX3Alter, {"CVB","13","CVB_TEL"	,"C",15,0,"Telefone"    ,"Telefone"		,"Telephone"	,"Telefone"					,"Telefone"					  	,"Telephone"				,"@R 9999-9999"	,""															,"€€€€€€€€€€€€€€ "	,"",""	,1,"","","","","N","","","" ,"","","","","","","","","","S","",""})
aAdd(aSX3Alter, {"CVB","14","CVB_FAX"	,"C",15,0,"Fax"         ,"Fax"			,"Fax"			,"Fax"						,"Fax"							,"Fax"						,"@R 9999-9999"	,""															,"€€€€€€€€€€€€€€ "	,"",""	,1,"","","","","N","","","" ,"","","","","","","","","","S","",""})
aAdd(aSX3Alter, {"CVB","16","CVB_DTINI"	,"D",08,0,"Inicio Relac","Inicio Relac"	,"Relat. Init."	,"Dt Inicio Relacionamento"	,"Dt Inicio Relacionamento"	,"Relationship Initial Date",""						,""																	,"€€€€€€€€€€€€€€ "	,"",""	 ,1,"","","","","N","","","" ,"",""								,""							,""							,""							,""				,"","","","S","",""})
aAdd(aSX3Alter, {"CVB","17","CVB_DTFIM"	,"D",08,0,"Fim Relac."	,"Fin Relac."	,"Relation.End"	,"Dt. Fim Relacionamento"	,"Dt. Fim Relacionamento"	,"Relationship End Date"	,""						,""																	,"€€€€€€€€€€€€€€ "	,"",""	 ,1,"","","","","N","","","" ,"",""								,""							,""							,""							,""				,"","","","S","",""})
aAdd(aSX3Alter, {"CVB","18","CVB_PAIS"	,"C",05,0,"Codigo Pais" 	,"Codigo Pais"	,"Country Code"	,"Codigo do Pais"			,"Codigo do Pais"			,"Country Code"				,"@R 99999"			,""																	,"€€€€€€€€€€€€€€ "	,"",""   ,1,"","","","","N","","","" ,"",""								,""							,""							,""							,""				,"","","","S","",""})
aAdd(aSX3Alter, {"CVB","19","CVB_CODMUN","C",07,0,"Cd.Municipio"	,"Cd.Municipio"	,"City Code"	,"Codigo do Municipio"		,"Codigo do Municipio"		,"City Code"				,"@!"				,""																	,"€€€€€€€€€€€€€€ "	,"",""	 ,1,"","","","","N","","","" ,"",""								,""							,""							,""							,""				,"","","","S","",""})

aAdd(aSX3Alter, {"CVC","07","CVC_PAIS"	,"C",05,0,"Codigo Pais" 	,"Codigo Pais"	,"Country Code"	,"Codigo do Pais"			,"Codigo do Pais"			,"Country Code"				,"@R 99999"			,""																	,"€€€€€€€€€€€€€€ "	,"",""   ,1,"","","","","N","","","" ,"",""								,""							,""							,""							,""				,"","","","S","",""})
aAdd(aSX3Alter, {"CVC","12","CVC_CODMUN","C",07,0,"Cd.Municipio"	,"Cd.Municipio"	,"City Code"	,"Codigo do Municipio"		,"Codigo do Municipio"		,"City Code"				,"@!"				,""																	,"€€€€€€€€€€€€€€ "	,"",""	 ,1,"","","","","N","","","" ,"",""								,""							,""							,""							,""				,"","","","S","",""})
aAdd(aSX3Alter, {"CVC","15","CVC_DTINI"	,"D",08,0,"Inicio Relac" 	,"Inicio Relac"	,"Relat. Init."	,"Dt Inicio Relacionamento"	,"Dt Inicio Relacionamento"	,"Relationship Initial Date",""					,""																	,"€€€€€€€€€€€€€€ "	,"",""	 ,1,"","","","","S","","","€","",""								,""							,""							,""							,""				,"","","","S","",""})
aAdd(aSX3Alter, {"CVC","16","CVC_DTFIM"	,"D",08,0,"Fim Relac."	 	,"Fin Relac."	,"Relation.End"	,"Dt. Fim Relacionamento"	,"Dt. Fim Relacionamento"	,"Relationship End Date"	,""					,""																	,"€€€€€€€€€€€€€€ "	,"",""	 ,1,"","","","","N","","","" ,"",""								,""							,""							,""							,""				,"","","","S","",""})

Aadd(aSX3Alter,{"CVD","01","CVD_FILIAL","C",02                                                                                                ,0,"Filial"      ,"Filial"      ,"Filial"      ,"Filial do sistema"          ,"Filial do sistema"          ,"Filial do sistema"          ,"@!"                     ,""                                                                               ,aSX3Copia[01,2] ,""     ,""      ,1 ,aSX3Copia[01,3] ,"" ,"" ,"" ,"N" ,""  ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"",""                   ,"",""    ,"","S"})
Aadd(aSX3Alter,{"CVD","02","CVD_CONTA" ,"C",If(aScan(aSXG,{|x|Alltrim(x[1])=="003"})=0,20,aSXG[aScan(aSXG,{|x|Alltrim(x[1])=="003"}),02]) ,0,"Cod Conta"   ,"Cod Conta"   ,"Cod Conta"   ,"Codigo plano contas"        ,"Codigo plano contas"        ,"Codigo plano contas"        ,"@!"                     ,""                                                                               ,aSX3Copia[01,2] ,""     ,""      ,1 ,aSX3Copia[01,3] ,"" ,"" ,"" ,"S" ,""  ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"",""                   ,"","003" ,"","S"})
Aadd(aSX3Alter,{"CVD","03","CVD_ENTREF","C",02                                                                                                ,0,"Entidade"    ,"Entidade"    ,"Entidade"    ,"Codigo da entidade"         ,"Codigo da entidade"         ,"Codigo da entidade"         ,"@!"                     ,"Vazio() .OR. ExistCpo('SX5','GP'+M->CVD_ENTREF)"                                ,aSX3Copia[03,2] ,""     ,"GP"    ,1 ,aSX3Copia[03,3] ,"" ,"" ,"" ,"S" ,""  ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"",""                   ,"",""    ,"","S"})
Aadd(aSX3Alter,{"CVD","04","CVD_CODPLA","C",03                                                                                                ,0,"Plano Ref."  ,"Plano Ref."  ,"Plano Ref."  ,"Codigo plano referencial"   ,"Codigo plano referencial"   ,"Codigo plano referencial"   ,"@!"                     ,"Vazio() .OR. ExistCpo('CVN',M->CVD_CODPLA,1)"                                   ,aSX3Copia[03,2] ,""     ,"CVN1"  ,1 ,aSX3Copia[03,3] ,"" ,"S","" ,"S" ,""  ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"",""                   ,"",""    ,"","S"})
Aadd(aSX3Alter,{"CVD","05","CVD_CTAREF","C",If(aScan(aSXG,{|x|Alltrim(x[1])=="027"})=0,30,aSXG[aScan(aSXG,{|x|Alltrim(x[1])=="027"}),02]) ,0,"Conta Ref."  ,"Conta Ref."  ,"Conta Ref."  ,"Codigo conta referencial"   ,"Codigo conta referencial"   ,"Codigo conta referencial"   ,"@!"                     ,"Vazio() .OR. ExistCpo('CVN',cCvdCodPla+M->CVD_CTAREF,2)"                        ,aSX3Copia[03,2] ,""     ,"CVN2"  ,1 ,aSX3Copia[03,3] ,"" ,"" ,"" ,"S" ,""  ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"","!Empty(cCvdCodPla)" ,"","027" ,"","S"})
Aadd(aSX3Alter,{"CVD","06","CVD_CUSTO" ,"C",If(aScan(aSXG,{|x|Alltrim(x[1])=="004"})=0,20,aSXG[aScan(aSXG,{|x|Alltrim(x[1])=="004"}),02]) ,0,"Cod C.Custo" ,"Cod C.Custo" ,"Cod C.Custo" ,"Codigo centro de custos"    ,"Codigo centro de custos"    ,"Codigo centro de custos"    ,"@!"                     ,"Vazio() .OR. ExistCpo('CTT',M->CVD_CUSTO,1)"                                    ,aSX3Copia[03,2] ,""     ,"CTT"   ,1 ,aSX3Copia[03,3] ,"" ,"" ,"" ,"S" ,""  ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"","" 	,"","004" ,"","S"})

Aadd(aSX3Alter,{"CVN","01","CVN_FILIAL","C",02                                                                                                ,0,"Filial"      ,"Filial"      ,"Filial"      ,"Filial do sistema"          ,"Filial do sistema"          ,"Filial do sistema"          ,"@!"                     ,""                                                                               ,aSX3Copia[01,2] ,""     ,""      ,1 ,aSX3Copia[01,3] ,"" ,"" ,"" ,"N" ,""  ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"",""                   ,"",""    ,"","N"})
Aadd(aSX3Alter,{"CVN","02","CVN_CODPLA","C",03                                                                                                ,0,"Plano Ref."  ,"Plano Ref."  ,"Plano Ref."  ,"Codigo plano referencial"   ,"Codigo plano referencial"   ,"Codigo plano referencial"   ,"@!"                     ,"NaoVazio() .And. ExistChav('CVN',M->CVN_CODPLA)"                                ,aSX3Copia[02,2] ,""     ,""      ,1 ,aSX3Copia[02,3] ,"" ,"" ,"" ,"S" ,""  ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"","INCLUI"             ,"",""    ,"","N"})
Aadd(aSX3Alter,{"CVN","03","CVN_DSCPLA","C",40                                                                                                ,0,"Descr.P.Ref.","Descr.P.Ref.","Descr.P.Ref.","Descricao plano referencial","Descricao plano referencial","Descricao plano referencial","@!S20"                  ,"NaoVazio()"                                                                     ,aSX3Copia[02,2] ,""     ,""      ,1 ,aSX3Copia[02,3] ,"" ,"" ,"" ,"S" ,""  ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"",""                   ,"",""    ,"","N"})
Aadd(aSX3Alter,{"CVN","04","CVN_DTVIGI","D",08                                                                                                ,0,"Dt.Vig.Inic.","Dt.Vig.Inic.","Dt.Vig.Inic.","Data vigencia inicial"      ,"Data vigencia inicial"      ,"Data vigencia inicial"      ,"@D"                     ,"Vazio() .OR. IIF(!EMPTY(M->CVN_DTVIGF),(M->CVN_DTVIGF >= M->CVN_DTVIGI),.T.)"   ,aSX3Copia[02,2] ,""     ,""      ,1 ,aSX3Copia[02,3] ,"" ,"" ,"" ,"S" ,""  ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"",""                   ,"",""    ,"","N"})
Aadd(aSX3Alter,{"CVN","05","CVN_DTVIGF","D",08                                                                                                ,0,"Dt.Vig.Fim"  ,"Dt.Vig.Fim"  ,"Dt.Vig.Fim"  ,"Data vigencia final"        ,"Data vigencia final"        ,"Data vigencia final"        ,"@D"                     ,"Vazio() .OR. IIF(!EMPTY(M->CVN_DTVIGF),(M->CVN_DTVIGF >= M->CVN_DTVIGI),.T.)"   ,aSX3Copia[02,2] ,""     ,""      ,1 ,aSX3Copia[02,3] ,"" ,"" ,"" ,"S" ,""  ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"",""                   ,"",""    ,"","N"})
Aadd(aSX3Alter,{"CVN","06","CVN_ENTREF","C",02                                                                                                ,0,"Entidade"    ,"Entidade"    ,"Entidade"    ,"Codigo da entidade"         ,"Codigo da entidade"         ,"Codigo da entidade"         ,"@!"                     ,"ExistCpo('SX5','GP'+M->CVN_ENTREF)"                                             ,aSX3Copia[02,2] ,""     ,"GP"    ,1 ,aSX3Copia[02,3] ,"" ,"" ,"" ,"S" ,""  ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"",""                   ,"",""    ,"","N"})
Aadd(aSX3Alter,{"CVN","07","CVN_LINHA" ,"C",nCVNLinha                                              	                                         ,0,"Linha"       ,"Linha"       ,"Linha"       ,"Linha"                      ,"Linha"                      ,"Linha"                      ,cPicCVNLinha                    ,"NaoVazio()"                                                                     ,aSX3Copia[02,2] ,""     ,""      ,1 ,aSX3Copia[02,3] ,"" ,"" ,"" ,"N" ,"V" ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"",""                   ,"",""    ,"","N"})
Aadd(aSX3Alter,{"CVN","08","CVN_CTAREF","C",If(aScan(aSXG,{|x|Alltrim(x[1])=="027"})=0,30,aSXG[aScan(aSXG,{|x|Alltrim(x[1])=="027"}),02]) ,0,"Conta Ref."  ,"Conta Ref."  ,"Conta Ref."  ,"Codigo conta referencial"   ,"Codigo conta referencial"   ,"Codigo conta referencial"   ,"@!"                     ,"NaoVazio()"                                                                     	   ,aSX3Copia[02,2] ,""     ,""      ,1 ,aSX3Copia[02,3] ,"" ,"" ,"" ,"S" ,""  ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"",""                   ,"","027" ,"","N"})
Aadd(aSX3Alter,{"CVN","09","CVN_DSCCTA","C",40                                                                                                ,0,"Descr.C.Ref.","Descr.C.Ref.","Descr.C.Ref.","Descricao conta referencial","Descricao conta referencial","Descricao conta referencial","@!"                     ,"NaoVazio()"                                                                     ,aSX3Copia[02,2] ,""     ,""      ,1 ,aSX3Copia[02,3] ,"" ,"" ,"" ,"S" ,""  ,"" ,"" ,"" ,""                                                                ,""                                                                ,""                                                               ,"",""                   ,"",""    ,"","N"})

// 
// Atualizando CT1 (Plano de Contas) - Criando o campo CT1_NTSPED
//
Aadd(aSX3,{	"CT1","ZZ","CT1_NTSPED","C",02,0,"Nat. Conta","Nat. Conta","Nat. Conta","Natureza da conta contabi","Natureza da conta contabi","Natureza da conta contabi"	,"@!","Pertence('01,02,03,04,05,09')","€€€€€€€€€€€€€€ ","","",1,"şÀ","","","","N","","","","","01=Conta de Ativo;02=Conta de Passivo;03=Patrimônio Líquido;04=Conta de Resultado;05=Conta de Compensação;09=Outras", "01=Conta de Ativo;02=Conta de Passivo;03=Patrimônio Líquido;04=Conta de Resultado;05=Conta de Compensação;09=Outras","01=Conta de Ativo;02=Contas de Passivo;03=Patrimônio Líquido;04=Contas de Resultado;05=Conta de Compensação;09=Outras","","","","","","","",""})
Aadd(aSX3,{ "CT1","ZZ","CT1_SPEDST","C",01,0,"SPED Sint.","SPED Sint.","SPED Sint.","SPED Conta Sintetica"     ,"SPED Conta Sintetica"     ,"SPED Conta Sintetica"		,"@!","Pertence('1,2')"				 ,"€€€€€€€€€€€€€€ ","","",1,"şÀ","","","","N","","","","","1=Sim;2=Não","1=Sim;2=Não","1=Sim;2=Não","","","","","","","",""})

//
// Atualizando as tabelas CT2, CT5 e CTK - Criando os campos CTx_CODPAR (Codigo do Participante)
//
aAdd(aSX3, {"CT2","ZZ","CT2_CODPAR"	,"C",06,0,"Cod.Partic."	,"Cod.Partic.","Participant","Codigo do Participante","Codigo do Participante","Code of Participant","@!",'ExistCPO("CVC")'	,"€€€€€€€€€€€€€€ ","","CVC",1,"şÀ","","","","S","","","","","","","","","","","","","S","",""})
aAdd(aSX3, {"CT5","ZZ","CT5_CODPAR"	,"C",06,0,"Cod.Partic."	,"Cod.Partic.","Participant","Codigo do Participante","Codigo do Participante","Code of Participant","@!",'ExistCPO("CVC")'	,"€€€€€€€€€€€€€€ ","","CVC",1,"şÀ","","","","S","","","","","","","","","","","","","S","",""})
aAdd(aSX3, {"CTK","ZZ","CTK_CODPAR"	,"C",06,0,"Cod.Partic."	,"Cod.Partic.","Participant","Codigo do Participante","Codigo do Participante","Code of Participant","@!",'ExistCPO("CVC")'	,"€€€€€€€€€€€€€€ ","","CVC",1,"şÀ","","","","S","","","","","","","","","","","","","S","",""})

ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])	
			dbSelectArea("SX3")
			dbSetOrder(1)
			dbSeek(aSX3[i,1]+"ZZ",.T.)
			If SX3->X3_ARQUIVO+SX3->X3_ORDEM == aSX3[i,1]+"ZZ"
				cOrdem := "ZZ"
			Else
				dbSkip(-1)
				If SX3->X3_ARQUIVO == aSX3[i,1]
					cOrdem := Soma1(SX3->X3_ORDEM)
				Else
					cOrdem := "01"
				EndIf
			EndIf
			dbSelectArea("SX3")
			dbSetOrder(2)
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
			SX3->X3_ORDEM := cOrdem
			dbCommit()        
			MsUnLock()
			
			cTexto += "Criado " + aSx3[i][1] + " - " + aSx3[i][3] + Chr(13) + Chr(10)
		Else
			cTexto += "O campo "  + aSx3[i][3] + " ja existe em " + aSx3[i][1] + " e nao foi alterado." + Chr(13) + Chr(10)
		EndIf
	EndIf
Next i

// Atualizando alguns campos da tabela SX3 referentes ao campo CVC_CODREL
aAdd(aAjSX3, {"CVC","03","CVC_CODREL","C",{"X3_VALID"	,"Ctb016Valid()" 	}})
aAdd(aAjSX3, {"CVC","03","CVC_CODREL","C",{"X3_F3"   	,"016"           	}})
aAdd(aAjSX3, {"CVC","15","CVC_DTINI" ,"D",{"X3_USADO"	,"€€€€€€€€€€€€€€ "	}})
aAdd(aAjSX3, {"CVC","16","CVC_DTFIM" ,"D",{"X3_USADO"	,"€€€€€€€€€€€€€€ "	}})
aAdd(aAjSX3, {"CVC","15","CVC_DTINI" ,"D",{"X3_VISUAL"	,"A"				}})
aAdd(aAjSX3, {"CVC","16","CVC_DTFIM" ,"D",{"X3_VISUAL"	,"A"				}})

dbSelectArea("SX3")
dbSetOrder(2)
For i:= 1 To Len(aAjSX3)

	If !Empty(aAjSX3[i][1])

		If dbSeek( aAjSX3[i,3] )
			If !Empty(FieldName(FieldPos(aAjSX3[i,5,1])))
				lSXB := .T.
				If !(aAjSX3[i,1]$cAlias)
					cAlias += aAjSX3[i,1]+"/"
				EndIf
				RecLock("SX3",.F.)
				FieldPut(FieldPos(aAjSX3[i,5,1]),aAjSX3[i,5,2])
				dbCommit()
				MsUnLock()
			EndIf
		EndIf
	EndIf
Next i

aSX3DEL :={}

aAdd(aSX3DEL, {"CVB","CVB_TIPO"})
aAdd(aSX3DEL, {"CVC","CVC_COD_MU"})

dbSelectArea("SX3")
dbSetOrder(2)
For i:= 1 To Len(aSX3DEL)

	If !Empty(aSX3DEL[i][1])

		If dbSeek( aAjSX3[i,2] )
			RecLock("SX3",.F.)
			DbDelete()
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i


aSort(aSX3Alter,,,{|x,y| x[1]+x[2] < y[1]+y[2]})
ProcRegua(Len(aSX3Alter))

For i:= 1 To Len(aSX3Alter)
	If !Empty(aSX3Alter[i][1])
		If !dbSeek(aSX3Alter[i,3])
			lSX3	:= .T.
			If !(aSX3Alter[i,1]$cAlias)
				cAlias += aSX3Alter[i,1]+"/"
				If Ascan(aArqUpd,aSX3Alter[i,1]) == 0
					aAdd(aArqUpd,aSX3Alter[i,1])
				EndIf
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3Alter[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3Alter[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		Else // Tratamento de alteracao para campos já existentes
		
			lSX3	:= .T.
			If !(aSX3Alter[i,1]$cAlias)
				cAlias += aSX3Alter[i,1]+"/"
				If Ascan(aArqUpd,aSX3Alter[i,1]) == 0
					aAdd(aArqUpd,aSX3Alter[i,1])
				EndIf
			EndIf

			RecLock("SX3",.F.)
			For j:=1 To Len(aSX3Alter[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3Alter[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza Help.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aPHelpPor := {"Tabela do arquivo que originou o",;
			  "lançamento contabil"}
aPHelpEng := {"Tabela do arquivo que originou o",;
			  "lançamento contabil"}
aPHelpEsp := {"Tabela do arquivo que originou o",;
			  "lançamento contabil"}
PutHelp("PCTK_TABORI",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Informe o registro da tabela de origem"}
aPHelpEng := {"Informe o registro da tabela de origem"}
aPHelpEsp := {"Informe o registro da tabela de origem"}
PutHelp("PCTK_RECORI",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Regitro de destino que gerou o lançamento"}
aPHelpEng := {"Regitro de destino que gerou o lançamento"}
aPHelpEsp := {"Regitro de destino que gerou o lançamento"}
PutHelp("PCTK_RECDES",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Informe o Registro na tabela de relacionamento"}
aPHelpEng := {"Informe o Registro na tabela de relacionamento"}
aPHelpEsp := {"Informe o Registro na tabela de relacionamento"}
PutHelp("PCTK_RECCV3",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Tabela original que gerou o registro"}
aPHelpEng := {"Tabela original que gerou o registro"}
aPHelpEsp := {"Tabela original que gerou o registro"}
PutHelp("PCV3_TABORI",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Informação do registro na tabela original"}
aPHelpEng := {"Informação do registro na tabela original"}
aPHelpEsp := {"Informação do registro na tabela original"}
PutHelp("PCV3_RECORI",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Registro que foi gerado no destino"}
aPHelpEng := {"Registro que foi gerado no destino"}
aPHelpEsp := {"Registro que foi gerado no destino"}
PutHelp("PCV3_RECDES",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim dasTabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aPHelpPor := {"Código  que  individualiza  cada  um dos",;
			  "contabilistas."}
aPHelpEng := {"Código  que  individualiza  cada  um dos",;
			  "contabilistas."}
aPHelpEsp := {"Código  que  individualiza  cada  um dos",;
			  "contabilistas."}
PutHelp("PCVB_CODCTB",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Nome do Contabilista/Escritório de",;
			  "Contabilidade responsável pela",;
			  "escrituração."}
aPHelpEng := {"Nome do Contabilista/Escritório de",;
			  "Contabilidade responsável pela",;
			  "escrituração."}
aPHelpEsp := {"Nome do Contabilista/Escritório de",;
			  "Contabilidade responsável pela",;
			  "escrituração."}
PutHelp("PCVB_NOME",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Número da inscrição no cadastro geral de ",;
			  "contribuintes do  ministerio da  fazenda ",;
			  "para pessoas jurídicas do escritório de ",;
			  "contabilidade."}
aPHelpEng := {"Número da inscrição no cadastro geral de ",;
			  "contribuintes do  ministerio da  fazenda ",;
			  "para pessoas jurídicas do escritório de ",;
			  "contabilidade."}
aPHelpEsp := {"Número da inscrição no cadastro geral de ",;
			  "contribuintes do  ministerio da  fazenda ",;
			  "para pessoas jurídicas do escritório de ",;
			  "contabilidade."}
PutHelp("PCVB_CGC",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)


aPHelpPor := {"Número da inscrição no cadastro de ",;
			  "pessoa fisica  do  ministerio da ",;
			  "fazenda do contador."}
aPHelpEng := {"Número da inscrição no cadastro de ",;
			  "pessoa fisica  do  ministerio da ",;
			  "fazenda do contador."}
aPHelpEsp := {"Número da inscrição no cadastro de ",;
			  "pessoa fisica  do  ministerio da ",;
			  "fazenda do contador."}
PutHelp("PCVB_CPF",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Número da inscrição do contabilista no ",;
			  "Conselho Regional de Contabilidade. "}
aPHelpEng := {"Número da inscrição do contabilista no ",;
			  "Conselho Regional de Contabilidade. "}
aPHelpEsp := {"Número da inscrição do contabilista no ",;
			  "Conselho Regional de Contabilidade. "}
PutHelp("PCVB_CRC",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Codigo de qualificacao do assinante,",;
			  "conforme tabela do Departamento Nacional",;
			  "de Registro do Comercio - DNRC.",;
			  "Consulte www.dnrc.gov.br"}
aPHelpEng := {"Codigo de qualificacao do assinante,",;
			  "conforme tabela do Departamento Nacional",;
			  "de Registro do Comercio - DNRC.",;
			  "Consulte www.dnrc.gov.br"}
aPHelpEps := {"Codigo de qualificacao do assinante,",;
			  "conforme tabela do Departamento Nacional",;
			  "de Registro do Comercio - DNRC.",;
			  "Consulte www.dnrc.gov.br"}
PutHelp("PCVB_ASSIN",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Qualificacao do assinante, conforme",;
			  "tabela do Departamento Nacional de",;
			  "Registro do Comercio - DNRC.",;
			  "Consulte www.dnrc.gov.br"}
aPHelpEng := {"Qualificacao do assinante, conforme",;
			  "tabela do Departamento Nacional de",;
			  "Registro do Comercio - DNRC.",;
			  "Consulte www.dnrc.gov.br"}
aPHelpEsp := {"Qualificacao do assinante, conforme",;
			  "tabela do Departamento Nacional de",;
			  "Registro do Comercio - DNRC.",;
			  "Consulte www.dnrc.gov.br"}
PutHelp("PCVB_QUALIF",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Código do endereçamento postal do ",;
			  "contabilista."}
aPHelpEng := {"Código do endereçamento postal do ",;
			  "contabilista."}
aPHelpEsp := {"Código do endereçamento postal do ",;
			  "contabilista."}			  
PutHelp("PCVB_CEP",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Endereço do contabilista."}
aPHelpEng := {"Endereço do contabilista."}
aPHelpEsp := {"Endereço do contabilista."}
PutHelp("PCVB_END",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Bairro do contabilista."}
aPHelpEng := {"Bairro do contabilista."}
aPHelpEsp := {"Bairro do contabilista."}
PutHelp("PCVB_BAIRRO",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Sigla da unidade da federação do endere-",;
			  "ço do Contabilista."}
aPHelpEng := {"Sigla da unidade da federação do endere-",;
			  "ço do Contabilista."}
aPHelpEsp := {"Sigla da unidade da federação do endere-",;
			  "ço do Contabilista."}
PutHelp("PCVB_UF",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Número do telefone do contabilista."}
aPHelpEng := {"Número do telefone do contabilista."}
aPHelpEsp := {"Número do telefone do contabilista."}
PutHelp("PCVB_TEL",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Número do Fax do contabilista."}
aPHelpEng := {"Número do Fax do contabilista."}
aPHelpEsp := {"Número do Fax do contabilista."}
PutHelp("PCVB_FAX",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"E-mail do contabilista."}
aPHelpEng := {"E-mail do contabilista."}
aPHelpEsp := {"E-mail do contabilista."}
PutHelp("PCVB_EMAIL",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)
                                                       
aPHelpPor := {"Código  que  individualiza cada um dos",; 
				"participantes."}
aPHelpEng := {"Código  que  individualiza cada um dos",; 
				"participantes."}
aPHelpEsp := {"Código  que  individualiza cada um dos",; 
				"participantes."}
PutHelp("PCVC_CODPAR",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)
                  
aPHelpPor := {"Código de identificação do relacionamen-",;
				"to com o participante conforme tabela",;
				"abaixo:",;
				"01 - Matriz.",;
				"02 - Filial, inclusive agências, depen-",;
					  "dências e filiais no exterior.",;
				"03 - Coligada, inclusive equiparada.",;
				"04 - Controladora.",;
				"05 - Controlada (exceto subsidiária",;
					  "integral).",;
				"06 - Subsidiária integral.",;
				"07 - Controlada em conjunto.",;
				"08 - Entidade de Propósito Específico ",;
					  "(conforme definição da CVM).",;
				"09 - Participante do conglomerado, con-",;
					  "forme norma específica do órgão regu-",;
					  "lador, exceto as que se enquadrem nos",;
					  "tipos precedentes.",;
				"10 - Vinculadas (Art. 23 da Lei ",;
					  "9.430/96), exceto as que se enquadrem",;
					  " nos tipos precedentes.",;
				"11 - Localizada em país com tributação ",;
					  "favorecida (Art. da Lei 9.430/96)."}
aPHelpEng := {"Código de identificação do relacionamen-",;
				"to com o participante conforme tabela",;
				"abaixo:",;
				"00 - Matriz.",;
				"01 - Filial, inclusive agências, depen-",;
					  "dências e filiais no exterior.",;
				"02 - Coligada, inclusive equiparada.",;
				"03 - Controladora.",;
				"04 - Controlada (exceto subsidiária",;
					  "integral).",;
				"05 - Subsidiária integral.",;
				"06 - Controlada em conjunto.",;
				"07 - Entidade de Propósito Específico ",;
					  "(conforme definição da CVM).",;
				"08 - Participante do conglomerado, con-",;
					  "forme norma específica do órgão regu-",;
					  "lador, exceto as que se enquadrem nos",;
					  "tipos precedentes.",;
				"09 - Vinculadas (Art. 23 da Lei ",;
					  "9.430/96), exceto as que se enquadrem",;
					  " nos tipos precedentes.",;
				"10 - Localizada em país com tributação ",;
					  "favorecida (Art. da Lei 9.430/96)."}
aPHelpEsp := {"Código de identificação do relacionamen-",;
				"to com o participante conforme tabela",;
				"abaixo:",;
				"00 - Matriz.",;
				"01 - Filial, inclusive agências, depen-",;
					  "dências e filiais no exterior.",;
				"02 - Coligada, inclusive equiparada.",;
				"03 - Controladora.",;
				"04 - Controlada (exceto subsidiária",;
					  "integral).",;
				"05 - Subsidiária integral.",;
				"06 - Controlada em conjunto.",;
				"07 - Entidade de Propósito Específico ",;
					  "(conforme definição da CVM).",;
				"08 - Participante do conglomerado, con-",;
					  "forme norma específica do órgão regu-",;
					  "lador, exceto as que se enquadrem nos",;
					  "tipos precedentes.",;
				"09 - Vinculadas (Art. 23 da Lei ",;
					  "9.430/96), exceto as que se enquadrem",;
					  " nos tipos precedentes.",;
				"10 - Localizada em país com tributação ",;
					  "favorecida (Art. da Lei 9.430/96)."}
PutHelp("PCVC_CODREL",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Nome pessoal ou empresarial do partici-",;
			  "pante."}
aPHelpEng := {"Nome pessoal ou empresarial do partici-",;
			  "pante."}
aPHelpEsp := {"Nome pessoal ou empresarial do partici-",;
			  "pante."}
PutHelp("PCVC_NOME",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)


aPHelpPor := {"Brasil :Deverá ser informado J se o Par-",;
			  "ticipante for pessoa Juridica ou F para ",;
			  "pessoa  Fisica.",;
			  "Outros paises : Verificar as opções ",;
			  "disponíveis."}
aPHelpEng := {"Brasil :Deverá ser informado J se o Par-",;
			  "ticipante for pessoa Juridica ou F para ",;
			  "pessoa  Fisica.",;
			  "Outros paises : Verificar as opções ",;
			  "disponíveis."}
aPHelpEsp := {"Brasil :Deverá ser informado J se o Par-",;
			  "ticipante for pessoa Juridica ou F para ",;
			  "pessoa  Fisica.",;
			  "Outros paises : Verificar as opções ",;
			  "disponíveis."}			  
PutHelp("PCVC_TIPO",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)
         

aPHelpPor := {"Número da inscrição no cadastro geral de ",;
			  "contribuintes do  ministerio da  fazenda ",;
			  "para  pessoas jurídicas ou CPF para pes-",;
			  "soas físicas."}
aPHelpEng := {"Número da inscrição no cadastro geral de ",;
			  "contribuintes do  ministerio da  fazenda ",;
			  "para  pessoas jurídicas ou CPF para pes-",;
			  "soas físicas."}
aPHelpEsp := {"Número da inscrição no cadastro geral de ",;
			  "contribuintes do  ministerio da  fazenda ",;
			  "para  pessoas jurídicas ou CPF para pes-",;
			  "soas físicas."}
PutHelp("PCVC_CGC",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Preencher conforme tabela de código de ",;
			  "países disponibilizado no site da Polí-",;
			  "cia Federal."}
aPHelpEng := {"Preencher conforme tabela de código de ",;
			  "países disponibilizado no site da Polí-",;
			  "cia Federal."}
aPHelpEsp := {"Preencher conforme tabela de código de ",;
			  "países disponibilizado no site da Polí-",;
			  "cia Federal."}
PutHelp("PCVC_PAIS",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Código da matrícula do funcionário."}
aPHelpEng := {"Código da matrícula do funcionário."}
aPHelpEsp := {"Código da matrícula do funcionário."}
PutHelp("PCVC_NUMRA",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Sigla da unidade da federação do endere-",;
			  "ço do participante."}
aPHelpEng := {"Sigla da unidade da federação do endere-",;
			  "ço do participante."}
aPHelpEsp := {"Sigla da unidade da federação do endere-",;
			  "ço do participante."}			  
PutHelp("PCVC_UF",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Número da Inscrição Estadual do partici-",;
			  "pante."}
aPHelpEng := {"Número da Inscrição Estadual do partici-",;
			  "pante."}
aPHelpEsp := {"Número da Inscrição Estadual do partici-",;
			  "pante."}
PutHelp("PCVC_IE",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Inscrição Estadual do participante na ",;
			  "unidade da federação do destinatário, ",;
			  "na condição de contribuinte substituto."}
aPHelpEng := {"Inscrição Estadual do participante na ",;
			  "unidade da federação do destinatário, ",;
			  "na condição de contribuinte substituto."}
aPHelpEsp := {"Inscrição Estadual do participante na ",;
			  "unidade da federação do destinatário, ",;
			  "na condição de contribuinte substituto."}			  
PutHelp("PCVC_IE_ST",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Código onde a unidade federativa identi-",;
			  "fica o município do participante."}
aPHelpEng := {"Código onde a unidade federativa identi-",;
			  "fica o município do participante."}
aPHelpEsp := {"Código onde a unidade federativa identi-",;
			  "fica o município do participante."}			  
PutHelp("PCVC_CODMUN",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Inscrição Municipal do participante."}
aPHelpEng := {"Inscrição Municipal do participante."}
aPHelpEsp := {"Inscrição Municipal do participante."}
PutHelp("PCVC_IM",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Código do participante na Suframa."}
aPHelpEng := {"Código do participante na Suframa."}
aPHelpEsp := {"Código do participante na Suframa."}
PutHelp("PCVC_SUFRAM",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Data de Início do Relacionamento."}
aPHelpEng := {"Data de Início do Relacionamento."}
aPHelpEsp := {"Data de Início do Relacionamento."}
PutHelp("PCVC_DTINI",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Data do término do relacionamento."}
aPHelpEng := {"Data do término do relacionamento."}
aPHelpEsp := {"Data do término do relacionamento."}
PutHelp("PCVC_DTFIM",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Informe o código da entidade da refe-","rencia contabil."}
aPHelpEng := {"Informe o código da entidade da refe-","rencia contabil."}
aPHelpEsp := {"Informe o código da entidade da refe-","rencia contabil."}
PutHelp("PCVD_ENTREF",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor := {"Informe o código da conta contabil da","entidade."}
aPHelpEng := {"Informe o código da conta contabil da","entidade."}
aPHelpEsp := {"Informe o código da conta contabil da","entidade."}
PutHelp("PCVD_CTAREF",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

aPHelpPor :=	{"Indica a natureza da conta contábil,"	," conforme as opções abaixo. Será uti-",;
				 "lizado no SPED Contábil."				,"01-Conta do Ativo"					,;
				 "02-Conta do Passivo"					,"03-Patrimônio Líquido"				,;
				 "04-Conta de Resultado"				,"05-Conta de Compensação"				,;
				 "09-Outras"}
aPHelpEng :=	{"Indica a natureza da conta contábil,"	," conforme as opções abaixo. Será uti-",;
				 "lizado no SPED Contábil."				,"01-Conta do Ativo"					,;
				 "02-Conta do Passivo"					,"03-Patrimônio Líquido"				,;
				 "04-Conta de Resultado"				,"05-Conta de Compensação"				,;
				 "09-Outras"}
aPHelpEsp :=	{"Indica a natureza da conta contábil,"	," conforme as opções abaixo. Será uti-",;
				 "lizado no SPED Contábil."				,"01-Conta do Ativo"					,;
				 "02-Conta do Passivo"					,"03-Patrimônio Líquido"				,;
				 "04-Conta de Resultado"				,"05-Conta de Compensação"				,;
				 "09-Outras"}

PutHelp("PCT1_NTSPED",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)


aPHelpPor :=	{"Informar o Código do Participante. "  ,"Na maioria dos casos este código não" ,;
                 "será necessário, mas há situações  "  ,"específicas que o exigem no Lançamen-",;
                 "to Contábil."                         ,"Será utilizado no SPED Contábil"      }
aPHelpEng :=	{"Informar o Código do Participante. "  ,"Na maioria dos casos este código não" ,;
                 "será necessário, mas há situações  "  ,"específicas que o exigem no Lançamen-",;
                 "to Contábil."                         ,"Será utilizado no SPED Contábil"      }
aPHelpEsp :=	{"Informar o Código do Participante. "  ,"Na maioria dos casos este código não" ,;
                 "será necessário, mas há situações  "  ,"específicas que o exigem no Lançamen-",;
                 "to Contábil."                         ,"Será utilizado no SPED Contábil"      }

PutHelp("PCT2_CODPAR",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)
             

aPHelpPor :=	{"Informar o Código do Participante. "  ,"Na maioria dos casos este código não" ,;
                 "será necessário, mas há situações  "  ,"específicas que o exigem no Lançamen-",;
                 "to Contábil."                         ,"Será utilizado no SPED Contábil."     }
aPHelpEng :=	{"Informar o Código do Participante. "  ,"Na maioria dos casos este código não" ,;
                 "será necessário, mas há situações  "  ,"específicas que o exigem no Lançamen-",;
                 "to Contábil."                         ,"Será utilizado no SPED Contábil."     }
aPHelpEsp :=	{"Informar o Código do Participante. "  ,"Na maioria dos casos este código não" ,;
                 "será necessário, mas há situações  "  ,"específicas que o exigem no Lançamen-",;
                 "to Contábil."                         ,"Será utilizado no SPED Contábil."     }

PutHelp("PCT5_CODPAR",aPHelpPor,aPHelpEng,aPHelpEsp,.T.)

cTexto := "Tabelas atualizadas : " + cAlias + Chr(13) + Chr(10) + cTexto

Return cTexto                               


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX2    ³ Autor ³TOTVS SA.              ³ Data ³21/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTRL0002                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome
Local lGrava := .T.

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME"					,"X2_NOMESPA"						,"X2_NOMEENG"		,"X2_ROTINA" ,"X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd(aSX2, {"CV7","\DATA\"	,"CV7990","Flag de AtualizaşÒo de Saldos"	,"Flag de Actualizacion de Saldo"	,"Balance update flag"			,"","E",0,"","CV7_FILIAL+CV7_MOEDA+CV7_TPSALD"				,"S"})
aAdd(aSX2, {"CV8","\DATA\"	,"CV8990","Log de Processamento	"			,"Log de Procesamiento"				,"Processing log"				,"","E",0,"",""												,"S"})
aAdd(aSX2, {"CV9","\DATA\"	,"CV9990","Historico de Rateios Off-Line"	,"Historial de prorrat.Off-Line"	,"Off-Line Proration History"	,"","E",0,"","CV9_FILIAL+CV9_RATEIO+CV9_REVISA+CV9_SEQUEN"	,"S"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim dasTabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !AliasIndic("CVB")
	aAdd(aSX2, {"CVB","\DATA\"	,"CVB990","Dados do contabilista"			,"Datos del contador"				,"Bookkeeper info"	   				,"","C",0,"","CVB_FILIAL+CVB_CODCTB"						,"S"})
EndIf
If !AliasIndic("CVC")
	aAdd(aSX2, {"CVC","\DATA\"	,"CVC990","Cadastro de Participantes"		,"Archivo de participantes"			,"Participant file"	   				,"","C",0,"","CVC_FILIAL+CVC_CODPAR"						,"S"})
EndIf

aAdd(aSX2, {"CVD","\DATA\"	,"CVD990","Plano de Contas Ref."			,"Plan de Cuentas Ref"	   			,"Accounts Plan File" 				,"","C",0,"","CVD_FILIAL+CVD_CONTA+CVD_ENTREF+CVD_CTAREF+CVD_CUSTO"	,"S"})
Aadd(aSX2, {"CVN","\DATA\"	,"CVN990","Cadastro de Plando Referencial" 	,"Cadastro de Plando Referencial"	,"Cadastro de Plando Referencial"  	,"","C",0,"","CVN_FILIAL+CVN_CODPLA+CVN_LINHA"           	,"S"})

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("AF8")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		lGrava := !dbSeek(aSX2[i,1])
		lSX2	:= .T.
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+"/"
		EndIf
		RecLock("SX2",lGrava)
		For j:=1 To Len(aSX2[i])
			If FieldPos(aEstrut[j]) > 0
				FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
			EndIf
		Next j
		SX2->X2_PATH 	 := cPath
		SX2->X2_ARQUIVO := aSX2[i,1]+cNome
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionario de Arquivos...") 
	EndIf
Next i

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSIX    ³ Autor ³TOTVS SA.              ³ Data ³21/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTRL0002                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSIX()

Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.
Local cDelInd   := ''        	

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aadd(aSIX,{"CT2","A","CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_SEQLAN+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC+CT2_SEQHIS";
																			,"Data Lcto + Numero Lote + Sub Lote + Numero Doc + Seq Auxiliar + Empre";
																																,"Fch.Asiento + Numero Lote + Sublote + Numero Doc + Sec Auxiliar + Empr";
																																									,"Entry Date + Lot Number + Sublot + Doc Number + Auxil.Seq. + Orig.Comp";
																																																			,"S"	,"",""			,"S"})

Aadd(aSIX,{"CV3","2","CV3_FILIAL+CV3_RECDES"								,"Reg.Destino"										,"Reg. Destino"						,"Target Reg."							,"S"	,"","CV3RECDES"	,"S"})

Aadd(aSIX,{"CV7","1","CV7_FILIAL+CV7_MOEDA+CV7_TPSALD"						,"Moeda + Tipo Saldo"								,"Moneda + Tipo Saldo"				,"Currency + Balance type"				,"S"	,"",""			,"S"})

Aadd(aSIX,{"CV8","2","CV8_FILIAL+CV8_PROC+CV8_USER+DTOS(CV8_DATA)+CV8_HORA"	,"Processo + Usuario + Data + Hora"					,"Proceso + Usuario + Fecha + Hora"	,"Process + User + Date + Occur.Time"	,"S"	,"",""			,"S"})
Aadd(aSIX,{"CV8","3","CV8_FILIAL+CV8_USER+DTOS(CV8_DATA)+CV8_HORA"			,"Usuario + Data + Hora"							,"Usuario + Fecha + Hora"			,"User + Date + Occur.Time"				,"S"	,"",""			,"S"})

Aadd(aSIX,{"CV9","1","CV9_FILIAL+CV9_RATEIO+CV9_REVISA+CV9_SEQUEN"			,"Cod. Rateio + Revisao + Sequencial"				,"+ Revision + Secuencial"			,"+ Revision + Sequential"				,"S"	,"",""			,"S"})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim dasTabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aadd(aSIX,{"CVB","1","CVB_FILIAL+CVB_CODCTB"						,"Codigo do Contabilista"	,"Codigo do Contabilista"	,"Acct. Code"					,"S","","",	"S"})
Aadd(aSIX,{"CVB","2","CVB_FILIAL+CVB_CGC"							,"CNPJ"						,"CNPJ"						,"CNPJ"							,"S","","",	"S"})
Aadd(aSIX,{"CVB","3","CVB_FILIAL+CVB_CPF"							,"CPF"						,"CPF"						,"CPF"		   					,"S","","",	"S"})

Aadd(aSIX,{"CVC","1","CVC_FILIAL+CVC_CODPAR"						,"Codigo do Participante"	,"Codigo do Participante"	,"Participant"					,"S","","",	"S"})
Aadd(aSIX,{"CVC","2","CVC_FILIAL+CVC_CGC"							,"CNPJ/CPF"					,"CNPJ/CPF"					,"CNPJ/CPF"						,"S","","",	"S"})

Aadd(aSIX,{"CVD","1","CVD_FILIAL+CVD_CONTA+CVD_ENTREF+CVD_CTAREF+CVD_CUSTO"	,"Cod Conta+Entidade+Conta Ref.+Cod C.Custo"	,"Cuenta+Entidad+Cuenta Ref+Cod C.Custo","Account+Entity+Account Ref.+Cod C.Custo"	,"S","","",	"S"})
Aadd(aSIX,{"CVD","2","CVD_FILIAL+CVD_CODPLA+CVD_CTAREF"				,"Plano Ref. + Conta Ref"	,"Plano Ref. + Conta Ref"	,"Plano Ref. + Conta Ref"		,"S","",""		})

// Indices do CVN
Aadd(aSIX,{	"CVN","1","CVN_FILIAL+CVN_CODPLA+CVN_LINHA"				,"Plano Ref. + Linha"		,"Plano Ref. + Linha"		,"Plano Ref. + Linha"			,"S","",""})
Aadd(aSIX,{	"CVN","2","CVN_FILIAL+CVN_CODPLA+CVN_CTAREF"			,"Plano Ref + Conta Ref"	,"Plano Ref + Conta Ref"	,"Plano Ref + Conta Ref"		,"S","",""})

		
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
				#IFDEF TOP
					TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
				#ELSE
					cDelInd += aSix[i,1]+"/"
				#ENDIF
			Endif	
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Indices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf
If !Empty(cDelInd)
	cTexto += "Apague os indices das tabelas: "+cDelInd+CHR(13)+CHR(10)
EndIf

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX9    ³ Autor ³TOTVS SA.              ³ Data ³21/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX9                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTRL0002                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSX9()

Local cTexto    := ''
Local aSX9      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local lDelInd   := .F.
Local cDelInd   := ''        	

aEstrut:= {"X9_DOM","X9_IDENT"	,"X9_CDOM"	,"X9_EXPDOM"			,"X9_EXPCDOM"				,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM"	,"X9_CONDSQL"  							,"X9_USEFIL"	,"X9_ENABLE"	}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aadd(aSX9,{"CT1"	,"011"		,"SCY"		,"CT1_CONTA" 			,"CY_CONTA"	 				,"S"		,"1"		,"N"			,""		   								,"S"			,"S"			})
Aadd(aSX9,{"CT1"	,"028"		,"VE4"		,"CT1_CONTA" 			,"VE4_CTACTB"				,"S"		,"1"		,"N"			,"#VE4_CTACTB<>'                    '"	,"S"			,"S"			})

Aadd(aSX9,{"CTD"	,"011"		,"SCY"		,"CTD_ITEM"	 			,"CY_ITEMCTA"				,"S"		,"1"		,"N"			,""										,"S"			,"S"			})
Aadd(aSX9,{"CTD"	,"018"		,"AK2"		,"CTD_ITEM"	   			,"AK2_ITCTB"				,"S"		,"1"		,"N"			,""										,"S"			,"S"			})

Aadd(aSX9,{"CTG"	,"001"		,"CV1"		,"CTG_CALEND+CTG_PERIOD","CV1_CALEND+CV1_PERIOD"	,"S"		,"1"		,"N"			,""										,"S"			,"S"			})

Aadd(aSX9,{"CTH"	,"004"		,"AK2"		,"CTH_CLVL"	   			,"AK2_CLVLR"				,"S"		,"1"		,"N"			,""										,"S"			,"S"			})
Aadd(aSX9,{"CTH"	,"006"		,"SCY"		,"CTH_CLVL"	 			,"CY_CLVL"					,"S"		,"1"		,"N"			,""										,"S"			,"S"			})

Aadd(aSX9,{"CTQ"	,"001"		,"CV9"		,"CTQ_RATEIO"  			,"CV9_RATEIO"				,"S"		,"1"		,"N"			,""										,"S"			,"S"			})

Aadd(aSX9,{"CTT"	,"003"		,"AK2"		,"CTT_CUSTO"  			,"AK2_CC"					,"S"		,"1"		,"N"			,""										,"S"			,"S"			})
Aadd(aSX9,{"CTT"	,"017"		,"RC1"		,"CTT_CUSTO"  			,"RC1_CC"					,"S"		,"1"		,"N"			,"#RC1_CC    <>'zzzzzzzzz'"				,"S"			,"S"			})
Aadd(aSX9,{"CTT"	,"020"		,"REP"		,"CTT_CUSTO"  			,"REP_CC"					,"S"		,"1"		,"N"			,""										,"N"			,"S"			})
Aadd(aSX9,{"CTT"	,"021"		,"SCY"		,"CTT_CUSTO"  			,"CY_CC"					,"S"		,"1"		,"N"			,""										,"S"			,"S"			})
Aadd(aSX9,{"CTT"	,"083"		,"TOH"		,"CTT_CUSTO"  			,"TOH_CC"					,"S"		,"1"		,"N"			,""										,"S"			,"S"			})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim dasTabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aadd(aSX9,{"SRA"	,"001"		,"CVC"		,"RA_MAT"  	 			,"CVC_NUMRA" 				,"S"		,"1"		,"N"			,""										,"S"			,"S"			})
		
ProcRegua(Len(aSX9))

dbSelectArea("SX9")
SX9->(DbSetOrder(2))	

For i:= 1 To Len(aSX9)
	If !Empty(aSX9[i,1])
		If !MsSeek(aSX9[i,1]+aSX9[i,2])
			RecLock("SX9",.T.)
			lDelInd := .F.
		Else
			RecLock("SX9",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		
		For j:=1 To Len(aSX9[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aSX9[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		If lDelInd
			#IFDEF TOP
				TcInternal(60,RetSqlName(aSX9[i,1]) + "|" + RetSqlName(aSX9[i,1]) + aSX9[i,2]) //Exclui sem precisar baixar o TOP
			#ELSE
				cDelInd += aSX9[i,1]+"/"
			#ENDIF
		Endif
		
		IncProc("Atualizando SX9...")
	EndIf
Next i

cTexto += "SX9 atualizado  : X9_CDOM = CVC"+CHR(13)+CHR(10)
If !Empty(cDelInd)
	cTexto += "Apague os indices da tabela: SX9"+CHR(13)+CHR(10)
EndIf

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ AtuSXB    ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 20/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTRL0002                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSXB()
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM

Local aSXB    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local cTexto  := ''
Local cAlias  := ''
Local lSXB    := .F.
Local lGrava  := .T.

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd(aSXB,{"CTD001"	,"1","01","DB"	,"Item Contabil"  		,"Item Contable"		,"Accounting Item"		,"CTD"							})
aAdd(aSXB,{"CTD001"	,"2","01","01"	,"Codigo"		 		,"Codigo"				,"Code"					,""					 			})
aAdd(aSXB,{"CTD001"	,"2","02","04"	,"Descricao"	 		,"Descripcion"			,"Description"			,""								})
aAdd(aSXB,{"CTD001"	,"2","03","03"	,"Cod. Reduzido"		,"Cod. Reducido"		,"Reduced Code"			,""								})
aAdd(aSXB,{"CTD001"	,"3","01","01"	,"Cadastra Novo" 		,"Registra Nuevo"		,"Add New"				,"01"							})
aAdd(aSXB,{"CTD001"	,"4","01","01"	,"Codigo"		 		,"Codigo"				,"Code"					,"CTD_ITEM"						})
aAdd(aSXB,{"CTD001"	,"4","01","02"	,"Descricao"	 		,"Descripcion"			,"Description"			,"CTD_DESC01"					})
aAdd(aSXB,{"CTD001"	,"4","02","01"	,"Descricao"	 		,"Descripcion" 			,"Description"			,"CTD_DESC01"					})
aAdd(aSXB,{"CTD001"	,"4","02","02"	,"Codigo"				,"Codigo"				,"Code"					,"CTD_ITEM"						})
aAdd(aSXB,{"CTD001"	,"4","03","01"	,"Cod. Reduzido" 		,"Cod. Reducido"		,"Reduced Code"			,"CTD_RES"						})
aAdd(aSXB,{"CTD001"	,"4","03","02"	,"Descricao"	 		,"Descripcion"			,"Description"			,"CTD_DESC01"					})
aAdd(aSXB,{"CTD001"	,"5","01",""	,""				 		,""						,""						,'"'+'RTrim(CTD->CTD_ITEM)'+'"'	})

aAdd(aSXB,{"CTH001"	,"1","01","DB"	,"Classe Valor"	 		,"Clase Valor"			,"Value Class"			,"CTH"							})
aAdd(aSXB,{"CTH001"	,"2","01","01"	,"Codigo"		 		,"Codigo"				,"Code"					,""	   							})
aAdd(aSXB,{"CTH001"	,"2","02","04"	,"Descricao"	 		,"Descripcion"			,"Description"			,""								})
aAdd(aSXB,{"CTH001"	,"2","03","03"	,"Cod. Reduzido" 		,"Cod. Reducido"		,"Reduced Code"			,""		  						})
aAdd(aSXB,{"CTH001"	,"3","01","01"	,"Cadastra Novo" 		,"Registra Nuevo"		,"Add New"				,"01"							})
aAdd(aSXB,{"CTH001"	,"4","01","01"	,"Codigo"		 		,"Codigo"				,"Code"					,"CTH_CLVL"						})
aAdd(aSXB,{"CTH001"	,"4","01","02"	,"Descricao"  			,"Descripcion"			,"Description"			,"CTH_DESC01"					})
aAdd(aSXB,{"CTH001"	,"4","02","01"	,"Descricao"			,"Descripcion"			,"Description"			,"CTH_DESC01"					})
aAdd(aSXB,{"CTH001"	,"4","02","02"	,"Codigo"  	   			,"Codigo"				,"Code"					,"CTH_CLVL"						})
aAdd(aSXB,{"CTH001"	,"4","03","01"	,"Cod. Reduzido" 		,"Cod. Reducido"		,"Reduced Code"			,"CTH_RES"						})
aAdd(aSXB,{"CTH001"	,"4","03","02"	,"Descricao"			,"Descripcion"			,"Description"			,"CTH_DESC01"					})
aAdd(aSXB,{"CTH001"	,"5","01",""	,""			   			,""						,""						,'"'+'RTrim(CTH->CTH_CLVL)'+'"'	})

aAdd(aSXB,{"CTT001"	,"1","01","DB"	,"Centro Custo"	 		,"Centro Costo"			,"Cost Center"			,"CTT"							})
aAdd(aSXB,{"CTT001"	,"2","01","01"	,"Codigo"				,"Codigo"				,"Code"					,""								})
aAdd(aSXB,{"CTT001"	,"2","02","04"	,"Descricao"			,"Descripcion"			,"Description"			,""								})
aAdd(aSXB,{"CTT001"	,"2","03","03"	,"Cod. Reduzido" 		,"Cod. Reducido"		,"Reduced Code"			,""								})
aAdd(aSXB,{"CTT001"	,"3","01","01"	,"Cadastra Novo"  		,"Registra Nuevo"		,"Add New"				,"#CtbA030Inc"					})
aAdd(aSXB,{"CTT001"	,"4","01","01"	,"Codigo"				,"Codigo"				,"Code"					,"CTT_CUSTO"					})
aAdd(aSXB,{"CTT001"	,"4","01","02"	,"Descricao"			,"Descripcion"			,"Description"			,"CTT_DESC01"					})
aAdd(aSXB,{"CTT001"	,"4","02","01"	,"Descricao"			,"Descripcion"			,"Description"	  		,"CTT_DESC01"					})
aAdd(aSXB,{"CTT001"	,"4","02","02"	,"Codigo"				,"Codigo"				,"Code"					,"CTT_CUSTO"					})
aAdd(aSXB,{"CTT001"	,"4","03","01"	,"Cod. Reduzido"		,"Cod. Reducido"		,"Reduced Code"			,"CTT_RES"						})
aAdd(aSXB,{"CTT001"	,"4","03","02"	,"Descricao"			,"Descripcion"			,"Description"			,"CTT_DESC01"					})
aAdd(aSXB,{"CTT001"	,"5","01",""	,""				  		,""						,""						,"'+RTrim(CTT->CTT_CUSTO)+'"	})

aAdd(aSXB,{"CTTFSB"	,"1","01","RE"	,"Contatos no Assunto"	,"Contactos en Asunto"	,"Contacts in Subject"	,"SX5"							})
aAdd(aSXB,{"CTTFSB"	,"2","01","01"	,""						,""						,""						,"GVA008Cpad(M->FSB_CODCLI)"	})
aAdd(aSXB,{"CTTFSB"	,"5","01",""	,""						,""						,""						,"If(Empty(M->FSB_CODCLI),SU5->U5_CODCONT,AC8->AC8_CODCON)"})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim dasTabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Consulta para o Codigo de Relacionamento do Participante
aAdd(aSXB,{"016"	,"1","01","RE"	,"Relacionamento"		,"Relacionamento"		,"Relacionamento"		,"SX5"							})
aAdd(aSXB,{"016"	,"2","01","01"	,""              		,""              		,""              		,"a016TabRel()"					})
aAdd(aSXB,{"016"	,"5","01",""  	,""              		,""              		,""              		,"Ctb016Cons()"					})

// Consulta para o Codigo da "Situacao Especial" - utilizado na geracao do SPED Contabil
aAdd(aSXB,{"CTBSP1","1","01","RE","Situacao Esp. - SPED","Situacao Esp. - SPED","Situacao Esp. - SPED","SX5"})
aAdd(aSXB,{"CTBSP1","2","01","01",""                    ,""                    ,""                    ,"SitEsp()"})
aAdd(aSXB,{"CTBSP1","5","01",""  ,""                    ,""                    ,""                    ,"SitEspCons()"})

// Consulta para o Codigo de "Outras Inscricoes" - utilizado na geracao do SPED Contabil
aAdd(aSXB,{"CTBSP2","1","01","RE","Outras Inscr. - SPED","Outras Inscr. - SPED","Outras Inscr. - SPED","SX5"})
aAdd(aSXB,{"CTBSP2","2","01","01",""                    ,""                    ,""                    ,"OutraInscr()"})
aAdd(aSXB,{"CTBSP2","5","01",""  ,""                    ,""                    ,""                    ,"OutraInCons()"})

// Consulta para o Codigo de Participantes (CVC)
aAdd(aSXB,{"CVC","1","01","DB","Participantes","Participantes","Participantes","CVC" })
aAdd(aSXB,{"CVC","2","01","01","Codigo"       ,"Codigo"       ,"Code"         ,"" })
aAdd(aSXB,{"CVC","4","01","01","Descrição"    ,"Descripcion"  ,"Description"  ,"CVC_CODPAR" })
aAdd(aSXB,{"CVC","4","01","02",""             ,""             ,""             ,"CVC_NOME" })
aAdd(aSXB,{"CVC","5","01",""  ,""             ,""             ,""             ,"CVC->CVC_CODPAR" })

// Consulta para Planos Referenciais/Planos
aAdd(aSXB,{"CVN1","1","01","DB" ,"Grupos Planos Refer." ,"Grupos Planos Refer." ,"Grupos Planos Refer." ,"CVN"                                   } )
aAdd(aSXB,{"CVN1","2","01","01" ,"Plano Ref. + Linha"   ,"Plano Ref. + Linha"   ,"Plano Ref. + Linha"   ,""                                      } )
aAdd(aSXB,{"CVN1","4","01","01" ,"Plano Ref."           ,"Plano Ref."           ,"Plano Ref."           ,"CVN_CODPLA"                            } )
aAdd(aSXB,{"CVN1","4","01","02" ,"Descr.P.Ref."         ,"Descr.P.Ref."         ,"Descr.P.Ref."         ,"CVN_DSCPLA"                            } )
aAdd(aSXB,{"CVN1","5","01",""   ,""                     ,""                     ,""                     ,"CVN->CVN_CODPLA"                       } )
aAdd(aSXB,{"CVN1","6","01",""   ,""                     ,""                     ,""                     ,'Val( CVN->CVN_LINHA ) == 1'} )

// Consulta para Planos Referenciais/Itens do plano
aAdd(aSXB,{"CVN2","1","01","DB" ,"Contas Planos Refer."  ,"Contas Planos Refer."  ,"Contas Planos Refer."  ,"CVN"                                   } )
aAdd(aSXB,{"CVN2","2","01","02" ,"Plano Ref + Conta Ref","Plano Ref + Conta Ref","Plano Ref + Conta Ref",""                                      } )
aAdd(aSXB,{"CVN2","4","01","01" ,"Conta Ref."           ,"Conta Ref."           ,"Conta Ref."           ,"CVN_CTAREF"                            } )
aAdd(aSXB,{"CVN2","4","01","02" ,"Descr.C.Ref."         ,"Descr.C.Ref."         ,"Descr.C.Ref."         ,"CVN_DSCCTA"                            } )
aAdd(aSXB,{"CVN2","4","01","03" ,"Dt.Vig.Inic."         ,"Dt.Vig.Inic."         ,"Dt.Vig.Inic."         ,"CVN_DTVIGI"                            } )
aAdd(aSXB,{"CVN2","4","01","04" ,"Dt.Vig.Fim"           ,"Dt.Vig.Fim"           ,"Dt.Vig.Fim"           ,"CVN_DTVIGF"                            } )
aAdd(aSXB,{"CVN2","5","01",""   ,""                     ,""                     ,""                     ,"CVN->CVN_CTAREF"                       } )
aAdd(aSXB,{"CVN2","6","01",""   ,""                     ,""                     ,""                     ,"CVN->CVN_CODPLA = @#cCvdCodPla"        } )

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		lGrava := !dbSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		lSXB := .T.
		If !(aSXB[i,1]$cAlias)
			cAlias += aSXB[i,1]+"/"
		EndIf
		
		RecLock("SXB",lGrava)
		
		For j:=1 To Len(aSXB[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
			EndIf
		Next j
		
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Consultas Padroes...")
	EndIf
Next i

If lSXB
	cTexto := 'Consultas Padroes Atualizadas : '+cAlias+CHR(13)+CHR(10) //'Consultas Padroes Atualizadas : '
EndIf

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ AtuSX1    ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 20/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos SX1                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTRL0002                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSX1()
//				X1_GRUPO   X1_ORDEM   X1_PERGUNT X1_PERSPA X1_PERENG  X1_VARIAVL X1_TIPO    X1_TAMANHO X1_DECIMAL X1_PRESEL
//				X1_GSC     X1_VALID   X1_VAR01   X1_DEF01  X1_DEFSPA1 X1_DEFENG1 X1_CNT01   X1_VAR02   X1_DEF02
//				X1_DEFSPA2 X1_DEFENG2 X1_CNT02   X1_VAR03  X1_DEF03   X1_DEFSPA3 X1_DEFENG3 X1_CNT03   X1_VAR04   X1_DEF04
// 				X1_DEFSPA4 X1_DEFENG4 X1_CNT04   X1_VAR05  X1_DEF05   X1_DEFSPA5 X1_DEFENG5 X1_CNT05   X1_F3      X1_GRPSXG X1_PYME
Local aSX1    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local lSX1	  := .F.
Local cTexto  := ''
Local cGrupo1 := "CTBSP1"
Local cGrupo2 := "CTBSP2"
Local cGrupo3 := "CTBSP3"
Local cGrupo4 := "CTBSP4"
Local aHelpPor 	:= {}
Local nHelp
Local cKey

dbSelectArea("SX1")
If dbSeek(cGrupo1)
	cTexto += "Dicionario SX1 Já atualizado"+CHR(13)+CHR(10)
	Return cTexto
Endif	

aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL"	,;
            "X1_GSC"    ,"X1_VALID","X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02"  ,"X1_DEF02"  ,"X1_DEFSPA2"	,;
            "X1_DEFENG2","X1_CNT02","X1_VAR03"  ,"X1_DEF03" ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04"  ,"X1_DEF04"  ,"X1_DEFSPA4"	,;
            "X1_DEFENG4","X1_CNT04","X1_VAR05"  ,"X1_DEF05" ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3"     ,"X1_GRPSXG" ,"X1_PYME"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd(aSX1,{"CT381A","01","Data de referencia ?"	  		,"¿Fecha de referencia ?"			,"Reference Date ?"		   		,"MV_CH1","D",8		,0	,0	,"G",""					,"mv_par01",""					,""					,""					,"","",""					,""					,""					,"",""				,"","","","","","","","","","","","","","",""		,""	,"S"})
aAdd(aSX1,{"CT381A","02","Numero do Lote ?"		  		,"¿Numero del Lote ?"				,"Lot Number ?"			   		,"MV_CH2","C",6		,0	,0	,"G",""					,"mv_par02",""					,""					,""					,"","",""					,""					,""					,"",""				,"","","","","","","","","","","","","","",""		,""	,"S"})
aAdd(aSX1,{"CT381A","03","Numero do Sub-Lote ?"	  		,"¿Numero del Sublote ?"			,"Sublot Number ?"		   		,"MV_CH3","C",3		,0	,0	,"G",""					,"mv_par03",""					,""					,""					,"","",""					,""					,""					,"",""				,"","","","","","","","","","","","","","",""		,""	,"S"})
aAdd(aSX1,{"CT381A","04","Numero do Documento ?"  		,"¿Numero del Documento ?"			,"Document Number ?"	   		,"MV_CH4","C",6		,0	,0	,"G",""					,"mv_par04",""					,""					,""					,"","",""					,""					,""					,"",""				,"","","","","","","","","","","","","","",""		,""	,"S"})
aAdd(aSX1,{"CT381A","05","Cod. Historico Padrao ?" 		,"¿Cod. Historial Estandar ?"		,"Standard History Code ?" 		,"MV_CH5","C",3		,0	,0	,"G",""					,"mv_par05",""					,""					,""					,"","",""					,""					,""					,"",""				,"","","","","","","","","","","","","","","CT8"	,""	,"S"})
aAdd(aSX1,{"CT381A","06","Da conta ?"			  		,"¿De cuenta ?"						,"From Account ?"		  		,"MV_CH6","C",20	,0	,0	,"G",""					,"mv_par06",""					,""					,""					,"","",""					,""					,""					,"",""				,"","","","","","","","","","","","","","","CT1"	,"003"	,"S"})
aAdd(aSX1,{"CT381A","07","Ate a conta ?"		 		,"¿A cuenta ?"						,"To account ?"		   	  		,"MV_CH7","C",20	,0	,0	,"G",""					,"mv_par07",""					,""					,""					,"","",""					,""					,""					,"",""				,"","","","","","","","","","","","","","","CT1"	,"003"	,"S"})
aAdd(aSX1,{"CT381A","08","Moeda base ?"			  		,"¿Moneda base ?"					,"Currency basis ?"		  		,"MV_CH8","C",2		,0	,0	,"G",""					,"mv_par08",""					,""					,""					,"","",""					,""					,""					,"",""				,"","","","","","","","","","","","","","","CTO"	,""	,"S"})
aAdd(aSX1,{"CT381A","09","Tipo de saldo ?"		  		,"¿Tipo de saldo ?"					,"Balance type ?"		  		,"MV_CH9","C",1		,0	,0	,"G",""					,"mv_par09",""					,""					,""					,"","",""					,""					,""					,"",""				,"","","","","","","","","","","","","","","SLD"	,""	,"S"})
aAdd(aSX1,{"CT381A","10","Desmembra lancamento ?"		,"¿Desglosa asiento ?"				,"Split entry ?"		  		,"MV_CHA","N",1		,0	,0	,"C",""					,"mv_par10","Sim"				,"Si"				,"Yes"				,"","","Näo"				,"No"				,"No"				,"",""				,"","","","","","","","","","","","","","",""		,""	,"S"})
aAdd(aSX1,{"CT381A","11","Considera criterio ?"	  		,"¿Considera criterio ?"			,"Consider criterion ?"	   		,"MV_CHB","N",1		,0	,0	,"C",""					,"mv_par11","Moeda"				,"Moneda"			,"Currency"	   		,"","","Plano de contas"	,"Plan de cuentas"	,"Chart of Acc."	,"",""				,"","","","","","","","","","","","","","",""		,""	,"S"})
aAdd(aSX1,{"CT381A","12","Taxa informada ?"		  		,"¿Tasa informada ?"				,"Rate informed ?"		  		,"MV_CHC","N",8		,4	,0	,"G",""					,"mv_par12",""					,""					,""			   		,"","",""					,""					,""					,"",""				,"","","","","","","","","","","","","","",""		,""	,""	})

aAdd(aSX1,{"CTA450","01","O que deseja fazer ?"			,"¿Que desea hacer ?"				,"What to do ?"					,"MV_CH1","N",1		,0	,1	,"C","!Empty(mv_par01)"	,"mv_par01","Importar Modelo"	,"Importar Modelo"	,"Import Model"		,"","","Ver/Alterar"		,"Ver/Modificar"	,"View/Edit"		,"","Excluir Visao"	,"","","","","","","","","","","","","","","",""		,"S"})
aAdd(aSX1,{"CTA450","02","Codigo da Visao Gerencial ?"	,"¿Cod. de la Vision de Gestion"	,"Managerial View Code ?"		,"MV_CH2","C",3		,0	,0	,"G","!Empty(mv_par02)"	,"mv_par02",""					,""					,""					,"","",""					,""					,""					,"",""				,"","","","","","","","","","","","","","","CTS"	,""	,"S"})

                                                                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim dasTabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Grupo CTBSP1 - utilizado na geracao do SPED Contabil - funcao SPEDCTB()
// Perguntas substituidas por parambox na rotina CTBPerEsc no fonte SPEDCTB.prw

// Grupo CTBSP2 - utilizado na geracao do SPED Contabil - funcao SPEDCTB_RA()
aAdd(aSX1,{cGrupo2,"01", "Tipo Escrituracao ?"          , "Tipo Escrituracao ?"          , "Tipo Escrituracao ?"          , "mv_ch1","N", 1,0,0,"C",""             ,"mv_par01","Sem Centraliz.","Sem Centraliz.","Sem Centraliz.","","","Com Centraliz.","Com Centraliz.","Com Centraliz.","","","","","","","","","","","","","","","","","","","S"})
aAdd(aSX1,{cGrupo2,"02", "Situacao Especial ?"          , "Situacao Especial ?"          , "Situacao Especial ?"          , "mv_ch2","C", 1,0,0,"G","ExistSitEsp(M->MV_PAR02)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","CTBSP1","","S"})
aAdd(aSX1,{cGrupo2,"03", "Numero do Livro Geral ?"      , "Numero do Livro Geral ?"      , "Numero do Livro Geral ?"      , "mv_ch3","N", 4,0,0,"G",""             ,"mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""      ,"","S"})
aAdd(aSX1,{cGrupo2,"04", "Numero do Livro Auxiliar ?"   , "Numero do Livro Auxiliar ?"   , "Numero do Livro Auxiliar ?"   , "mv_ch4","N", 4,0,0,"G",""             ,"mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""      ,"","S"})
aAdd(aSX1,{cGrupo2,"05", "Natureza do Livro Auxiliar ?" , "Natureza do Livro Auxiliar ?" , "Natureza do Livro Auxiliar?"  , "mv_ch5","C",80,0,0,"G",""             ,"mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",""      ,"","S"})
aAdd(aSX1,{cGrupo2,"06", "Periodo Inicial de Lcto ?"    , "Periodo Inicial de Lcto ?"    , "Periodo Inicial de Lcto ?"    , "mv_ch6","D", 8,0,0,"G",""             ,"mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",""      ,"","S"})
aAdd(aSX1,{cGrupo2,"07", "Periodo Final de Lcto ?"      , "Periodo Final de Lcto ?"      , "Periodo Final de Lcto ?"      , "mv_ch7","D", 8,0,0,"G",""             ,"mv_par07","","","","","","","","","","","","","","","","","","","","","","","","",""      ,"","S"})
aAdd(aSX1,{cGrupo2,"08", "Razao Auxiliar Config ?"      , "Razao Auxiliar Config ?"      , "Razao Auxiliar Config ?"      , "mv_ch8","C",99,0,0,"G",""             ,"mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",""      ,"","S"})

// Grupo CTBSP3 - utilizado na geracao do SPED Contabil - funcao SPEDCTB_TXT()
// Perguntas substituidas por parambox na rotina CTBPerTXT no fonte SPEDCTB.prw

// Grupo CTBSP4 - utilizado na geracao do SPED Contabil - funcao SPEDCTB_LA()
aAdd(aSX1,{cGrupo4,"01", "Data Inicial ?"               , "Data Inicial das informaces ?", "Data Inicial das informaces ?", "mv_ch1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""      ,"","S"})
aAdd(aSX1,{cGrupo4,"02", "Data Final ?"                 , "Data Final das informaces ?"  , "Data Final das informaces ?"  , "mv_ch2","D", 8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""      ,"","S"})
aAdd(aSX1,{cGrupo4,"03", "Entidade ?"                   , "Entidade ?"                   , "Entidade ?"                   , "mv_ch3","N", 1,0,0,"C","","mv_par03","Cliente","Cliente","Cliente","3","","Fornecedor","Fornecedor","Fornecedor","","","Ambos","Ambos","Ambos","","","","","","","","","","","","","","S"})
aAdd(aSX1,{cGrupo4,"04", "Data Conversao Moeda ?"       , "Data Conversao Moeda ?"       , "Data Conversao Moeda ?"       , "mv_ch4","N", 1,0,0,"C","","mv_par04","Data Geracao","Data Geracao","Data Geracao","1","","Data Base","Data Base","Data Base","","","Vencimento","Vencimento","Vencimento","","","Final Periodo","Final Periodo","Final Periodo","","","","","","","","","S"})
aAdd(aSX1,{cGrupo4,"05", "Arquivo de Destino ?"         , "Arquivo de Destino ?"         , "Arquivo de Destino ?"         , "mv_ch5","C",30,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",""      ,"","S"})
aAdd(aSX1,{cGrupo4,"06", "Diretorio ?"                  , "Diretorio ?"                  , "Diretorio ?"                  , "mv_ch6","C",60,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",""      ,"","S"})


ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !Empty(aSX1[i][1])
		If !dbSeek(aSX1[i,1]+aSX1[i,2])
			lSX1 := .T.
			RecLock("SX1",.T.)
			
			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Perguntas (SX1)...")
		EndIf
	EndIf
Next i


//
// Gerando o Help das Perguntas do grupo  (utilizado em SPEDCTB())
//
aHelpPor := {}

// Pergunta 01
Aadd( aHelpPor,{	"Informe se há ou não Centralização de"		, "escrituração." } )

// Pergunta 02
Aadd( aHelpPor,{	"Indique a Situação Especial, conforme as"	, " seguintes opções:"  ,;
					"Z-Normal"									, "0-Abertura"			,;
					"1-Cisão"									, "2-Fusão"				,;
					"3-Incorporação"							, "4-Extinção"   		,;
	                "Utilize <F3> para escolher." } )

// Pergunta 03
Aadd( aHelpPor,{	"Informe se ha outras inscrições, "			, "conforme as seguintes opções: "			,;
					"00-Não há"									, "01-Banco Central do Brasil/BACEN"		,;
					"02-Superint. de Seguros Privados/SUSEP"	, "03-Comissão de Valores Mobiliários/CVM"	,;
					"04-Secret. de Previdência complementar"	, "Utilize <F3> para escolher."	} )

// Pergunta 04
Aadd( aHelpPor,{	"Informe a descricao da outra inscrição. " } )

// Pergunta 05
Aadd( aHelpPor,{	"Informe o código da moeda na qual deseja"	, "gerar a escrituração contábil.",;
                	"Utilize <F3> para escolher." } )

// Pergunta 06
Aadd( aHelpPor,{	"Informe se deverá registrar os Centros "	, "de Custo no lançamento contábil."} )

// Pergunta 07
Aadd( aHelpPor,{	"Informe o Calendário Contábil referente "	, "ao período dos lançamentos." } )

// Pergunta 08
Aadd( aHelpPor,{	"Informe a Data Inicial dos Lançamentos " 	, "Contábeis." } )

// Pergunta 09
Aadd( aHelpPor,{	"Informe a Data Final dos Lançamentos " 	, "Contábeis." } )

// Pergunta 10
Aadd( aHelpPor,{	"Número de Ordem do Instrumento de "		, "Escrituração." } )

// Pergunta 11
Aadd( aHelpPor,{	"Finalidade a que se destina o "			, "Instrumento de Escrituração."} )

// Pergunta 12
Aadd( aHelpPor,{	"Informe a data de Apuração de " 			, "Resultado, se houver." } )

// Pergunta 13
Aadd( aHelpPor,{	"Informe a Data Inicial para os "			, "Demonstrativos." } )

// Pergunta 14
Aadd( aHelpPor,{	"Informe a Data Final para os "				, "Demonstrativos." } )

// Pergunta 15
Aadd( aHelpPor,{	"Informe a Configuração de Livros " 		, "utilizada para o Balanço Patrimonial." } )

// Pergunta 16
Aadd( aHelpPor,{	"Informe a Configuração de Livros " 		, "utilizada para o Demonst. de Resultados. " } )

// Pergunta 17
Aadd( aHelpPor,{	"Arquivo do tipo RTF (Rich Text File) com " , "outras Demonstrações. " } )


For nHelp := 1 to Len( aHelpPor )
	cKey := "P."+cGrupo1+ StrZero(nHelp,2) + "."
	PutHelp(cKey,aHelpPor[nHelp],aHelpPor[nHelp],aHelpPor[nHelp],.T.)
Next


//
// Gerando o Help das Perguntas do grupo CTBSP2 (utilizado em SPEDCTB_RA())
//

aHelpPor := {}

// Pergunta 01
Aadd( aHelpPor,{	"Informe se há ou não Centralização de"		, "escrituração." } )

// Pergunta 02
Aadd( aHelpPor,{	"Indique a Situação Especial, conforme"		, "as seguintes opções:",;
					"Z-Normal"									, "0-Abertura"			,;
					"1-Cisão"									, "2-Fusão"				,;
					"3-Incorporação"							, "4-Extinção"   		,;
	                "Utilize <F3> para escolher." } )

// Pergunta 03
Aadd( aHelpPor,{	"Informe o número do Livro Geral. "	} )

// Pergunta 04
Aadd( aHelpPor,{	"Informe o número do Livro Auxiliar. "	} )

// Pergunta 05
Aadd( aHelpPor,{	"Finalidade a que se destina o "			, "Instrumento de Escrituração."} )

// Pergunta 06
Aadd( aHelpPor,{	"Informe a Data Inicial dos Lançamentos " 	, "Contábeis." } )

// Pergunta 07
Aadd( aHelpPor,{	"Informe a Data Final dos Lançamentos " 	, "Contábeis." } )

// Pergunta 08
Aadd( aHelpPor,{	"Arquivo do tipo TXT. Será utilizado na "	, "importação do livro Razao Auxiliar com ",;
					"layout parametrizável." } )


For nHelp := 1 to Len( aHelpPor )
	cKey := "P."+cGrupo2+ StrZero(nHelp,2) + "."
	PutHelp(cKey,aHelpPor[nHelp],aHelpPor[nHelp],aHelpPor[nHelp],.T.)
Next


//
// Gerando o Help das Perguntas do grupo CTBSP3 (utilizado em SPEDCTB_TXT())
//

aHelpPor := {}

// Pergunta 01                                                     1234567890123456789012345678901234567890
Aadd( aHelpPor,{	"Nome do arquivo de destino."				, "Se for informado apenas o nome do ar-"  ,;
                    "quivo (sem o diretório), ele será criado " , "no servidor. Para que este arquivo seja",;
                    "criado na unidade local, deve-se infor-"   , "mar o caminho (path) completo antes do" ,;
                    "seu nome. Exemplo: C:\Sped\Arquivo.txt" } )

// Pergunta 02
Aadd( aHelpPor,{	"Informe a Data Inicial dos Lançamentos "	, "Contábeis." } )

// Pergunta 03
Aadd( aHelpPor,{	"Informe a Data Final dos Lançamentos " 	, "Contábeis." } )

// Pergunta 04
Aadd( aHelpPor,{	"Número de Ordem do Instrumento de "		, "Escrituração." } )

// Pergunta 05
Aadd( aHelpPor,{	"Informe o indicador da forma de " 			, "Escrituração Contábil, conforme as "	,;
					"seguintes opções:"							, "G-Diário Geral"						,;
					"R-Diario Geral com escrituração auxiliar"	, "A-Diário Auxiliar"					,;
					"Z-Livro Auxiliar Parametrizável"	} )


For nHelp := 1 to Len( aHelpPor )
	cKey := "P."+cGrupo3+ StrZero(nHelp,2) + "."
	PutHelp(cKey,aHelpPor[nHelp],aHelpPor[nHelp],aHelpPor[nHelp],.T.)
Next


//
// Gerando o Help das Perguntas do grupo CTBSP4 (utilizado em SPEDCTB_LA())
//

aHelpPor := {}

// Pergunta 01       1234567890123456789012345678901234567890      1234567890123456789012345678901234567890
Aadd( aHelpPor,{	"Informe a Data Inicial das informações "	, "do Livro Auxiliar." } )

// Pergunta 02
Aadd( aHelpPor,{	"Informe a Data Final das informações do" 	, "Livro Auxiliar." } )

// Pergunta 03
Aadd( aHelpPor,{	"Indique se as informações serão de "		, "Contas a Receber, Contas a Pagar ou"    ,;
                	"Ambas."									, "1-Cliente (Contas a Receber)"           ,;
					"2-Fonecedor (Contas a Pagar)"        		, "3-Ambas" } )

// Pergunta 04       1234567890123456789012345678901234567890      1234567890123456789012345678901234567890
Aadd( aHelpPor,{	"Indique qual a data a ser utilizada na "   , "conversão de moeda para os títulos"     ,;
                	"a Pagar e/ou a Receber, conforme as "      , "seguintes opções:"                      ,;
                	"1-Data de Geração do Título"               , "2-Data Base do sistema"                 ,;
                	"3-Data de Vencimento do Título"            , "4-Data Final do Período (2º parâmetro)" } )

// Pergunta 05       1234567890123456789012345678901234567890      1234567890123456789012345678901234567890
Aadd( aHelpPor,{	"Informe o nome do arquivo (com extensão) " , "de destino, onde as informações "   ,;
                	"serão gravadas." } )

// Pergunta 06
Aadd( aHelpPor,{	"Informe o diretório onde o arquivo de "    , "destino será gravado. Ao final do nome" ,;
                	"do diretório, colocar o caracter '\' "		, "(barra). Exemplo: C:\SPED\Contabil\" } )

For nHelp := 1 to Len( aHelpPor )
	cKey := "P."+cGrupo4+ StrZero(nHelp,2) + "."
	PutHelp(cKey,aHelpPor[nHelp],aHelpPor[nHelp],aHelpPor[nHelp],.T.)
Next


If lSX1
	cTexto += "Perguntas (SX1) atualizadas"+CHR(13)+CHR(10) //'Consultas Padroes Atualizadas : '
EndIf

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ AtuSX6    ³ Autor ³ Renato F. Campos        ³ Data ³ 21/01/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTRL0002                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSX6()

Local cArea 	:= Alias( )
Local aEstrut
Local aSX6		:= {}
Local nX
Local cTexto	:= ""

DbSelectArea("SX6")
DbSetOrder(1)

aEstrut:=    {"X6_VAR","X6_TIPO","X6_CONTEUD","X6_CONTENG","X6_CONTSPA"	,"X6_DESCRIC"											,"X6_DESC1"												,"X6_DESC2"												,"X6_DSCSPA"											,"X6_DSCSPA1"										,"X6_DSCSPA2"									,"X6_DSCENG"											,"X6_DSCENG1"									,"X6_DSCENG2"									}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                                                                         
aAdd( aSX6 , {"MV_CTBAPLA"	,"C","1"		,"1"		,"1"	   		,"Indica se o SigaCTB ira limpar os flags de contabi"	,"lização (_LA/_DTLANC) ao excluir lançamentos."		,"1=Nao;2=Perguntar;3=Sim c/alertas;4=Sim s/ alertas"	,"Indica si el SigaCTB limpiara los flags de conta"		,"bilizacion (_LA/_DTLANC) al borrar asientos."		,"1=No;2=Pergunta;3-Si c/alertas;4=Si s/alertas","Indicates if SigaCTB will clear accounting flags"		,"(_LA/_DTLANC) when deleting entries. 1=No;"	,"2=Ask;3=Yes with alerts;4=Yes without alerts"	})
aAdd( aSX6 , {"MV_CTBDEST"	,"C","2"		,"2"		,"2"	 		,"Indica se os estornos de lançamentos poderão"			,"sofrer alteração de valores, contas, etc."			,"Conteudo : 1=Sim , 2=Nao"								,"Indica si las devoluciones de  asientos podran"		,"sufrir alteracion de valores, cuentas, etc."		,"Contenido : 1=Si , 2=No"						,"Indicates if the reversals of entries can be their"	,"values, accounts, etc,  modified."			,"Content : 1=Yes , 2=No."						})
aAdd( aSX6 , {"MV_CTBHRAT"	,"L",".F."		,".F."		,".F."	  		,"Habilita historico para rotina de Rateio Off-Line"	,""														,""														,"Habilita historial para rutina de Prorrat.Off-Line"	,""													,""												,"Enables the history for off-line proration routine"	,""												,""												})
aAdd( aSX6 , {"MV_CTBPAIS"	,"C","CHI"		,"CHI"		,"CHI"	  		,"Informe os códigos de país onde a contabilização é"	,"realizada por cliente ou fornecedor em vez de ent"	,"rada ou saída."										,"Informe los códigos de país donde la contabiliza"		,"cion es realizada por el cliente o proveedor en"	,"vez de entrada o salida."						,"Enter the codes of the countries where the"			,"accounting is executed by client or supplier"	,"instead of inflow or outflow."				})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim dasTabelas utilizadas para compatibilizacao do SPED com P8 R1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd( aSX6 , {"MV_CTBURL"	,"C","http://"	,"http://"	,"http://"	,"Parametro que indica qual o caminho a ser utilizado"	,"pelo SPED"										   		,""												  		,"Parametro que muestra cual es el camino a utilizar"	,"por los SPED"										,""												,"Parameter which indicates that the path to be "		,"used by SPED"			   						,""												})

For nX:=1 To Len(aSX6)

	If !( DbSeek( "  " + aSX6[nX,1]) )
		RecLock("SX6",.T.) 
		aEval(aEstrut, {|x,y| SX6->(FieldPut(FieldPos(x),aSX6[nX,y])) })
		MsUnlock()
		cTexto += "Criado parametro - " + aSx6[nX][1] + Chr(13) + Chr(10)
	Else
		cTexto += "O parametro "  + aSx6[nX][1] + " ja existe." + Chr(13) + Chr(10)
	EndIf

Next

DbSelectArea(cArea)

cTexto += 'Arquivo de parametros atualizado. '+ CHR(13) + CHR(10)

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ AtuSX5    ³ Autor ³ Alvaro Camillo Neto     ³ Data ³ 22/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSX5()
//  "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"

Local aSX5   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX5	 := .F.
Local cTexto := ""	

If (cPaisLoc == "BRA")
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
Else
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
EndIf

AADD(aSX5,{"  ","00","GP","TIPOS DE PLANO DE REFERENCIA"  	,"TIPOS DE PLANO DE REFERENCIA"  	,"TIPOS DE PLANO DE REFERENCIA"  })
AADD(aSX5,{"  ","GP","10","RECEITA"  ,"INGRESO"  ,"REVENUE"  })
AADD(aSX5,{"  ","GP","20","COSIF"    ,"COSIF"    ,"COSIF"    })
AADD(aSX5,{"  ","GP","30","SUSEP"    ,"SUSEP"    ,"SUSEP"    })
AADD(aSX5,{"  ","GP","99","OUTROS"   ,"OTROS"    ,"OTHER"    })

ProcRegua(Len(aSX5))

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])
    		
    		lSX5 := .T.
			RecLock("SX5",.T.)
			
			For j:=1 To Len(aSX5[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Tabelas...")
		EndIf
	EndIf
Next i

If lSX5
	cTexto := 'Arquivo de tabelas (SX5) atualizado.'+CRLF
EndIf

Return cTexto



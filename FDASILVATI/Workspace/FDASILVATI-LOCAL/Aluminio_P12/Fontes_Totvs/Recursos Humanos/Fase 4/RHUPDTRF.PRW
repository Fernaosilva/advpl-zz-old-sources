#include "protheus.ch"
#include "RHUPDTRF.CH"

// data da última atualização realizada
#define CMP_LAST_UPDATED "21/02/2008 "				// Indique aqui a data da ultima alteracao

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RHUpdTrf  ³ Autor ³ Silvia Taguti         ³ Data ³ 14.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao dos dicionarios - criacao do campo Processo    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RhUpdTrf  - Para execucao a partir do Remotew              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Natie       ³21/02/08³----- ³Atualizar SRE com cpos Depto e Posto      ³±±
±±³Erika       ³29/05/08³----- ³Ajuste nos indices da tabela SR8 para com ³±±
±±³            ³        ³      ³patibilizar dicionarios Mexico e R 1.2.   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Main Function RhUpdTrf()

cArqEmp := "SigaMat.Emp"
nModulo		:= 09
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

OpenSm0()
DbGoTop()

lHistorico 	:= MsgYesNo(OemToAnsi(STR0001) + CMP_LAST_UPDATED + OemToAnsi(STR0002), OemToAnsi(STR0003) ) //"Deseja efetuar a atualizacao do Dicionario v."
lEmpenho	:= .F.                                                                                        //"? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao !"
lAtuMnu		:= .F.                                                                                        //"Atencao"

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0004)													//"Atualizacao do Dicionario "	
	
ACTIVATE WINDOW oMainWnd;
			ON INIT  If(lHistorico,(Processa({|lEnd| RHUpdTran(@lEnd)},OemToAnsi(STR0005),OemToAnsi(STR0006),.F.) , oMainWnd:End()),oMainWnd:End()) //###"Processando"##"Aguarde , processando preparacao dos arquivos"



Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RhUpdTran    ³ Autor ³ Silvia Taguti         ³ Data ³14/05/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente Dicionarios de dados      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador de dicionarios                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RhUpdTran()

Local nOpca      := 0
Local cArqSx2    := "SX2" + SM0->M0_CODIGO + "0"
Local cIndSx2    := cArqSx2

PRIVATE cMessage
PRIVATE aArqUpd  := {}
PRIVATE aREOPEN  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Digite uma mensagem informativa para o usuario a respeito do que sera executado a seguir. Os  ³
//³ STR0002 e STR0003 foram reservados para isso                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011) + Chr(13) + OemToAnsi(STR0007) + Chr(13) + OemToAnsi(STR0008) + Chr(13) + OemToAnsi(STR0008) + Chr(13) + OemToAnsi(STR0010)//"¡ Atencao !"#"Esta rotina atualizara os dicionarios de dados"#"¡ No devem existir usuarios utilizando o sistema durante a atualizacao !"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ So continua se conseguir abrir o SX2 como exclusivo                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Aviso(OemToAnsi(STR0012) + CMP_LAST_UPDATED, cMens,{OemToAnsi(STR0013),OemToAnsi(STR0014)},3) == 1 //"Atualizacao de Dados v. "#"Ok"#"Cancela "
	Processa({|lEnd| UpdTran(@lEnd)},OemToAnsi(STR0015),OemToAnsi(STR0016),.F.)						//"Processando"#"Aguarde , processando preparacao dos arquivos"
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdTran   ³ Autor ³Generico               ³ Data ³ 14/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdTran(lEnd)

Local cTexto   := ""
Local cFile    := ""
Local nRecno   := 0
Local nCont    :=0
Local cMask    := STR0009 				//"Arquivo texto (*.TXT) |*.txt|"

ProcRegua(1)
IncProc(OemToAnsi(STR0017))					//"Verificando a integridade dos dicionarios..."

dbSelectArea("SM0")
dbGotop()
While !Eof()
	RpcSetType(2)
	nRecno := SM0->(Recno())
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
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
While !Eof()
		RpcSetType(2)
		nRecno := SM0->(Recno())
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		SM0->(DbGoTo(nRecno))
		cTexto += Replicate("-",128) + CHR(13) + CHR(10)
		cTexto += OemToAnsi(STR0018) + SM0->M0_CODIGO + OemToAnsi(STR0019) + SM0->M0_CODFIL + "-" + SM0->M0_NOME + CHR(13) + CHR(10) //"Empresa:"#" Filial: "
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o dicionario de dados     	                                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(OemToAnsi(STR0020))					//"Analisando Dicionario de Dados..."
		cTexto += UpdAtuSX3()
		
		__SetX31Mode(.F.)
		For nCont := 1 To Len(aArqUpd)
			IncProc(OemToAnsi(STR0021)+"["+aArqUpd[nCont]+"]")		//"Analisando estruturas. Espere..."
			If Select(aArqUpd[nCont])>0
				dbSelecTArea(aArqUpd[nCont])
				dbCloseArea()
			EndIf
			
			X31UpdTable(aArqUpd[nCont])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(OemToAnsi(STR0011),OemToAnsi(STR0022)+ aArqUpd[nCont] + OemToAnsi(STR0023),{OemToAnsi(STR0024)},2) //"¡ Atencao !""Ocorreu um erro desconhecido durante a atualizacao da tabela : "#". Verifique a integridade do dicionario e da tabela."#"Continuar"
				cTexto += OemToAnsi(STR0022)+aArqUpd[nCont] +CHR(13)+CHR(10)  //"Ocorreu um erro desconhecido durante a atualizacao da tabela : "
			EndIf
		Next nCont		
		
		IncProc(OemToAnsi(STR0029))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza tabelas relacionadas ao processo e SRE                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RhAtuTab()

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

cTexto := OemToAnsi(STR0025)+CHR(13)+CHR(10)+cTexto		//"Log. de atualizacao"
__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0026) From 3,0 to 340,417 PIXEL		//"Atualizacao concluida."
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL 
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTER

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdAtuSX3 ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function UpdAtuSX3()

Local aSX3   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local lSX3	 	:= .F.
Local cTexto 	:= ''
Local cAlias 	:= ''   
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local lUpdate	:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aEstrut := {"X3_ARQUIVO","X3_ORDEM"	,"X3_CAMPO"		,"X3_TIPO"	,"X3_TAMANHO","X3_DECIMAL"	,"X3_TITULO"	,"X3_TITSPA"	,"X3_TITENG"	,"X3_DESCRIC"				,"X3_DESCSPA"				,"X3_DESCENG"	,"X3_PICTURE","X3_VALID","X3_USADO"		  ,"X3_RELACAO"		,"X3_F3" ,"X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT"	,"X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"} 
aAdd(aSX3, {"SR8"       ,"45"      	,"R8_PROCES"	,"C"		,5 			,0				,"Cod Processo" ,"Cod.Proceso" ,"Proc.Code"   	,"Codigo do Processo"		 ,"Codigo del Proceso"	    ,"Process Code"		 ,"@!" 	,' '		,"€€€€€€€€€€€€€€ ","SRA->RA_PROCES "," "    ,1    		,"þÀ"        ,""       ,""          ,""          ,"S"        ,"V" 		,"" 		 	,"" 		,""        	,""			,""			,""				,""			,""		,""			,""			,""			,""			,""			,""})
aAdd(aSX3, {"SRK"       ,"29"		,"RK_PROCES"	,"C"		,5 			,0				,"Cod Processo" ,"Cod.Proceso" ,"Proc.Code"	 	,"Codigo do Processo"		 ,"Codigo del Proceso"	    ,"Process Code"		 ,"@!"	,' '		,"€€€€€€€€€€€€€€ ","SRA->RA_PROCES "," " 	,1    		,"þÀ"        ,""       ,""          ,""          ,"S"        ,"V" 		,"" 			,"" 		,""        	,""			,""			,""				,""			,""		,""			,""			,""			,""			,""			,""})
aAdd(aSX3, {"RCK"       ,"22"		,"RCK_PROCES"	,"C"   		,5 			,0				,"Cod Processo" ,"Cod.Proceso" ,"Proc.Code"	 	,"Codigo do Processo"		 ,"Codigo del Proceso"	    ,"Process Code"		 ,"@!" 	,' '		,"€€€€€€€€€€€€€€ ","SRA->RA_PROCES "," " 	,1    		,"þÀ"        ,""       ,""          ,""          ,"S"        ,"V" 		,"" 			,"" 		,""        	,""			,""			,""				,""			,""		,""			,""			,""			,""			,""			,""})
aAdd(aSX3, {"SRG"       ,"23"		,"RG_PROCES"	,"C"   		,5 			,0				,"Cod Processo" ,"Cod.Proceso" ,"Proc.Code"	 	,"Codigo do Processo"		 ,"Codigo del Proceso"	    ,"Process Code"		 ,"@!" 	,' '		,"€€€€€€€€€€€€€€ ","SRA->RA_PROCES "," " 	,1    		,"þÀ"        ,""       ,""          ,""          ,"S"        ,"V" 		,"" 			,"" 		,""        	,""			,""			,""				,""			,""		,""			,""			,""			,""			,""			,""})
aAdd(aSX3, {"SRH"       ,"31"		,"RH_PROCES"	,"C"   		,5 			,0				,"Cod Processo" ,"Cod.Proceso" ,"Proc.Code"	 	,"Codigo do Processo"		 ,"Codigo del Proceso"	    ,"Process Code"		 ,"@!" 	,' '		,"€€€€€€€€€€€€€€ ","SRA->RA_PROCES "," " 	,1   		,"þÀ"        ,""       ,""          ,""          ,"S"        ,"V" 		,"" 			,"" 		,""        	,""			,""			,""				,""			,""		,""			,""			,""			,""			,""			,""})
aAdd(aSX3, {"SRR"       ,"22"		,"RR_PROCES"	,"C"   		,5 			,0				,"Cod Processo" ,"Cod.Proceso" ,"Proc.Code"	 	,"Codigo do Processo"		 ,"Codigo del Proceso"	    ,"Process Code"		 ,"@!" 	,' '		,"€€€€€€€€€€€€€€ ","SRA->RA_PROCES "," " 	,1    		,"þÀ"        ,""       ,""          ,""          ,"S"        ,"V" 		,"" 			,"" 		,""        	,""			,""			,""				,""			,""		,""			,""			,""			,""			,""			,""})
aAdd(aSX3, {"SRE"       ,"19"		,"RE_PROCESD"	,"C"   		,5 			,0				,"Proc. Origem" ,"Proc.Origen" ,"Origin Code " 	,"Cod. Processo Origem "	 ,"Cod. Proceso Origen  "   ,"Origin Proc. Code" ,"@!" 	,' '		,"€€€€€€€€€€€€€€ ","               "," " 	,1    		,"þÀ"        ,""       ,""          ,""          ,"S"        ,"A" 		,"" 			,"" 		,""        	,""			,""			,""				,""			,""		,""			,""			,""			,""			,""			,""})
aAdd(aSX3, {"SRE"       ,"20"		,"RE_PROCESP"	,"C"   		,5 			,0				,"Proc.Destino" ,"Proc.Destino","Destiny Proc" 	,"Cod. Processo Destino "  	,"Cod. Proceso Destino"    ,"Destiny Proc.Code"	 ,"@!" ,' '			,"€€€€€€€€€€€€€€ ","               "," " 	,1    		,"þÀ"        ,""       ,""          ,""          ,"S"        ,"A" 		,"" 			,"" 		,""        	,""			,""			,""				,""			,""		,""			,""			,""			,""			,""			,""})
aAdd(aSX3, {"SRE"   	,"13"		,"RE_DEPTOD"	,"C"   		,9 			,0				,"Depto Origem" ,"Depto origen" ,"Depart.Orig." ,"Departamento Origem "		,"Departamento Origin  "  	,"Department Orig."	 ,"@!" ,""			,"€€€€€€€€€€€€€€ ","               ","SQB"  ,1    		,"†À"        ,""       ,""          ,""          ,"S"        ,"A" 		,"R" 			,"" 		,""        	,""			,""			,""				,""			,""		,""			,"022"		,""			,"S"		,""			,""}) 
aAdd(aSX3, {"SRE"   	,"14"		,"RE_DEPTOP"	,"C"   		,9 			,0				,"Depto Destino","Depto origen" ,"Depart.Dest." ,"Departamento Destino "	,"Departamento Destino "  	,"Department Orig."	 ,"@!" ,""			,"€€€€€€€€€€€€€€ ","               ","SQB"  ,1    		,"†À"        ,""       ,""          ,""          ,"S"        ,"A" 		,"R" 			,"" 		,""        	,""			,""			,""				,""			,""		,""			,"022"		,""			,"S"		,""			,""}) 
aAdd(aSX3, {"SRE"   	,"15"		,"RE_POSTOD"	,"C"   		,9 			,0				,"Posto Origem" ,"Pueto origen" ,"Pos.Orig.   " ,"Posto Origem        "		,"Puesto Origin        "  	,"                "	 ,"@!" ,""			,"€€€€€€€€€€€€€€ ","               ","RCL"  ,1    		,"†À"        ,""       ,""          ,""          ,"S"        ,"A" 		,"R" 			,"" 		,""        	,""			,""			,""				,""			,""		,""			,"023"		,""			,"S"		,""			,""}) 
aAdd(aSX3, {"SRE"   	,"16"		,"RE_POSTOP"	,"C"   		,9 			,0				,"Posto Destino","Puesto origen","Pos.Dest. " 	,"Posto Destino        "	,"Puesto Destino       "  	,"                "	 ,"@!" ,""			,"€€€€€€€€€€€€€€ ","               ","RCL"  ,1    		,"†À"        ,""       ,""          ,""          ,"S"        ,"A" 		,"R" 			,"" 		,""        	,""			,""			,""				,""			,""		,""			,"023"		,""			,"S"		,""			,""}) 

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
			IncProc(OemToAnsi(STR0028))		//"Atualizando Dicionario de Dados..."
		EndIf
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizar o Help.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Atualiza Help do campo R8_PROCES
AADD(aHelpPor,'Identifica o tipo de pagamento por contrato.')
AADD(aHelpEng,'Identify the type of payment per contract.  ')
AADD(aHelpSpa,'Identifica el tipo de pago por contrato.  ')
PutSX1Help("P"+"R8_PROCES"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)	 

//Atualiza Help do campo RK_PROCES
AADD(aHelpPor,'Identifica o tipo de pagamento por contrato.')
AADD(aHelpEng,'Identify the type of payment per contract.  ')
AADD(aHelpSpa,'Identifica el tipo de pago por contrato.  ')
PutSX1Help("P"+"RK_PROCES"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)	 

//Atualiza Help do campo RCK_PROCES
AADD(aHelpPor,'Identifica o tipo de pagamento por contrato.')
AADD(aHelpEng,'Identify the type of payment per contract.  ')
AADD(aHelpSpa,'Identifica el tipo de pago por contrato.  ')
PutSX1Help("P"+"RCK_PROCES"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)	 

//Atualiza Help do campo RG_PROCES 
AADD(aHelpPor,'Identifica o tipo de pagamento por contrato.')
AADD(aHelpEng,'Identify the type of payment per contract.  ')
AADD(aHelpSpa,'Identifica el tipo de pago por contrato.  ')
AADD(aHelpSpa,'los procesos. ')
PutSX1Help("P"+"RG_PROCES"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)	 

//Atualiza Help do campo RH_PROCES
AADD(aHelpPor,'Identifica o tipo de pagamento por contrato.')
AADD(aHelpEng,'Identify the type of payment per contract.  ')
AADD(aHelpSpa,'Identifica el tipo de pago por contrato.  ')
PutSX1Help("P"+"RH_PROCES"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)	 

//Atualiza Help do campo RR_PROCES
AADD(aHelpPor,'Identifica o tipo de pagamento por contrato.')
AADD(aHelpEng,'Identify the type of payment per contract.  ')
AADD(aHelpSpa,'Identifica el tipo de pago por contrato.  ')
PutSX1Help("P"+"RR_PROCES"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)	 

//Atualiza Help do campo RE_PROCESD
AADD(aHelpPor,'Identifica a origem do Processo para ')
AADD(aHelpPor,'transferencia. ')
AADD(aHelpEng,'Identify the origin of the Process to  ')
AADD(aHelpEng,'transference.  ')
AADD(aHelpSpa,'Identifica el origen del Proceso para   ')
AADD(aHelpSpa,'transferencia. ')
PutSX1Help("P"+"RE_PROCESD"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)	 

//Atualiza Help do campo RE_PROCESP
AADD(aHelpPor,'Identifica o destino do Processo para ')
AADD(aHelpPor,'transferencia. ')
AADD(aHelpEng,'Identify the destiny of the Process to  ')
AADD(aHelpEng,'transference.  ')
AADD(aHelpSpa,'Identifica el destino del Proceso para  ')
AADD(aHelpSpa,'transferencia. ')
PutSX1Help("P"+"RE_PROCESP"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)	 

//Atualiza Help do campo RE_DEPTOD
AADD(aHelpPor,'Identifica a origem do Departamento para ')
AADD(aHelpPor,'transferencia')
AADD(aHelpEng,'Identify the Origin of the Department to  ')
AADD(aHelpEng,'transference.  ')
AADD(aHelpSpa,'Identifica el origen del Departamento para  ')
AADD(aHelpSpa,'transferencia. ')
PutSX1Help("P"+"RE_DEPTOD"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)	 

//Atualiza Help do campo RE_DEPTOP
AADD(aHelpPor,'Identifica o destino do Departamento para ')
AADD(aHelpPor,'transferencia')
AADD(aHelpEng,'Identify the destiny of the Department to  ')
AADD(aHelpEng,'transference.  ')
AADD(aHelpSpa,'Identifica el destino del Departamento para  ')
AADD(aHelpSpa,'transferencia. ')
PutSX1Help("P"+"RE_DEPTOP"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)	 

//Atualiza Help do campo RE_POSTOD
AADD(aHelpPor,'Identifica a origem do Posto para ')
AADD(aHelpPor,'transferencia')
AADD(aHelpEng,'Identify the Origin of the post to  ')
AADD(aHelpEng,'transference.  ')
AADD(aHelpSpa,'Identifica el origen del Puesto para ') 
AADD(aHelpSpa,'transferencia. ')
PutSX1Help("P"+"RE_DEPTOD"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)	 

//Atualiza Help do campo RE_POSTOP
AADD(aHelpPor,'Identifica o destino do Posto para ')
AADD(aHelpPor,'transferencia')
AADD(aHelpEng,'Identify the destiny of the Post to  ')
AADD(aHelpEng,'transference.  ')
AADD(aHelpSpa,'Identifica el destino del Puesto para ') 
AADD(aHelpSpa,'transferencia. ')
PutSX1Help("P"+"RE_DEPTOP"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate) 

If lSX3
	cTexto := OemToAnsi(STR0027)+cAlias+CHR(13)+CHR(10)		//"Tabelas atualizadas : "
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RHAtuTab  ºAutor  ³Silvia Taguti       º Data ³  05/14/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza conteudo dos campos de Processo                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RhAtuTab() 

If SR8->(FieldPos("R8_PROCES" )) > 0
	DbSelectArea("SR8")
	dbSetOrder(RetOrdem("SR8","R8_FILIAL+R8_MAT+R8_PER+R8_NUMPAGO"))
	RhUpdTabela("SR8","SR8->R8_MAT","SR8->R8_PROCES","SR8->R8_PER","SR8->R8_NUMPAGO",NIL,"SR8->R8_PROCES") 
Endif

If SRK->(FieldPos("RK_PROCES" )) > 0
	DbSelectArea("SRK")
	dbSetOrder(3)
	RhUpdTabela("SRK","SRK->RK_MAT","SRK->RK_PROCES","SRK->RK_PERINI","SRK->RK_NUMPAGO",NIL,"SRK->RK_PROCES") 
Endif

If RCK->(FieldPos("RCK_PROCES" )) > 0
	DbSelectArea("RCK")
	dbSetOrder(1)
	RhUpdTabela("RCK","RCK->RCK_MAT","RCK->RCK_PROCES","RCK->RCK_PER","RCK->RCK_NUMPAG",NIL,"RCK->RCK_PROCES") 
Endif

If SRG->(FieldPos("RG_PROCES" )) > 0
	DbSelectArea("SRG")
	dbSetOrder(1)
	RhUpdTabela("SRG","SRG->RG_MAT","SRG->RG_PROCES","SRG->RG_PERIODO","SRG->RG_SEMANA","SRG->RG_ROTEIR","SRG->RG_PROCES") 
Endif

If SRH->(FieldPos("RH_PROCES" )) > 0
	DbSelectArea("SRH")
	dbSetOrder(3)
	RhUpdTabela("SRH","SRH->RH_MAT","SRH->RH_PROCES","SRH->RH_PERIODO","SRH->RH_NPAGTO","SRH->RH_ROTEIR","SRH->RH_PROCES") 
Endif

If SRR->(FieldPos("RR_PROCES" )) > 0
	DbSelectArea("SRR")
	dbSetOrder(4)
	RhUpdTabela("SRR","SRR->RR_MAT","SRR->RR_PROCES","SRR->RR_PERIODO","SRR->RR_SEMANA","SRR->RR_ROTEIR", "SRR->RR_PROCES") 
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta o Dialogo Principal                                    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If ( SRE->(FieldPos("RE_PROCESD" ) )  > 0 .And. SRE->(FieldPos("RE_PROCESP" ) ) > 0 ) .or. ;
   ( SRE->( FieldPos( "RE_DEPTOD" ) ) > 0 .And. SRE->(FieldPos( "RE_DEPTOP" ) ) > 0 ) .or. ; 
   ( SRE->( FieldPos( "RE_POSTOD" ) ) > 0 .and. SRE->(FieldPos( "RE_POSTOP" ) ) > 0 ) 
	RhAtuSRE( ) 
Endif 

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RhUpdTabelaAutor  ³Silvia Taguti       º Data ³  05/15/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RhUpdTabela(cAliasTab,cCampMat, cProcTab, cPerTab, cNumPagTab, cRoteiro,cCampProc)

		
Local lRet 		:= .F. 
Local cProcesso := ""                        
Local cMatTab   := ""
Local cRotOrd   := ""

cRotOrd := fGetRotOrdinar()

(cAliasTab)->(dbGoTop())

While !(cAliasTab)->(Eof())
	If Empty(&(cProcTab))
		cMatTab := &(cCampMat)
		cRot := If(cRoteiro == NIL, cRotOrd,&(cRoteiro)) 
		dbSelectArea("SRA")
		If dbSeek(xFilial("SRA")+cMatTab)
		
			If !Empty(&(cPerTab))
				lRet :=( fPosPeriodo( NIL, SRA->RA_PROCES, &(cPerTab), &(cNumPagTab), cRot, NIL, NIL, 1 ) )
				If lRet
					cProcesso := SRA->RA_PROCES
				Else  //Nao Encontrou o periodo para esse processo, verificar no SRD
					fBuscaPerSRD(&(cPerTab), &(cNumPagTab), SRA->RA_MAT, cRot, @cProcesso)
				Endif
			Else
				cProcesso := SRA->RA_PROCES
			Endif
				   
			If !Empty(cProcesso)
				RecLock(cAliasTab,.F.,.T.)
				&(cCampProc) := cProcesso
				(cAliasTab)->( MsUnlock() )
			Endif	
		Endif
	Endif
	cRot := cRoteiro
	(cAliasTab)->(dbSkip())
End While

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FBUSCAPERSRD tor  ³Microsiga           º Data ³  05/14/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca o Periodo no Acumulados para funcionarios que        º±±
±±º          ³ foram transferidos.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fBuscaPerSRD(cPeriodo, cNumPag, cMat, cRoteiro, cProcesso)

Local cCodProc 	:= ""
Local cFilSRD	:= xFilial("SRD")
Local aProcSRD 	:= {}
Local nAchou 	:= 0
Local nPos     	:= 0

dBSelectArea("RCJ")
dbSetOrder(1)
RCJ->(dbGoTop())

While !RCJ->(Eof())
	cCodProc := RCJ->RCJ_CODIGO
	dbSelectArea("SRD")
	dbSetOrder(5)
	If dbSeek(cFilSRD + cMat + cCodProc + cRoteiro + cPeriodo + cNumPag )
		While SRD->(!Eof() .And. RD_FILIAL + RD_MAT + RD_PROCES + RD_ROTEIR + RD_PERIODO + RD_SEMANA) == (cFilSRD + cMat + cCodProc + cRoteiro + cPeriodo + cNumPag )
			nAchou := Ascan( aProcSRD, { |X| X[1] = SRD->RD_PROCES .And. X[2] = SRD->RD_PERIODO .And. x[3] = SRD->RD_SEMANA })
			If nAchou == 0
				Aadd( aProcSRD,{SRD->RD_PROCES, SRD->RD_PERIODO, SRD->RD_SEMANA } )
			Else  
				SRD->(dbSkip())
				Loop	
			Endif
			SRD->(dbSkip())
      Enddo
   Endif
   RCJ->(dbSkip())
Enddo

If Len(aProcSRD) == 1
	cProcesso := aProcSRD[1,1]
Else
	nPos := Ascan(aProcSRD, { |x| x[2] = cPeriodo .And. x[3] == cNumpag } )	
	If nPos > 0
		cProcesso := aProcSRD[nPos,1]
	Endif
Endif	

Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RHAtuSRE  ºAutor  ³Silvia Taguti       º Data ³  05/16/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza campo de Processo no arquivo de Transferencias     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function RhAtuSRE()

Local cFilSRA	:= xFilial("SRA")
Local cMatSRE 	:= ""
Local cProces  	:= ""
Local cDepto	:= ""
Local cPosto	:= "" 

dbSelectArea("SRE")
dbSetOrder(1)
SRE->(dbGoTop())

While !SRE->(Eof()) 
	cMatSRE 	:= SRE->RE_MATP
	dbSelectArea("SRA")
	If dbSeek(cFilSRA+ cMatSRE)
		cProces := SRA->RA_PROCES 
		If  SRA->( FieldPos( "RA_DEPTO" ) ) > 0 
			cDepto 	:= SRA->RA_DEPTO		
		Endif 	
		
		If  SRA->( FieldPos( "RA_POSTO" ) ) > 0 
 			cPosto	:= SRA->RA_POSTO 
 		Endif 
 		
		//Gravacao do Campo Processo / Depto / Posto 
		If !Empty(cProces) .or. !Empty(cDepto) .or. !Empty(cPosto) 
			RecLock("SRE",.F.,.T.)

			If Empty(SRE->RE_PROCESD)
				SRE->RE_PROCESD	:= cProces
				SRE->RE_PROCESP	:= cProces
			Endif
	
			If Empty(SRE->RE_DEPTOD)
				SRE->RE_DEPTOD	:= cDepto 
				SRE->RE_DEPTOP	:= cDepto 
			Endif
			
			If Empty(SRE->RE_POSTOD)
				SRE->RE_POSTOD	:= cPosto
				SRE->RE_POSTOP	:= cPosto 
			Endif
			
			SRE->( MsUnlock() )
		EndIf 
	Endif 
	SRE->(dbSkip())
Enddo

Return (.T.)
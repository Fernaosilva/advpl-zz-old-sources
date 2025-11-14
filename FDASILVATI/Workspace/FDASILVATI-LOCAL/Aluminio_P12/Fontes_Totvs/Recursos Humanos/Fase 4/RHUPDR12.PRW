#include "protheus.ch"
#include "RHUPDRSP.CH"

// data da última atualização realizada
#define CMP_LAST_UPDATED "08/10/2008"				// Indique aqui a data da ultima alteracao

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RHUPDRSP  ³ Autor ³ Erika Kanamori        ³ Data ³ 14.04.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza SX3 - correcoes de dicionario release 1.2 para pai-³±±
±±³          ³ses MEX e BOL.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Igor Franzoi³08/08/08³151614³Ajuste noos campos do SPI				  ³±±
±±³Leandro Dr. ³	    ³      |Ajuste no tamanho do campo P5_POSTO 	  ³±± 
±±³Leandro DR  ³18/08/08³152227|Ajuste do campo PL_D5.                    |±±
±±³Leandro DR  ³04/09/08³152884|Ajuste do campo RA_MUNIC(nao obrigatorio) |±±
±±³Renata E.   ³12/09/08³151823|Ajuste do tamanho do campo RA_AFPOPC p/3  |±±
±±³            ³        ³      |Inclusao campos SRV.					  |±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function RHUPDr12()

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

lHistorico 	:= MsgYesNo(OemToAnsi(STR0001) + CMP_LAST_UPDATED + OemToAnsi(STR0002), OemToAnsi(STR0003) ) 
lEmpenho	:= .F.   //"Deseja efetuar a atualizacao do Dicionario v." ? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao !", "Atenção") 
lAtuMnu		:= .F.                              

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0004)//"Atualização do Dicionário"	
	
ACTIVATE WINDOW oMainWnd;
			ON INIT  If(lHistorico,(Processa({|lEnd| RHProR12(@lEnd)},OemToAnsi(STR0005),OemToAnsi(STR0006),.F.) , oMainWnd:End()),oMainWnd:End()) //###
                                                                              // "Processando","Aguarde , processando preparacao dos arquivos"
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RHProRSP     ³ Autor ³ Erika Kanamori        ³ Data ³17/07/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente Dicionarios de dados      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador de dicionarios                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RHProR12()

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
cMens := OemToAnsi(STR0010) + Chr(13) + OemToAnsi(STR0007) + Chr(13) + OemToAnsi(STR0008) + Chr(13) + OemToAnsi(STR0008) + Chr(13) + OemToAnsi(STR0009)
         //"Atencion !"##"Esta rotina atualizara os dicionarios de dados"##"."##"No devem existir usuarios utilizando o sistema durante a atualizacao !"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ So continua se conseguir abrir o SX2 como exclusivo                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Aviso(OemToAnsi(STR0011) + CMP_LAST_UPDATED, cMens,{OemToAnsi(STR0012),OemToAnsi(STR0013)},3) == 1 //"Atualizacao de Datos v. "##"Ok"
	Processa({|lEnd| UpdProc(@lEnd)},OemToAnsi(STR0014),OemToAnsi(STR0015),.F.)//"Processando"##"Aguarde , processando preparacao dos arquivos"
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdProc   ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdProc(lEnd)

Local cTexto   := ""
Local cFile    := ""
Local nRecno   := 0
Local nCont    :=0
Local cMask    := STR0024 //"Arquivo texto (*.TXT) |*.txt|"

ProcRegua(1)
IncProc(OemToAnsi(STR0016))//"Verificando a integridade dos dicionarios..."

dbSelectArea("SM0")
dbGotop()
While !Eof()
	RpcSetType(3)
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
		RpcSetType(3)
		nRecno := SM0->(Recno())
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		SM0->(DbGoTo(nRecno))
		cTexto += Replicate("-",128) + CHR(13) + CHR(10)
		cTexto += OemToAnsi(STR0017) + SM0->M0_CODIGO + OemToAnsi(STR0018) + SM0->M0_CODFIL + "-" + SM0->M0_NOME + CHR(13) + CHR(10)//"Empresa:"##" Filial: "
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o dicionario de dados     	                                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc(OemToAnsi(STR0019))//"Analizando Dicionario de Dados..."
		cTexto += UpdAtuSX3()
		cTexto += UpdAjuSix()
		//cTexto += UpdAjuSX1()
		
		__SetX31Mode(.F.)
		For nCont := 1 To Len(aArqUpd)
			IncProc(OemToAnsi(STR0020)+"["+aArqUpd[nCont]+"]") //"Analisando estruturas. Espere..."
			If Select(aArqUpd[nCont])>0
				dbSelecTArea(aArqUpd[nCont])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nCont])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(OemToAnsi(STR0010),OemToAnsi(STR0021)+ aArqUpd[nCont] + OemToAnsi(STR0022),{OemToAnsi(STR0023)},2)//"Atencao !"##"Ocorreu um erro desconhecido durante a atualizacao da tabela : "". Verifique a integridade do dicionario e da tabela."
				cTexto += OemToAnsi(STR0021)+aArqUpd[nCont] +CHR(13)+CHR(10)//"Ocorreu um erro desconhecido durante a atualizacao da tabela : "
			EndIf
		Next nCont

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

cTexto := OemToAnsi(STR0025)+CHR(13)+CHR(10)+cTexto	//"Log. de atualizacao"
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aEstrut := {"X3_ARQUIVO","X3_ORDEM"	,"X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG",							"X3_PICTURE","X3_VALID",															 "X3_USADO",	"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX",				  "X3_CBOXSPA",						 "X3_CBOXENG",						"X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}

//aAdd(aSX3,{"SQM","06","QM_DCURSO"	  ,"C"   ,20    ,0    ,"Descr. Curso"        ,"Descr. Curso"	        ,"Course Des."        ,"Descricao do Curso"	            ,"Descripcion del Curso"	              ,"Course Description"	           ,"@!"	  , ""                   ,"€Š„€„€€€€€€€€€",'IF(Inclui,"",FDESC("SQT",SQM->QM_CURSO,"QT_DESCRIC"))'      , "", 1    ,"‚€"     ,""    ,""       ,""      ,"N"     ,"A"      ,"R"      ,""      ,""       ,""    ,""       ,""       ,""       ,"QM_CURSOWHEN()"    ,""      ,""     ,""      ,"S"  ,"",""})
If cPaisLoc $ "BOL|MEX"
	If cPaisLoc == "MEX"
	   aAdd(aSX3,{"RCO","11","RCO_MUNIC" ,"C",11,0,"Município","Municipio","City"  ,"Município","Municipio","City"  ,"@!","(VAZIO() .OR. EXISTCPO('VAM')) .AND. FHIST()" ,"€€€€€€€€€€€€€€ˆ",""  ,"RHVAM",1,"ÉÇ","","","","N","A","R","","","","","","","","","","","S","",""})
	Endif
	aAdd(aSX3,{"RCE","12","RCE_MUNIC" ,"C",11,0,"Município","Municipio","City"  ,"Município","Municipio","City"  ,"@!","(VAZIO() .OR. EXISTCPO('VAM'))" ,"€€€€€€€€€€€€€€ˆ",""  ,"RHVAM",1,"ÉÇ","","","","","","","","","","","","","","","","1","S","",""})

	If cPaisLoc == "BOL"
		aAdd(aSX3,{"SRA","24","RA_MUNICIP" ,"C",11,0,"Município","Municipio","City"  ,"Município","Municipio","City"  ,"@!","(VAZIO() .OR. EXISTCPO('VAM')) .AND. FHIST()" ,"ÿÿu¤ğA€€€€ƒ€","","RHVAM",1,"şA","","","","N","","","","","","","","","","","","1","S","",""})
	ElseIf cPaisLoc == "MEX"
		aAdd(aSX3,{"SRA","24","RA_MUNICIP" ,"C",11,0,"Município","Municipio","City"  ,"Município","Municipio","City"  ,"@!","(VAZIO() .OR. EXISTCPO('VAM')) .AND. FHIST()" ,"ÿÿu¤ğA€€€€ƒ€","","RHVAM",1,"ÉÇ","","","","N","","","","","","","","","","","","1","S","",""})
	EndIf
Endif   

If cPaisLoc ==  "BOL"
      //      {"X3_ARQUIVO","X3_ORDEM"	,"X3_CAMPO"  ,"X3_TIPO","X3_TAMANHO","X3_DECIMAL"  ,"X3_TITULO"        ,"X3_TITSPA"    ,"X3_TITENG"   ,"X3_DESCRIC"             ,"X3_DESCSPA"        ,"X3_DESCENG"        ,"X3_PICTURE" ,"X3_VALID"         ,"X3_USADO"        ,"X3_RELACAO","X3_F3" ,"X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"    , "X3_CBOXSPA"  ,"X3_CBOXENG","X3_PICTVAR","X3_WHEN" ,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}
	aAdd(aSX3,{"SRA"       ,"F1"        ,"RA_SEGUROS","C"     , 11          ,0             ,"Seg.Soc.CNS"     ,"Seg.Soc.CNS"   ,"Seg.Soc.CNS" , "Seguro Social CNS"     ,"Seguro Social CNS" ,"Seguro Social CNS" ,"@!"         ,""                 ,"€€€€€€€€€€€€€€ " ,""          ,""       ,1        ,"ÉÇ"       ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""         ,""            ,""             ,""          ,""          ,""        ,""         ,""         ,"3"        ,"S"      ,""          ,""        })
 	aAdd(aSX3,{"SRA"       ,"G5"        ,"RA_AFPOPC" ,"C"     , 3           ,0             ,"AFP 65 anos"     ,"AFP 65 anos"   ,"65 years AFP", "AFP 65 anos"           ,"AFP 65 anos"       ,"65 years AFP"      ,"@!"         ,""                 ,"€€€€€€€€€€€€€€ " ,""          ,""       ,1        ,"†À"       ,""        ,""          ,""         ,"S"        ,"A"        ,"R"         ,""          ,""         ,""            ,""             ,""          ,""          ,"fOpAFP()",""         ,""         ,"2"        ,"N"      ,""          ,""        })

 	aAdd(aSX3,{"SRV"       ,"67"        ,"RV_APORPAT","C"     , 1           ,0             ,"Contrib.Patr"    ,"Aporte Patr. " ,""            , "Contribuição Patronal" ,"Aporte Patronal"   ,""                  ,"@!"         ,""                 ,"€€€€€€€€€€€€€€ " ,""          ,""       ,1        ,"ÉÇ"       ,""        ,""          ,""         ,"N"        ,"A"        ,"R"         ,""          ,""         ,"1=Sim;2=Nao" ,"1=Si;2=No"    ,""          ,""          ,""        ,""         ,""         ,"1"        ,"S"      ,""          ,""        })
 	aAdd(aSX3,{"SRV"       ,"18"        ,"RV_INSS"   ,"C"     , 1           ,0             ,"AFP Comissao"    ,"AFP Comission" ,""            , "AFP Comissao         " ,"AFP Comission   "  ,""                  ,"@!"         ,"PERTENCE('SN')"   ,"€€€€€€€€€€€€€€ " ,""          ,""       ,1        ,"‚€"       ,""        ,""          ,""         ,"S"        ,"A"        ,""          ,""          ,""         ,"1=Sim;2=Nao" ,"S=Si;N=No"    ,"Y=Yes;N=No",""          ,""        ,""         ,""         ,"1"        ,"S"      ,""          ,""        })
 	aAdd(aSX3,{"SRV"       ,"75"        ,"RV_AFPVEJE","C"     , 1           ,0             ,"AFP Velhice"     ,"AFP Vejez    " ,""            , "AFP Velhice          " ,"AFP Vejez       "  ,""                  ,"@!"         ,"PERTENCE('SN')"   ,"€€€€€€€€€€€€€€ " ,""          ,""       ,1        ,"‚€"       ,""        ,""          ,""         ,"S"        ,"A"        ,""          ,""          ,""         ,"S=Sim;N=Nao" ,"S=Si;N=No"    ,"Y=Yes;N=No",""          ,""        ,""         ,""         ,"1"        ,"S"      ,""          ,""        })
 	aAdd(aSX3,{"SRV"       ,"76"        ,"RV_AFPRIES","C"     , 1           ,0             ,"AFP Risco"       ,"AFP Riesgo   " ,""            , "AFP Risco            " ,"AFP Riesgo      "  ,""                  ,"@!"         ,"PERTENCE('SN')"   ,"€€€€€€€€€€€€€€ " ,""          ,""       ,1        ,"‚€"       ,""        ,""          ,""         ,"S"        ,"A"        ,""          ,""          ,""         ,"S=Sim;N=Nao" ,"S=Si;N=No"    ,"Y=Yes;N=No",""          ,""        ,""         ,""         ,"1"        ,"S"      ,""          ,""        })


Endif

If cPaisLoc $ "BOL|MEX|PTG"
	aAdd(aSX3,{"RGB","21","RGB_POSTO","C",9,0,"Codigo Posto","Cod. Puesto","Pos. Code" ,"Codigo do Posto","Codigo del Puesto","Position Code" ,"@!", "EXISTCPO('RCL',,2)","€€€€€€€€€€€€€€","RCL->RCL_POSTO","RCL",1,"„€","","","","S","","R","","","","","","","","","","","S","",""})
EndIf

aAdd(aSX3,{"SP5","19","P5_DATAAPO","D",8,0,"Data Apont.","Fch Apunt.","Annot. Date" ,"Data de Apontamento","Fecha del Apunte","Annotation Date" ,"", "","€€€€€€€€€€€€€€ ","P5DataApoInit()","",1,"†À","","","","S","V","","","","","","","","","","","","S","",""})
aAdd(aSX3,{"SP5","24","P5_POSTO","C",9,0,"Cod. Posto","Cod. Puesto","Pos. Code" ,"Cod. Posto","Cod. Puesto","Position Code" ,"@!", "P5PostoVld()","€€€€€€€€€€€€€€ ","P5PostoInit()","RCL",1,"å+","","","","S","","","","","","","","","","","","","S","",""})

aAdd(aSX3,{"SPL","24","PL_D5","N",12,2,"Incid. Dia 5","Incid. Dia 5","Day 5 Incid." ,"Incid. Dia 5","Incid. Dia 5","Day 5 Incid." ,"", "Pn170vHoras()","€€€€€€€€€€€€€€ ","","",1,"†À","","","","S","A","R","","","","","","","","","","","S","",""})

aAdd(aSX3,{"RCH","24","RCH_MODULO","C",3,0,"Módulo","Modulo","Module","Módulo","Modulo","Module" ,"@!","","€€€€€€€€€€€€€€ ","If(inclui, cModulo , '')","",1,"†€","","","","S","V","R","","","","","","","","","","","N","",""})

aAdd(aSX3,{"SPI","16","PI_CODFUNC","C",5,0,"Cod.Funcao","Cod. Funcion","Role Code" ,"Codigo da Funcao","Codigo de la Funcion","Role Code" ,"@!","EXISTCPO('SRJ')","€€€€€€€€€€€€€€ ","PIFuncInit()","SRJ",1,"†À","","","","S","","","","","","","","","","","","","S","",""})
aAdd(aSX3,{"SPI","17","PI_PROCES","C",5,0,"Cod.Processo","Cod.Proceso","Proc. Code" ,"Codigo Processo","Codigo Proceso","Process Code" ,"","PIProcesVld()","€€€€€€€€€€€€€€ ","PIProcesInit()","RCJ",1,"†À","","","","S","","","","","","","","","","","","","S","",""})
aAdd(aSX3,{"SPI","18","PI_PERIODO","C",6,0,"Cod. Periodo","Cod. Periodo","Period Code" ,"Codigo Periodo","Codigo Periodo","Period Code" ,"","PIPeriodVld()","€€€€€€€€€€€€€€ ","PIPeriodInit()","RCH06",1,"†À","","","","S","","","","","","","","","","","","","S","",""})
aAdd(aSX3,{"SPI","19","PI_ROTEIR","C",3,0,"Roteiro Calc","Procedimiento","Procedure" ,"Roteiro Cálculo","Procedimiento Calculo","Calculation Procedure" ,"@!","PIRoteirVld()","€€€€€€€€€€€€€€ ","PIRoteirInit()","",1,"†À","","","","S","V","","","","","","","","","","","","S","",""})
aAdd(aSX3,{"SPI","20","PI_NUMPAG","C",2,0,"Numero Pagto","Num. Pago","Paym. Number" ,"Número Pagamento","Numero Pago","Payment Number" ,"@!","","€€€€€€€€€€€€€€ ","PINumPagInit()","SRY",1,"†À","","","","S","","","","","","","","","","","","","S","",""})

ProcRegua(Len(aSX3))
dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		Endif
		For j:=1 To Len(aSX3[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock("SX3")
		lSX3 := .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
		IncProc(OemToAnsi(STR0028))	//"Atualizando Dicionário de Dados..."
	EndIf
Next i

If lSX3
	cTexto := OemToAnsi(STR0027)+cAlias+CHR(13)+CHR(10) //"Tabelas atualizadas : "   
Endif                                                                             

Return cTexto    

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³UpdAjuSix		 ³ Autor ³Igor Franzoi	   ³ Data ³11/07/2008³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Ajusta os indices, cria os dois indices caso nao exista		 |
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL                                                 	     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³Generico													 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Static Function UpdAjuSix()

Local aArea := GetArea()

Local i 		:= 0
Local j			:= 0
Local aSIX		:= {}
Local aEstrut	:= {}
Local aIndices	:= {}

Local cTexto	:= STR0026

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Estrutura da tabela SX1que foi retirados dados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aEstrut,"INDICE")
	aAdd(aEstrut,"ORDEM")
	aAdd(aEstrut,"CHAVE")
	aAdd(aEstrut,"DESCRICAO")
	aAdd(aEstrut,"DESCSPA")                                                   
	aAdd(aEstrut,"DESCENG")
	aAdd(aEstrut,"PROPRI")
	aAdd(aEstrut,"F3")
	aAdd(aEstrut,"NICKNAME")
	aAdd(aEstrut,"SHOWPESQ")
	
	If ( cPaisLoc $ "BOL|MEX|PTG" )
		aAdd(aSIX,{"RFA","2","RFA_FILIAL+RFA_CRACHA+DTOS(RFA_DATA)+STR(RFA_HORA,5,2)","Filial+Cracha+Data+Hora","Filial+Cracha+Data+Hora","Filial+Cracha+Data+Hora","S","","","S"})
		aAdd(aSIX,{"RFA","3","RFA_ORIG+RFA_CRACHA+DTOS(RFA_DATA)+STR(RFA_HORA,5,2)","Origem+Cracha+Data+Hora","Origem+Cracha+Data+Hora","Origem+Cracha+Data+Hora","S","","","S"})
	EndIf
	
	dbSelectArea("SIX")
	dbSetOrder(1)
	For i:= 1 To Len(aSIX)
		If !Empty(aSIX[i][1])
			lLock:=!dbSeek(aSIX[i,1]+aSIX[i,2])	
			RecLock("SIX",lLock)
			For j:=1 To Len(aSIX[i])		
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
		EndIf
	Next i
	
		
	//-- Indices alterados deverao ser deletados ou dropados
	For i := 1 to Len(aIndices)
	    If !Empty( aIndices[ i ] )
		   //Elimina Arquivo de Indice que teve a chave modificada para recriá-lo ao reentrar no sistema
		   fDeleteInd( aIndices[ i ] )
		Endif
	Next i		
	
RestArea(aArea)
	
Return (cTexto)

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³UpdAjuSX1		 ³ Autor ³Igor Franzoi	   ³ Data ³17/07/2008³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Ajusta as perguntas											 |
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL                                                 	     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³Generico													 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
/*Static Function UpdAjuSX1()

Local cTexto	:= STR0026
Local aRegs		:= {}
Local cPerg		:= "PONM040"

Aadd(aRegs,{cPerg,"21"," Processo ", " Processo "," Processo ", "mv_chl","C",05,0,0,"G","NaoVazio() .and. ExistCpo('RCJ') .and. Pnm040TrnP()","mv_par21","","","","","","","","","","","","","","","","","","","","","","","","","","","","RCJ",,,".RHPRO."})
Aadd(aRegs,{cPerg,"22"," Período ", " Period "," Period ", "mv_chm","C",06,0,0,"G","NaoVazio() .and. Pnm040Vp()","mv_par22","","","","","","","","","","","","","","","","","","","","","","","","","","","","RCH",,,".RHPER."})
Aadd(aRegs,{cPerg,"23"," Nro. de Pagamento ", " Nro. Pago ", " Pay Number ", "mv_chn","C",02,0,0,"G","","mv_par23","","","","","","","","","","","","","","","","","","","","","","","","","","","","RCH01",,,".RHNPA."})
Aadd(aRegs,{cPerg,"24"," Roteiro ", " Procedimiento "," Procedure ", "mv_cho","C",03,0,0,"G","","mv_par24","","","","","","","","","","","","","","","","","","","","","","","","","","","","SRY",,,".RHROT."})

ValidPerg(aRegs,cPerg,.T.)

Return (cTexto)*/
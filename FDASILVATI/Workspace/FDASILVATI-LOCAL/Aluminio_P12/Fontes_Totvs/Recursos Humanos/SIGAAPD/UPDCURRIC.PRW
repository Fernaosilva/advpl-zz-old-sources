#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDCURRIC.CH"

#DEFINE CMP_LAST_UPDATED "14/05/2008"	//Data da ultima alteracao

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdCurric ³ Autor ³ Joeudo Santana        ³ Data ³ 24.09.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas SQ9 e RD0 - 	Curriculo eletronico  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UpdCurric  - Para execucao a partir do MP8 Remote          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAPD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alexandre   ³09/11/07³135383³ Inclusão da validação se o arquivo existe³±±
±±³Conselvan   ³        ³      ³ fisicamente(Dados), se sim processo nor -³±±
±±³            ³        ³      ³ malmente, porem caso não exista pulo o   ³±±
±±³            ³        ³      ³ processo de atualização da tabela.       ³±±
±±³            ³        ³      ³ Tabelas SQX, SQX, SQ9, RD0 e RDY.        ³±± 
±±³Eduardo Ju  ³14/05/08³144648³ Alteracao de Var.Private Motivo Framework³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programador  ³ Data     ³ FNC            ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Rogerio R.   ³29/07/2009³00000018274/2009³Compatibilizacao dos fontes para aumento do³±±
±±³             ³          ³                ³campo filial e gestão corporativa.         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex         ³20/12/2010³00000028419/2010³Atender a Nova Interface Totvs 11.5  utili-³±±
±±³             ³          ³                ³zando a funcao MsAdvSize( p/flexibilidade  ³±±
±±³             ³          ³                ³para a resolucao).                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Main Function UpdCurric()

cArqEmp 	:= "SigaMat.Emp"
nModulo		:= 40
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd  	:= 	{}
PRIVATE aREOPEN	 	:= 	{}
PRIVATE aFathers 	:=	{}
PRIVATE aMenus		:=	{}

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

//--ABERTURA DO SIGAMAT
OpenSm0()
DbGoTop()

lHistorico 	:=   MsgYesNo( STR0049 + CMP_LAST_UPDATED + " ? " + STR0050, STR0011) //"Deseja efetuar a atualizacao do Dicionario v." + CMP_LAST_UPDATED + "? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 0,60 TITLE STR0051	//"Atualizacao do ambiente Avaliação e Pesquisa de Desempenho"
	
	ACTIVATE 	WINDOW oMainWnd;
	ON INIT If(lHistorico,(ProcGpe({|lEnd| Compatibiliza(@lEnd)},STR0008,STR0009,.F.) , oMainWnd:End()),oMainWnd:End()) //Processando#"Aguarde , processando preparacao dos arquivos"
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³COMPATIBILIZA³ Autor ³ Mauro	               ³ Data ³16/01/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente Dicionarios de dados      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador de dicionarios para RAIS 2006                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function COMPATIBILIZA()

Local nOpca      := 0
Local cCodEmp	 := "!!"

PRIVATE cMessage
PRIVATE aArqUpd  := {}
PRIVATE aREOPEN  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Digite uma mensagem informativa para o usuario a respeito do que sera executado a seguir. Os  ³
//³ STR0002 e STR0003 foram reservados para isso                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011) + Chr(13) + OemToAnsi(STR0001) + Chr(13) + OemToAnsi(STR0002) + Chr(13) + OemToAnsi(STR0003) + Chr(13) + OemToAnsi(STR0004)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ So continua se conseguir abrir o SX2 como exclusivo                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Aviso(OemToAnsi(STR0005) + CMP_LAST_UPDATED, cMens,{OemToAnsi(STR0006),OemToAnsi(STR0007)},3) == 1 //.And. OpenSX2Excl(cArqSx2,cIndSx2)
	ProcGpe({|lEnd| 	CMPProc(@lEnd)},;
	OemToAnsi(STR0008),;
	OemToAnsi(STR0009),;
	.F.)
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPProc   ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPProc(lEnd)

Local cTexto   		:= ""
Local cFile    		:= ""
Local cMask    		:= STR0010
Local nRecno   		:= 0
Local nCont    		:=0
Local nX			:= 0
Local cCodEmp		:= "!!"
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aGDCoord		:= {}
Local bSet15		:= { || NIL }
Local bSet24		:= { || NIL }

Private aUpdEmp		:= {}
PRIVATE aMsgErr	 	:= {}

//--Carrega array com as Empresas do SIGAMAT
dbSelectArea("SM0")
dbGoTop()
While ! Eof()
	If cCodEmp != SM0->M0_CODIGO
		cCodEmp := SM0->M0_CODIGO
		//--Verificacao da existencia dos dicionarios para a Empresa
		If  ! RpcChkSxs( SM0->M0_CODIGO , @aMsgErr , .F. )
			If Aviso(OemToAnsi(STR0011),OemToAnsi(STR0046+cCodEmp+chr(13)+chr(10)+aMsgErr[1][2]),{OemToAnsi(STR0047),OemToAnsi(STR0007)},3) == 2
				Return
			Else
				cTexto += Replicate("-",128) + CHR(13) + CHR(10)
				cTexto += OemToAnsi(STR0013) + SM0->M0_CODIGO + OemToAnsi(STR0014) + FWGETCODFILIAL + "-" + SM0->M0_NOME + CHR(13) + CHR(10)
				cTexto += OemToAnsi(STR0052) + CHR(13) + CHR(10)
				SM0->(dbSkip())
				Loop
			Endif
			aMsgErr	 := {}
			aAdd(aUpdEmp,{SM0->M0_CODIGO, FWGETCODFILIAL})
			
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
			RpcClearEnv()
			OpenSm0Excl()
		Endif
		//--Verifica a Abertura dos dicionarios exclusivo
		
		aAdd(aUpdEmp, {SM0->M0_CODIGO, FWGETCODFILIAL, SM0->(Recno())})
		
	Endif
	SM0->(dbSkip())
Enddo

GPProcRegua(SM0->(RecCount())*8)

FOR nX := 1 TO Len(aUpdEmp)
	
	dbSelectArea("SM0")
	dbGoTo(aUpdEmp[nx,3])
	
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
	cTexto += Replicate("-",128) + CHR(13) + CHR(10)
	cTexto += OemToAnsi(STR0013) + SM0->M0_CODIGO + OemToAnsi(STR0014) + FWGETCODFILIAL + "-" + SM0->M0_NOME + CHR(13) + CHR(10)
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o dicionario de dados     	                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GPIncProc(OemToAnsi(STR0017))
	cTexto += CMPAtuSX3()
	
	
	__SetX31Mode(.F.)
	For nCont := 1 To Len(aArqUpd)
		GPIncProc(OemToAnsi(STR0024)+"["+aArqUpd[nCont]+"]")
		If Select(aArqUpd[nCont])>0
			dbSelecTArea(aArqUpd[nCont])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nCont])
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(OemToAnsi(STR0011),OemToAnsi(STR0025)+ aArqUpd[nCont] + OemToAnsi(STR0026),{OemToAnsi(STR0027)},2)
			cTexto += OemToAnsi(STR0025)+aArqUpd[nCont] +CHR(13)+CHR(10)
		EndIf
	Next nCont
	
	RpcClearEnv()
	OpenSm0Excl()
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Utilize o trecho abaixo para atualizar dados na base de dados do cliente.                     ³
//³ Troque o nome da funcao UPDXXX pela sua funcao de atualizacao de dados.                       ³
//³ No CMP.CH digite um texto explicativo no STR0028 para o usuario                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cAlias := "SR2"												// Digite aqui o alias do arquivo a ser tratado
//aAlias := {"SR2"}
cAlias := '"SQ9","SQX"'
aAlias	:= {}


FOR nX := 1 TO Len(aUpdEmp)	
	dbSelectArea("SM0")
	dbGoTo(aUpdEmp[nx,3])
	
	RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL, NIL, NIL, NIL, NIL, {cAlias})
	
	Processa({|| UpdSQ9input()}, STR0051) 	//"Atualizacao do ambiente Avaliacao e Pesquisa de Desempenho"
	
	RpcClearEnv()
	OpenSm0Excl()
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza Menus      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cTexto += ProcMenu()

cTexto := OemToAnsi(STR0029)+CHR(13)+CHR(10)+cTexto
__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)

/*/
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
aAdvSize		:= MsAdvSize()
aAdvSize[5]		:= (aAdvSize[5]/100) * 75	//horizontal
aAdvSize[6]		:= (aAdvSize[6]/100) * 75	//Vertical
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
aGdCoord		:= { (aObjSize[1,1]+3), (aObjSize[1,2]+5), (((aObjSize[1,3])/100)*70), (((aObjSize[1,4])/100)*50) }	//1,3 Vertical /1,4 Horizontal

DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0030) FROM  aAdvSize[7],0 TO aAdvSize[6]+200,580  OF oMainWnd PIXEL
@ aGdCoord[1]+7,aGdCoord[2] GET oMemo  VAR cTexto MEMO SIZE 200,aGdCoord[4] OF oDlg PIXEL //5,5
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

	bSet15 := { || (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) }
	bSvSet15 := SetKey( 15 , oDlg:bSet15 )
	bSet24 := { || oDlg:End() }
	bSvSet24 := SetKey( 24 , oDlg:bSet24 )

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 , NIL )

Return(.T.)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPAtuSX3 ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CMPAtuSX3()

Local aSX3   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local lSX3	 	:= .F.
Local cTexto 	:= ''
Local cAlias 	:= ''
Local cNusado	:= ''
Local cNobrigat	:= ''
Local cReserv	:= ''
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local lUpdate	:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"		,"X3_TIPO"	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO"	,"X3_TITSPA"			,"X3_TITENG"				,"X3_DESCRIC"  							,"X3_DESCSPA"  				  				,"X3_DESCENG"  						,"X3_PICTURE"	,"X3_VALID"	,"X3_USADO"			,"X3_RELACAO"	,"X3_F3","X3_NIVEL"	,"X3_RESERV","X3_CHECK"	,"X3_TRIGGER"	,"X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,"X3_CBOX"	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"	,"X3_INIBRW"	,"X3_GRPSXG","X3_FOLDER","X3_PYME"	,"X3_CONDSQL"	,"X3_CHKSQL"}

aAdd(aSx3,{"SQ9"		,"23"		,"Q9_DATVENC"	,"D"		,8				,0				,"Vencimento"	,"Vencimiento"			,"Expiration Date"			,"Vencimento"			   				,"Vencimiento"		  	   					,"Expiration Date"		  			,"@D"			,""			,"€€€€€€€€€€€€€€ "	,""				,""		,1			,"†€"		,""			,""		 		,""			,"N"		,"A"		,"R"			,""	 			,""				,""			,""				,""				,""				,""			,""				,""			,""			,"S"		,""				,""})
aAdd(aSx3,{"RD0"		,"44"		,"RD0_CODCOM"	,"C"		,6				,0				,"Cod. Coment."	,"Cód. Coment."			,"Add.Inf.Cod."				,"Codigo do comentario"	  				,"Código del comentário"	   				,"Additional information code"		,""				,""			,"€€€€€€€€€€€€€€€"	,""				,""		,1			,"†€"		,""			,""				,""			,""			,""			,""				,""				,""				,""			,""				,""				,""				,""			,""				,""			,""			,"S"		,""				,""})
aAdd(aSx3,{"RD0"		,"45"		,"RD0_CODQUA"	,"C"		,6				,0				,"Cod. Qualif."	,"Cód. Calif."			,"Backg.Code"				,"Codigo da qualificação" 				,"Código de la calificación"   				,"Background code"					,""				,""			,"€€€€€€€€€€€€€€€"	,""				,""		,1			,"†€"		,""			,""				,""			,""			,""			,""				,""				,""				,""			,""				,""				,""				,""			,""				,""			,""			,"S"		,""				,""})
aAdd(aSx3,{"RD0"		,"46"		,"RD0_ALTQUA"	,"D"		,8				,0				,"Data Qualif."	,"Fecha Calif."			,"Backg.Date"		  		,"Data da alteração da Qualificação"	,"Fecha de la calificación"	  				,"Background alteration Date"		,"@D"			,""			,"€€€€€€€€€€€€€€€"	,""				,""		,1			,"†€"		,""			,""				,""			,"N"		,"A"		,"R"			,""				,""				,""			,""				,""				,""				,""			,""				,""			,""			,"S"		,""				,""})
aAdd(aSx3,{"RD0"		,"47"		,"RD0_ALTCOM"	,"D"		,8				,0				,"Data Coment."	,"Fecha Coment."		,"Add.Inf.Date"	   			,"Data de alteração do comentário"		,"Fecha de modificación del comentario"		,"Additonal information date"		,"@D"			,""			,"€€€€€€€€€€€€€€€"	,""				,""		,1			,"†€"		,""			,""				,""			,"N"		,"A"		,"R"			,""				,""				,""			,""				,""				,""	 			,""			,""				,""			,""			,"S"		,""				,""})


dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
		Endif
		GPIncProc(OemToAnsi(STR0036))
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Utilize o trecho abaixo para alterar registros ja existentes no SX3. Altere NOME_DO_CAMPO     ³
//³ para o campo que se quer manipular.                                                           ³
//³ Para alterar conteudos dos campos do SX3 utilize a funcao CMPSX3Field() -> Validacoes, Combos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If SX3->(dbSeek("Q9_FILIAL"))
	cNusado		:= SX3->X3_USADO
	cNobrigat	:= SX3->X3_OBRIGAT
	cReserv		:= SX3->X3_RESERV
EndIf

If SX3->(dbSeek("Q9_DATA"))
	RecLock("SX3",.F.)
	SX3->X3_OBRIGAT	:=cNobrigat
	SX3->X3_RESERV	:=cReserv
	SX3->X3_PYME 	:="N"
	MsUnlock()
EndIf

If SX3->(dbSeek("Q9_DTINI"))
	RecLock("SX3",.F.)
	SX3->X3_RELACAO:= 'Ctod("//")'
	SX3->X3_OBRIGAT	:=cNobrigat
	SX3->X3_RESERV	:=cReserv
	SX3->X3_PYME 	:="N"
	MsUnlock()
EndIf


If SX3->(dbSeek("Q9_CODCONT"))
	RecLock("SX3",.F.)
	SX3->X3_BROWSE 	:= ""
	SX3->X3_VISUAL 	:= ""
	SX3->X3_CONTEXT	:= ""
	SX3->X3_USADO	:=cNusado
	MsUnlock()
EndIf


If SX3->(dbSeek("Q9_CODCOM"))
	RecLock("SX3",.F.)
	SX3->X3_USADO	:=cNusado
	MsUnlock()
EndIf

If SX3->(dbSeek("Q9_COMENT"))
	RecLock("SX3",.F.)
	SX3->X3_USADO	:=cNusado
	MsUnlock()
EndIf

If SX3->(dbSeek("Q9_CODQUA"))
	RecLock("SX3",.F.)
	SX3->X3_USADO	:=cNusado
	MsUnlock()
EndIf

If SX3->(dbSeek("Q9_QUADESC"))
	RecLock("SX3",.F.)
	SX3->X3_USADO	:=cNusado
	MsUnlock()
EndIf

If SX3->(dbSeek("Q9_CONTEUD"))
	RecLock("SX3",.F.)
	SX3->X3_RELACAO:='If(Inclui,"",APDMSMM(SQ9->Q9_CODCONT,80))'
	SX3->X3_TAMANHO:= 80
	SX3->X3_BROWSE := ""
	SX3->X3_VISUAL := ""
	MsUnlock()
EndIf

If SX3->(dbSeek("RBN_MEMO1"))
	RecLock("SX3",.F.)
	SX3->X3_RELACAO:='If(Inclui,"",ApdMsmm(RBN->RBN_ATIVID,80))'
	MsUnlock()
EndIf


/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O exemplo abaixo alterara o combo-box e o valid do campo "NOME_DO_CAMPO". Obs: Altere         ³
//³ "NOME_DO-CAMPO" para o campo que se quer manipular. Ex: E5_DOCUMEN                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CMPSX3Field("NOME_DO_CAMPO", "X3_VALID"	 , 'Pertence("123456")')
CMPSX3Field("NOME_DO_CAMPO", "X3_CBOX"	 , '1=50%/50%;2=0%/100%;3=Rateado;4=Necessidade;5=Apropriacao;6=Rateio Aprop.')
CMPSX3Field("NOME_DO_CAMPO", "X3_CBOXSPA", '1=50%/50%;2=0%/100%;3=Prorrateado;4=Necesidad;5=Atribucion;6=Pror. Atribucion')
CMPSX3Field("NOME_DO_CAMPO", "X3_CBOXENG", '1=50%/50%;2=0%/100%;3=Prorated;4=Necessity;5=Apportion;6=Apportion Prorated')
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizar o Help.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Atualiza Help do campo SQ9_DATVENC
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Neste campo deve  ser informada a')
AADD(aHelpPor,'data de vencimento da '	         )
AADD(aHelpPor,'certificaçao.'			         )

AADD(aHelpEng,'Enter the certification')
AADD(aHelpEng,'expiration date')
AADD(aHelpEng,'in the field.')

AADD(aHelpSpa,'En este campo debe informarse')
AADD(aHelpSpa,'la fecha de vencimiento de la')
AADD(aHelpSpa,'certificación.')

PutSX1Help("P"+"SQ9_DATVENC"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)

//Atualiza Help do campo RD0_COMENT
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}


AADD(aHelpPor,'Neste campo deve  ser informado'  )
AADD(aHelpPor,'o comentário adicional para o '  )
AADD(aHelpPor,'curriculo eletronico	 '  )
AADD(aHelpEng,'Enter the resume additional' )
AADD(aHelpEng,'information in the' )
AADD(aHelpEng,'field.' )
AADD(aHelpSpa,'En este campo debe informarse' )
AADD(aHelpSpa,'el comentario adicional para' )
AADD(aHelpSpa,'el currículo electrónico' )

PutSX1Help("P"+"RD0_COMENT"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)

//Atualiza Help do campo RD0_QUALIF
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

AADD(aHelpPor,'Neste campo deve  ser informado' )
AADD(aHelpPor,'o sumario das qualificações' )
AADD(aHelpPor,'profissionais'                       )
AADD(aHelpEng,'Enter the professional')
AADD(aHelpEng,'background summary')
AADD(aHelpEng,'in the field.')
AADD(aHelpSpa,'En este campo debe informarse')
AADD(aHelpSpa,'el resumen de las calificaciones')
AADD(aHelpSpa,'profesionales')


PutSX1Help("P"+"RD0_QUALIF",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

//Atualiza Help do campo RBR_ALTQUA
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

AADD(aHelpPor,'Neste campo É informada a')
AADD(aHelpPor,'data de alteração da ')
AADD(aHelpPor,'qualificação profissional')

AADD(aHelpEng,'Enter the professional ')
AADD(aHelpEng,'background modifying date')
AADD(aHelpEng,'in the field.')

AADD(aHelpSpa,'En este campo debe informarse')
AADD(aHelpSpa,'la fecha de modificación de la')
AADD(aHelpSpa,'calificación profesional')

PutSX1Help("P"+"RBR_ALTQUA"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)

//Atualiza Help do campo RD0_ALTCOM
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

AADD(aHelpPor,'Neste campo É informada a')
AADD(aHelpPor,'data de alteração do ')
AADD(aHelpPor,'comentário adicional')
AADD(aHelpEng,'Enter the additional information')
AADD(aHelpEng,'modifying date in')
AADD(aHelpEng,'the field.')
AADD(aHelpSpa,'En este campo debe informarse')
AADD(aHelpSpa,'la fecha de modificación del')
AADD(aHelpSpa,'comentario adicional')

PutSX1Help("P"+"RD0_ALTCOM"	,aHelpPor,aHelpEng,aHelpSpa,lUpDate)


If lSX3
	cTexto := OemToAnsi(STR0037)+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UpdSQ9Curric³ Autor ³ Joeudo Santana     ³ Data ³ 25/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transfere dados 											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UpdSQ9Curric()	                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ UPDCURRIC                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdSQ9input()

Local aCodTip	:={}
Local aCertific	:={}
Local cCodRd0	:= ""

Begin Transaction


// Obtem Tipo Certificação

If ChkFile("SQX",.T.)
	DbSelectArea("SQX")
	SQX->(DbGotop())
	While !SQX->(Eof())
		If SQX->QX_TIPO == "4"
			Aadd(aCodTip,SQX->QX_CODIGO)
		Endif
		SQX->(DbSkip())
	EndDo
Endif
// Obtem Certificacoes

If ChkFile("SQT",.T.)
	DbSelectArea("SQT")
	SQT->(DbGotop())
	While !SQT->(Eof())
		If Ascan(aCodTip, { |x| x == SQT->QT_TIPO }  ) > 0
			Aadd(aCertific, SQT->QT_CURSO)
		Endif
		SQT->(DbSkip())
	EndDo
Endif

If ChkFile("SQ9",.T.)
	lExistRD0 := ChkFile("DR0",.T.)
	SQ9->(DbCloseArea())
	DbSelectArea("SQ9")
	SQ9->(DbGotop())
	While !SQ9->(Eof())
		
		// Transfere valor do campo Q9_DATA para campo Q9_DATVENC
		
		If Ascan(aCertific, { |x| x == SQ9->Q9_CURSO} ) > 0
			
			RecLock("SQ9", .F.)
			SQ9->Q9_DATVENC	:= SQ9->Q9_DATA
			SQ9->Q9_DATA 	:= SQ9->Q9_DTINI
			MsUnLock()
			
		Endif
		
		// Transfere dados referentes a:	Sumario das minhas qualificacoes(@QUAL) e Comentarios adicionais(@COMT)
		
		If Alltrim(SQ9->Q9_CURSO) == "@QUAL"   	.or.  Alltrim(SQ9->Q9_CURSO) == "@COMT"
			
			//Transfere codigos dos campos memo
			
			cCodRd0	:= fGetPessoa("SRA",xFilial("SRA")+SQ9->Q9_MAT)
			If lExistRD0
				RD0->(DbCloseArea())
				DbSelectArea("RD0")
				RD0->(DbSetOrder(1))
				If RD0->(DbSeek(xFilial("RD0")+cCodRd0	))
					
					If Alltrim(SQ9->Q9_CURSO) == "@QUAL"
						RecLock("RD0", .F.)
						RD0->RD0_CODQUA	:= SQ9->Q9_CODQUA
						RD0->RD0_ALTQUA	:= SQ9->Q9_DTALTER
						MsUnlock()
					Elseif Alltrim(SQ9->Q9_CURSO) == "@COMT"
						RecLock("RD0", .F.)
						RD0->RD0_CODCOM	:= SQ9->Q9_CODCOM
						RD0->RD0_ALTCOM	:= SQ9->Q9_DTALTER
						MsUnlock()
					EndIf
					
					RecLock("SQ9", .F.)
					dbDelete()
					MsUnlock()
				EndIf
			Endif
		EndIf
		
		SQ9->(DbSkip())
	EndDo
Endif

If ChkFile("RDY",.T.)
	DbSelectArea("RDY")
	RDY->(DbGotop())
	While !RDY->(Eof())
		If Alltrim(RDY->RDY_CAMPO) == "Q9_CODQUA"
			RecLock("RDY", .F.)
			RDY->RDY_CAMPO :=  "RD0_CODQUA"
			MsUnlock()
		EndIf
		If Alltrim(RDY->RDY_CAMPO) == "Q9_CODCOM"
			RecLock("RDY", .F.)
			RDY->RDY_CAMPO :=  "RD0_CODCOM"
			MsUnlock()
		EndIf
		RDY->(DbSkip())
	EndDo
Endif
End Transaction

Return

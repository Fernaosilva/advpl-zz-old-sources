#INCLUDE "protheus.ch"                                                                                    
#INCLUDE "UPDGHPAD.ch"
#INCLUDE "TOPCONN.CH"
         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDPLSCL  ³ Autor ³ Saude                 ³ Data ³ 24/07/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualizacao das tabelas do PLS   				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Plano de Saude, RDC                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function UPDPLSCL()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca			:= 0
Local aSays			:= {}, aButtons := {}
Local aRecnoSM0		:= {}
Local lOpen     	:= .F.
Private nModulo 	:= 33 // modulo SIGAPLS
Private cMessage
Private aArqUpd		:= {}
Private aREOPEN		:= {}
Private oMainWnd
Private cCadastro	:= STR0001 // "Compatibilizador de Dicionários x Banco de dados"
Private cCompat		:= "UPDPLSCL"
Private cFnc		:= "TPXJKD"
Private cRef		:= "Histórico de Risco/Setor na Promoção da Saúde"
Set Dele On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002)  //"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,"
aadd(aSays,STR0003)//"e demais ajustes referentes a FNC abaixo:"
aadd(aSays,"   Chamado: " + cFnc)
aadd(aSays,STR0004 + cRef)  //"   Referência: "
aadd(aSays," ")
aadd(aSays, STR0005)   //"Atenção: efetuar backup dos dicionários e do banco de dados previamente "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro, aSays, aButtons,, 230 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa calculo                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso(STR0006, STR0007, {STR0041,STR0042}) == 1 // "Sim" ### "Não"
		Processa({||UpdEmp(aRecnoSM0,lOpen)},STR0008,STR0009,.F.)
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do programa                                                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return()

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun??o    ³ProcATU   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ProcATU(lEnd,aRecnoSM0,lOpen)
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= STR0043 + " (*.TXT) |*.txt|" // "Arquivos Texto"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local cCodigo		:= ""


ProcRegua(1)
IncProc(STR0010)//"Verificando integridade dos dicionários...."

If lOpen

	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		DbSelectArea("SM0")
		DbGotop()
		SM0->(dbGoto(aRecnoSM0[nI,9]))

		If !aRecnoSM0[nI,1]
			loop
		Endif
		lSel:=.T.

		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, SM0->M0_CODFIL)

		nModulo := 51 // modulo SIGAHSP
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0025 + aRecnoSM0[nI][2]//"Grupo Empresa: "

		ProcRegua(8)


		If  SM0->M0_CODIGO <> cCodigo   //Só irá executar manutenção no SX se For Grupo Empresas Diferentes

			Begin Transaction

				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza o dicionario de dados.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				IncProc("Atualizando Dicionário de Tabelas - SX2")
				cTexto += GeraSX2()

				IncProc("Atualizando Dicionário de de Dados - SX3")
				cTexto += GeraSX3()

				IncProc("Atualizando Dicionário de Arquivos de Indices - SIX")
				cTexto += GeraSIX()
				IncProc("Atualizando Dicionário de de Dados - SX1")				
				cTexto +=GeraSX1()

				IncProc("Atualizando Dicionário de de Dados - SXB")				
				cTexto +=GeraSXB()
				
			End Transaction


			cCodigo := SM0->M0_CODIGO
		Endif

		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(STR0016 +"["+aArqUpd[nx]+"]")
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(STR0017,STR0019 + aArqUpd[nx] + STR0018 ,{STR0030},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : " //". Verifique a integridade do dicionario e da tabela."  // "Continuar"
				cTexto += STR0019 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
			EndIf
			dbSelectArea(aArqUpd[nx])
		Next nX

		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI

	If lOpen

		cTexto 				:= STR0020 + CHR(13) + CHR(10) + cTexto //"Log da atualizacao "

		If !lSel
			cTexto+= STR0026//"Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)

		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
		DEFINE MSDIALOG oDlg TITLE STR0021+" ["+cFnc+"]"+ STR0022  From 3,0 to 340,417 PIXEL  //"Atualizador   Atualizacao concluida."
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER

	EndIf

EndIf
Return(Nil)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun??o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyOpenSM0Ex()

Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep( 500 )
Next nLoop

If !lOpen
	Aviso( STR0017, STR0023, { "Ok" }, 2 ) //Atenção , "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf

Return( lOpen )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun?ao    ³ GeraSX2  ³ Autor ³ Saude                 ³ Data ³04/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GeraSX2()
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

AADD(aRegs,{"BOK"," ","BOK990"	,"Hist. Movimentaçoes"		,"Hist. Movimentaçoes"		  ,"Hist. Movimentaçoes"			,"","E","E","E",00,"","BOK_FILIAL+BOK_SEQNRO","S",33,""})
dbSelectArea("SX2")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	dbSetOrder(1)
	lInclui := !DbSeek(aRegs[i, 1])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX2", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

RestArea(aArea)
Return('SX2 : ' + cTexto  + CHR(13) + CHR(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun?ao    ³ GeraSX3  ³ Autor ³ MICROSIGA             ³ Data ³26/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GeraSX3()
Local aArea		:= GetArea()
Local i      	:= 0
Local j      	:= 0
Local aHelp		:= {}
Local aHelpE	:= {}
Local aHelpI	:= {}
Local cHelp		:= ''
Local aRegs  	:= {}
Local cTexto 	:= ''
Local lInclui	:= .F.


aRegs  := {}
//Movimentaçao/Elegiveis
//		  ARQUIVO ORDEM   CAMPO     	TIPO  TAMANHO   	DECIMAL	TITULO									     	DESCRIC			                                                               	 		PICTURE   	VALID	USADO		      RELACAO F3  	NIVEL   RESERV		CHECK	TRIGGER PROPRI  BROWSE 	VISUAL	CONTEXT		OBRIGAT VLDUSER	CBOX	CBOXSPA		CBOXENG		PICTVAR		WHEN 	INIBRW GRPSXG  FOLDER 	PYME 	CONDSQL CHKSQL 	IDXSRV 	ORTOGRA IDXFLD TELA    AGRUP
AADD(aRegs,{"BOK","01","BOK_FILIAL","C",FWSizeFilial(),	00,	"Filial"		,"Sucursal"		,"Branch"			,"Filial do Sistema"	, "Sucursal del Sistema"  	, "System Branch"			,""	 ,""				,""					,""		,""		,	01,		"şA",		"",	"",	"",	"" ,	"" ,	"", 		"",	"",	"",	"",		"",		"",	"",	"",	"033",	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOK","02","BOK_SEQNRO","C" ,06,				00, "Nro Sequenc."	,"Nro Sequenc."	,"Nro Sequenc."	,"Num Sequenc. Historico."	,"Num Sequenc. Historico."	,"Num Sequenc. Historico."	,"@!",""				,"€€€€€€€€€€€€€€","IIF(INCLUI, GETSXENUM('BOK','BOK_SEQNRO',, 1),BOK->BOK_SEQNRO)"	,""		,01,"ÿÀ"		,""		,""		,""		,"S"	,"V"	,"R"		,""		,""		,""									,""									,""									,""		,""		,""		,""		,""		,"S"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOK","03","BOK_NROSEQ","C" ,06,				00, "Nro Seq Ele."	,"Nro Seq Ele."	,"Nro Seq Ele."	,"Num Sequenc. da Elegib."	,"Num Sequenc. da Elegib."	,"Num Sequenc. da Elegib."	,"@!",""				,"€€€€€€€€€€€€€€",""	,""		,01,"ÿÀ"		,""		,""		,""		,"S"	,"V"	,"R"		,""		,""		,""									,""									,""									,""		,""		,""		,""		,""		,"S"	,""		,"","N","N","N","","N","N","N"})
AADD(aRegs,{"BOK","04","BOK_CODPRO","C",06				,00,"Cod Programa"		,"Cod Programa"	,"Cod Programa"		,"Cod. programa de Saude"	,"Cod. programa de Saude"	,"Cod. programa de Saude"		,"@!"	,"","€€€€€€€€€€€€€€€"	,"",""		,01,"şÀ","","","","S","V","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOK","05","BOK_TPHIST","C",01 					,00,"Tipo Hist."		,"Tipo Hist."	,"Tipo Hist."	,"Tipo Historico"   , "Tipo Historico"	, "Tipo Historico"	,"@!","Pertence('01')"	,"€€€€€€€€€€€€€€"	,""	,""		,   01,		"ÿÀ",		"",	"",	"",	"S",	"V",	"R",		"", "","0=Setor;1=Risco","0=Setor;1=Risco","0=Setor;1=Risco","","","","   "," ","N","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOK","06","BOK_GRARII","C" ,02,      			00, "Gr.Risco Ant"	,"Gr.Risco Ant"	,"Gr.Risco Ant"	,"Grau Risco Anterior"  		, "Grau Risco Anterior"		, "Grau Risco Anterior" 	 	,"@!",""				,"€€€€€€€€€€€€€€"	,"BOM->BOM_GRARIS"		,""		,	01,		"ÿÀ",		"",	"S",	"",	"S",	"A",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOK","07","BOK_CLARII","C" ,50,      			00, "Risco Anteri"	,"Risco Anteri"	,"Risco Anteri"	,"Descr. Risco Anterior"	, "Descrição Risco Atual"		, "Descrição Risco Atual" 	 	,"@!",""				,"€€€€€€€€€€€€€€"	,'IIf(!INCLUI,Posicione("BOB",2,xFilial("BOB")+BOK->BOK_GRARII+BOK->BOK_CODPRO,"BOB_RISCO")," ") '		,""		,	01,		"şÀ",		"",	"",	"",	"S",	"V",	"V",		"",	"",	"",	"",		"",		"",	"",	"Posicione('BOB',2,xFilial('BOB')+BOK->BOK_GRARII+BOK->BOK_CODPRO,'BOB_RISCO')",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOK","08","BOK_GRARIF","C" ,02,      			00, "Gr.Risco Atu"	,"Gr.Risco Atu"	,"Gr.Risco Atu"	,"Grau Risco Atual"  		, "Grau Risc Atual"		, "Grau Risc Atual" 	 	,"@!",""				,"€€€€€€€€€€€€€€"	,"BOM->BOM_GRARIS"		,""		,	01,		"ÿÀ",		"",	"S",	"",	"S",	"A",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOK","09","BOK_CLARIF","C" ,50,      			00, "Risco Atual"	,"Risco Atual"	,"Risco Atual"	,"Descr. Risco Atual"	, "Descrição Risco Atual"		, "Descrição Risco Atual" 	 	,"@!",""				,"€€€€€€€€€€€€€€"	,'IIf(!INCLUI,Posicione("BOB",2,xFilial("BOB")+BOK->BOK_GRARIF+BOK->BOK_CODPRO,"BOB_RISCO")," ") '		,""		,	01,		"şÀ",		"",	"",	"",	"S",	"V",	"V",		"",	"",	"",	"",		"",		"",	"",	"Posicione('BOB',2,xFilial('BOB')+BOK->BOK_GRARIF+BOK->BOK_CODPRO,'BOB_RISCO')",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOK","10","BOK_CODLOI","C" ,03,				00, "Cd.Local Ant"	,"Cd.Local Ant"	,"Cd.Local Ant"	,"Codigo Local Anter"	,"Codigo Local Anter "	,"Codigo Local Anter"	,"@!"," "		,"€€€€€€€€€€€€€€"	,"BOM->BOM_CODLOC","" 		,01,"şA","","S","","S","A","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOK","11","BOK_LOCALI","C" ,30,				00, "Desc Loc Ant"	,"Desc Loc Ant" ,"Desc Loc Ant" ,"Local Anterior ","Local Anterior","Local Anterior","@!","                ","€€€€€€€€€€€€€€ ","PLSConLoc(BOK->BOK_CODLOI)","      ",01,"‚À"," "," "," ","S","V","V"," ","" ,"" ,"" ,"","","","Posicione('BD1',1,xFilial('BD1')+PlsIntPad()+BOK->BOK_CODLOI,'BD1_DESLOC') ","   "," ","S"," "," ","N","N","N","               ","   ","N","N","N"})
AADD(aRegs,{"BOK","12","BOK_CODLOF","C" ,03,				00, "Cd.Local Atu"	,"Cd.Local Atu"	,"Cd.Local Atu"	,"Cod. Loc Atual"	,"Cod. Loc Atual"	,"Cod. Loc Atual"	,"@!"," "		,"€€€€€€€€€€€€€€"	,"BOM->BOM_CODLOC","" 		,01,"şA","","S","","S","A","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOK","13","BOK_LOCALF","C" ,30,				00, "Desc Loc Atu"	,"Desc Loc Atu" ,"Desc Loc Atu" ,"Local Atual ","Local Atual","Local Atual","@!","                ","€€€€€€€€€€€€€€ ","PLSConLoc(BOK->BOK_CODLOF)","      ",01,"‚À"," "," "," ","S","V","V"," ","" ,"" ,"" ,"","","","Posicione('BD1',1,xFilial('BD1')+PlsIntPad()+BOK->BOK_CODLOF,'BD1_DESLOC') ","   "," ","S"," "," ","N","N","N","               ","   ","N","N","N"})
AADD(aRegs,{"BOK","14","BOK_MOTIVO","C",230,           		00, "Descr. Mot."		,"Descr. Mot."	,"Descr. Mot." 	,"Descr. Motivo Alteraçao "		,"Descr. Motivo Alteraçao"		,"Descr. Motivo Alteraçao"		,"@!","","€€€€€€€€€€€€€€ "	,""	,""		,01,"şÀ","","","","S","V","R","","","","","","","","","","","S","","","N","N","N","",""})
AADD(aRegs,{"BOK","15","BOK_DATA  ","D" ,08,      			00, "Data"	,"Data "	,"Data"	,"Data Historico"  		, "Data Historico" 		, "Data Historico" 	 	,"@!",""				,"€€€€€€€€€€€€€€"	,""		,""		,	01,		"ÿÀ",		"",	"",	"",	"S",	"A",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOK","16","BOK_HORA  ","C",05   			    ,00,"Hora       "	,"Hora       "	,"Hora       "		,"Hora Historico"		,"Hora Historico" 		,"Hora Historico"		,"99:99"	,""			,"€€€€€€€€€€€€€€"	,"",""		,01,"ÿÀ","","","","S","A","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOK","17","BOK_USUARI","C" ,25,      			00, "Usuario Cad"	,"Usuario Cad"	,"Usuario Cad"	,"Usuario cadastro"  		, "Usuario cadastro"		, "Usuario cadastro" 	 	,"@!",""				,"€€€€€€€€€€€€€€"	,"cUserName"		,""		,	01,		"ÿÀ",		"",	"",	"",	"N",	"V",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})
AADD(aRegs,{"BOK","18","BOK_LOGARQ","C" ,50,      			00, "Log do Arq"	,"Log do Arq"	,"Log do Arq"	,"Log do arquivo"  			, "Log do arquivo"			, "Log do arquivo" 	 		,"@!",""				,""	,"HS_LogArq()"		,""		,	01,		"şA",		"",	"",	"",	"N",	"V",	"R",		"",	"",	"",	"",		"",		"",	"",	"",	""	 ,	"",	"S",	"",	"",	"N",	"N",	"N",	"",	""})

dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

If(Ascan(aArqUpd, aRegs[i,1]) == 0)
aAdd(aArqUpd, aRegs[i,1])
EndIf

dbSetOrder(2)
lInclui := !DbSeek(aRegs[i, 3])

cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

RecLock("SX3", lInclui)
For j := 1 to FCount()
	If j <= Len(aRegs[i])
		If allTrim(Field(j)) == "X2_ARQUIVO"
			aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
		EndIf
		If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
			Loop
		Else
			FieldPut(j,aRegs[i,j])
		EndIf
	Endif
Next
MsUnlock()
Next i

//HELP - "BOK_FILIAL"
aHelp := { "Indica a filial do sistema."}
cHelp := "BOK_FILIAL"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOK_CODPRO"
aHelp := { "Indica o codigo do programa saude."}
cHelp := "BOK_CODPRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOK_TPHIST"
aHelp := { " Indica o Tipo de Historico que será Gravado."}
aHelp := { " 0=Setor se Houve a Transferencia do Paciente "}
aHelp := { " para outro Setor de atendimento,"}
aHelp := { " 1=Risco se houve alteração do Risco do Paciente"}
cHelp := "BOK_TPHIST"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOK_SEQNRO"
aHelp := { "Codigo Sequencial  ",;
			" dos Registros na Tabela "}
cHelp := "BOK_SEQNRO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOK_NROSEQ"
aHelp := { "Indica o Codigo da ",;
			" Elegibilidade."}
cHelp := "BOK_NROSEQ"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOK_GRARII"
aHelp := { "Indica o Grau da Classificação de Risco Anterior ",;
			" a mudança. "}
cHelp := "BOK_GRARII"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOK_CLARII"
aHelp := { "Indica a Descricao da ",;
			"Classificaçao do Risco anterior  a mudança . "}
cHelp := "BOK_CLARII"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//HELP - "BOK_GRARIF"
aHelp := { "Indica o Grau da Classificação de Risco Atual "}

cHelp := "BOK_GRARIF"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOK_CLARIF"
aHelp := { "Indica a Descricao da ",;
			"Classificaçao do Risco Atual. "}
cHelp := "BOK_CLARIF"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)



//HELP - "BOK_CODLOI"
aHelp := { "Indica o Codigo do ",;
			"Local de Atendimento.",;
			" anterior a Mudança ."}
cHelp := "BOK_CODLOI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOK_LOCAI"
aHelp := { "Indica o Local de Atendimento.",;
			" Anterior a Mudança."}
cHelp := "BOK_LOCAI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)



//HELP - "BOK_CODLOF"
aHelp := { "Indica o Codigo do ",;
			"Local de Atendimento.",;
			" Atual ."}
cHelp := "BOK_CODLOF"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOK_LOCAF"
aHelp := { "Indica o Local de Atendimento.",;
			" Atual."}
cHelp := "BOK_LOCAF"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//HELP - "BOK_DATA"
aHelp := { "Indica a Data da  ",;
			" efetivação da Mudança "}
cHelp := "BOK_DATA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//HELP - "BOK_HORA"
aHelp := { "Indica a Hora da  ",;
			" efetivação da Mudança "}
cHelp := "BOK_HORA"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//HELP - "BOK_MOTIVO"
aHelp := { "Indica a Descricao do ",;
			"Motivo de Alteração."}
cHelp := "BOK_MOTIVO"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOK_USUARI"
aHelp := { "Indica o Usuario cadastro."}
cHelp := "BOK_USUARI"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)

//HELP - "BOK_LOGARQ"
aHelp := { "Indica o Log do arquivo."}
cHelp := "BOK_LOGARQ"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)



aRegs  := {}
//Programas de Saúde
//		  ARQUIVO ORDEM	CAMPO      TIPO  TAMANHO     DECIMAL TITULO,								     	DESCRIC			                                                               	      	PICTURE   	VALID	        USADO		    	RELACAO	   													 	 F3		NIVEL RESERV	CHECK	TRIGGER PROPRI  BROWSE 	VISUAL	CONTEXT		OBRIGAT VLDUSER	CBOX 		  						CBOXSPA			   					CBOXENG 							PICTVAR WHEN 			INIBRW GRPSXG  FOLDER 	PYME 	CONDSQL CHKSQL 	IDXSRV 	ORTOGRA, IDXFLD 	TELA    AGRUP

AADD(aRegs,{"BOS","18","BOS_CODLOC","C",03				,00, "Cd.Local    "	,"Cd.Local    "	,"Cd.Local    "	,"Codigo Local Atend     ","Codigo Local Atend     ","Codigo Local Atend     ","@!",""					,"€€€€€€€€€€€€€€","BOQ->BOQ_CODLOC","",01,"şA","","S","","S","V","R","" ,"","","","","","","",""	,"","S","","","N","N","N","","N","N","N"})
AADD(aRegs,{"BOS","19","BOS_LOCAL ","C",30				,00, "Descricao   "	,"Descripcion " ,"Attend. Loc." ,"Local Atendimento      ","Lugar de Atencion      ","Attendance location    ","@!",""					,"€€€€€€€€€€€€€€ ","PLSConLoc(BOS->BOS_CODLOC)","      ",01,"‚À"," "," "," ","S","V","V"," ","" ,"" ,"" ,"","","","Posicione('BD1',1,xFilial('BD1')+PlsIntPad()+BOS->BOS_CODLOC,'BD1_DESLOC')","   "," ","S"," "," ","N","N","N","               ","   ","N","N","N"})
dbSelectArea("SX3")
dbSetOrder(1)

For i := 1 To Len(aRegs)

	If(Ascan(aArqUpd, aRegs[i,1]) == 0)
		aAdd(aArqUpd, aRegs[i,1])
	EndIf

	dbSetOrder(2)
	lInclui := !DbSeek(aRegs[i, 3])

	cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

	RecLock("SX3", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aRegs[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i


//HELP - "BOS_CODLOC"

aHelp := { "Indica o Codigo do ",;
			"Local de Atendimento.",;
			" que gerou o Alerta."}
cHelp := "BOS_CODLOC"
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


//HELP - "BOS_LOCAL "

aHelp := { "Descrição do ",;
			"Local de Atendimento.",;
			" que gerou o alerta."}
cHelp := "BOS_LOCAL "
PutHelp("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)


Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun?ao    ³ GeraSIX  ³ Autor ³ Saude                 ³ Data ³04/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GeraSIX()
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aSIX  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.


aAdd(aSIX,{	"BOK",;//INDICE
				"1",;//ORDEM
				"BOK_FILIAL+BOK_NROSEQ",;//CHAVE
				"Filial+Num. Sequencial da Elg.",;//DESCRICAO
				"",;//DESCSPA
				"",;//DESCENG
				"S",;//PROPRI
				"",;//F3
				"",;//NICKNAME
				""})//SHOWPESQ


				
				
dbSelectArea("SIX")
dbSetOrder(1)

For i := 1 To Len(aSIX)

	If(Ascan(aArqUpd, aSIX[i,1]) == 0)
		aAdd(aArqUpd, aSIX[i,1])
	EndIf

	dbSetOrder(1)
	lInclui := !DbSeek(aSIX[i, 1] + aSIX[i, 2])
	If !lInclui
		TcInternal(60,RetSqlName(aSIX[i, 1]) + "|" + RetSqlName(aSIX[i, 1]) + aSIX[i, 2])
	Endif

	cTexto += IIf( aSIX[i,1] $ cTexto, "", aSIX[i,1] + "\")

	RecLock("SIX", lInclui)
	For j := 1 to FCount()
		If j <= Len(aSIX[i])
			If allTrim(Field(j)) == "X2_ARQUIVO"
				aSIX[i,j] := SubStr(aSIX[i,j], 1, 3) + SM0->M0_CODIGO + "0"
			EndIf
			If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
				Loop
			Else
				FieldPut(j,aSIX[i,j])
			EndIf
		Endif
	Next
	MsUnlock()
Next i

RestArea(aArea)

Return('SIX : ' + cTexto  + CHR(13) + CHR(10))




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX1  ³ Autor ³ Segmento Saude        ³ Data ³ 11.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1 - Perguntas       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao Saúde                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX1()
Local aArea 	:= GetArea()
Local aRegs 	:= {}
Local i	  		:= 0
Local j     	:= 0
Local lInclui	:= .F.
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local cTexto    := ''

  

cPerg 	:= PADR("PMPRO05", Len(SX1->X1_GRUPO))
aRegs 	:= {}
AADD(aRegs,{cPerg,"01","Local ?                       ","                              ","                              ","MV_CH1","C",03,00,00,"G"," ","MV_PAR01       ","               ","               ","               ","                                                            ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","BD1PLS"," ","   ","              ","@!                                      ","      "})


dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
	lInclui := !dbSeek(cPerg + aRegs[i,2])
	RecLock("SX1", lInclui)
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Endif
	Next
	MsUnlock()
	
	aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
	If i == 1
		AADD(aHelpPor,"Informe o Local de Atendimento " )
		AADD(aHelpPor," que será Transferido o Paciente " )											
	EndIf
	
	PutSX1Help("P."+alltrim(cPerg)+aRegs[i,2]+".",aHelpPor,aHelpEng,aHelpSpa)
	
	cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
Next  
// Cria grupo de perguntas PLRPRO02
cPerg 									:= PADR("PMPRO06", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Tipo Historico ?                    ","                              ","                              ","MV_CH1","C",01,00,00,"C","NaoVazio()","MV_PAR01       ","Local Atend.               ","               ","               ","                                                      ","               ","Grau Risco               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","               "," ","               ","               ","               ","          "," ","   "," ","   ","              ","                                       ","      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"Informe o tipo de Historico de ")
    AADD(aHelpPor," Alteração para a exibição na Grid ")
  ENDIF
    PutSX1Help("P."+alltrim(cPerg)+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next


RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun?ao    ³ GeraSXB  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''
Local nTamSeek  := Len( SXB->XB_ALIAS )

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}


//RISCO PADRÃO
AADD(aSXB,{"BOBPAK","1","01","DB","Grau Risco          ","Grau Risco          ","Grau Risco          ","BOB                                                                                                                                                                                                                                                       "," "})
AADD(aSXB,{"BOBPAK","2","01","01","Grau                ","Grau                ","Grau                "," "," "})
AADD(aSXB,{"BOBPAK","2","02","02","Risco               ","Risco               ","Risco               "," "," "})
AADD(aSXB,{"BOBPAK","4","01","01","Grau                ","Grau                ","Grau                ","BOB->BOB_GRAU                                                                                                                                                                                                                                             "," "})
AADD(aSXB,{"BOBPAK","4","01","02","Risco               ","Risco               ","Risco               ","BOB->BOB_RISCO                                                                                                                                                                                                                                            "," "})
AADD(aSXB,{"BOBPAK","4","02","01","Codigo              ","Codigo              ","Code                ","BOB->BOB_GRAU                                                                                                                                                                                                                                             "," "})
AADD(aSXB,{"BOBPAK","4","02","02","Descricao           ","Descripcion         ","Description         ","BOB->BOB_RISCO                                                                                                                                                                                                                                            "," "})
AADD(aSXB,{"BOBPAK","5","01","  ","                    ","                    ","                    ","BOB->BOB_GRAU                                                                                                                                                                                                                               "," "})
AADD(aSXB,{"BOBPAK","6","01","  ","                    ","                    ","                    ","BOB->BOB_CODPRO == BOM->BOM_CODPRO                                                                                                                                                                                                                        "," "})

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)

	If !MsSeek(PadR(aSXB[i,1], nTamSeek ) +aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	Endif
	cTexto += aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]+CHR(13)+CHR(10)
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j

	dbCommit()
	MsUnLock()
	IncProc("Atualizando consultas padroes...") //"Atualizando consultas padroes..."
Next i

Return('SXB : ' + cTexto  + CHR(13) + CHR(10))


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun??o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function  UpdEmp(aRecnoSM0,lOpen)

	Local cVar     := Nil
	Local oDlg     := Nil
	Local cTitulo  := STR0027  //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
	Local lMark    := .F.
	Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
	Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
	Local oChk     := Nil
	Local bCode := {||oDlg:End(),Processa({|lEnd| ProcATU(@lEnd,aRecnoSM0,lOpen)},STR0008,STR0009,.F.)} //"Processando","Aguarde, processando preparação dos arquivos"
	Local nI :=0
	Local aRecSM0 :={}

	Private lChk     := .F.
	Private oLbx := Nil


	If ( lOpen := MyOpenSm0Ex() )
		dbSelectArea("SM0")


/////////////////////////////////////////
//| Carrega o vetor conforme a condicao |/
//////////////////////////////////////////
		dbGotop()

		aRecSM0:=FWLoadSM0()


		For nI := 1 to  len(aRecSM0)
			Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
		Next nI

///////////////////////////////////////////////////
//| Monta a tela para usuario visualizar consulta |
///////////////////////////////////////////////////
		If Len( aRecnoSM0 ) == 0
			Aviso( cTitulo, STR0028, {"Ok"} ) //"Nao existe bancos a consultar"
			Return
		Endif

		DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL

		@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
			" ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" ;
			SIZE 335,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())

		oLbx:SetArray( aRecnoSM0)
		oLbx:bLine := {|| {Iif(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
			aRecnoSM0[oLbx:nAt,2],;
			aRecnoSM0[oLbx:nAt,3],;
			aRecnoSM0[oLbx:nAt,4],;
			aRecnoSM0[oLbx:nAt,5],;
			aRecnoSM0[oLbx:nAt,6],;
			aRecnoSM0[oLbx:nAt,7],;
			aRecnoSM0[oLbx:nAt,8],;
			Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))}}

////////////////////////////////////////////////////////////////////
//| Para marcar e desmarcar todos existem duas opçoes, acompanhe...
////////////////////////////////////////////////////////////////////


		@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0029 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
		ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())

		DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg CENTER
	Endif

	Return











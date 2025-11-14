#include "Fivewin.ch"
#include "TBICONN.ch"
#include "Repa070.ch"

// Defines referentes ao aArquivos

#Define ScCodTrans 1
#Define ScArqPai   2
#Define ScChavePai 3
#Define ScAlias    4
#Define ScIndice   5
#Define ScModo     6
#Define SlEnvMat   7
#Define SlAllFil   8
#Define ScControle 9
#Define SlAltFil   10
#Define SlAltRes   11
#Define SlEnvia    12

// Defines referentes ao aRegistros

#Define RcCodTrans 1
#Define RcAlias    2
#Define RnRecno    3
#Define RlEnvMat   4
#Define RcCodFil   5
#Define RlAltFil   6
#Define RlAltRes   7
#Define RcChaveReg 8
#Define RcIndice   9
#Define RcLinkReg  10
#Define RnDelete   11
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³REPA070   ³ Autor ³ Guilherme C. Leal     ³ Data ³ 20020517 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exportacao de dados por Transaçoes.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function REPA070(cCodEmp,cCodFil,cHoraStart)
Local cReplExc   := ""
Local cFilterSX2 := ""
Local bFilterSX2 := {|| Nil }

Private aIndexOZ5  := {}
Private cFilOZ5    := ""
Private bFiltraBrw := {|| NIL }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina automatica de exportacao, se os parametros de codigo da empresa e da fi- ³
//³ lial estiverem preenchidos, significa que sera rodado a exportacao automatica.  ³
//³ Comando do atalho:                                                              ³
//³ C:\Protheus507\BIN\AP5RMT.EXE -P="REPA070" -Q -M -A="99" -A="01" -E=REPLICA     ³
//³ Onde: -P=nome da funcao, -Q=para nao apresentar tela, -M=para permitir criar    ³
//³       mais de um remote, -A=parametro -E=environment                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cCodEmp != Nil
	cCodFil := Iif(cCodFil==Nil,"01",cCodFil)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Comando para executar automaticamente a abertura de arquivos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PREPARE ENVIRONMENT EMPRESA cCodEmp FILIAL cCodFil MODULO "REP" TABLES "OZ1", "OZ2", "OZ4", "OZ5", "OZ6", "SID"
Endif

Private aRotina := {{ OemtoAnsi(STR0001), "AxPesqui"  , 0 , 1},;
                     { OemtoAnsi(STR0002), "A070Envia" , 0 , 2}}

Private lArqExcl := .F.   // Abertura de arq. exclusivos/compartilhados
If !ChkCfgTpl()
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina automatica de exportacao.                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRep070Auto := Iif(cCodEmp==NIL,.F.,.T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := OemtoAnsi(STR0003)

cReplExc := GetMv("MV_REP_EXC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Determina se a replica rodar  em modo exclusivo ou nao.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cReplExc == Nil .Or. lRep070Auto
	lArqExcl := .F.
ElseIf cReplExc == "N"
	cMens := OemToAnsi(STR0006) +Chr(13)
	cMens += OemToAnsi(STR0007) +Chr(13)
	cMens += OemToAnsi(STR0008) +Chr(13)
	cMens += OemToAnsi(STR0009) +Chr(13)
	cMens += OemToAnsi(STR0010) +Chr(13)
	
	IF !MsgYesNo(cMens,OemToAnsi(STR0011))
		Return
	Endif
	lArqExcl := .F.
Else
	cMens := OemToAnsi(STR0006) +Chr(13)
	cMens += OemToAnsi(STR0012) +Chr(13)
	cMens += OemToAnsi(STR0013) +Chr(13)
	cMens += OemToAnsi(STR0014) +Chr(13)
	cMens += OemToAnsi(STR0015) +Chr(13)
	
	IF !MsgYesNo(cMens,OemToAnsi(STR0011))
		Return
	Endif
	lArqExcl := .T.
Endif

cFilterSX2 := SX2->(DbFilter())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso exista filtro ativo, guarda o code-block            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( cFilterSX2 ) 
	bFilterSX2 := &("{|| " + SX2->(DbFilter()) + "}")
EndIf 	
	

SX2->(DbSetOrder(1))
SX2->(DbClearFilter())


If !lRep070Auto
	cFilOZ5 := "OZ5_USADO != 'N'"
	bFiltraBrw := {|x| FilBrowse("OZ5",@aIndexOZ5,@cFilOZ5) } 
	Eval(bFiltraBrw)
	OZ5->(MsSeek(xFilial()))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mBrowse( 6, 1,22,75,"OZ5",,,,,,) 
	EndFilBrw("OZ5",@aIndexOZ5)
	
Else

	If !EMPTY( cHoraStart )
		WHILE !KillApp()
			If LEFT( Time(), 5 ) == cHoraStart
				ConOut( STR0049 )
				A070ProcExp()
				ConOut( STR0050 )
				Sleep(60000)
			EndIf
			Sleep(5000)
		ENDDO
	Else
		A070ProcExp()
	ENDIF
EndIf

If !lRep070Auto
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa o filtro e restaura as ordens originais.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("OZ5")
	Set Filter to
	dbSetOrder(1)
	
	dbSelectArea("OZ6")
	dbSetOrder(1)
	   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso existisse filtro ativo, restaura                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( cFilterSX2 ) 
		SX2->(dbSetFilter(bFilterSX2,cFilterSX2))
	EndIf 	
Else
	RESET ENVIRONMENT
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RA070Open³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 02/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Determina os alias de arquivo a serem abertos.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RA070Open(cCodEmp,cCodFil)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Repa070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RA070Open(cCodEmp,cCodFil)
Local cArqMnu := ""
Local lFirst  := .T.
Local aTabela := {}
Local cArq := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o Arquivo SX2.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq  := "SX2" + cCodEmp + "0"
dbUseArea( .T.,, cArq, "SX2", .T., .F. )
dbSetIndex(cArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o Arquivo OZ5 e verifica todos os arquivos a serem importados.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX2")
dbSeek( "OZ6" )
cPath := AllTrim(X2_PATH) + AllTrim(X2_ARQUIVO)

dbUseArea(.T.,, cPath,"OZ6",.T.,.F.)
dbSelectArea("OZ6")
dbGoTop()
While !Eof()      
	If Ascan( aTabela, { | x | x == OZ6->OZ6_ALIAS } ) == 0
		Aadd( aTabela, OZ6->OZ6_ALIAS )
		If lFirst
			cArqMnu := '"' + OZ6->OZ6_ALIAS + '"'
			lFirst := .F.                          
		Else
			cArqMnu += ',"' + OZ6->OZ6_ALIAS + '"'
		EndIf
	EndIf
	OZ6->(DbSkip())
EndDo

dbSelectArea("OZ6")
dbCloseArea()

dbSelectArea("SX2")
dbCloseArea()

Return({cArqMnu,aTabela})
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A070Envia ³ Autor ³ Henry Fila            ³ Data ³ 08.06.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exportacao de dados                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A070Envia()
Local cMens := ""

cMens := OemToAnsi(STR0018) + Chr(13)

If MsgYesNo(cMens,OemToAnsi(STR0011))                                         
	Processa({|lEnd| A070ProcExp()},OemToAnsi(STR0017),OemToAnsi(STR0019),.F.)
EndIf

Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A070ProcExp ³Autor  ³ Guilherme C. Leal     ³ Data ³ 20020516 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processamento de Exportacao dos Dados                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A070ProcExp()
Local aTransacao := {}
Local aArquivos  := {}
Local cPref      := ""
Local cMSExp     := ""
Local cResp      := ""
Local cModo      := ""
Local nI         := 0
Local aRegistros := {}
Local aArqs      := {}
Local lErase     := .T.
Local lRet			:= .T.

SX2->(DbSetOrder(1))
SX2->(DbClearFilter())


OZ6->(DbSetOrder(1))

Private aTpArq   := {}
Private nHdlLog  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre e valida todos os arquivos a serem exportados           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("OZ5")
DbSetOrder(1)
OZ5->(MsSeek(xFilial()))

While OZ5->(!Eof()) .and. OZ5->OZ5_FILIAL == OZ5->(xFilial())
	If OZ5->OZ5_USADO == "N"
		OZ5->(DbSkip())
		Loop
	EndIf
	AAdd(aTransacao,OZ5->OZ5_CODTRA)
	If OZ6->(MsSeek(xFilial("OZ6")+OZ5->OZ5_CODTRA))

		While OZ6->(!Eof()) .And. xFilial("OZ6")+OZ5->OZ5_CODTRA == OZ6->OZ6_FILIAL + OZ6->OZ6_CODTRA
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o SINDEX p/ obter a Chave de Pesquisa.              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SIX->(MsSeek(OZ6->OZ6_ALIAS + OZ6->OZ6_NUMCHA))
				If !Empty(OZ6->OZ6_NICKN) .And. SIX->NICKNAME != OZ6->OZ6_NICKN
			  		SIX->(DbGotop())
			  		SIX->(dbSeek(OZ6->OZ6_ALIAS,.T.))
					Do While SIX->(!Eof()) .And. SIX->INDICE == OZ6->OZ6_ALIAS
			      		If SIX->NICKNAME == OZ6->OZ6_NICKN 
			        		Exit
			      		Endif
			      		SIX->(Dbskip())
			   		Enddo
			     Endif
			EndIf
			
			SX2->(MsSeek(OZ6->OZ6_ALIAS))
			cModo := SX2->X2_MODO
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Adiciona o arquivo no Array, com suas caracteristicas.       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AAdd(aArquivos,{OZ6->OZ6_CODTRA,OZ6->OZ6_ARQPAI,OZ6->OZ6_CHAVE,OZ6->OZ6_ALIAS,SIX->ORDEM,cModo,OZ6->OZ6_ENVMAT=="S",OZ5->OZ5_ALLFIL=="S",OZ6->OZ6_CONTRO,OZ6->OZ6_ALTFIL == "S" .And. cModo == "E",OZ6->OZ6_ALTRES=="S",OZ6->OZ6_ENVIA!="N"})
			If lArqExcl
				If !MA280FLock(OZ6->OZ6_ALIAS)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Fecha todos os arquivos e reabre-os de forma compartilhada   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbCloseAll()
					OpenFile(SubStr(cNumEmp,1,2))
					EndFilBrw("OZ5",@aIndexOZ5)
					aIndexOZ5  := {}
					Eval(bFiltraBrw)
					Return .T.
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Abre indices do arquivo que foi aberto de forma exclusiva.     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					OpenIndx(OZ6->OZ6_ALIAS)
				Endif
		    EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se todos os campos foram criados 						  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    cPref  := PrefixoCpo(OZ6->OZ6_ALIAS)
			cMSExp := cPref +  "_MSEXP"
			cResp  := cPref +  "_MSRESP"
		
			If (OZ6->OZ6_ALIAS)->(FieldPos( cMSExp )) == 0
				// Campo "" n„o encontrado na tabela "" 
				// Este deve ser criado conforme instrucoes do manual
				IF !lRep070Auto
					MsgInfo( STR0025 + cMSExp + OemToAnsi( STR0026 ) + OZ6->OZ6_ALIAS + CRLF + OemToAnsi( STR0027 ) )
				EndIf
				dbCloseAll()
				OpenFile(SubStr(cNumEmp,1,2))
				EndFilBrw("OZ5",@aIndexOZ5)
				aIndexOZ5  := {}
				Eval(bFiltraBrw)
				Return .T.
			ElseIf (OZ6->OZ6_ALIAS)->(FieldPos( cResp )) == 0
				// Campo "" n„o encontrado na tabela "" 
				// Este deve ser criado conforme instrucoes do manual
				IF !lRep070Auto
					MsgInfo( STR0025 + cResp + OemToAnsi( STR0026 ) + OZ6->OZ6_ALIAS + CRLF + OemToAnsi( STR0027 ) )
				EndIf
				dbCloseAll()
				OpenFile(SubStr(cNumEmp,1,2))
				EndFilBrw("OZ5",@aIndexOZ5)
				aIndexOZ5  := {}
				Eval(bFiltraBrw)
				Return .T.
			EndIf
			OZ6->(DbSkip())
		EndDo
	EndIf
	OZ5->(DbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Organiza o Array por Transacao + Arquivo Pai para buscar os Filhos.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ASort(aArquivos,,,{|x,y| x[ScCodTrans]+x[ScArqPai] < y[ScCodTrans]+y[ScArqPai]})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca, em todos os arquivos, os registros que serão exportados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Set Deleted Off

BEGIN TRANSACTION
For nI := 1 to Len(aTransacao)
	A070GetRegs(aTransacao[nI],,aArquivos,@aRegistros)
	ProcRegua( Len(aRegistros) )
Next nI
aArqs := A070CriaArq(aTpArq)
If Len(aArqs) >0
	If A070WriteFile(aRegistros,aArqs)
		IncProc(STR0029) //"Compactando Arquivos"
		lErase := GetNewPar("MV_RDELARQ",.T.)
		AEval(aArqs,{|x,y| FClose(x[3]),IncProc(),;
				MsCompress(x[2],Left(x[2],Len(x[2])-3) + x[1]),;
				If(lErase,FErase(x[2]),);
				})
//		A070GrvFlag(aRegistros)
	Else
		Set Deleted On
		lRet := .F.
	EndIf
EndIf

END TRANSACTION

If lRet

	Set Deleted On

	If nHdlLog > 0 .And. !lRep070Auto
		If MsgYesNo(STR0030) //"Esta exportação possui registros inválidos, deseja ver o relatório agora?" 
			RepRelLog(nHdlLog)
		EndIf
	EndIf
	FCLose(nHdlLog)
	
	dbCloseAll()
	If !lRep070Auto
		OpenFile(cEmpAnt)
		EndFilBrw("OZ5",@aIndexOZ5)
		OZ5->(MsSeek(xFilial()))
		aIndexOZ5  := {}
		Eval(bFiltraBrw)
	EndIf
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A070RetArq  ³Autor  ³ Guilherme C. Leal     ³ Data ³ 20020516 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna Nome do Proximo arquivo a ser criado.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A070RetArq(cTpArq)
Local cSeqArq := "01"
Local cFilial := SM0->M0_CODFIL
Local cArq    := cFilial + STRZERO( Day( dDataBase ), 2) + STRZERO( Month( dDataBase ), 2) + cSeqArq

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pesquisa a sequencia do arquivo a ser criado para a exportacao.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While FILE( RP070Maker(SuperGetMV("MV_DIREXP")) + cArq  + ".ALL" )
	cSeqArq := StrZero(Val(cSeqArq) + 1,2)
	cArq := GetMv("MV_DIREXP") + cFilial+StrZero(Day(dDataBase),2) + StrZero(Month(dDataBase),2) + cSeqArq + cTpArq
EndDo

Return (cArq)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A070GetRegs ³Autor  ³ Guilherme C. Leal     ³ Data ³ 20020516 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna registros envolvidos na transacao.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A070GetRegs(cTransacao,cAlias,aArquivos,aRegistros,cLinkPai,aRegTran)
Local nPosAlias  := 0
Local nI         := 0
Local cChave     := ""
Local cCodFil    := ""
Local cControle  := ""
Local bFunVldTra := {|| .T. }  // Funcao de validacao da transacao
Local bFunVldReg := {|| .T. }  // Funcao de validacao de cada arquivo da Transacao
Local cTpArqs    := ""
Local lMat       := .F.
Local lAll       := .F.
Local lR070TRAN  := ExistBlock("R070TRAN")
Local lContinua	 := .T.
Local nCounter   := 0
Local cLinkReg   := ""
Local lFirst     := .F.
Local nRegAtu    := 0

If Len(aArquivos) <= 0
	Return .F.
EndIf

Default cAlias    := Space(3)
Default cLinkPai  := cTransacao
If aRegTran=NIL
	lFirst := .T.
EndIf
Default aRegTran  := {}

// Deixa OZ4 na ordem correta.
OZ4->(dbSetOrder(1))

OZ5->(dbSetOrder(1))
If OZ5->OZ5_FILIAL+OZ5->OZ5_CODTRA != xFilial("OZ5")+cTransacao
	// AS TABELAS DE CONTROLE (OZ4, OZ5 e OZ6) NAO DEVEM SER INFLUENCIADAS PELO SET DELETE
	SET DELETE ON
	// Posiciona OZ5
	OZ5->(MsSeek(xFilial("OZ5")+cTransacao))
	SET DELETE OFF
EndIf

// Deixa OZ6 na ordem correta.
OZ6->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca para ver se o arquivo tem algum dependente.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosAlias := AScan(aArquivos,{|x,y| x[ScCodTrans] + x[ScArqPai] == cTransacao + cAlias  })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se não encontra o Alias, sai da rotina.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPosAlias <= 0
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varre cada alias-filho buscando seu registros de acordo com a chave. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := nPosAlias To Len(aArquivos)
	nCounter := 0
	If aArquivos[nI][ScCodTrans] + aArquivos[nI][ScArqPai] != cTransacao + cAlias
		Exit
	EndIf
    DbSelectArea(aArquivos[nI][ScAlias])
	DbSetOrder(Val(RetAsc(aArquivos[nI][ScIndice],2,.F.)))
	DbGotop()

	If !Empty(aArquivos[nI][ScArqPai]) .And. !Empty(aArquivos[nI][ScChavePai])
		DbSelectArea(aArquivos[nI][ScArqPai])
		cChave := RepFilial(aArquivos[nI][ScAlias],aArquivos[nI][ScArqPai]) + &(aArquivos[nI][ScChavePai])
		DbSelectArea(aArquivos[nI][ScAlias])
		MsSeek(cChave,.F.)
	ElseIf aArquivos[nI][SlAllFil]
		cChave := ""
	Else
		cChave := xFilial()
		MsSeek(cChave,.F.)
	EndIf
	
	While !EOF() .And. ( aArquivos[nI][ScAlias]=="SM2" .Or. cChave == Left(&(IndexKey()),Len(cChave)) )
		If !Empty(&(PrefixoCpo(aArquivos[nI][ScAlias])+"_MSEXP"))
			DbSkip()
			Loop
		EndIf                                               
		cCodFil:= ""
		If !Empty(aArquivos[nI][ScControle])
			cControle := &(aArquivos[nI][ScControle])        
			//Funcao UPPER para centros com caracteres em minusculo
			If OZ4->(MsSeek(xFilial("OZ4") + UPPER(cControle)))
				cCodFil:= OZ4->OZ4_CODFIL
			Endif
        EndIf
		++nCounter
        cLinkReg := cLinkPai+aArquivos[nI][ScAlias]+StrZero(nCounter,4)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ PE R070TRAN - Permite definir o que sera considerado na transacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lR070TRAN
			lContinua:= ExecBlock("R070TRAN",.F.,.F.,{aArquivos[nI][ScAlias]})
			If ValType(lContinua) # "L"
				lContinua:= .T.
			EndIf
        EndIf
        
		If lContinua .And. aArquivos[nI][SlEnvia]
			AAdd(aRegistros,{cTransacao,aArquivos[nI][ScAlias],Recno(),aArquivos[nI][SlEnvMat],cCodFil,aArquivos[nI][SlAltFil],aArquivos[nI][SlAltRes],&(IndexKey()),aArquivos[nI][ScIndice],cLinkReg,If(Deleted(),"0","1")})
			If aRegistros[Len(aRegistros)][RlEnvMat] .And. !lMat
				AAdd(aTpArq,"MAT")
				lMat := .T.
			EndIf
			If Empty(aRegistros[Len(aRegistros)][RcCodFil])
				If !lAll
					AAdd(aTpArq,"ALL")
				EndIf
			ElseIf !(aRegistros[Len(aRegistros)][RcCodFil]$cTpArqs)
				AAdd(aTpArq,aRegistros[Len(aRegistros)][RcCodFil])
				cTpArqs += aRegistros[Len(aRegistros)][RcCodFil]
			EndIf
			A070GrvFlag(aRegistros[Len(aRegistros)])
		EndIf
        
		If lContinua
			AAdd(aRegTran,  {cTransacao,aArquivos[nI][ScAlias],Recno(),cLinkReg})
    	EndIf
		
		IncProc( OemToAnsi( STR0023 ) + aArquivos[nI][ScAlias] + " - " + AllTRim(Str(Recno())))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe uma funcao de validacao do arquivo, se sim, executa.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// AS TABELAS DE CONTROLE (OZ4, OZ5 e OZ6) NAO DEVEM SER INFLUENCIADAS PELO SET DELETE
		SET DELETE ON
		OZ6->(MsSeek(xFilial("OZ6") + aArquivos[nI][ScCodTrans] + aArquivos[nI][ScArqPai] + aArquivos[nI][ScAlias],.F.))
		SET DELETE OFF
		If !Empty(OZ6->OZ6_VALIDA)
			bFunVldReg := &("{|aReg| " + Alltrim(OZ6->OZ6_VALIDA) + "(aReg) }")
			nRegAtu := Recno()
			aRet := Eval(bFunVldReg,aRegTran[Len(aRegTran)])
			If ValType(aRet) == "L"
				aRet := {aRet,}
			EndIf
			If ValType(aRet) == "U"
				aRet := {.T.,}
			EndIf
			If !aRet[1]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se a posicao 1 do retorno for .F. grava no arquivo de LOG a Msg retornada. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				A070PutLog(1,aRet[2])
			EndIf
	        DbSelectArea(aArquivos[nI][ScAlias])
			DbSetOrder(Val(RetAsc(aArquivos[nI][ScIndice],2,.F.)))
			MsGoto(nRegAtu)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Recusividade da Rotina. Se o Alias-Filho tb tiver filhos, repete operacao. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nOZ5Recno := OZ5->(Recno())
		A070GetRegs(cTransacao,aArquivos[nI][ScAlias],aArquivos,@aRegistros,cLinkReg,@aRegTran)		
		OZ5->(dbGoTo(nOZ5Recno))

        DbSelectArea(aArquivos[nI][ScAlias])
		DbSetOrder(Val(RetAsc(aArquivos[nI][ScIndice],2,.F.)))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe uma funcao de validacao da Transacao, se sim, executa.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lFirst .And. !Empty(OZ5->OZ5_VALIDA)
			bFunVldTra := &("{|aReg| " + Alltrim(OZ5->OZ5_VALIDA) + "(aReg) }")
			nRegAtu := Recno()
			aRet := Eval(bFunVldTra,aRegTran)
			If ValType(aRet) == "L"
				aRet := {aRet,}
			EndIf
			If ValType(aRet) == "U"
				aRet := {.T.,}
			EndIf
			If !aRet[1]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se a posicao 1 do retorno for .F. grava no arquivo de LOG a Msg retornada. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				A070PutLog(2,aRet[2])
			EndIf
			aRegTran := {}
	        DbSelectArea(aArquivos[nI][ScAlias])
			DbSetOrder(Val(RetAsc(aArquivos[nI][ScIndice],2,.F.)))
			MsGoto(nRegAtu)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe uma funcao de validacao da Transacao, se sim, executa.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lFirst .And. !Empty(OZ5->OZ5_VLDUSR)
			bFunVldTra := &("{|aReg| " + Alltrim(OZ5->OZ5_VLDUSR) + "(aReg) }")
			nRegAtu := Recno()
			aRet := Eval(bFunVldTra,aRegTran)
			If ValType(aRet) == "L"
				aRet := {aRet,}
			EndIf
			If ValType(aRet) == "U"
				aRet := {.T.,}
			EndIf
			If !aRet[1]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se a posicao 1 do retorno for .F. grava no arquivo de LOG a Msg retornada. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				A070PutLog(2,aRet[2])
			EndIf
			aRegTran := {}
	        DbSelectArea(aArquivos[nI][ScAlias])
			DbSetOrder(Val(RetAsc(aArquivos[nI][ScIndice],2,.F.)))
			MsGoto(nRegAtu)

		EndIf
		
		If lFirst .And. Existblock("R070GRV",.T.)
			ExecBlock("R070GRV",.F.,.F.,aRegTran)
		Endif
		
		DbSkip()

	EndDo
	
Next nI


Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A070CriaArq ³Autor  ³ Guilherme C. Leal     ³ Data ³ 20020516 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna registros envolvidos na transacao.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A070CriaArq(aTpArq)
Local aArqs    := {}    // Arquivos gerados na exportacao
//Local aTpArq   := {}    // Extensao dos arquivos que serão gerados na exportacao.
Local nI       := 0
Local cArq     := ""
Local nHdl    := 0

	
//AEval(aRegistros,{|x,y| If(x[RlEnvMat],AAdd(aTpArq,"MAT"),),If(Empty(x[RcCodFil]),AAdd(aTpArq,"ALL"),AAdd(aTpArq,x[RcCodFil]))  })
//AAdd(aTpArq,"OK")
For nI := 1 to Len(aTpArq)
	If AScan(aArqs,{|x,y| x[1]==aTpArq[nI] }) != 0 .Or. AllTrim(aTpArq[nI])==cFilAnt
		Loop
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria arquivos.                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArq := A070RetArq("._" + Left(aTpArq[nI],2))
	nHdl := FCREATE(cArq)
	FWrite( nHdl, R070VerID(), Len(R070VerID() ) )
	AAdd(aArqs,{aTpArq[nI],cArq,nHdl})
Next nI

Return aArqs


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A070Linhas  ³Autor  ³ Guilherme C. Leal     ³ Data ³ 20020516 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera linhas a serem gravadas nos arquivos.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A070WriteFile(aRegistros,aArqs)
Local nI         := 0
Local cReg       := ""
Local aEstrut    := {}
Local aLinRegs   := {}
Local cChave     := ""
Local cArqs      := ""
Local cArqReg    := ""
Local cAlias     := ""
Local lRet       := .T.
Local cCodTrans  := ""
Local cLinkReg   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Organiza Registros por Alias + Deletados + Recno      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ASort(aRegistros,,,{|x,y| x[RcCodTrans]+x[RcAlias]+x[RnDelete]+StrZero(x[RnRecno],12) < y[RcCodTrans]+y[RcAlias]+y[RnDelete]+StrZero(y[RnRecno],12)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta Linhas a serem gravadas nos arquivos.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to Len(aRegistros)
	If cAlias != aRegistros[nI][RcAlias]
        
		If Len(aLinRegs) > 0
			lRet := A070Grava(cCodTrans,aLinRegs,aEstrut,cArqs,aArqs)
		EndIf
		If !lRet
			Return .F.
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicializa as variaveis.                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aLinRegs := {}
		cAlias   := aRegistros[nI][RcAlias]
		aEstrut  := A070RetStru(aRegistros[nI][RcAlias])
		cArqs    := ""
    EndIf

	DbSelectArea(aRegistros[nI][RcAlias])
	MsGoto(aRegistros[nI][RnRecno])
	cReg     := ""

	AEval(aEstrut,{|x,y| cReg += A070RetTxt(x[2],x[3],x[4]) })
	cLinkReg := aRegistros[nI][RcLinkReg]
	cReg += cLinkReg


	If ValType(aRegistros[nI][RcChaveReg]) = "D"
		cChave := StrZero(Day(aRegistros[nI][RcChaveReg]),2)+"/"+StrZero(Month(aRegistros[nI][RcChaveReg]),2)+"/"+Subs(StrZero(Year(aRegistros[nI][RcChaveReg]),4),3,2)
	ElseIf ValType(aRegistros[nI][RcChaveReg]) = "N"
		cChave := Str(aRegistros[nI][RcChaveReg],nTamanho,nDecimal)
	ElseIf ValType(aRegistros[nI][RcChaveReg]) = "L"
		cChave := Iif(aRegistros[nI][RcChaveReg],"T","F")
	Else
		cChave := aRegistros[nI][RcChaveReg]
	EndIf

	cReg += cChave
//**************************************************************************************
	If Deleted()
		cReg    := "D" + cReg
	Else
		cReg    := "A" + cReg
	EndIf
	cArqReg     := ""
	If aRegistros[nI][RlEnvMat] .And. !("MAT"$cArqs)
		cArqs += "MAT|"
	EndIf
	If Empty(aRegistros[nI][RcCodFil]) 
		If !("ALL"$cArqs)
			cArqs += "ALL|"
		EndIf
	Else
		If !(aRegistros[nI][RcCodFil]$cArqs)
			cArqs += aRegistros[nI][RcCodFil]
		EndIf
	EndIf

	If aRegistros[nI][RlEnvMat] .And. !("MAT"$cArqReg)
		cArqReg += "MAT|"
	EndIf
	If Empty(aRegistros[nI][RcCodFil]) 
		If !("ALL"$cArqReg)
			cArqReg += "ALL"
		EndIf
	Else
		If !(aRegistros[nI][RcCodFil]$cArqReg)
			cArqReg += aRegistros[nI][RcCodFil] + "|"
		EndIf
	EndIf
	cCodTrans := aRegistros[nI][RcCodTrans]
	AAdd(aLinRegs,{cArqReg,aRegistros[nI][RcIndice],cChave,cReg,aRegistros[nI][RcCodTrans],cLinkReg})
	IncProc(STR0028 + cAlias )
Next nI
If lRet .And. Len(aLinRegs) > 0
	lRet := A070Grava(cCodTrans,aLinRegs,aEstrut,cArqs,aArqs)
EndIf
If !lRet
	Return .F.
EndIf
/*
For nI := 1 To Len(aArqs)
	If aArqs[nI][1]=="OK"
		Fwrite(aArqs[nI][3],aArqs[nI][2],Len(aArqs[nI][2]))
	EndIf
Next nI
*/

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A070RetStru ³Autor  ³ Guilherme C. Leal     ³ Data ³ 20020516 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna Estrutura do arquivo, sem campos de controle.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A070RetStru(cAlias)
Local aStruct := {}
Local cPref   := PrefixoCpo(cAlias)

// Garante que a filial seja sempre o primeiro campo.

If cAlias != "SM2"
	AAdd(aStruct,{cAlias,cPref + "_FILIAL" + Space(10-Len(cPref + "_FILIAL")),2,0})
EndIf

SX3->(DbSetOrder(1))
If SX3->(MsSeek(cAlias))
	While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == cAlias
		If Alltrim(SX3->X3_CAMPO) == cPref + "_USERLGI" .Or.;
			Alltrim(SX3->X3_CAMPO) == cPref + "_USERLGA" .Or.;
			Alltrim(SX3->X3_CAMPO) == cPref + "_FILIAL" .Or.;
			Alltrim(SX3->X3_CAMPO) == cPref + "_MSIMP"   .Or.;
			Alltrim(SX3->X3_CAMPO) == cPref + "_MSRESP"  .Or.;
			Alltrim(SX3->X3_CAMPO) == cPref + "_MSEXP"   .Or.;
			SX3->X3_CONTEXT == "V" .Or. SX3->X3_TIPO == "M"
		Else
			AAdd(aStruct,{SX3->X3_ARQUIVO,SX3->X3_CAMPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		EndIf
    	SX3->(DbSkip())
    EndDo
EndIf

Return(AClone(aStruct))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A070RetTxt  ³Autor  ³ Guilherme C. Leal     ³ Data ³ 20020516 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Transforma campo para String.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A070RetTxt(cCampo,nTamanho,nDecimal)
Local cConteudo := ""
Local xCont     :=  &(cCampo)

Default nTamanho := Len(xCont)
Default nDecimal := 0
	
If ValType(xCont) = "D"
	cConteudo := StrZero(Day(xCont),2)+"/"+StrZero(Month(xCont),2)+"/"+Subs(StrZero(Year(xCont),4),3,2)
ElseIf ValType(xCont) = "N"
	cConteudo := Str(xCont,nTamanho,nDecimal)
ElseIf ValType(xCont) = "L"
	cConteudo := Iif(xCont,"T","F")
Else
	cConteudo := xCont
EndIf

Return cConteudo

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A070CheckSum³Autor  ³ Guilherme C. Leal     ³ Data ³ 20020516 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o CheckSum da linhas.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A070CheckSum(cLin)
Local nJ := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calculo do Check Sum ( Somatoria do valor do Caracter )      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCheckSum := 0
For nJ := 1 To Len(cLin)
	nCheckSum := nCheckSum + Asc(Subs(cLin,nJ,1))
Next nJ
nCheckSum := nCheckSum - (Int(nCheckSum / 255) * 255 )

Return(StrZero(nCheckSum,3))


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A070Grava   ³Autor  ³ Guilherme C. Leal     ³ Data ³ 20020516 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o CheckSum da linhas.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A070Grava(cCodTrans,aLinRegs,aEstrut,cArqs,aArqs)
Local aLinhas := {}
Local nPosIni := 0
Local nX      := 0 
Local cFooter := ""
Local cLinha  := ""


If Len(aLinRegs) <= 0
	Return .F.
EndIf

AAdd(aLinhas, "H" + aEstrut[1][1] + StrZero(Len(aLinRegs[1][4])+5,4) + StrZero(Len(aLinRegs),4) + StrZero(Len(aEstrut)+2,3) + "C" + aLinRegs[1][2]+cCodTrans)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a montagem das linhas dos campos.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosIni := 2
For nX := 1 To Len(aEstrut)
	AAdd(aLinhas, "X" + aEstrut[nX][2] + Str(aEstrut[nX][3],3) + StrZero(nPosIni,6))
	nPosIni += aEstrut[nX][3]
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a montagem da linha do Link do registro.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aLinhas,"XLINK      " + Str(Len(aLinRegs[1][6]),3) + StrZero(nPosIni,6))
nPosIni += Len(aLinRegs[1][6])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a montagem da linha da chave do registro.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aLinhas,"XCHAVE     " + Str(Len(aLinRegs[1][3]),3) + StrZero(nPosIni,6))
nPosIni += Len(aLinRegs[1][3])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava o cabecalho nos arquivos.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aArqs)
	If aArqs[nX][1]$cArqs
		AEval(aLinhas,{|x,y| FWrite(aArqs[nX][3],x+Chr(13)+Chr(10),Len(x+Chr(13)+Chr(10))) })
	EndIf
Next nX
aLinhas := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gava as linhas dos registros.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aArqs)
	If aArqs[nX][1]$cArqs
		AEval(aLinRegs,{|x,y| cLinha:= x[4] + A070CheckSum(x[4])+Chr(13)+Chr(10),If(aArqs[nX][1]$x[1],FWrite(aArqs[nX][3],cLinha,Len(cLinha)),) })
	EndIf
Next nX

cFooter := "F" + Space(Len(aLinRegs[1][4])+2) + Chr(13) + Chr(10)
For nX := 1 to Len(aArqs)
	If aArqs[nX][1]$cArqs
		FWrite(aArqs[nX][3],cFooter,Len(cFooter))
	EndIf
Next nX


Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A070GrvFlag ³Autor  ³ Guilherme C. Leal     ³ Data ³ 20020516 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o CheckSum da linhas.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A070GrvFlag(aReg)

IncProc( OemToAnsi( STR0031 ) + aReg[2] ) //"Atualizando Flag de Envio do Arquivo"
RecLock(aReg[2],.F.)
cPrefixo := PrefixoCpo(aReg[2])
If aReg[RlAltRes]
	FieldPut(FieldPos(cPrefixo+"_MSRESP"),"N")
EndIf
FieldPut(FieldPos(cPrefixo + "_MSEXP"),Left(Dtoc(dDataBase),6) + Right(Dtoc(dDataBase),2))
MsUnlock()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A070PutLog  ³Autor  ³ Guilherme C. Leal     ³ Data ³ 20020516 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o CheckSum da linhas.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A070PutLog(nTipo,cMsg)
Local cArqLog  := GetMv("MV_DIREXP") + cFilAnt + StrZero(Day(dDataBase),2) + StrZero(Month(dDataBase),2) + "EX.LOG"

If nHdlLog = 0
	nHdlLog  := FCreate(cArqLog)
EndIf

If Empty(cMsg)
	If nTipo == 1
		cMsg := STR0032 + AllTrim(Str(Recno())) + STR0033 + Alias() + STR0034 + &(IndexKey()) //"O registro "###" do arquivo "###" não está válido. Chave = "
	ElseIf nTipo == 2
		cMsg := STR0035 + AllTrim(OZ5->OZ5_DESCR) + STR0036 + Alias() + " Chave = " + &(IndexKey()) //"A transacao "###" não está valida. Arquivo: "
	EndIf
EndIf

cMsg += Chr(13)+Chr(10)

cMsg := StrZero(Len(cMsg),4) + cMsg

FWrite(nHdlLog,cMsg,Len(cMsg))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ RepFilial³ Autor ³ Guilherme C. Leal      ³ Data ³ 08/06/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Filial correta para abusca dos registros no Filho.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ REPA070                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RepFilial(cAlias,cArqPai)
Local cFilRep := xFilial()
Local cModo   := ""
Local cModoPai:= ""

If cAlias == "SM2"
	Return ""
EndIF

SX2->(DbSetOrder(1))
If SX2->(MsSeek(cAlias,.F.))
	cModo := SX2->X2_MODO
EndIf
If SX2->(MsSeek(cArqPai,.F.))
	cModoPai := SX2->X2_MODO
EndIf

If cModoPai == cModo
	cFilRep := &(PrefixoCpo(cArqPai) + "_FILIAL")
Else
	cFilRep := xFilial(cAlias)
EndIf

Return cFilRep

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  24/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function RepRelLog(nHdlArq)

Local nTotal    := 0
Local nLinTot   := 0
Local nX        := 0
Local nLinAtu   := 80
Local xBuffer   := ""

Local cDesc1         := STR0037 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0038 //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0039 //"titulo"
Local titulo       := STR0040 //"Relatório de LOG"

Local Cabec1       := ""
Local Cabec2       := ""
Local aOrd := {}

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 132
Private tamanho      := "M"
Private nomeprog     := "LogRep" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 15
Private aReturn      := { STR0041, 1, STR0042, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "LogRep" // Coloque aqui o nome do arquivo usado para impressao em disco

wnrel := SetPrint("",NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
   Return
Endif

SetDefault(@aReturn,"")

If Ferror() != 0
	Help(1,"","PROBCOMARQ")
	lRet := .F.
EndIf

nTotal := FSeek(nHdlArq,0,2)

If nTotal == 0
   lRet := .F.
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona o arquivo no inicio                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FSeek(nHdlArq,0,0)
While nLinTot < nTotal
    
	If nLinAtu >= 65
		nLinAtu := cabec(titulo,cabec1,cabec2,nomeprog,tamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
		++nLinAtu
		nX := nLinAtu
	EndIf
	xBuffer := Space(4)
	FRead(nHdlArq,@xBuffer,4)  // Nas 4 primeiras posicoes estão o tamanho da mensagem.
	nTamLin := Val(xBuffer)

	nLinTot += nTamLin + 4
                    
	xBuffer := Space(nTamLin)
	FRead(nHdlArq,@xBuffer,nTamLin) // Le a mensagem
	
	@ nX, 00    PSAY  AllTrim(xBuffer)
	
	++nLinAtu
	nPosQuebra := At(Chr(13),xBuffer)
	While nPosQuebra > 0
		++nLinAtu
		xBuffer := Substr(xBuffer,nPosQuebra +1)
		nPosQuebra := At(Chr(13),xBuffer)
		                                  
	EndDo

Enddo

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return                                                               


Function ChkCfgTpl()
Local lRet := .T.
// Se o Cliente nãi tiver usando o template, a rotina funciona normalmente
// mas nao tras os arquivos de configuracao


If !HasTemplate("CLJ")  
	Return .T.
EndIf


DbSelectArea("LDG")
DbSetOrder(1)
If !DbSeek(cFilAnt+cEmpAnt)
	If MsgYesNo(STR0043,STR0044) //"O Arquivo de Transaçõs do Template ainda não foi configurado! Deseja fazê-lo agora?"###"Template"
		MsgRun(STR0045,STR0046,{|| dbCloseAll(),OpenFile(cEmpAnt) }) //"Configurando ambiente..."###"Aguarde..."
		lRet :=T_TCfgRep(.T.)
    Else
    	lRet := .F.
	EndIf
EndIf

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³R070VERID º Autor ³ Edilson Mendes     º Data ³  03/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Retorna o ID da gercao de Arquivo                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ REPA070                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function R070VerID()
Local cRetValue := "<ID>02.001"
RETURN( cRetValue + A070CheckSum( cRetValue )+Chr(13)+Chr(10) )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RP070MakerºAutor  ³Aline Sebrian       º Data ³  27/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se os diretorios do caminho existe, senao cria e  º±±
±±º          ³ retorna o caminho                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ REPA070                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function RP070Maker( cPath )

Local aDir
Local cDrive
Local nPos
Local cRetValue := cPath

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificando se no path tem unidade de drive.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF SUBSTR( cPath, 2, 2) == ":\"

	cDrive    := LEFT( cPath, 2 )
	cRetValue := ALLTRIM( SUBSTR( cPath, 3 ) )
	cRetValue += IIF( RIGHT( cRetValue, 1 ) != "\", "\", "" )
	nPos      := AT( "\", cRetValue )

	WHILE (nPos++) <= LEN( cRetValue )
		IF SUBSTR( cRetValue, nPos, 1) == "\"
			IF LEN( aDir := DIRECTORY( LEFT( cRetValue, nPos -1 ), "D" ) ) == 0
				MakeDir( cDrive + LEFT( cRetValue, nPos ) )
			ENDIF
		ENDIF
		
	ENDDO
	
	cRetValue := cDrive + LEFT( cRetValue, nPos )
	
ELSEIF LEFT( cPath, 1 ) != "\"

	cRetValue := ALLTRIM( SUBSTR( cPath, AT( "\", cPath ), LEN( cPath )  ) )
	cRetValue += IIF( RIGHT( cRetValue, 1 ) != "\", "\", "" )
	nPos      := AT( "\", cRetValue ) - 1

	WHILE (nPos++) <= LEN( cRetValue )
		IF SUBSTR( cRetValue, nPos, 1) == "\"
			IF LEN( aDir := DIRECTORY( LEFT( cRetValue, nPos -1 ), "D" ) ) == 0
				MakeDir( LEFT( cRetValue, nPos ) )
			ENDIF
		ENDIF
		
	ENDDO
	
ENDIF

RETURN( cRetValue )  

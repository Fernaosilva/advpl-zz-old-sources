#include "gavm017.ch"
#include "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVM017  ³ Autor ³ Adilson Gomes       ³ Data ³ 21/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutencao do Caixinhas GAV                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVM017()						                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ SIGAGAV 							                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVM017()
Local aRotAdic
Local lGestor		:= SubStr(cUsuario,62,1)=="S"	//Verifica se o usuario e' Gestor (o acesso "Abre/Fecha Caixa" esta' como "SIM")
Local cFiltro		:= ""										//Filtro para mBrowse
Local aCores		:= {	{"FTD_SITUAC=='1' .and. FTD_SALDO>0", "ENABLE" },;		// Caixa Aberto
							{"FTD_SITUAC!='1'", "DISABLE"},;						// Caixa Fechado
							{"FTD_SITUAC=='1' .AND. FTD_SALDO==0", "BR_AZUL"} }		// Caixa Aberto sem saldo disponivel

Private cCadastro 	:= STR0001 //"Cadastro de Caixinha"
Private aRotina		:= MenuDef()
Private aIndFTD 	:= {}			//Parametro obrigatorio para FilBrowse
Private bFiltro 	:= {|| }		//Bloco de Codigo a ser passado para FilBrowse, juntamente com a expressao cFiltro

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a expressao para o filtro do mBrowse. Caso o retorno         ³
//³para cFiltro seja uma string vazia, significa que nao ha' caixinhas³
//³cadastrados para o usuario atual, e sendo assim, nao devera'       ³
//³acessar a rotina.                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltro := Gvm017FlBrw()
If cFiltro == "" .And. !lGestor // O usuario Gestor pode acessar a rotina, mesmo nao tendo amarracao Usuario X Caixinha
   Aviso(STR0053, STR0054 , { STR0062 } ) //"Acesso não permitido","Você não possui nenhum código de caixinha vinculado! Não será permitido acessar esta rotina."
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado pelo             ³
//³ modulo SIGAGAV(65) ou pelo modulo SIGAFIN(06)                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !AmIIn(65) .and. !AmIIn(06) 
// if !AmIIn(65)
	Return .F.
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra o mBrowse, somente para usuarios que tem o acesso "Abre/Fecha Caixa" como "N" ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lGestor
	bFiltro := { || FilBrowse( "FTD", @aIndFTD, @cFiltro ) }
	Eval(bFiltro)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse(06,01,22,75,"FTD",,,,,,aCores)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm017Inc ³ Autor ³ Adilson Gomes      ³ Data ³ 21/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para inclusao do caixinha.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm017Inc()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm017Inc(cAlias, nReg, nOpc)

Local aGetArea	:= GetArea()
Local nOpcA		:= 0
Local cSituaCx	:= 1
Local nVlrRep   := 0
Local nSaveSX8	:= 0
Local cCodLanc	:= ""
Local nVlrIni	:= 0	//Saldo inicial do caixinha (numerario em poder do usuario)

Private aTela[0][0]
Private aGets[0]

nOpcA := 0
nOpcA := AxInclui( cAlias, nReg, nOpc,,,,".T.")

If nOpcA == 1
	nVlrIni	:= Gvm017SldIni()		//Exibe tela para o usuario informar o valor que o usuario ja' tem em seu poder

   If Aviso( STR0011, STR0010 , { STR0092, STR0093} ) == 1 //"Inclusão de Caixinha","Deseja fazer a reposição agora?","Sim","Não"
		nVlrRep	:= Gvm017Repos(FTD->FTD_CODIGO, .F., .F., nVlrIni )
		cSituaCx:= "1"
	Else
		cSituaCx:= "2"
	Endif
	If nVlrIni > 0
		cSituaCx:= "1" // Forca a situacao do caixa como "Aberto" caso haja aporte pelo numerario em poder do usuario, independente do aporte normal
	EndIf

	Begin Transaction
	RecLock("FTD", .f.)
	FTD->FTD_DTCRIA	:= dDataBase
	FTD->FTD_SITUAC	:= cSituaCx
	FTD->FTD_SALDO	:= nVlrRep + nVlrIni	//O saldo sera' sempre o total (reposicao normal e o saldo inicial)
	FTD->FTD_ULTREP	:= iif(nVlrRep <> 0 .OR. nVlrIni <> 0, dDataBase, stod(""))
	if nVlrRep <> 0 .OR. nVlrIni <> 0
		nSaveSX8 := GetSX8Len()
		cCodLanc :=	GetSX8Num("FTD","FTD_SEQRP")
		FTD->FTD_SEQRP := cCodLanc
	
		If __lSX8
			Do While ( GetSX8Len() > nSaveSX8 )
				ConfirmSX8()
			EndDo
		Else
			RollBackSX8()
		Endif
	endif
	FTD->( MsUnLock() )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina para gravação do registro de saldo da reposicao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nVlrRep != 0
		Gvm017FTE(FTD->FTD_CODIGO, nVlrRep, .f.)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A reposicao para o numerario em poder do usuario e' feita a parte,              ³
	//³para permitir a rastreabilidade das operacoes atraves dos movimentos do caixinha³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nVlrIni <> 0
		Gvm017FTE(FTD->FTD_CODIGO, nVlrIni, .f.)
	EndIf

	End Transaction
Endif

RestArea( aGetArea )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm017Alt ³ Autor ³ Adilson Gomes      ³ Data ³ 21/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para alteracao do caixinha.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm017Alt()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm017Alt(cAlias, nReg, nOpc)
Local aGetArea	:= GetArea()
Local nOpcA		:= 0
Local aCloseCpo := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTela[0][0]
Private aGets[0]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para alteracao dos dados no caixinha         ³
//³verifica se o caixinha esta aberto e permite a alteracao³
//³do nome                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FTD->FTD_SITUAC == "1"
	Aviso( STR0024, STR0043 , { STR0062 } ) //"Atenção", "Caixinha Aberto"
	aAdd(aCloseCpo, "FTD_NOME")
	aAdd(aCloseCpo, "FTD_E_CTA")
else
	aAdd(aCloseCpo, "FTD_NOME")
	aAdd(aCloseCpo, "FTD_VALOR")
	aAdd(aCloseCpo, "FTD_TPREP")
	aAdd(aCloseCpo, "FTD_LIMREP")
	aAdd(aCloseCpo, "FTD_E_CTA")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para processamento dos Gets ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOpcA := 0
nOpcA := AxAltera(cAlias,nReg,nOpc,,aCloseCpo,,,".T.")

RestArea( aGetArea )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm017Del ³ Autor ³ Adilson Gomes      ³ Data ³ 21/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para Exclusão do caixinha.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm017Inc()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm017Del(cAlias, nReg, nOpc)
Local aGetArea	:= GetArea()
Local bCampo	:= {|nCPO| Field(nCPO) }
Local lOk		:= .t.
Local nOpcA		:=0
Local oDlg

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTela[0][0]
Private aGets[0]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Permite a exclusão do caixinha fechado e sem movimentação³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lOk := (FTD->FTD_SITUAC == "2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Falta rotina de verificação da movimentação³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para processamento dos Gets ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOpcA := 0
	SoftLock("FTD")
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM 9,0 TO 28,80 OF oMainWnd
	nOpcA := EnChoice( cAlias, nReg, nOpc, ,"AC",STR0013) //"Quanto à exclusão?"
	nOpcA := 1
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca := 2,oDlg:End()},{|| nOpca := 1,oDlg:End()})
	
	If lOk .And. nOpcA == 2

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ apos passar por todas as verificacoes , deleta o registro ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Begin Transaction
		dbSelectArea(cAlias)
		RecLock("FTD",.F.,.t.)
		dbDelete()
		FTD->( MsUnLock() )
		End Transaction
	Else
		MsUnLock()
	ENDIF
Else
	Help(" ",1,"FA550ABER")
EndIf

RestArea( aGetArea )
return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm017Rep ³ Autor ³ Adilson Gomes      ³ Data ³ 21/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para reposicao do caixinha.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gvm017Rep()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm017Rep(cAlias, nReg, nOpc)
Local nVlrRep	:= 0
Local nSaveSX8	:= 0
Local cCodLanc	:= ""
Local nSaldoAnt := 0
Local cGrpSX1	:= "GVM017    "
Local aGetArea	:= GetArea()
Local cCodCX	:= FTD->FTD_CODIGO
Local lResCx	:= .t.
Local nRecFTE	:= 0
Local aCpoAtu	:= {}
Local nOpcA		:= 0
Local cTxHelp	:= ""
Local cFilLanc	:= "  "
Local aAreaFTD  := {}											//Guarda a area de trabalho atual da tabela FTD
Local aAreaFTE  := {}											//Guarda a area de trabalho atual da tabela FTE
Local aAreaSE1  := {}											//Guarda a area de trabalho atual da tabela SE1
Local aTitSE1	:= {}											//Retorna os títulos escolhidos para baixa, se aporte sem origem
Local aBaixa	:= {}											//Array usado por msExecAuto
Local cPictVal  := PesqPict("FTE","FTE_VALOR")	   				//Picture para valores
Local nX		:= 0											//Contador para For-Next
Local cMotBxTit:= SuperGetMv("MV_GVM017B",,"CXA")	//Motivo da Baixa para o titulo a ser baixado via rotina automatica
//Historico padrao para o titulo baixado ref. pagto no Financeiro
Local cHstBxTit:= SuperGetMv("MV_GVM017C",,STR0143)//"BX.REF.PG.CAIXINHA"


//Variaveis para o pergunte
Local nTpAporte	:= 0
Local nBaixaTit	:= 0
Local cCodCli	:= ""
Local cLoja		:= ""
Local dVencIni	:= ctod(" ")
Local dVencFin	:= ctod(" ")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTela[0][0]
Private aGets[0]

If FTD->FTD_SITUAC != "1"
	cTxHelp := STR0014+chr(13)+chr(10) //"Caixinha Fechado. Não é possível"
	cTxHelp += STR0015 //"efetuar aporte."
	Help(" ",1,"NVAZIO","Gm017QFech",cTxHelp,1,0)
	Return
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina para verificar a existencia do grupo no SX1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidSX1(cGrpSX1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina para ajustar o SX6³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Gvm017AjSX6()

If GetMV("MV_GVM017A") == "1"

	If !Pergunte(cGrpSX1,.t.)
	
		Return
		
	Else
	
		nTpAporte	:= mv_par01
		nBaixaTit	:= mv_par02
		cCodCli		:= mv_par03
		cLoja		:= mv_par04
		dVencIni	:= mv_par05
		dVencFin	:= mv_par06
	
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina para criacao da movimentacao gerada pelo caxinha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetMV("MV_GVM017A") != "1"

	nVlrRep := Gvm017Repos(FTD->FTD_CODIGO, .f., .f.)

Else

	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³Reposicao³
	//ÀÄÄÄÄÄÄÄÄÄÙ
	If nTpAporte != 2

		nVlrRep	:= Gvm017Repos(FTD->FTD_CODIGO, .f., .f.)
		lResCx := .t.

	Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Aporte SEM origem ref. BAIXA de titulos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nBaixaTit == 1

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executa rotina que exibe tela de escolha de titulos e retorna array com os titulos escolhidos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aTitSE1:=Gvm017BxTit(cCodCli,cLoja,dVencIni,dVencFin)	//Retorna um array vazio caso nao haja titulos, ou nenhum foi marcado

			If Len(aTitSE1) == 0
				Aviso( STR0068 , STR0069 , { STR0062 } ) //"Atenção","Nenhuma movimentacao sera feita!"
			Else

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Totaliza os titulos escolhidos para fazer o aporte neste valor³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nVlrRep:=0
				For nX := 1 to Len(aTitSE1)
					nVlrRep += aTitSE1[nX][10]
				Next nX
            
				If Aviso( STR0068, STR0071 + Transform(nVlrRep,cPictVal) + STR0072 , { STR0092, STR0093} ) == 1 //"Atenção","Será feito um aporte neste caixinha no valor de "," referente aos títulos escolhidos. Confirma?","Sim","Não"

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Inicio da gravacao do registro de movimentacao do caixinha, da³
					//³atualizacao do saldo e da baixa dos titulos selecionados      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aAreaFTD := FTD->(GetArea())
					aAreaFTE := FTE->(GetArea())
					aAreaSE1 := SE1->(GetArea())

					Begin Transaction

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Guarda o saldo para ser usado no criacao do registro de reposição³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nSaldoAnt := FTD->FTD_SALDO
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Acerta o saldo atual do caixa³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						FTD->( RecLock("FTD", .F.) )
						FTD->FTD_SALDO	+= nVlrRep
						FTD->FTD_ULTREP	:= iif(lResCx, dDataBase, FTD->FTD_ULTREP)
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Atualiza o campo de sequencia de reposicao³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nSaveSX8 := GetSX8Len()
						cCodLanc :=	GetSX8Num("FTD","FTD_SEQRP")
						FTD->FTD_SEQRP := cCodLanc
						If __lSX8
							Do While ( GetSX8Len() > nSaveSX8 )
								ConfirmSX8()
							EndDo
						Else
							RollBackSX8()
						Endif
						FTD->( MsUnLock() )

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Cria movimentacao de aporte no caixinha³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("FTE")
						dbSetOrder(1)
						nSaveSX8 := GetSX8Len()
						cCodLanc :=	GetSx8Num("FTE","FTE_NUM")

						FTE->( RecLock("FTE", .T. ) )
						FTE->FTE_FILIAL	:= xFilial("FTE")
						FTE->FTE_CODCX	:= cCodCX
						FTE->FTE_NUM	:= cCodLanc
						FTE->FTE_ITEM	:= "001"
						FTE->FTE_TIPO	:= "01"
						FTE->FTE_DTEMIS	:= dDataBase
						FTE->FTE_DTDIG	:= dDataBase
						FTE->FTE_DTBX	:= dDataBase
						FTE->FTE_VALOR	:= nVlrRep
						FTE->FTE_SLDADT	:= nSaldoAnt
						FTE->FTE_HISTOR	:= STR0128 // "REPOSICAO BX. TITULOS"
						FTE->FTE_SEQRP	:= Posicione("FTD",1,xFilial("FTD")+cCodCX,"FTD_SEQRP")
						FTE->( MsUnLock() )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Confirma o numero do lancamento³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If __lSX8
							Do While ( GetSX8Len() > nSaveSX8 )
								ConfirmSX8()
							EndDo
						Else
							RollBackSX8()
						Endif
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Seta  o flag da rotina automatica como falso (sem erro), antes de executá-la pela primeira vez³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						lMsErroAuto := .F.

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ POSICOES DO ARRAY "ATITSE1"	³
						//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
						//³aTitSE1[nX][01] - Filial 	³
						//³aTitSE1[nX][02] - Prefixo 	³
						//³aTitSE1[nX][03] - Nr.Titulo	³
						//³aTitSE1[nX][04] - Parcela	³
						//³aTitSE1[nX][05] - Tipo		³
						//³aTitSE1[nX][06] - Cliente	³
						//³aTitSE1[nX][07] - Lj.Cliente	³
						//³aTitSE1[nX][08] - Dt.Emissao	³
						//³aTitSE1[nX][09] - Dt.Vec.Real³
						//³aTitSE1[nX][10] - Vlr.Saldo	³
						//³aTitSE1[nX][11] - Nom Cliente³
						//³aTitSE1[nX][12] - Historico	³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nX := 1 to Len(aTitSE1)
						
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Se um dos titulos nao puder ser incluido via msExecAuto, nao fara'   ³
							//³o msExecAuto para o restante dos titulos,  e fara' o rollback de toda³
							//³a transação fora deste laco For-Next, no If-Endif logo abaixo        ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If !lMsErroAuto

								aBaixa := {}
								aAdd(aBaixa , {"E1_PREFIXO"   	, aTitSE1[nX][02]	, NIL})
								aAdd(aBaixa , {"E1_NUM"       	, aTitSE1[nX][03]	, NIL})
								aAdd(aBaixa , {"E1_PARCELA"   	, aTitSE1[nX][04]	, NIL})
								aAdd(aBaixa , {"E1_TIPO"      	,	aTitSE1[nX][05]	, NIL})
								aAdd(aBaixa , {"AUTMOTBX"		, cMotBxTit			, Nil})
								aAdd(aBaixa , {"AUTBANCO"		, ""				, Nil})
								aAdd(aBaixa , {"AUTAGENCIA"		, ""				, Nil})
								aAdd(aBaixa , {"AUTCONTA"		, ""				, Nil})
								aAdd(aBaixa , {"AUTDTBAIXA"		, dDataBase			, Nil})
								aAdd(aBaixa , {"AUTDTCREDITO"	, dDataBase			, Nil})
								aAdd(aBaixa , {"AUTHIST"		, cHstBxTit			, Nil})
								aAdd(aBaixa , {"AUTDESCONT"		, 0					, Nil})
								aAdd(aBaixa , {"AUTDECRESC"		, 0					, Nil})
								aAdd(aBaixa , {"AUTACRESC"		, 0					, Nil})
								aAdd(aBaixa , {"AUTMULTA"		, 0					, Nil})
								aAdd(aBaixa , {"AUTJUROS"		, 0					, Nil})
								aAdd(aBaixa , {"AUTVALREC"		, 0					, Nil})
					
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Executa a Baixa do Titulo pela rotina "Baixas a Receber"          ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								MSExecAuto({|x, y| Fina070(x, y )}, aBaixa, 3)
								
							EndIf
					
						Next nX

						If lMsErroAuto
							
							DisarmTransaction()
							Aviso( STR0068 , STR0069 , { STR0062 } ) //"Atenção","Nenhuma movimentacao sera feita!"
							MostraErro()
							
						Else

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Atualiza o SE1, com a origem "GAVM017", e grava dados na tabela FTL,                  ³
							//³que tem por finalidade relacionar o aporte com os titulos baixados, para              ³
							//³possibilitar a exclusão do aporte e a "reabertura" dos titulos, pela rotina Gvm017RApt³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							For nX := 1 to Len(aTitSE1)
								dbSelectArea("SE1")
								dbSetOrder(1) // E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
								If (dbSeek(aTitSE1[nX][01]+aTitSE1[nX][02]+aTitSE1[nX][03]+aTitSE1[nX][04]+aTitSE1[nX][05]))
									SE1->( RecLock("SE1",.F.))
									SE1->E1_ORIGEM := "GAVM017"
									SE1->(msUnLock())
									dbSelectArea("FTL")
									dbSetOrder(1)
									FTL->( RecLock("FTL",.T.))
									FTL->FTL_FILIAL	:= xFilial("FTL")
									FTL->FTL_CODCX	:=	cCodCx				//Cod.Cxa
									FTL->FTL_NRAPOR	:=	cCodLanc			//Nr. Aporte
									FTL->FTL_DTEMIS	:= dDataBase			//Dt. Emissao Aporte
									FTL->FTL_VLAPOR	:= nVlrRep				//Vlr. Aporte
									FTL->FTL_TABTIT	:= "SE1"				//Tabela do Titulo
									FTL->FTL_FILTIT	:= SE1->E1_FILIAL
									FTL->FTL_PRFTIT	:= SE1->E1_PREFIXO
									FTL->FTL_NUMTIT	:= SE1->E1_NUM
									FTL->FTL_PRCTIT	:= SE1->E1_PARCELA
									FTL->FTL_TIPTIT	:= SE1->E1_TIPO
									
									//<<<PAREI AQUI>>> CONCLUIR GRAVACAO DA TABELA FTL, FAZER ROTINA DE EXCLUSAO DE APORTE
									
									FTL->(msUnLock())
								EndIf
							Next nX
							
							Aviso( STR0073 , STR0074 , { STR0062 } ) //"Sucesso","O aporte foi feito em seu caixinha e os títulos foram baixados.","OK"
					
						EndIf

					End Transaction
					
					RestArea(aAreaFTD)
					RestArea(aAreaFTE)
					RestArea(aAreaSE1)
					
				Else

					Aviso( STR0068 , STR0069 , { STR0062 } ) //"Atenção","Nenhuma movimentacao sera feita!"

				EndIf			

         EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Finaliza a rotina aqui, quando se tratar de Aporte com Baixa de titulos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Return(Nil)

      Else
      
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Aporte SEM origem e SEM baixa de titulos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd(aCpoAtu,"FTE_VALOR")
			aAdd(aCpoAtu,"FTE_HISTOR")

			nOpcA	:= 0
			nOpcA	:= AxInclui("FTE",nReg,nOpc,aCpoAtu,,,".T.")

			If nOpcA == 1
				lResCx 	:= .f.
				nRecFTE	:= FTE->( recno() )
				nVlrRep	:= FTE->FTE_VALOR
			Endif
			
		EndIf
		
		RestArea( aGetArea )

	Endif

Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao dos registros ref. Reposicao e  Aporte sem origem e sem baixa de titulos      ³
//³(o aporte sem origem com baixa de titulos e' feito em outro trecho desta mesma funcao).³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nVlrRep != 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Guarda o saldo para ser usado no criacao do registro de reposição³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSaldoAnt := FTD->FTD_SALDO
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acerta o saldo atual do caixa³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin Transaction
	RecLock("FTD", .f.)
	FTD->FTD_SALDO	+= nVlrRep
	FTD->FTD_ULTREP	:= iif(lResCx, dDataBase, FTD->FTD_ULTREP)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o campo de sequencia de reposicao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lResCx
		nSaveSX8 := GetSX8Len()
		cCodLanc :=	GetSX8Num("FTD","FTD_SEQRP")
		FTD->FTD_SEQRP := cCodLanc
	
		If __lSX8
			Do While ( GetSX8Len() > nSaveSX8 )
				ConfirmSX8()
			EndDo
		Else
			RollBackSX8()
		Endif
	endif

	FTD->( MsUnLock() )
	End Transaction
	
	If lResCx
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Criacao do registro de reposição na tabela de movimentacao³
		//³do caixinha                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nSaveSX8 := GetSX8Len()
		cCodLanc :=	CriaVar("FTE_NUM")
		cFilLanc := xFilial("FTE")
	Else
		FTE->( dbGoto(nRecFTE) )
		cCodLanc := FTE->FTE_NUM
		cFilLanc := FTE->FTE_FILIAL
	Endif

	Begin Transaction
	RecLock("FTE", lResCx)
	FTE->FTE_FILIAL	:= cFilLanc
	FTE->FTE_CODCX	:= cCodCX
	FTE->FTE_NUM	:= cCodLanc
	FTE->FTE_ITEM	:= "001"
	FTE->FTE_TIPO	:= iif(lResCx, "00", "01")
	FTE->FTE_DTEMIS	:= dDataBase
	FTE->FTE_DTDIG	:= dDataBase
	FTE->FTE_DTBX	:= dDataBase
	FTE->FTE_VALOR	:= nVlrRep
	FTE->FTE_SLDADT	:= nSaldoAnt
	If lResCx
		FTE->FTE_HISTOR	:= STR0016 //"REPOSIÇÃO DE SALDO"
	Endif
	FTE->FTE_SEQRP	:= Posicione("FTD",1,xFilial("FTD")+cCodCX,"FTD_SEQRP")
	FTE->( MsUnLock() )
	End Transaction
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Confirma o numero do lancamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lResCx
		If __lSX8
			Do While ( GetSX8Len() > nSaveSX8 )
				ConfirmSX8()
			EndDo
		Else
			RollBackSX8()
		Endif
	Endif
Endif

RestArea( aGetArea )

Return( Nil )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm017Sit ³ Autor ³ Adilson Gomes      ³ Data ³ 21/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para abertura, fechamento do caxinha.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm017Sit()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm017Sit(cAlias, nReg, nOpc)
Local aGetArea := GetArea()
Local nVlrRep  := 0
Local nSaveSX8 := 0
Local cCodLanc := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o caixinha esta fechado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FTD->FTD_SITUAC == "2"
	
	If Aviso( STR0018, STR0017, { STR0092, STR0093} ) == 1 //"Abertura","Deseja efetuar a abertura desse caixinha?","Sim","Não"

		Begin Transaction
		RecLock("FTD", .f.)
		FTD->FTD_SITUAC	:= "1"
		FTD->( MsUnLock() )
		End Transaction

		If Aviso( STR0020, STR0019, { STR0092, STR0093} ) // "Reposição" , "Deseja efetuar a reposição de saldo agora?" , "Sim" , "Não"
			nVlrRep := Gvm017Repos(FTD->FTD_CODIGO, .F., .F.)
		endif

		Begin Transaction
		RecLock("FTD", .f.)
		FTD->FTD_SALDO	:= nVlrRep
		FTD->FTD_ULTREP := iif(nVlrRep != 0, dDataBase, stod(""))
		if nVlrRep != 0
			nSaveSX8 := GetSX8Len()
			cCodLanc :=	GetSX8Num("FTD","FTD_SEQRP")
			FTD->FTD_SEQRP := cCodLanc
		
			If __lSX8
				Do While ( GetSX8Len() > nSaveSX8 )
					ConfirmSX8()
				EndDo
			Else
				RollBackSX8()
			Endif
		endif
		FTD->( MsUnLock() )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rotina para gravação do registro de saldo da reposicao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if nVlrRep != 0
			Gvm017FTE(FTD->FTD_CODIGO, nVlrRep,.f.)
		endif

		End Transaction
	Endif
	
	return
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para o fechamento do caixinha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Aviso( STR0022, STR0021, { STR0092, STR0093} ) == 1 // "Fechamento" , "Deseja efetuar o fechamento deste caixinha?" , "Sim" , "Não"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina para verificar se o caixinha tem movimento em aberto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Gvm017AdtFTF()		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a saldo no caixinha para efetuar a devolucao no banco³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTD->FTD_SALDO != 0

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rotina de atualizacao do FTE, SE5³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nVlrRep := Gvm017Repos(FTD->FTD_CODIGO, .f., .t.)

			if nVlrRep != 0
				Begin Transaction
				RecLock("FTD", .f.)
				FTD->FTD_SITUAC	:= "2"
				FTD->FTD_SALDO	:= 0
				FTD->( MsUnLock() )	
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gera registro de devolucao na tabela FTE³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Gvm017FTE(FTD->FTD_CODIGO, nVlrRep, .t.)
	
				End Transaction
			endif
		Else //caso o caixinha esteja aberto em saldo
			Begin Transaction
			RecLock("FTD", .f.)
			FTD->FTD_SITUAC	:= "2"
			FTD->FTD_SALDO	:= 0
			FTD->( MsUnLock() )	
			End Transaction
		Endif		
	Endif
endif

RestArea( aGetArea )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm017Repos ³ Autor ³ Adilson Gomes    ³ Data ³ 04/01/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa a reposicao de saldo do caixinha       	           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm017Repos(ExpC1, ExpL2, ExpL3)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpC1 - Informe o codigo do caixinha para reposicao.       ³±±
±±³          ³ ExpL2 - Informe .T. para utilizacao do Limite bancário.    ³±±
±±³          ³ ExpL3 - Informe .T. para indicar que e um fechamento de cx.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM017()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm017Repos(cCaixa, lLimite, lFech, nVlrIni)
Local cCodBco	:= CriaVar("A6_COD")					//Cod. Banco
Local cCodAge	:= CriaVar("A6_AGENCIA")			//Cod. Agencia Bancaria
Local cNumCta	:= CriaVar("A6_NUMCON")				//Num. da Conta
Local cNumChq	:= CriaVar("EF_NUM")					//Num. do cheque
Local cHistor	:= CriaVar("EF_HIST")				//Historico para o cheque
Local cBenef	:= CriaVar("EF_BENEF")				//Beneficiario (portador) do cheque
Local cOpcCbox	:= ""										//Opcao escolhida na combo box
Local aOpcCbox	:= {}										//Array contendo os elementos da combo box
Local nOpcA		:= 0										//Opcao escolhida no dialogo oDlg
Local nOpcCbox	:= 0										//Opcao da combo box do dialogo ODlg
Local nRegSE5	:= 0										//Recno do SE5
Local nValorBCO := 0										//Valor do aporte ou devolucao
Local lOK		:= .F.									//Flag para manter no dialogo enquanto todas as informacoes nao estiverem ok
local lAbert	:= .f.									//Indica se e' abertura (.T.) do caixa
Local oDlg													//Dialog
Local nChkSld	:= 0										//Valor do aporte possivel de ser efetuado (valor do caixinha - aporte de numerario)
Local nRegSEF	:= 0										//Nr. do registro do SEF
Local aGetArea	:= GetArea()							//Guarda area de trabalho
Local aGetSED	:= SED->( GetArea() )				//Guarda area de trabalho do SED
Local aGetSA6	:= SA6->( GetArea() )				//Guarda area de trabalho do SA6
Local aGetSE5	:= SE5->( GetArea() )				//Guarda area de trabalho do SE5
Local aGetSEF	:= SEF->( GetArea() )				//Guarda area de trabalho do SEF
Local lGm017RGr	:= ExistBlock( "GM017RGR" )	//Verifica se existe ponto de entrada	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Lancamento Contabil³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cLote		:= "8852"
Local cPadrao	:= ""
Local lPadrao	:= .f.
Local cArqLP	:= ""
Local nTotal	:= 0
Local nHdlPrv	:= 0
Local lOnLineLC	:= .F.
Local lAglutLC	:= .F.
Local lMostraLC	:= .F.

Default cCaixa  := "000"
Default lLimite := .F.	//Usa limite do banco.
Default lFech   := .F.	//Verifica se e' fechamento (.T.) do caixa
Default nVlrIni := 0		//Se diferente de zero, deve gerar um título no valor desta variavel

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pergunta para lancamento contabil³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Pergunte("GVM17B",.T.)

	lOnLineLC	:= mv_par01 == 1
	lAglutLC	:= mv_par02 == 1
	lMostraLC	:= mv_par03 == 1

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no registro do caixinha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTD->( dbSetOrder(1) )
FTD->( dbGotop() )
if !FTD->( dbSeek(xFilial("FTD")+cCaixa) )
	Help(" ", 1, "REGNOIS")
	Return 0
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o caixinha esta aberto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if FTD->FTD_SITUAC == "2"
	msgStop(STR0023,STR0024) //"Para efetuar a reposição, deve-se efetuar a abertura do caixinha."###"Atenção"
	Return 0
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se é reposição ou devolução ao banco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lFech
	if FTD->FTD_VALOR <= FTD->FTD_SALDO
		Help(" ",1,"FA550JAREP")  // Saldo ja esta reposto
		Return 0
	endif
	nChkSld := FTD->(FTD_VALOR-FTD_SALDO) - nVlrIni
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se é reposição de caixinha sem movimentação³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if FTD->FTD_SALDO == 0 .and. !lFech
	lAbert		:= .t.
	nChkSld		:= FTD->FTD_VALOR - nVlrIni
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Itens do ComboBox³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aOpcCbox,STR0025) //"Débito em Conta"
aAdd(aOpcCbox,STR0026) //"Emissão de cheque"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra Get do Banco ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFech
	nValorBCO := FTD->FTD_SALDO
Else
	nValorBCO := nChkSld
EndIf

While !lOK
	lOK := .F.   
	Define msDialog oDlg From 15, 5 To 29, 38 TITLE STR0027 //"Dados Bancários"
	@ 1.0,2 	Say 	STR0028	Of oDlg //"Banco: "
	@ 1.0,7	MsGet cCodBco F3 "SA6" Valid CarregaSa6(@cCodBco) Of oDlg
	@ 2.0,2 	Say 	STR0029	Of  oDlg //"Agência: "
	@ 2.0,7	MsGet cCodAge Valid CarregaSa6(@cCodBco,@cCodAge) Of oDlg
	@ 3.0,2 	Say 	STR0030	Of  oDlg //"Conta: "
	@ 3.0,7	MsGet cNumCta Valid CarregaSa6(@cCodBco,@cCodAge,@cNumCta,,,.T.) Of oDlg
	@ 4.0,2 	Say 	STR0065	Of  oDlg //"Valor:"
	If lFech
		@ 4.0,7	MsGet nValorBCO Picture "@E 999,999,999.99" Valid !Empty(nValorBCO) When .F. Of oDlg
	Else
		@ 4.0,7	MsGet nValorBCO Picture "@E 999,999,999.99" Valid !Empty(nValorBCO) Of oDlg
	EndIf
	@ 5.0,2 	Say 	STR0031	Of  oDlg //"Mov. Bancária"
	@ 5.0,7	MSCOMBOBOX cOpcCbox Items aOpcCbox Size 62,40 Of oDlg
	@ 0.3,1 	To 5.8,15.5 OF oDlg
	Define sButton From 087,060 Type 1 Action ( nOpca := 1 , oDlg:End() ) Enable Of oDlg
	Define SButton From 087,095 Type 2 Action ( nOpca := 0 , oDlg:End() ) Enable Of oDlg
	Activate msDialog oDlg Centered
	
	If nOpca == 0
		lOK := .T.
	Else
		//Se nao for fechamento do caixa
	   If !lFech
			If Empty(cCodBco) .Or. Empty(nValorBCO) .Or. Empty(cCodAge) .Or. Empty(cNumCta)
				lOK := .F.
				Aviso(STR0024, STR0066 , { STR0062 } ) // "Atenção","Digite TODAS as informacoes solicitadas!","OK"
			Else
				If nValorBCO > nChkSld
					lOK := .F.
					Aviso(STR0024, STR0067 , { STR0062 } ) // "Atenção","O valor digitado é maior que o valor permitido para este caixinha.","OK"
				Else
					lOK := .T.
				EndIf
			EndIf
		Else
			lOK := .T.
		EndIf
	EndIf
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna zero caso o usuario cancele³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == 0
	return 0
endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se ha' saldo no banco selecionado pelo usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lFech
	If (SldBco(cCodBco,cCodAge,cNumCta,,,lLimite) < nValorBCO)
		Help(" ",1,"SldBco")
		return 0
	Endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Localiza a seleção do usuário para o tipo de mov. bancária³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOpcCbox := aScan(aOpcCbox,{|_x| _x == cOpcCbox })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o banco informado nao é caixa interno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Left(cCodBco,2) == "CX" .or. (cCodBco$GetMV("MV_CARTEIR"))
	msgStop(STR0033,STR0024) //"Esse lançamento será realizado como Débito em conta corrente"###"Atenção"
	nOpcCbox := 1
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso seja fechamento o sistema irá efetuar o debito em conta corrente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lFech
	nOpcCbox := 1
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o usuário irá emitir o cheque³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpcCbox == 2
	do while .t.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mostra Get para os dados do cheque³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nOpca := 0
		DEFINE MSDIALOG oDlg FROM 10, 5 TO 20.5, 60 TITLE STR0034 //"Dados para o Cheque."
		@ 0.3,1 TO 04.3,26 OF oDlg
		@ 1.0,2 	Say STR0035 //"Núm. Cheque:"
		@ 1.0,8 	MSGET cNumChq Valid fa050Cheque(cCodBco,cCodAge,cNumCta,cNumChq,Iif(cPaisLoc $ "ARG",.F.,.T.))
		@ 2.0,2 	Say STR0036 //"Histórico:"
		@ 2.0,8 	MSGET cHistor		Picture "@!" SIZE 135, 10 OF oDlg
		@ 3.0,2 	Say STR0037 //"Beneficiario:"
		@ 3.0,8 	MSGET cBenef		Picture "@S40"	SIZE 135, 10 OF oDlg
		DEFINE SBUTTON FROM 63,180.1 TYPE 1 ACTION (iif(!Empty(cNumChq) .and. !empty(cHistor) .and. !empty(cBenef), nOpca := 1, nOpca:=0), oDlg:End()) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg CENTERED

		If nOpca != 0
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rotina para geração da movimentação no SE5³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nRegSE5 := GvmMovBco(cCodBco, cCodAge, cNumCta, !lFech, nValorBCO, FTD->FTD_NATURE, .t., cHistor, cNumChq, cBenef)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rotina para criação do cheque na tabela SEF³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nRegSEF := Gvm017Chq("GAVM017", nRegSE5)
			Exit
		EndIf
	enddo
else

	nRegSE5 := GvmMovBco(cCodBco, cCodAge, cNumCta, !lFech, nValorBCO, FTD->FTD_NATURE, .f.)

endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no cadastro de banco e cheque caso haja emissao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcCbox == 2

	SEF->( dbGoto(nRegSEF) )
	SE5->( dbGoto(nRegSE5) )
	
Else

	SE5->( dbGoto(nRegSE5) )
	
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona o cadastro de Natureza³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SED->( dbSetOrder(1) )
SED->( dbGotop() )
SED->( dbSeek(xFilial("SED")+FTD->FTD_NATURE) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no cadastro de banco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SA6->( dbSetOrder(1) )
SA6->( dbGotop() )
SA6->( dbSeek(xFilial("SA6")+cCodBco+cCodAge+cNumCta) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Lancamento Contabil³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPadrao   := If(!lFech, "572", "573")
lPadrao   := lOnLineLC .And. VerPadrao(cPadrao)
nTotal    := 0
	
If lPadrao

	nHdlPrv := HeadProva(cLote,"GAVM017",Substr(cUsuario,7,6),@cArqLP)
	nTotal  += DetProva(nHdlPrv,cPadrao,"GAVM017",cLote)

EndIf

If lPadrao .and. nTotal > 0

	RodaProva(nHdlPrv, nTotal)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para Lancamento Contabil ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cA100Incl(cArqLP, nHdlPrv, 3, cLote, lMostraLC, lAglutLC)

Endif
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para complementar a reposicao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGm017RGr
	ExecBlock( "GM017RGR", .F., .F.,{FTD->FTD_SEQRP,FTD->FTD_CODIGO} )
EndIf

RestArea( aGetSED )
RestArea( aGetSA6 )
RestArea( aGetSE5 )
RestArea( aGetSEF )
RestArea( aGetArea )

Return nValorBCO

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GvmMovBco ³ Autor ³ Adilson Gomes      ³ Data ³ 21/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda do mBrowse		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GvmMovBco()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpC01 - Codigo do banco utilizado para a reposicao.       ³±±
±±³          ³ ExpC02 - Codigo da agencia.                                ³±±
±±³          ³ ExpC03 - Codigo da conta.                                  ³±±
±±³          ³ ExpL04 - .T. para mov. de saida ou .F. de entrada.         ³±±
±±³          ³ ExpN05 - Qual o valor da reposicao.                        ³±±
±±³          ³ ExpC06 - Codigo da natureza para uso no SE5.               ³±±
±±³          ³ ExpL07 - .T. para geracao de cheque na tabela SEF.         ³±±
±±³          ³ ExpC08 - Historico da movimentacao.                        ³±±
±±³          ³ ExpC09 - Numero do cheque para a reposicao.                ³±±
±±³          ³ ExpC10 - Nome do beneficiario.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM017()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GvmMovBco(cCodBco, cCodAge, cCodCta, lSaida, nValor, cCodNat, lEmitChq, cHistor, cNumChq, cBenf)
Local aGetArea := GetArea()
Local nRetFun  := 0

Default lEmitChq := .f.
Default cHistor  := iif(lSaida,STR0038,STR0039) //"REPOSIÇÃO DE FUNDO FIXO"###"DEV. REF. FUNDO FIXO"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Sai da rotina caso nao seja informado o valor de reposicao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nValor == 0
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona do cadastro de banco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SA6->( dbSetOrder(1) )
SA6->( dbGotop() )
SA6->( dbSeek(xFilial("SA6")+cCodBco+cCodAge+cCodCta) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui a movimentacao no SE5³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction
RecLock("SE5", .T.)
SE5->E5_FILIAL	:= xFilial("SE5")
SE5->E5_DATA	:= dDataBase
SE5->E5_TIPO	:= Space(3)
SE5->E5_MOEDA	:= "M1"
SE5->E5_VALOR	:= nValor
SE5->E5_NATUREZ	:= cCodNat
SE5->E5_BANCO	:= cCodBco
SE5->E5_AGENCIA	:= cCodAge
SE5->E5_CONTA	:= cCodCta
SE5->E5_VENCTO	:= dDataBase
SE5->E5_RECPAG	:= Iif( lSaida, "P", "R")
SE5->E5_HISTOR	:= cHistor
SE5->E5_DTDIGIT	:= dDataBase
SE5->E5_DTDISPO	:= dDataBase
SE5->E5_LA		:= "S"
SE5->E5_MOVCX	:= "S"
if lEmitChq // caso haja emissao de cheque.
	SE5->E5_NUMCHEQ	:= cNumChq
	SE5->E5_BENEF	:= cBenf
endif
SE5->( MsUnlock() )
End Transaction
nRetFun := SE5->( Recno() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina de atualizacao do saldo bancario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,dDataBase,SE5->E5_VALOR,If(lSaida,"-","+"))

RestArea( aGetArea )
Return nRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm017Chq ³ Autor ³ Adilson Gomes      ³ Data ³ 21/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda do mBrowse		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm017Chq()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpC1 - Nome da rotina originadora do lancamento.          ³±±
±±³          ³ ExpN2 - Numero do registro no SE5.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM017()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm017Chq(cOrigem, nRecSE5)
Local aGetArea	:= GetArea()
Local aGetSE5	:= SE5->( GetArea() )
Local nRecno	:= 0

Default cOrigem	:= FUNNAME()
Default nRecSE5 := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³posiciona no registro informado no parâmetro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE5->( dbGoto(nRecSE5) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui o registro para impressao do cheque³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction
RecLock("SEF",.T.)
SEF->EF_FILIAL	:= cFilial
SEF->EF_NUM 	:= SE5->E5_NUMCHEQ
SEF->EF_BANCO	:= SE5->E5_BANCO
SEF->EF_AGENCIA	:= SE5->E5_AGENCIA
SEF->EF_BENEF	:= SE5->E5_BENEF
SEF->EF_VALOR	:= SE5->E5_VALOR
SEF->EF_DATA	:= SE5->E5_DATA
SEF->EF_CONTA	:= SE5->E5_CONTA
SEF->EF_HIST	:= SE5->E5_HISTOR
SEF->EF_SEQUENC	:="01"
SEF->EF_LIBER	:="S"
SEF->EF_ORIGEM	:= cOrigem
nRecno := SEF->(Recno())
SEF->( MsUnLock() )
End Transaction

RestArea( aGetSE5 )
RestArea( aGetArea )
Return nRecno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ gvm017Vlr ³ Autor ³ Adilson Gomes      ³ Data ³ 21/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação do campo FTD_VALOR - Valor do caixinha           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ GVM017Vlr()												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function gvm017Vlr()
Local aGetArea	:= GetArea()
Local lRetFun	:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não permite valor menor ou igual a zero.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->FTD_VALOR <= 0
	Help(" ",1,"FA550VAZIO")
	lRetFun := .F.
EndIf

RestArea( aGetArea )
Return lRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm017Lmt ³ Autor ³ Adilson Gomes      ³ Data ³ 21/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao do campo ET_LIMREP - Limite para reposicao       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm017Lmt()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm017Lmt()
Local aGetArea	:= GetArea()
Local lRetFun	:= .T.

If Empty(M->FTD_TPREP)
	Help(" ",1,"FA550TPREP")
	lRetFun := .F.
ElseIf M->FTD_LIMREP < 0
	Help(" ",1,"FA550LMNEG")
	lRetFun := .F.
ElseIf M->FTD_TPREP == "1"  //por valor
	If M->FTD_LIMREP > M->FTD_VALOR
		Help(" ",1,"FA550LMSUP")
		lRetFun := .F.
	EndIf
Else                        //por porcentagem
	If M->FTD_LIMREP > 100
		Help(" ",1,"FA550LMSUP")
		lRetFun := .F.
	EndIf
EndIf

RestArea( aGetArea )
Return lRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gvm017Sld ³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gvm017Sld(ExpC1, ExpN2, ExpC2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpC1 - Informe o codigo do caixinha para reposicao.       ³±±
±±³          ³ ExpL2 - Informe o valor de movimento.                      ³±±
±±³          ³ ExpC3 - Informe a operacao da movimentacao "+" ou "-".     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ SIGAGAV 							                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function gvm017Sld(cCodCaixa, nVlrMov, cOperSld)
Local aGetArea	:= GetArea()
Local aGetFTD	:= FTD->( GetArea() )
Local cMcrExec	:= ""

Default cOperSld := "+"
Default nVlrMov  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³sai da rotina caso nao tenho informado o codigo do caixa³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cCodCaixa == nil
	return
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a operação informada foi de soma ou subtração³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !cOperSld $ "+|-"
	return
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualização do saldo referente ao caixinha informado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTD->( dbSetOrder(1) )
FTD->( dbGotop() )
if FTD->( dbSeek(xFilial("FTD")+cCodCaixa) )
	Begin Transaction
	RecLock("FTD", .f.)
	cMcrExec := "FTD->FTD_SALDO "+cOperSld+"= "+Str(nVlrMov,17,2)
	&(cMcrExec)
	FTD->( MsUnLock() )
	End Transaction
endif

RestArea( aGetFTD )
RestArea( aGetArea )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gvm017SldMin ³ Autor ³ Adilson Gomes    ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para verificar o saldo do caixinha informado.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gvm017Sld(cExp1)					                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ Generico 						                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function gvm017SldMin(cCodCaixa)
Local lRetFun := .f.
Local nVlrMin := 0
Local aGetArea:= GetArea()
Local aGetFTK := FTK->( GetArea() )
Local aGetFTD := FTD->( GetArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a variavel com o numero do caixinha foi informada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cCodCaixa == nil
	return lRetFun
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na tabela com o cadastro do caixinha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTD->( dbSetOrder(1) )
FTD->( dbGotop() )
if FTD->( dbSeek(xFilial("FTD")+cCodCaixa) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica qual o tipo de saldo foi informado na criacao do caixinha³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if FTD->FTD_TPREP=="1"
		nVlrMin := FTD->FTD_SALDO
	else
		nVlrMin := (FTD->FTD_SALDO/FTD->FTD_VALOR)*100
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o saldo ficou negativo ou      ³
	//³ atingiu o limite de reposicao              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTD->FTD_SALDO <= 0 .Or. nVlrMin <= FTD->FTD_LIMREP
		msgStop(STR0040) //"O saldo atual já atingiu o valor limite para reposicao"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona na tabela de amarracao Usuario x Caixinha³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTK->( dbSetOrder(2) )
		FTK->( dbGotop() )
		If FTK->( dbSeek(xFilial("FTK")+FTD->FTD_CODIGO+__cUserID) )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o usuario tiver permissao para visualizar o saldo³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if FTK->FTK_VERSLD=="1"
				msgStop(STR0041+AllTrim(Str(FTD->FTD_SALDO))) //"Saldo atual: "
			endif
		EndIf
			
		lRetFun := .t.
	EndIf
endif

RestArea( aGetFTK )
RestArea( aGetFTD )
RestArea( aGetArea )
Return lRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gvm017SldMin ³ Autor ³ Adilson Gomes    ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para verificar o saldo do caixinha informado.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gvm017Sld(cExp1)					                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ Generico 						                          		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm017AdtFTF(lAviso)
Local cQuery 	:= ""
Local nVlrAdt	:= 0
Local lRetFun	:= .t.
Local aGetArea	:= GetArea()
Local aGetFTF	:= FTF->( GetArea() )

Default lAviso := .t.
                  
cQuery := "select * from "+RetSqlName("FTF")
cQuery += " where FTF_FILIAL = '"+xFilial("FTE")+"'"
cQuery += " and FTF_CODCX = '"+FTD->FTD_CODIGO+"'"
cQuery += " and FTF_TIPO='"+xFilial("FTF")+"'"
cQuery += " and FTF_SLDADT != 0"
cQuery += " and D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)

if Select("TTRB") > 0
	TTRB->( dbCloseArea() )
endif

dbUseArea( .t., "TOPCONN", TCGenQry(,,cQuery), "TTRB", .f., .t. )

nVlrAdt := 0

TTRB->( dbGotop() )
do while TTRB->( !Eof() )
	nVlrAdt += TTRB->FTF_SLDADT
	
	TTRB->( dbSkip() )
enddo

if nVlrAdt != 0
	lRetFun := .f.
	
	if lAviso
		Aviso( STR0068, STR0042, { STR0062 } ) // "Atenção" , ""Há adiantamento em aberto para esse caixa, o mesmo não poderá ser fechado."" , "OK"
	endif
endif

TTRB->( dbCloseArea() )
RestArea( aGetFTF )
RestArea( aGetArea )
Return lRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ gvm017Leg ³ Autor ³ Adilson Gomes      ³ Data ³ 21/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda do mBrowse		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gvm017Leg()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function gvm017Leg()
Local aLegenda := {	{"ENABLE"	, STR0043	},; //"Caixinha Aberto"
					{"DISABLE"	, STR0044},; //"Caixinha Fechado"
					{"BR_AZUL"	, STR0045} } //"Caixinha Aberto sem saldo disponível"

BrwLegenda(cCadastro,STR0009,aLegenda) //"Legenda"
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValidSX1  ³ Autor ³ Ronald Piscioneri   ³ Data ³ 12/01/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cadastra perguntas e helps.                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidSX1(cGrpPerg)
Local aArea		:= GetArea()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local cKey		:= ""

PutSx1( cGrpPerg ,"01",	STR0046	, "" , "" , "mv_ch1" , "N" , 01 						, 0 , 0 , "C" , "" , "" 	, "" , "" , "MV_PAR01"	, STR0047		, "" , "" , ""	, STR0048		, "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" )	//"Tipo de aporte:","Reposicao","Sem Origem"
PutSx1( cGrpPerg ,"02",	STR0091	, "" , "" , "mv_ch2" , "N" , 01 						, 0 , 0 , "C" , "" , "" 	, "" , "" , "MV_PAR02"	, STR0092		, "" , "" , ""	, STR0093		, "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" )	//"Baixa Títulos no Ctas.Receber","Sim","Nao
PutSx1( cGrpPerg ,"03",	STR0094	, "" , "" , "mv_ch3" , "C" , TamSx3("A1_COD")[1]		, 0 , 0 , "G" , "" ,"SA1"	, "" , "" , "MV_PAR03"	, "" 			, "" , "" , ""	, "" 			, "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" )	//"Cliente:"
PutSx1( cGrpPerg ,"04",	STR0095	, "" , "" , "mv_ch4" , "C" , TamSx3("A1_LOJA")[1]		, 0 , 0 , "G" , "" ,"SA1"	, "" , "" , "MV_PAR04"	, "" 			, "" , "" , ""	, "" 			, "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" )	//"Loja:"
PutSx1( cGrpPerg ,"05",	STR0096	, "" , "" , "mv_ch5" , "D" , 08 						, 0 , 0 , "G" , "" , "" 	, "" , "" , "MV_PAR05"	, "" 			, "" , "" , ""	, "" 			, "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" )	//"Data de Vencimento Inicial:"
PutSx1( cGrpPerg ,"06",	STR0097	, "" , "" , "mv_ch6" , "D" , 08 						, 0 , 0 , "G" , "" , "" 	, "" , "" , "MV_PAR06"	, "" 			, "" , "" , ""	, "" 			, "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" )	//"Data de Vencimento Final:"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona Help no grupo de perguntas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor:={}
aHelpEng:={}
aHelpSpa:={}
cKey := "P."+AllTrim(cGrpPerg)+"01."
aAdd(aHelpPor,'Informe qual o tipo de aporte será')
aAdd(aHelpPor,'realizado no caixinha:')
aAdd(aHelpPor,'1- Reposição de valor através do banco')
aAdd(aHelpPor,'2- Aporte sem origem.')
aAdd(aHelpPor,'A REPOSIÇÂO gera uma movimentação')
aAdd(aHelpPor,'bancária para o banco a ser esco-')
aAdd(aHelpPor,'lhido, caso possua saldo para fazer')
aAdd(aHelpPor,'o aporte para o caixinha.')
aAdd(aHelpPor,'Escolhendo-se APORTE SEM ORIGEM, É')
aAdd(aHelpPor,'possível efetuar a baixa de títulos')
aAdd(aHelpPor,'que o cliente possua em aberto no')
aAdd(aHelpPor,'Contas a Receber. Para este caso, o')
aAdd(aHelpPor,'valor do aporte será o mesmo dos')
aAdd(aHelpPor,'títulos baixados. Caso não se opte')
aAdd(aHelpPor,'pela baixa de titulos, simplismente')
aAdd(aHelpPor,'informe o valor e um histórico para')
aAdd(aHelpPor,'realizar o aporte.')
PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}
aHelpEng:={}
aHelpSpa:={}
cKey := "P."+AllTrim(cGrpPerg)+"02."
aAdd(aHelpPor,'Funciona juntamente com o Aporte')
aAdd(aHelpPor,'SEM ORIGEM, e caso este parametro')
aAdd(aHelpPor,'esteja como SIM, será exibida uma tela')
aAdd(aHelpPor,'para a escolha de títulos em aberto,')
aAdd(aHelpPor,'sendo necessario escolher o cliente')
aAdd(aHelpPor,'e as datas de vencimento, nas')
aAdd(aHelpPor,'perguntas abaixo.')
PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}
aHelpEng:={}
aHelpSpa:={}
cKey := "P."+AllTrim(cGrpPerg)+"03."
aAdd(aHelpPor,'Funciona juntamente com o Aporte')
aAdd(aHelpPor,'SEM ORIGEM, e Baixa Títulos no Contas')
aAdd(aHelpPor,'a Receber como SIM.')
aAdd(aHelpPor,'Indique o codigo do cliente, para')
aAdd(aHelpPor,'que seja feita a pesquisa por títulos')
aAdd(aHelpPor,'em aberto que este cliente possua.')
PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}
aHelpEng:={}
aHelpSpa:={}
cKey := "P."+AllTrim(cGrpPerg)+"04."
aAdd(aHelpPor,'Funciona juntamente com o Aporte')
aAdd(aHelpPor,'SEM ORIGEM, e Baixa Títulos no Contas')
aAdd(aHelpPor,'a Receber como SIM.')
aAdd(aHelpPor,'Indique a loja do cliente, para')
aAdd(aHelpPor,'que seja feita a pesquisa por títulos')
aAdd(aHelpPor,'em aberto que este cliente possua.')
PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}
aHelpEng:={}
aHelpSpa:={}
cKey := "P."+AllTrim(cGrpPerg)+"05."
aAdd(aHelpPor,'Funciona juntamente com o Aporte')
aAdd(aHelpPor,'SEM ORIGEM, e Baixa Títulos no Contas')
aAdd(aHelpPor,'a Receber como SIM.')
aAdd(aHelpPor,'Indique a data de vencimento')
aAdd(aHelpPor,'inicial, para que seja feita a pesquisa')
aAdd(aHelpPor,'por títulos em aberto À PARTIR')
aAdd(aHelpPor,'desta data.')
PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}
aHelpEng:={}
aHelpSpa:={}
cKey := "P."+AllTrim(cGrpPerg)+"06."
aAdd(aHelpPor,'Funciona juntamente com o Aporte')
aAdd(aHelpPor,'SEM ORIGEM, e Baixa Títulos no Contas')
aAdd(aHelpPor,'a Receber como SIM.')
aAdd(aHelpPor,'Indique a data de vencimento')
aAdd(aHelpPor,'final, para que seja feita a pesquisa')
aAdd(aHelpPor,'por títulos em aberto ATÉ')
aAdd(aHelpPor,'esta data.')
PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm017AjSX6³Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina para criar parametro no SX6.                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm017AjSX6()
Local cAport:= "MV_GVM017A"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seta cadastro de parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX6->(dbSetOrder(1))
SX6->(dbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe o parametro com a natureza de honorario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ExisteSx6(cAport)
	Begin Transaction
	RecLock("SX6",.t.)
	SX6->X6_FIL		:= xFilial("SX6")
	SX6->X6_VAR		:= cAport
	SX6->X6_TIPO	:= "C"
	SX6->X6_DESCRIC	:= STR0049 //"Identifica se a empresa utiliza entrada de valor"
	SX6->X6_DESC1	:= STR0050 //"no caixinha sem origem.                         "
	SX6->X6_DESC2	:= STR0051 //"1 = Sim; 2 = Não.                               "
	SX6->X6_PROPRI	:= "S"
	SX6->X6_PYME	:= "S"
	SX6->X6_CONTEUD	:= "2"
	SX6->(MsUnLock())
	End Transaction
Endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvn017Fte ³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina para gravacao do registro de abertura do saldo	     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm017FTE(cCodCX, nVlrRep, lDevBco)
Local nSaveSX8 := GetSX8Len()
Local cCodLanc := CriaVar("FTE_NUM")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do registro de reposição na tabela de movimentacao³
//³do caixinha                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("FTE", .t.)
FTE->FTE_FILIAL	:= xFilial("FTE")
FTE->FTE_CODCX	:= cCodCX
FTE->FTE_NUM	:= cCodLanc
FTE->FTE_ITEM	:= "001"
FTE->FTE_TIPO	:= iif(lDevBco,"05","00")
FTE->FTE_DTEMIS	:= dDataBase
FTE->FTE_DTDIG	:= dDataBase
FTE->FTE_DTBX	:= dDataBase
FTE->FTE_VALOR	:= nVlrRep
FTE->FTE_SLDADT	:= 0
FTE->FTE_HISTOR	:= iif(lDevBco,STR0052,STR0016) //"DEV. REPOSIÇÃO DE SALDO"###"REPOSIÇÃO DE SALDO"
FTE->FTE_SEQRP	:= Posicione("FTD",1,xFilial("FTD")+cCodCX,"FTD_SEQRP")
FTE->( MsUnLock() )

If __lSX8
	Do While ( GetSX8Len() > nSaveSX8 )
		ConfirmSX8()
	EndDo
Else
	RollBackSX8()
Endif
Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GVM017Pesq³ Autor ³Ronald Piscioneri      ³ Data ³21/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Pesquisa na tela de browse - necessário por causa do filtro ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM017Pesq()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GAVM017 - Manutencao de Caixinha                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM017Pesq(cAlias,nReg,nOpc)

Local nOrder := FTD->(IndexOrd())
Local nRecno

AxPesqui(cAlias,nReg,nOpc)     

nRecno := FTD->(Recno())
FTD->(DbSetOrder(nOrder))
Eval(bFiltro)
FTD->(DbGoto(nRecno))
	
Return NIL



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gvm017FlBrwºAutor  ³Ronald Piscioneri   º Data ³ 21/12/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Verifica se o usuario possui caixinhas vinculados, permitindoº±±
±±º          ³o acesso a rotina. Caso possua, ja' retorna a string com a   º±±
±±º          ³expressao do filtro para o mBrowse. Caso nao possua, a stringº±±
±±º          ³e' retornada vazia,                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GAVM017 - Manutencao do Caixinha                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Gvm017FlBrw()

Local aCaixas	 	:= {}						//	Guarda o codigo do caixinha habilitado para o usuario corrente, em cada dimensao
Local cFiltroFTD	:= ""						// Retorno da Funcao: string contendo o filtro para o mBrowse
Local nX			:= 0						// Contador para For-Next

aCaixas := GavCodCx()

If Len(aCaixas) > 0
	cFiltroFTD := "FTD->FTD_FILIAL == '" + xFilial("FTF") + "'"
	For nX := 1 to Len(aCaixas)
		If nX == 1
			cFiltroFTD += " .AND. FTD->FTD_CODIGO == '" + aCaixas[nX] + "'"
		Else
			cFiltroFTD += " .OR. FTD->FTD_CODIGO == '" + aCaixas[nX] + "'"
		EndIf
	Next
EndIf

Return cFiltroFTD


//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³Gvm017SldIniºAutor  ³Ronald Piscioneri   º Data ³  29/12/2006 º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³Exibe tela para o usuario informar o numerario que ja' possui º±±
//±±º          ³em seu poder.                                                 º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ7ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ GAVM017 - Manutencao do Caixinha - SIGAGAV                   º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function Gvm017SldIni

Local nVlrIni := 0		// Valor inicial do caixinha informado pelo usuario
Local lConfirma := .F.	// Flag para confirmacao da tela
Local oVlrIni			// Dialog exibida para o usuario informar o valor inicial

While !lConfirma
	Define Font oBoldA Name "Arial" SIZE 0,-12 Bold
	Define Font oBoldB Name "Arial" SIZE 0,-16 Bold
	Define Font oNormA Name "Arial" SIZE 0,-13
	Define msDialog oVlrIni From 000,000 To 230,315 Pixel Style DS_MODALFRAME Status //"Valor Inicial do Caixinha"
	@ 005,002 Say STR0055 Font oBoldB Color CLR_RED Pixel Of oVlrIni
	@ 015,002 To	090,155	Pixel Of oVlrIni
	@ 022,005 Say	STR0056	Font oNormA Pixel Of oVlrIni //"Caso possua um numerário em seu poder,"
	@ 035,005 Say	STR0057	Font oNormA Pixel Of oVlrIni //"você poderá informar este valor para compor"
	@ 048,005 Say	STR0058	Font oNormA Pixel Of oVlrIni //"o saldo do caixa, sendo que no aporte inicial,"
	@ 061,005 Say	STR0059 	Font oNormA Pixel Of oVlrIni //"este valor não será considerado para o banco"
	@ 074,005 Say	STR0060	Font oNormA Pixel Of oVlrIni //"origem do aporte."
	@ 097,002 Say	STR0061	Font oBoldA Color CLR_BLUE Pixel Of oVlrIni //"Valor Inicial"
	@ 095,040 msGet nVlrIni	Picture "@E 999,999,999,999.99"	Font oBoldA Pixel Of oVlrIni
	@ 095,130 Button ( STR0062 )	Size 25,14 Action ( oVlrIni:End() )	Pixel Of oVlrIni // "OK"
	Activate msDialog oVlrIni Centered
	If Aviso( STR0068, STR0063, { STR0092, STR0093} ) == 1 // "Atenção" , "Confirma o valor inicial do caixinha?" , "Sim" , "Não"
		If nVlrIni > FTD->FTD_VALOR
			Aviso(STR0024, STR0064 , { STR0062 } ) // "Atenção","O valor inicial é maior que o próprio valor do caixinha. Corrija o valor inicial.","OK"
		Else
			lConfirma := .T.
		EndIf
	EndIf
EndDo

Return nVlrIni



//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³Gvm017BxTitºAutor ³Ronald Piscioneri   º Data ³ 11/01/2007  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³Seleciona titulos em aberto e apresenta listbox para o usua-º±±
//±±º          ³rio escolher os titulos a baixar                            º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³Gavm017 / SIGAGAV                                           º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function Gvm017BxTit(cCodCli,cLoja,dVencIni,dVencFin)

Local cQuery 	:= ""											//Guarda Sentenca SQL
Local cTipoTit  := SuperGetMv("MV_GAVTPCR",,"FT ")				//Tipo de Titulo a ser pesquisado (somente os gerados pelo GAV)
Local aTits	 	:= {}											//Array com os títulos localizados no SE1, para montar a listbox
Local aTitsRet	:= {}											//Array a ser retornado somente com os titulos selecionados
Local aAreaSE1  := SE1->(GetArea())							//Guarda area da tabela SE1
Local cPictVlr1 := PesqPict("SE1","E1_SALDO")					//Picture para valor na Listbox
Local nImpTit	:= 0											//Impostos sobre os titulos
Local nTotAbrt	:= 0											//Totalizador para títulos em aberto (todos os titulos listados)
Local nTotSel	:= 0											//Totalizador para os titulos selecionados
Local nOpt		:= 0											//Opcao Escolhida ao clicar-se em um botao("OK"==1, "Cancelar"==2)
Local nX		:= 0											//Contador para For-Next
Local nPos		:= 0											//Guarda posicao de um array, obtida por aScan
Local nImpTits	:= 0											//Guarda o valor dos titulos de impostos, para abater do titulo principal
Local cLbxHdr   := ""											//Header da Listbox
Local cAbatImps := SuperGetMv("MV_GVM017E",,"S")				//Abate os impostos do titulo principal
Local lConfirma := .T.											//Enquanto .T., exibe a Dialog para o usuario
Local lMark     := .F.											//Se .T. carrega oOk na ListBox - se .F. carrega oNo
Local lChk 		:= .F.											//Se .T. marca todos - se .F. desmarca
Local oOk       := LoadBitmap( GetResources(), "CHECKED" )  	//Bitmap "Marcado", se lMark == .T.
Local oNo       := LoadBitmap( GetResources(), "UNCHECKED" )	//Bitmap "Nao Marcado", se lMark == .F.
Local oDlg														//Objeto tela principal
Local oTotSel													//Objeto talizador para os titulos selecionados
Local oChk														//Objeto checkbox
Local oLbx														//Objeto listbox
Local oBold														//Objeto fonte para exibicao de totalizadores em destaque na parte inferior da dialog oDlg

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procura os titulos em aberto, de acordo com os parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery	:=	"SELECT "
cQuery	+=		"E1_FILIAL, "
cQuery	+=		"E1_NUM, " 
cQuery	+=		"E1_PREFIXO, " 
cQuery	+=		"E1_PARCELA, "
cQuery	+=		"E1_TIPO, "
cQuery	+=		"E1_NOMCLI, "
cQuery	+=		"E1_CLIENTE, "
cQuery	+=		"E1_LOJA, "
cQuery	+=		"E1_EMISSAO, "
cQuery	+=		"E1_VENCREA, "
cQuery	+=		"E1_SALDO, "
cQuery	+=		"E1_HIST "
cQuery	+= "FROM "
cQuery	+= 	  RetSqlName("SE1") + " "
cQuery	+= "WHERE "
cQuery	+=	 	"E1_FILIAL  = '" + xFilial("SE1")	+ "' AND "
cQuery	+=	 	"E1_CLIENTE = '" + cCodCli 			+ "' AND "
cQuery	+=	 	"E1_LOJA    = '" + cLoja 			+ "' AND "
cQuery	+=		"E1_TIPO    = '" + cTipoTit			+ "' AND "
cQuery	+=		"E1_MOEDA	= 1 AND "
cQuery	+=		"E1_SITUACA IN ('0','F','G') AND "
cQuery	+=		"E1_STATUS  = 'A' AND "
cQuery	+=	 	"E1_VENCTO BETWEEN  '" + DtoS(dVencIni) + "' AND '" + DtoS(dVencFin) + "' AND "
cQuery	+=		"E1_SALDO   <> 0 AND "
cQuery	+=		"D_E_L_E_T_ <> '*'"
cQuery	:= ChangeQuery(cQuery)

If Select("TSE1") > 0
	TSE1->(dbCloseArea())
EndIf
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TSE1", .F., .T. )
TcSetField("TSE1","E1_VENCREA","D",8,0)
TcSetField("TSE1","E1_EMISSAO","D",8,0)
TcSetField("TSE1","E1_SALDO",  "N", TamSX3("E1_SALDO")[1],TamSX3("E1_SALDO")[2])

TSE1->(dbGoTop())
While TSE1->(!EOF())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Procura por titulos de impostos para fazer o abatimento do valor total, se paramatrizado (default = "S", abate)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAbatImps == "S"
		nImpTits := 0
		dbSelectArea("SE1")
		dbSetOrder(2) // E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		dbSeek(TSE1->E1_FILIAL + TSE1->E1_CLIENTE + TSE1->E1_LOJA + TSE1->E1_PREFIXO + TSE1->E1_NUM + TSE1->E1_PARCELA)
		While SE1->(!EOF()) .And. SE1->E1_FILIAL==TSE1->E1_FILIAL .And. SE1->E1_CLIENTE==TSE1->E1_CLIENTE .And. SE1->E1_LOJA==TSE1->E1_LOJA .And. SE1->E1_PREFIXO==TSE1->E1_PREFIXO .And. SE1->E1_NUM==TSE1->E1_NUM .And. SE1->E1_PARCELA==TSE1->E1_PARCELA
	   	If SE1->E1_TIPO <> cTipoTit
	   		If SubStr(SE1->E1_TIPO,3,1) == "-"
	   			nImpTits += SE1->E1_SALDO
	   		EndIf
	   	EndIf
	   	SE1->(dbSkip())
	 	EndDo
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³nImpTits so' sera' alimentada se parametrizado para abater titulos,³
	//³portanto, caso nao esteja parametrizado, seu valor sera' zero.     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	aAdd( aTits, {	lMark,;
  						TSE1->E1_NUM,;
  						TSE1->E1_PREFIXO,;
  						TSE1->E1_PARCELA,;
  						TSE1->E1_NOMCLI,;
  						DtoC(TSE1->E1_EMISSAO),;
  						DtoC(TSE1->E1_VENCREA),;
						Transform(TSE1->E1_SALDO - nImpTits,cPictVlr1),;
						TSE1->E1_HIST,;
  						TSE1->E1_SALDO - nImpTits,;
  						TSE1->E1_FILIAL,;
  						TSE1->E1_TIPO,;
						TSE1->E1_CLIENTE,;
  						TSE1->E1_LOJA })
  	nTotAbrt += TSE1->E1_SALDO - nImpTits

	TSE1->(dbSkip())
EndDo
TSE1->(dbCloseArea())
RestArea(aAreaSE1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Sai da rotina sem apresentar a Dialog para o usuario, caso nao haja titulos em aberto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len( aTits ) == 0
   Aviso( STR0068, STR0075 , { STR0062 } ) // "Atencao","Nao existem tÍtulos em aberto para este cliente.","OK"
   Return(aTits)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta dialogo para a escolha dos titulos pesquisados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While lConfirma

	Define Font oBold Name "Arial" SIZE 0,-14 Bold
	Define msDialog oDlg Title STR0076 From 0,0 To 290,777 Pixel //"Titulos em Aberto"
   
	@ 05,05 ListBox oLbx Var cLbxHdr Fields HEADER " ", STR0077 , STR0078 , STR0079 , STR0090 , STR0080 , STR0081 , STR0082 , STR0083 , STR0084 ; //"Nr.Título", "Prefixo", "Parcela", "Tipo", "Nome do Cliente", "Emissão", "Venc.Real", "Valor", "Histórico"
	Size 380,095 Of oDlg Pixel On dblClick(aTits[oLbx:nAt,1] := !aTits[oLbx:nAt,1],oLbx:Refresh(),nTotSel:=Gvm017TtSel(aTits),oTotSel:Refresh()) ColSizes 6,30,30,30,30,60,34,34,34,20

	oLbx:SetArray( aTits )
	oLbx:bLine := {|| {Iif(	aTits[oLbx:nAt,01],oOk,oNo),;	//	lMark
   	                 		aTits[oLbx:nAt,02],;					//	"Nr.Título"
      	              		aTits[oLbx:nAt,03],;					//	"Prefixo"
         	              	aTits[oLbx:nAt,04],;					//	"Parcela"
            	           	aTits[oLbx:nAt,12],;					//	"Tipo"
            	           	aTits[oLbx:nAt,05],;					//	"Nome do Cliente"
               	        	aTits[oLbx:nAt,06],;					//	"Emissão"
                  	     	aTits[oLbx:nAt,07],;					//	"Venc.Real"
                     	  	aTits[oLbx:nAt,08],;					// "Valor"
                       		aTits[oLbx:nAt,09]}}					// "Histórico"

	@ 102,05 CheckBox oChk Var lChk PROMPT STR0085 Size 80,007 Pixel Of oDlg On Click(aEval(aTits,{|x| x[1]:=lChk}), nTotSel:=Gvm017TtSel(aTits) , oLbx:Refresh(), oTotSel:Refresh() ) //"Marca/Desmarca Todos"
	@ 115,05 Say STR0086 											Color CLR_BLUE Of oDlg Pixel Font oBold //"Total em Aberto:"
	@ 115,75 Say Transform(nTotAbrt,cPictVlr1)				Color CLR_BLUE	Of oDlg Pixel Font oBold
	@ 127,05 Say STR0087 											Color CLR_RED	Of oDlg Pixel Font oBold //"Total Selecionado:"
	@ 127,75 Say oTotSel Var Transform(nTotSel,cPictVlr1)	Color CLR_RED	Of oDlg Pixel Font oBold

	Define sButton From 107,356 Type 1 Action { nOpt:=1 , oDlg:End() } Enable Of oDlg
	Define sButton From 127,356 Type 2 Action { nOpt:=2 , oDlg:End() } Enable Of oDlg

	Activate msDialog oDlg Center

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida os titulos escolhidos, quando clicado em "OK"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpt == 1
		If nTotSel <> 0	//Se total selecionado for maior que zero, ha' titulos marcados
			For nX := 1 to Len(aTits)
				If aTits[nX][1]	//Se marcado (.T.)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Monta array de retorno, com informacoes necessarias para a pesquisa dos titulos³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aAdd(aTitsRet,{ 	aTits[nX][11],;	// Filial
											aTits[nX][03],;	// Prefixo
											aTits[nX][02],;	// Nr.Titulo
											aTits[nX][04],;	// Parcela
											aTits[nX][12],;	// Tipo
											aTits[nX][13],;	// Cliente
											aTits[nX][14],;	// Lj.Cliente
											aTits[nX][06],;	// Dt.Emissao
											aTits[nX][07],;	// Dt.Venc.Real
											aTits[nX][10],;	// Vlr.Saldo
											aTits[nX][05],;	// Nome Cliente
											aTits[nX][09]})	// Historico
				EndIf
			Next nX
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Desmarca flag para sair da Dialog³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lConfirma := .F.	
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se clicou em "OK" e não ha' títulos marcados, avisa o usuario, e retorna 'a Dialog³
			//³(para sair da rotina o usuario deve clicar em "Cancelar")                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Aviso(STR0088, STR0089 , { STR0062 } )  //"Escolha os títulos!","Nenhum título foi marcardo.","OK"
		EndIf	
	ElseIf nOpt == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se clicou em "Cancelar", desmarca o flag lConfirma, para poder sair da Dialog,³
		//³e zera o array de retorno, que devera' ser tratado pela funcao principal      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lConfirma := .F.
		aTitsRet  := {}
		nTotSel   := 0
	EndIf

EndDo

Return( aTitsRet )



//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³Gvm017TtSelºAutor ³Ronald Piscioneri   º Data ³ 11/01/2007  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³Retorna o valor dos titulos selecionados para a exibicao no º±±
//±±º          ³objeto oDlg da funcao Gvm017BxTit.                          º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³Gvm017BxTit / Gavm017 / SIGAGAV                             º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function Gvm017TtSel(aTitSel)

Local nX 		:= 0	//Contador para For-Next
Local nVlrSel	:= 0	//Valor a retornar, referente aos titulos selecionados

Default aTitSel := {}

For nX := 1 to Len(aTitSel)
	If aTitSel[nX][1] == .T.
		nVlrSel += aTitSel[nX][10]
	Endif
Next nX

Return( nVlrSel )



//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³Gvm017RApt ºAutor ³Ronald Piscioneri   º Data ³ 17/01/2007  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³Reversao de Aporte - tela de escolha de aportes e titulos,  º±±
//±±º          ³caso houver. A reversao propriamente dita e' feita pela ro- º±±
//±±º          ³tina Gvm017RApDel.                                          º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³GAVM017 / SIGAGAV / Gestao Advocaticia                      º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Function Gvm017RApt()

Local oDlg															// Objeto Dialog Principal
Local oLbx															// Objeto ListBox
Local oOk      		:= LoadBitmap( GetResources(), "CHECKED" ) 		// Obj. "marca ok" na ListBox (pode ser: CHECKED, LBOK ou LBTIK)
Local oNo      		:= LoadBitmap( GetResources(), "UNCHECKED" )	// Obj. "desmarcado" na ListBox (pode ser: UNCHECKED ou LBNO)
Local aAportes		:= {}											//	Array para ListBox, com os aportes para o caixinha
Local aTitSE1 		:= {}											//	Array para ListBox, com os titulos baixados pelo aporte, se houver
Local aAreaSE1		:= SE1->(GetArea())							//	Guarda area atual da tabela SE1 - Contas a Receber
Local aAreaSE5		:= SE5->(GetArea())							//	Guarda area atual da tabela SE5 - Movimentacao Bancaria
Local nLoLbx		:= 1											// Guarda posicao do array aAportes com a linha selecionada
Local nOpt			:= 0											// Valor atribuido ao pressionar-se um botao em oDlg
Local nX			:= 0											// Contador para For-Next
Local nSaldoCx		:= FTD->FTD_SALDO								//	Saldo atual do caixinha posicionado no mBrowse
Local lConfirma		:=	.T.											// Flag para permanecer na oDlg, enquanto todas os dados nao forem informados corretamente
Local cPictVlr		:= PesqPict("FTE","FTE_VALOR")					// Picture para valores
Local cQuery		:= ""											// Guarda Sentenca SQL
Local cFilFTE		:= xFilial("FTE")								// Filial da Tabela FTE
Local cFilFTL		:= xFilial("FTL")								// Filial da Tabela FTL
Local cFilSE5		:= xFilial("SE5")								// Filial da Tabela SE5
Local cCodCx		:= FTD->FTD_CODIGO								// Cod. do Caixinha posicionado no mBrowse
Local cNomeCx		:= FTD->FTD_NOME								// Nome do Caixinha posicionado no mBrowse
Local lErro			:=	.F.											// Flag indicando se houve qualquer inconsistencia durante a execucao da rotina, que a impeca de ser concluida
Local lMark			:= .F.											// Se .T. exibe obj. oOk; se .F. exibe obj. oNo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procura por "APORTES SEM ORIGEM", para o caixinha posicionado no mBrowse³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT "
cQuery += 	"FTE_NUM, "
cQuery += 	"FTE_DTEMIS, "
cQuery += 	"FTE_VALOR, "
cQuery += 	"FTE_HISTOR "
cQuery += "FROM "
cQuery +=	RetSqlName("FTE") + " "
cQuery += "WHERE "
cQuery += 	"FTE_FILIAL	= '" 	+ cFilFTE	+ "' AND "
cQuery += 	"FTE_CODCX	= '" 	+ cCodCx		+ "' AND "
cQuery += 	"FTE_TIPO	= '01' AND "
cQuery += 	"FTE_STATUS	<> '1' AND "
cQuery += 	"D_E_L_E_T_ <> '*'"
cQuery := ChangeQuery(cQuery)
If Select("TFTE") > 0
	TFTE->(dbCloseArea())
EndIf
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TFTE", .F., .T. )
TcSetField("TFTE","FTE_DTEMIS",	"D",	8								,0)
TcSetField("TFTE","FTE_VALOR",	"N",	TamSX3("E1_SALDO")[1]	,TamSX3("E1_SALDO")[2])


TFTE->(dbGoTop())
If TFTE->(!EOF())
	TFTE->( dbEval( {|| aAdd(aAportes,{ .F., TFTE->FTE_NUM , DtoC(TFTE->FTE_DTEMIS) , Transform(TFTE->FTE_VALOR,cPictVlr) , TFTE->FTE_HISTOR , TFTE->FTE_VALOR })}))
Else
	Aviso( STR0024, STR0099, { STR0062 } ) //"Atenção","Não há aportes sem origem para este caixinha, ou já foram revertidos.","OK"
	Return(Nil)
EndIf	
TFTE->(dbCloseArea())


While lConfirma

	nOpt 		:= 0	//"Zera" sempre a opcao escolhida, para cada vez que entrar no laco
	nLoLbx 	:= 0	//"Zera" sempre a posicao da dimensao escolhida no array aAportes, sendo atribuida novamente ao se pressionar Ok.

	Define Font oBold Name "Arial" SIZE 0,-14 Bold
	Define msDialog oDlg Title STR0100 From 0,0 To 328,675 Pixel //"Reversão de Aporte"
	
	@ 10,05 Say STR0101 Font oBold Pixel Of oDlg //"Selecione o aporte a ser revertido."
	@ 22,05 Say STR0102 + cCodCx + " - " + cNomeCx Pixel Of oDlg //"Caixinha selecionado: "
	@ 30,05 Say STR0103 Pixel Of oDlg //"Somente aportes SEM ORIGEM são apresentados."
	
	@ 45,05 ListBox oLbx Fields HEADER " ", STR0104, STR0105, STR0083, STR0084 ;
	Size 330,95 Pixel Of oDlg ColSizes 6,45,45,45,60 On dblClick( lMark:=aAportes[oLbx:nAt,1] , aEval(aAportes,{|x| x[1]:= .F.}) , aAportes[oLbx:nAt,1] := !lMark , oLbx:Refresh() ) //"Nro.Aporte", "Data", "Valor", "Histórico"

	oLbx:SetArray( aAportes )
	oLbx:bLine := {|| {	Iif(aAportes[oLbx:nAt,01],oOk,oNo),;	//	.T. / .F.
      	              	aAportes[oLbx:nAt,02],;						//	"Nr.Aporte"
      	              	aAportes[oLbx:nAt,03],;						//	"Data"
         	            aAportes[oLbx:nAt,04],;						//	"Valor"
            	         aAportes[oLbx:nAt,05]}}						//	"Histórico"]

	Define sButton From 145,265 Type 1 Action { nOpt:=1 , oDlg:End() } Enable Pixel Of oDlg
	Define sButton From 145,306 Type 2 Action { nOpt:=2 , oDlg:End() } Enable Pixel Of oDlg

	Activate msDialog oDlg Center
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao da Opcao Escolhida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpt == 1
		nLoLbx:=0
		For nX := 1 to Len(aAportes)
			If aAportes[nX,1]
				nLoLbx := nX
			EndIf
		Next
		If nLoLbx == 0
			Aviso( STR0106, STR0107, { STR0062 } ) //"Escolha um aporte","Não há aporte selecionado!","OK"
		Else
			If nSaldoCx < aAportes[nLoLbx,6]

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o saldo do caixinha permite fazer a reversao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Aviso( STR0108, STR0109, { STR0062 } ) //"Saldo","Não há saldo disponível neste caixinha para fazer a reversão do aporte selecionado.","OK"
			Else

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Procura por titulos baixados no Contas a Receber, que geraram o aporte selecionado³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aTitSE1 := {}
				cQuery := "SELECT"
				cQuery +=	"FTL_FILTIT, "
				cQuery +=	"FTL_PRFTIT, "
				cQuery +=	"FTL_NUMTIT, "
				cQuery +=	"FTL_PRCTIT, "
				cQuery +=	"FTL_TIPTIT, "
				cQuery +=	"FTL_STATUS "
				cQuery += "FROM "
				cQuery +=	RetSqlName("FTL") + " "
				cQuery += "WHERE "
				cQuery +=	"FTL_FILIAL = '"	+ cFilFTL				+ "' AND "
				cQuery +=	"FTL_CODCX = '"	+ cCodCx					+ "' AND "
				cQuery +=	"FTL_NRAPOR = '"	+ aAportes[nLoLbx,2]	+ "' AND "
				cQuery +=	"D_E_L_E_T_ <> '*'"
				cQuery := ChangeQuery(cQuery)
				If Select("TFTL") > 0
					TFTL->(dbCloseArea())
				EndIf
				dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TFTL", .F., .T. )
				TFTL->(dbGoTop())
				dbSelectArea("SE1")
				dbSetOrder(1)

				While TFTL->(!EOF())
					If !lErro
						If TFTL->FTL_STATUS <> "1" //Status=1 significa que ja' teve a baixa cancelada anteriormente

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Procura "fisicamente" pelos titulos, na tabela SE1 ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							dbSelectArea("SE1")
							dbSetOrder(1) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
							If (dbSeek(TFTL->FTL_FILTIT + TFTL->FTL_PRFTIT + TFTL->FTL_NUMTIT + TFTL->FTL_PRCTIT + TFTL->FTL_TIPTIT))

								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Procura pela baixa do titulo, para montar o array³
								//³com o valor em que efetivamente o titulo foi pago³
								//³(O valor no SE5 e' liquido, ou seja, o valor dos ³
								//³impostos nao estao incluidos no valor da baixa)  ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								dbSelectArea("SE5")
								dbSetOrder(2)//E5_FILIAL+E5_TIPODOC+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+DtoS(E5_DATA)+E5_CLIFOR+E5_LOJA+E5_SEQ
								If (dbSeek(cFilSE5+"BA"+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+DTOS(SE1->E1_BAIXA)+SE1->E1_CLIENTE+SE1->E1_LOJA))
									aAdd(	aTitSE1,{	SE1->E1_PREFIXO,;
															SE1->E1_NUM,;
															SE1->E1_PARCELA,;
															SE1->E1_TIPO,;
															SE1->E1_CLIENTE,;
															SE1->E1_LOJA,;
															SE1->E1_NOMCLI,;
															DTOC(SE1->E1_BAIXA),;
															Transform(SE5->E5_VALOR, cPictVlr),;
															SE5->E5_VALOR})
								Else
									lErro := .T.
									Aviso( STR0110, STR0111, { STR0062 } ) //"Títulos","Não foi possível localizar a baixa de um ou mais títulos. Nenhuma movimentação será realizada. Contacte o administrador do sistema.","OK"
								EndIf
							Else
								lErro := .T.
								Aviso( STR0110, STR0111, { STR0062 } ) //"Títulos","O aporte selecionado foi gerado para a baixa de títulos, que não foram localizados. Nenhuma movimentação será realizada. Contacte o administrador do sistema.","OK"
							EndIf		
						Else
							lErro := .T.
							Aviso( STR0110, STR0112, { STR0062 } ) //"Títulos","Há títulos para o aporte selecionado que não poderão ter sua baixa cancelada por esta rotina. Contacte o administrador do sistema.","OK"
						EndIf
					EndIf
					TFTL->(dbSkip())
				EndDo	
				TFTL->(dbCloseArea())
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄqF¿
				//³Havendo inconsistencias que impecam a rotina de ser concluida,        ³
				//³a "saida" da rotina sera' neste ponto, onde todos os arqs. de trabalho³
				//³ja' foram fisicamente excluidos                                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄqFÙ
				If lErro
					RestArea(aAreaSE1)
					RestArea(aAreaSE5)
					Return(Nil)
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Exibe os titulos para o usuario, caso houver³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If Len(aTitSE1) > 0
            
               nOpt := 0

					While nOpt == 0
					
						nOpt := 0

						Define Font oBold Name "Arial" SIZE 0,-16 Bold
						Define msDialog oDlg Title STR0110 From 0,0 To 328,675 Pixel //"Títulos"
						@ 10,05 Say STR0068 Color CLR_RED Font oBold Pixel Of oDlg  //"Atenção:"
						@ 22,05 Say STR0113 Pixel Of oDlg //"Os títulos abaixo listados referem-se ao aporte selecionado."
						@ 30,05 Say STR0114 Pixel Of oDlg //"Confirmando a reversão, os baixas dos títulos no Contas a Receber serão canceladas."
						@ 45,05 ListBox oLbx Fields HEADER STR0078, STR0077, STR0079, STR0090, STR0115, STR0116, STR0080, STR0117, STR0083; //"Prefixo", "Nro.Titulo", "Parcela", "Tipo" ,"Cód.Cliente", "Loja" , "Nome Cliente", "Data Baixa", "Valor"
						Size 330,95 Pixel Of oDlg ColSizes 26,30,24,18,35,15,65,35,30

						oLbx:SetArray( aTitSE1 )
						oLbx:bLine := {|| {	aTitSE1[oLbx:nAt,01],;
      	      					        	aTitSE1[oLbx:nAt,02],;
					      	              	aTitSE1[oLbx:nAt,03],;
					         	            aTitSE1[oLbx:nAt,04],;
					         	            aTitSE1[oLbx:nAt,05],;
					         	            aTitSE1[oLbx:nAt,06],;
					         	            aTitSE1[oLbx:nAt,07],;
					         	            aTitSE1[oLbx:nAt,08],;
					            	         aTitSE1[oLbx:nAt,09]}}

						Define sButton From 145,265 Type 1 Action { nOpt:=1 , oDlg:End() } Enable Pixel Of oDlg
						Define sButton From 145,306 Type 2 Action { nOpt:=2 , oDlg:End() } Enable Pixel Of oDlg

						Activate msDialog oDlg Center
						
						If nOpt == 1
							lConfirma := .F.
						EndIf
						If nOpt == 2
							lConfirma := .T.
						EndIf
               EndDo
               If lConfirma
               	Loop
               EndIf
      		Else
      			lConfirma := .F.
            EndIf
     		EndIf
		EndIf
	EndIf
	If nOpt == 2
		lConfirma := .F.
	EndIf
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa a rotina que revertera' o aporte, se a escolha do aporte/titulos confirmados pelo usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpt == 1
	If Aviso( STR0100, STR0126 , { STR0092, STR0093} ) == 1 //"Reversão de Aporte","Confirma a reversão do aporte selecionado?","Sim","Não"
		MsAguarde({ || Gvm017RApDel(cCodCx,cFilFTE,cFilFTL,aAportes[nLoLbx,2],aAportes[nLoLbx,6],aTitSE1) }, STR0118, STR0119 + aAportes[nLoLbx,2] ) //"Aguarde","Executando a reversao do aporte nro. "
	EndIf
EndIf
RestArea(aAreaSE1)
RestArea(aAreaSE5)
Return(Nil)



//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³Gvm017RApDelºAutor³ Ronald Piscioneri  º Data ³ 19/01/2007  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³Reversao de Aporte - Atualizacao das bases de dados:        º±±
//±±º          ³- Geracao de registro de "reversao" na tabela FTE           º±±
//±±º          ³- Cancelamento da baixa de titulos no Contas a Receber via  º±±
//±±º          ³  rotina automatica (msExecAuto)                            º±±
//±±º          ³- Atualizacao do saldo do caixinha                          º±±
//±±º          ³OBS.: deve estar posicionado no cad.caixinha (FTD)          º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±º           <<<PARAMETROS>>>                                            º±±
//±±º           EXPC1 - Cod. do Caixinha                                    º±±
//±±º           EXPC2 - Filial da tabela FTE                                º±±
//±±º           EXPC3 - Filial da tabela FTL                                º±±
//±±º           EXPC4 - Numero do Aporte                                    º±±
//±±º           EXPN5 - Valor do Aporte                                     º±±
//±±º           EXPA6 - Array com os titulos baixados a serem "revertidos"  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³Gvm017RApt / GAVM017 / SIGAGAV / Gestao Advocaticia         º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function Gvm017RApDel(cCodCx,cFilFTE,cFilFTL,cNumApt,nValApt,aTitSE1)

Local nSaveSX8 		:= 0											//Guarda numeracao atual do SXE/SXF
Local nX			:= 0											//Contador para For-Next
Local cMotBxTit		:= SuperGetMv("MV_GVM017B",,"CXA")				//Motivo da Baixa para o titulo a ser baixado via rotina automatica
Local cCodLanc 		:= ""											//Gera numero sequencial sxe/sxf, de acordo com a tabela selecionada
Local cHstCancBx	:= SuperGetMv("MV_GVM017D",,STR0129 + cNumApt) //Historico para o aporte//"REVERSAO DO APORTE NR."
Local lErro			:= .F.											//Verifica se houve qualquer inconsistencia (.T.), interrompendo a atualizacao das tabelas
Local aAreaFTE		:= FTE->(GetArea())							//Guarda a area atual da tabela FTE
Local aCancBx		:= {}											//Array a ser utilizado pelo msExecAuto

Begin Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza o saldo do caixinha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FTD->FTD_SALDO >= nValApt	//Verifica novamente o saldo do caixinha, pois podem ter havido movimentacoes durante a escolha do aporte/titulos
	FTD->(RecLock("FTD",.F.))
	FTD->FTD_SALDO	:= FTD->FTD_SALDO - nValApt
	FTD->( MsUnLock() )
Else
	lErro := .T.
	Aviso( STR0100, STR0120, { STR0062 } ) //"Reversão de Aporte","Houveram movimentações no caixinha que deixaram o saldo insuficiente para realizar a reversão. Nenhuma movimentação foi feita. Contacte o administrador do sistema.","OK"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza status da tabela de relacionamento "Aporte X Titulos"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lErro
   If Len(aTitSE1) > 0 //Verifica somente se houve aporte para baixa de titulos
		dbSelectArea("FTL")
		dbSetOrder(1)	// FTL_FILIAL+FTL_CODCX+FTL_NRAPOR+DTOS(FTL_DTEMIS)
		If (dbSeek(cFilFTL+cCodCx+cNumApt))
			While FTL->(!EOF()) .And. FTL_FILIAL=cFilFTL .And. FTL->FTL_CODCX==cCodCx .And. FTL_NRAPOR==cNumApt
				FTL->(Reclock("FTL",.F.))
				FTL->FTL_STATUS := "1"
				FTL->(msUnLock())
				FTL->(dbSkip())
			EndDo
		Else
			lErro := .T.
			Aviso( STR0100, STR0121, { STR0062 } ) //"Reversão de Aporte","Há inconsistências na tabela FTL - Aportes X Títulos. Nenhuma movimentação foi feita. Contacte o administrador do sistema.","OK"
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Marca flag no aporte a ser revertido³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lErro
	dbSelectArea("FTE")
	dbSetOrder(2) //FTE_FILIAL+FTE_NUM+FTE_CODCX
	If (dbSeek(cFilFTE+cNumApt+cCodCx))
		FTE->(RecLock("FTE",.F.))
		FTE->FTE_STATUS := "1"	//"1"=Aporte Revertido
		FTE->(msUnLock())
	Else
		lErro:= .T.
		Aviso( STR0100, STR0122, { STR0062 } ) //"Reversão de Aporte","Não foi possível atualizar o aporte a ser revertido. Nenhuma movimentação foi feita.  Contacte o administrador do sistema.","OK"
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria movimentacao de reversao de aporte no caixinha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lErro
	dbSelectArea("FTE")
	dbSetOrder(1)
	nSaveSX8 := GetSX8Len()
	cCodLanc :=	GetSx8Num("FTE","FTE_NUM")
	FTE->( RecLock("FTE", .T. ) )
	FTE->FTE_FILIAL		:= cFilFTE
	FTE->FTE_CODCX		:= cCodCX
	FTE->FTE_NUM		:= cCodLanc
	FTE->FTE_ITEM		:= "001"
	FTE->FTE_TIPO		:= "06"
	FTE->FTE_DTEMIS		:= dDataBase
	FTE->FTE_DTDIG		:= dDataBase
	FTE->FTE_DTBX		:= dDataBase
	FTE->FTE_VALOR		:= nValApt
	FTE->FTE_HISTOR		:= cHstCancBx
	FTE->FTE_SEQRP		:= FTD->FTD_SEQRP
	FTE->( MsUnLock() )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Confirma o numero do lancamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If __lSX8
		Do While ( GetSX8Len() > nSaveSX8 )
			ConfirmSX8()
		EndDo
	Else
		RollBackSX8()
		lErro := .T.
		Aviso( STR0100, STR0123, { STR0062 } ) //"Reversão de Aporte","Não foi possível gerar registro de movimentação do caixinha. Nenhuma movimentação foi feita. Contacte o administrador do sistema.","OK"
	Endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³"Reverte" os titulos no Contas a Receber (cancelamento da baixa)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lErro
	If Len(aTitSE1) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta flag de erro como "NAO", antes de entrar na rotina. Porém, havendo erro em qualquer titulo, o restante nao sera' processado.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lMsErroAuto := .F.
		For nX := 1 to Len(aTitSE1)
			If !lMsErroAuto
				aCancBx := {}
				aAdd(aCancBx, {"E1_PREFIXO"		, aTitSE1[nX][01]	, NIL})
				aAdd(aCancBx, {"E1_NUM"			, aTitSE1[nX][02]	, NIL})
				aAdd(aCancBx, {"E1_PARCELA"		, aTitSE1[nX][03]	, NIL})
				aAdd(aCancBx, {"E1_TIPO"		, aTitSE1[nX][04]	, NIL})
				aAdd(aCancBx, {"AUTMOTBX"		, cMotBxTit			, Nil})
				aAdd(aCancBx, {"AUTBANCO"		, ""				, Nil})
				aAdd(aCancBx, {"AUTAGENCIA"		, ""				, Nil})
				aAdd(aCancBx, {"AUTCONTA"		, ""				, Nil})
				aAdd(aCancBx, {"AUTDTBAIXA"		, dDataBase			, Nil})
				aAdd(aCancBx, {"AUTDTCREDITO"	, dDataBase			, Nil})
				aAdd(aCancBx, {"AUTHIST"		, cHstCancBx		, Nil})
				aAdd(aCancBx, {"AUTDESCONT"		, 0					, Nil})
				aAdd(aCancBx, {"AUTDECRESC"		, 0					, Nil})
				aAdd(aCancBx, {"AUTACRESC"		, 0					, Nil})
				aAdd(aCancBx, {"AUTMULTA"		, 0					, Nil})
				aAdd(aCancBx, {"AUTJUROS"		, 0					, Nil})
				aAdd(aCancBx, {"AUTVALREC"		, 0					, Nil})
					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executa a Baixa do Titulo pela rotina "Baixas a Receber"          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MSExecAuto({|x, y| Fina070(x, y) }, aCancBx, 5)
			EndIf
		Next nX
		If lMsErroAuto
			lErro := .T.				
			Aviso( STR0110 , STR0124, { STR0062 } ) //"Títulos" , "Não foi possível fazer o cancelamento da baixa de um ou mais títulos. Contacte o administrador do sistema, e informe a mensagem que aparecera' ao clicar em OK.","OK"
			MostraErro()
		EndIf
	EndIf
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Havendo qualquer erro, faz rollback de toda a transacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lErro
	DisarmTransaction() //"Avisos" de erros são exibidos de acordo com o erro, ao longo do programa
Else
	Aviso( STR0073 , STR0125 , { STR0062 } ) //"Sucesso","O aporte foi revertido com sucesso.","OK"
EndIf

End Transaction
RestArea(aAreaFTE)
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef    | Autor ³ Alexandre B. Silva  ³ Data ³14/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu funcional                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef

Local lGestor := VerSenha(62)	//Verifica se o usuario e' Gestor (o acesso "Abre/Fecha Caixa" esta' como "SIM")
Local aRotina := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o acesso "Abrir/Fechar Caixa" do usuario ativo estiver como SIM, as opcoes           ³
//³de Incluir, Alterar e Excluir serao habilitadas. O aRotina foi montado da forma abaixo, ³
//³condicionalmente, para manter o posicionamento habitual dos botoes.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGestor
	aRotina :=	{{	STR0002	, "Gvm017Pesq"	, 0	, 1, 0},;	//"Pesquisar"
					{	STR0004	, "Gvm017Inc"	, 0	, 3, 0},;	//"Incluir"
					{	STR0005	, "Gvm017Alt"	, 0	, 4, 0},;	//"Alterar"
					{	STR0006	, "Gvm017Del"	, 0	, 5, 0},;	//"Excluir"
					{	STR0003	, "AxVisual" 	, 0	, 2, 0},;	//"Visualizar"
					{	STR0007	, "Gvm017Rep"	, 0	, 6, 0},;	//"Aporte Vlr."
					{	STR0130	, "Gvm017Tra"	, 0	, 6, 0},;	//"Transferência"										
					{	STR0098	, "Gvm017RApt"	, 0	, 6, 0},;	//"Reverter Aporte"
					{	STR0008	, "Gvm017Sit"	, 0	, 6, 0, .F.},;	//"Situação"
					{	STR0009	, "GVM017Leg"	, 0	, 6, 0, .F.}}		//"Legenda"
Else
	aRotina :=	{{	STR0002	, "Gvm017Pesq"	, 0	, 1},;	//"Pesquisar"
					{	STR0003	, "AxVisual" 	, 0	, 2},;	//"Visualizar"
					{	STR0007	, "Gvm017Rep"	, 0	, 6},;	//"Aporte Vlr."
					{	STR0098	, "Gvm017RApt"	, 0	, 6},;	//"Reverter Aporte"
					{	STR0008	, "Gvm017Sit"	, 0	, 6, 0, .F.},;	//"Situação"
					{	STR0009	, "GVM017Leg"	, 0	, 6, 0, .F.}}		//"Legenda"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada - Adiciona rotinas ao aRotina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRotina := BmkInsOpc( "GVM017MNU", aRotina )
aRotina := BmkInsOpc( "GVM01701", aRotina )

Return aRotina

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm017Tra   ³ Autor ³ Roberto Gomes    ³ Data ³ 04/01/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Transfere valores entre os caixinhas         	           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm017Tra(ExpC1, ExpL2, ExpL3)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpC1 - Informe o codigo do caixinha para reposicao.       ³±±
±±³          ³ ExpL2 - Informe .T. para utilizacao do Limite bancário.    ³±±
±±³          ³ ExpL3 - Informe .T. para indicar que e um fechamento de cx.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gvm017Repos                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm017Tra(cAlias, nReg, nOpc)

Local aArea 	:= BmkArea()                     	//Armazena areas utilizadas 
Local aRecnos	:= {}								// Recnos dos movimentos de transferência
Local cCxOri	:= CriaVar("FTD_CODIGO")			//Cx.Origem
Local cCxDest   := CriaVar("FTD_CODIGO")			//Cx.Destino
Local cHistor	:= CriaVar("FTE_HISTOR")			//Historico para a transferência
Local nOpcA		:= 0								//Opcao escolhida no dialogo oDlg
Local nValor    := 0								//Valor da transferência
Local lOK		:= .F.								//Flag para manter no dialogo enquanto todas as informacoes nao estiverem ok
Local oDlg											//Dialog
Local nChkSld	:= 0								//Valor do aporte possivel de ser efetuado (valor do caixinha - aporte de numerario)
Local nRegSEF	:= 0								//Nr. do registro do SEF
Local cNmOri	:= CriaVar("FTD_NOME")
Local cNmDest	:= CriaVar("FTD_NOME")
Local nSaldo	:= CriaVar("FTD_SALDO")
Local nSaveSX8	:= 0
Local cCodLanc	:= ""
Local cSituac	:= ""
Local lVlSld	:= .F.
Local lGvm017T1	:= ExistBlock( "GVM017T1" )			//Ponto de entrada após o Ok.
Local lGvm017T2	:= ExistBlock( "GVM017T2" )			//Ponto de entrada após a gravação dos movimentos.
Local nLoop			:= 0										

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o caixinha esta aberto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if FTD->FTD_SITUAC == "2"
	msgStop(STR0131,STR0024) //"Para efetuar a reposição, deve-se efetuar a abertura do caixinha."###"Atenção"
	Return 0
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica acesso do usuário        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTK->(DbSetOrder(2))
If !FTK->(DbSeek(xFilial("FTK")+FTD->FTD_CODIGO+__cUserID))
	msgStop(STR0132,STR0024) //"Usuário não possui acesso ao caixa origem."###"Atenção"
	Return 0
endif
lVlSld  := (FTK->FTK_VERSLD == "1")
cCxOri  := FTD->FTD_CODIGO
cNmOri  := FTD->FTD_NOME
nSaldo  := FTD->FTD_SALDO

While !lOK
	lOK := .F.   
	Define msDialog oDlg From 15, 5 To 29, 60 TITLE STR0133 // "Transferência entre Caixas"
	@ 1.0,2 	Say 	STR0134	Of oDlg //"Caixa Origem:"
	@ 1.0,7	MsGet cCxOri  When .F. Of oDlg 
	@ 1.0,11	Say cNmOri  SIZE  120,08  Of oDlg COLOR CLR_BLUE
	@ 2.0,2 	Say 	STR0135	Of oDlg //"Saldo Caixa Origem:"
	If lVlSld
		@ 2.0,10	Say nSaldo  Picture PesqPict("FTD","FTD_SALDO") SIZE  120,08  Of oDlg COLOR CLR_BLUE
	Else
		@ 2.0,10	Say STR0136 SIZE  120,08  Of oDlg COLOR CLR_RED		// "Usuário sem acesso à visualização."
	Endif		
	@ 3.0,2 	Say 	STR0137	Of  oDlg //"Caixa Destino: "
	@ 3.0,7	MsGet cCxDest F3 "FTD" VALID (GavTemChav("FTD",cCxDest,1,.F.,.F.,.F.,.T.),;
													cNmDest := FTD->FTD_NOME,nChkSld := FTD->(FTD_VALOR-FTD_SALDO) ,( ExistCpo("FTD",cCxDest) .And. If(cCxOri==cCxDest,	(msgStop("Não é permitida a transferência de valores para o mesmo caixa.","Atenção"),.F.),.T.) .And. ;
													If(FTD->FTD_SITUAC == "2",(msgStop(STR0138,STR0024),.F.),.T.) ))  Of oDlg  // "Caixa Fechado.Não é possível efetuar a transferência"##"Atenção"
	@ 3.0,11	Say cNmDest  SIZE 120, 08 Of oDlg  COLOR CLR_BLUE //157,37
	@ 4.0,2 	Say 	STR0065	Of  oDlg  //"Valor:" 
	@ 4.0,7	MsGet nValor Picture "@E 999,999,999.99" Valid !Empty(nValor) Of oDlg 
	@ 5.0,2 	Say STR0036 //"Histórico:"
	@ 5.0,7 	MSGET cHistor		Picture "@!" SIZE 120, 08 OF oDlg //135,10
	@ 0.3,1 	To 5.8,26.5 OF oDlg

	Define sButton From 087,075 Type 1 Action ( If( !Empty(cCxDest) .And. !Empty(nValor) .And. !Empty(cHistor),nOpca := 1, nOpca := 0) , oDlg:End() ) Enable Of oDlg
	Define SButton From 087,110 Type 2 Action ( nOpca := 0 , oDlg:End() ) Enable Of oDlg
	Activate msDialog oDlg Centered
	

	If nOpca == 0
		lOK := .T.
	Else
		If Empty(cCxDest) .Or. Empty(nValor) .Or. Empty(cHistor)
			lOK := .F.
			Aviso(STR0024, STR0066 , { STR0062 } ) // "Atenção","Digite TODAS as informacoes solicitadas!","OK"
		Else
			If nValor > nSaldo //Verifica se há saldo no Caixinha Origem
				lOK := .F.
				Aviso(STR0024,STR0139 , { "OK" } ) // "Atenção","O valor digitado é maior que o valor permitido para este caixinha.","OK"
			Else
				If nValor > nChkSld //Verifica o valor limite do Caixinha Destino
					lOK := .F.
					Aviso(STR0024,STR0140, { "OK" } ) // "Atenção",""O valor digitado é maior que o valor permitido para o caixinha destino." ,"OK"					
				Else
					lOK := .T.
				Endif					
			EndIf
		EndIf
		
	EndIf

EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna zero caso o usuario cancele³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == 0
	return 0
endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada apos confirmação da tela principal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lGvm017T1
	ExecBlock( "GVM017T1",.F.,.F.)
EndIf

If Aviso(STR0130,STR0141,{STR0092,STR0093}) == 1 // "Transferência"###"Deseja efetuar a transferência de valores?"##"Sim"##"Não"
	Begin Transaction 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rotina para gravação do registro de transferência dos caixas      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nValor != 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Cria movimentacao de aporte no caixinha³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("FTE")
				dbSetOrder(1)
				For nLoop:=1 to 2
					nSaveSX8 := GetSX8Len()
					cCodLanc :=	GetSx8Num("FTE","FTE_NUM")
					FTE->( RecLock("FTE", .T. ) )
					FTE->FTE_FILIAL	:= xFilial("FTE")
					FTE->FTE_CODCX	:= If ( nLoop == 1,cCxDest,cCxOri)
					FTE->FTE_NUM	:= cCodLanc
					FTE->FTE_ITEM	:= "001"
					FTE->FTE_TIPO	:= If ( nLoop == 1,"00","07" )
					FTE->FTE_DTEMIS	:= dDataBase
					FTE->FTE_DTDIG	:= dDataBase
					FTE->FTE_DTBX	:= dDataBase
					FTE->FTE_VALOR	:= nValor
					FTE->FTE_SLDADT	:= 0
					FTE->FTE_HISTOR	:= cHistor
					FTE->FTE_SEQRP	:= If ( nLoop == 1,Posicione("FTD",1,xFilial("FTD")+cCxDest,"FTD_SEQRP"),Posicione("FTD",1,xFilial("FTD")+cCxOri,"FTD_SEQRP"))
					FTE->( MsUnLock() )

					aAdd(aRecnos,FTE->(Recno()))
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Confirma o numero do lancamento³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If __lSX8
						Do While ( GetSX8Len() > nSaveSX8 )
							ConfirmSX8()
						EndDo
					Else
						RollBackSX8()
					Endif
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Rotina para atualizacao do saldo no cadastro de caixinha³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nLoop == 1
						gvm017Sld(cCxDest, nValor, "+")		                                                                      
					Else
						gvm017Sld(cCxOri, nValor, "-")		                                                                      
					Endif						


					
				Next nLoop
		Endif
	     
		     
	End Transaction	
	
	If lGvm017T2
			ExecBlock( "GVM017T2",.F.,.F.,{aRecnos})
	Endif
	
	Aviso(STR0024,STR0142 , { "OK" } ) // "Atenção","Transferência efetuada com sucesso."					
Endif	

BmkArea(aArea)

Return 

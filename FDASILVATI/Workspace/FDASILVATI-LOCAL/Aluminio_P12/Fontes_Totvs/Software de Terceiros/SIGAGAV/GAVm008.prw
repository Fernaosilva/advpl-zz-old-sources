#INCLUDE "GAVM008.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVM008  ³ Autor ³ Jose Lucas            ³ Data ³ 10.02.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Transferência de Junções/Assuntos  		  				        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³  SIGAGAV  - Gestão Advocatícia                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Cliente  ³  DEMAREST & ALMEIDA Advogados                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVM008()

Local cPerg := "GVM08A"

Private aRotina := MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := STR0004 //"Transferência de Assuntos"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o tamanho dos DIALOG's padrões para todas as opções   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize := MsAdvSize( .T. , SetMDIChild() )  // Define e utilização de janela padrão Microsiga

Private bFiltraBrw  := { || .T. }
Private cFiltro     := ""
Private cMarca      := GetMark()
Private aIndex      := {}
Private aLogErro    := {}
Private aSelectMark := {}

// Privates para clientes de origem e destino
Private cClienteOri  := CriaVar("FSC_CODCLI")
Private cLojaOri	 := CriaVar("FSC_LOJA")
Private cClienteDest := CriaVar("FSC_CODCLI")
Private cLojaDest	 := CriaVar("FSC_LOJA")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel para trabalhar com campo memo no SYP        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aMemos    := {{"FTB_CODOBS","FTB_OBSERV"}} 	// Array resp. pela gravacao dos campos memo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! AmIIn(65)
	Return NIL
EndIf

If !Pergunte(cPerg,.T.)

	Return Nil                                                                                    

EndIf

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³  Consiste se Codigo do Contrato digitados são iguais, se sim exibir mensagem e encerrar operação.                  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If mv_par02 == mv_par03 // Mesmo contrato

	MsgStop(STR0005) //"Os contratos de origem e destino devem ser diferentes."
	Return Nil

EndIf

FSC->(DbSetOrder(1))

FSC->(DbSeek(xFilial("FSC")+mv_par02))
cClienteOri := FSC->FSC_CODCLI
cLojaOri	:= FSC->FSC_LOJA

FSC->(DbSeek(xFilial("FSC")+mv_par03))
cClienteDest := FSC->FSC_CODCLI
cLojaDest	 := FSC->FSC_LOJA

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³  Exibir mensagem ao Usuario alertando operação para Clientes diferentes...          														  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
If cClienteOri+cLojaOri == cClienteDest+cLojaDest  .or. GVM008MsgCli()

	GVM008Browse(If(mv_par01==1,"FSB","FT7"))

EndIf

Return
   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GVM008Browse³Autor³ Alexandre B. Silva    ³ Data ³ 08/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descrição³ Efetua a transferencia de assuntos considerando os 		  ³±±
±±³ 		 ³ parametros e regras de negócio.                  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³  GVM008Browse(cAlias)  			                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum	   							                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM008                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM008Browse(cAlias)

Local aArea := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define condições para a legenda                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCores := {}
                  
If cAlias == 'FSB'

	aCores := {	{ "FSB_STATUS == '1'", "BR_VERDE_OCEAN"  	 },;
					 	{ "FSB_STATUS == '2'", "BR_BRANCO_OCEAN" },;
					 	{ "FSB_STATUS == '3'", "BR_AMARELO_OCEAN" },;
					 	{ "FSB_STATUS == '4'", "BR_VERMELHO_OCEAN" } }
					 	
	aAdd(aRotina,{ STR0039 , "GVM008Leg",   0,	8,	0  }) // "Legenda"

EndIf

DbSelectArea(cAlias)
(cAlias)->(DbOrderNickName(cAlias+"_CONTRA"))

cFiltro := cAlias+"_FILIAL == '"+xFilial(cAlias)+"' .And. "+cAlias+"_CONTRA"+" == '"+mv_par02+"' "
If cAlias == 'FSB'
	cFiltro += " .And. !FSB_STATUS$'5|6' "
EndIf

bFiltraBrw := { || FilBrowse( cAlias , @aIndex , @cFiltro ) }

MsAguarde({ || Eval(bFiltraBrw)},STR0006) //"Filtrando registros..."

(cAlias)->(DbGoTop())
If ! (cAlias)->(Eof())		

	MarkBrow(cAlias,cAlias+"_OK",'GVM008Cor()',,,cMarca,"GVM008MAll()",,,,"GVM008Mark()",,,,aCores)

Else      

	MsgStop(STR0007)  //"Não há registros que atendam aos parâmetros informados"

EndIf
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Finaliza e Deleta o filtro utilizando a funcao FilBrowse               ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
EndFilBrw( cAlias, aIndex )               
RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GVM008Mark³ Autor ³ Julio Cesar           ³ Data ³ 29/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca no campo OK                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM008Mark()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Advocaticia                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM008Mark()

Local nPosRec := 0
Local cAlias  := Alias()

(cAlias)->(RecLock(cAlias,.F.))

If IsMark(cAlias+"_OK",cMarca)

	(cAlias)->&(cAlias+"_OK") := Space(TamSx3(cAlias+"_OK")[1])

	nPosRec := aScan(aSelectMark,{|x| x[1] == (cAlias)->(RecNo())})
	If nPosRec > 0
		aDel(aSelectMark, nPosRec)
		aSize(aSelectMark, Len(aSelectMark) - 1)
	EndIf

Else                            

	If	cAlias == "FT7" .or. !FSB->FSB_STATUS $ "5|6" 

		(cAlias)->&(cAlias+"_OK") := cMarca         

		If cAlias == "FSB" // Assunto
	
			AAdd(aSelectMark, {(cAlias)->(Recno()),.T.,.F.}) 
	
		Else // Juncao, cria arrays para validacoes e recnos de assuntos
			
			Aadd(aSelectMark, { (cAlias)->(Recno()),{},{},{} } )
			
		EndIf

	EndIf	
	
EndIf
		
(cAlias)->(MsUnLock())

MarkBRefresh()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM008MAll  ³ Autor ³ Julio Cesar           ³ Data ³ 29/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca no campo OK, de todos os registros do Browse      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM008MAll()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Advocaticia                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM008MAll()

Local aArea		 := GetArea()
Local cAlias	:= Alias()

(cAlias)->(DbSeek(xFilial(cAlias)))

While !(cAlias)->(Eof()) .and. (cAlias)->&(cAlias+"_FILIAL") == xFilial(cAlias)

	GVM008Mark()

	(cAlias)->(DbSkip())

End

MarkBRefresh()

RestArea(aArea)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GAV008Trans³Autor ³ Jose Lucas            ³ Data ³ 02/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Efetua a transferencia de assuntos considerando os 		  ³±±
±±³ 		 ³ parametros e regras de negócio.                  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³  Void := GAV008Assuntos(Void)  			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM008                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM008Trans( cAlias, nReg, nOpc )

Local nQtdLog := 0 
Local cMemo   := ""
Local oTotal, oPanelLog, oDlgLog, oMemo

EndFilBrw( cAlias, aIndex )

// Executa a transferencia dos assuntos
Processa( { |lEnd| GVM008TXX(cAlias) },STR0008,STR0009) //"Aguarde..."###"Executando Transferência"

If Len(aLogErro) == 0

	AADD(aLogErro,STR0010) //"Transferência realizada com sucesso."

EndIf

aEval(aLogErro,{ | _cErro | cMemo += _cErro + CRLF } )
nQtdLog := Len(aLogErro)

DEFINE MSDIALOG oDlgLog TITLE STR0011 FROM 400, 10 TO 660, 600 of oMainWnd PIXEL //"Resumo das Transferências"

		oPanelLog := TPanel():New(,,,oDlgLog, NIL, .T., .F., NIL, NIL, , , .T., .F. )

		@ 12,09 TO 93, 286  LABEL OF oDlgLog  	PIXEL

		@ 20,15 SAY   STR0012	 		SIZE 100,07 OF oDlgLog PIXEL	 	//"Expressão do Filtro Ativo" //"Total de Ocorrências: "
		@ 35,15 SAY  STR0013					SIZE 100,07 OF oDlgLog PIXEL	 	//"Expressão do Filtro Ativo" //"Ocorrências..."
		
		@ 19,92 MSGET	oTotal VAR nQtdLog 	SIZE 025,07 OF oDlgLog PIXEL	WHEN .F.
	
		@ 45,15 GET oMemo 	VAR cMemo MEMO 	SIZE 240,40 PIXEL OF oDlgLog	READONLY
	
		DEFINE SBUTTON FROM 105, 255 TYPE 1 ACTION (nOpca:=1,oDlgLog:End()) ENABLE OF oDlgLog

ACTIVATE MSDIALOG oDlgLog CENTERED

bFiltraBrw := { || FilBrowse( cAlias , @aIndex , @cFiltro ) }
MsAguarde({ || Eval(bFiltraBrw)},STR0006) //"Filtrando registros..."

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM008TXX   ³ Autor ³ Julio Cesar           ³ Data ³ 29/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz a Transferencia de Assunto						         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM008TXX(cAlias)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Advocaticia                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
      
Static Function GVM008TXX(cAlias)

Local aArea 	 	:= GetArea()
Local nCount 	 	:= 0
Local nCntJuncao 	:= 0
Local aTemp		 	:= {}
Local lTranJuncao	:= .T.
Local aAssuntos		:= {} // Array passado para a funcao de transferencia, para armazenar os codigos de assunto
Local nPosAss		:= 0

aLogErro := {}
ProcRegua(Len(aSelectMark)*2)
                       
FS7->(DbOrderNickName("FS7_CODIGO"))
FSB->(DbOrderNickName("FSB_CODIGO"))

For nCount := 1 to Len(aSelectMark)

	(cAlias)->(DbGoTo(aSelectMark[nCount][1]))
	IncProc(STR0014 + If(cAlias=="FSB",STR0015,STR0016) + (cAlias)->&(cAlias+"_CODIGO")) //"Validando "###"Assunto "###"Junção "
	   
	If cAlias == "FSB" // Assunto

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Verifica se existe pre-fatura em aberto...		                     ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/
	
		aTemp := GVM008AIsPFat(FSB->FSB_CODIGO)
		aSelectMark[nCount][2] := !aTemp[1]
		aSelectMark[nCount][3] := aTemp[2]
		
		If aSelectMark[nCount][2] // Nao tem movimentos em aberto, vai validar cadastros
		
			aSelectMark[nCount][2] := GVM008Vali(FSB->FSB_CODIGO)
			
		EndIf
		
	Else
	
		FS7->(DbSeek(xFilial("FS7")+FT7->FT7_CODIGO))
		
		While !FS7->(Eof()) .and. FS7->FS7_FILIAL == xFilial("FS7") .And. FS7->FS7_CODIGO == FT7->FT7_CODIGO
		
			FSB->(DbSeek(xFilial("FSB")+FS7->FS7_ASSUNT))

			aTemp := Gvm008AIsPfat(FSB->FSB_CODIGO,FS7->FS7_CODIGO)
			aAdd(aSelectMark[nCount][2],!aTemp[1])
			aAdd(aSelectMark[nCount][3],aTemp[2])
			aAdd(aSelectMark[nCount][4],FSB->(Recno()))
			
			If !aTemp[1] // Nao tem movimentos em aberto, vai validar cadastros
			
				aSelectMark[nCount][2][Len(aSelectMark[nCount][2])] := GVM008Vali(FSB->FSB_CODIGO,FS7->FS7_CODIGO)
				
			EndIf

			FS7->(DbSkip())
			
		EndDo

	EndIf

Next nCount

For nCount := 1 To Len(aSelectMark)

	(cAlias)->(DbGoTo(aSelectMark[nCount][1]))
	IncProc(STR0017 + If(cAlias=="FSB",STR0015,STR0016) + (cAlias)->&(cAlias+"_CODIGO"))	 //"Transferindo "###"Assunto "###"Junção "

	If cAlias == "FSB" // Assuntos

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³  Verifica se registro esta com marca de seleção...                     ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/
		If aSelectMark[nCount][2] 		
	
			Begin Transaction		
	
				If !GVM008TRFA(aSelectMark[nCount][1],aSelectMark[nCount][3],aAssuntos)
						
					FSB->(DbGoTo(aSelectMark[nCount][1]))
					FSB->(RecLock("FSB",.F.))
					FSB->FSB_OK := " "
					FSB->(MsUnlock())
					
				EndIf
	
			End Transaction
			
		EndIf
		
	Else // Juncoes

		If aScan(aSelectMark[nCount][2], { | _lX | !_lX } ) == 0 // Não há assuntos com resticoes
		
			lTranJuncao := .T.
		
			Begin Transaction

				For nCntJuncao := 1 to Len(aSelectMark[nCount][4])
				
					If !(lTranJuncao := GVM008TRFA(	aSelectMark[nCount][4][nCntJuncao],;
																aSelectMark[nCount][3][nCntJuncao],;
																aAssuntos))
	
						DisarmTransaction()
						Exit
						
					EndIf
				
				Next nCntJuncao
				
				FT7->(DbGoTo(aSelectMark[nCount][1]))
				FT7->(RecLock("FT7",.F.))

				FT7->FT7_OK := " "

				If lTranJuncao // Transferencia com exito

					FT7->FT7_CONTRA := mv_par03                          
					// Verifica se clientes sao diferentes, para ajuste de contato
					If cClienteDest + cLojaDest != cClienteOri + cLojaOri
					
						FSC->(DbOrderNickName("FSC_CODIGO"))
						FSC->(DbSeek(xFilial("FSC")+mv_par03))
					
						// Verifica se existe o contato para o novo contrato. Se nao existir, utiliza o do contrato.
						AC8->(DbSetOrder(1))
						
						If !AC8->(DbSeek(xFilial("AC8")+FT7->FT7_CONTAT+"SA1"+cClienteDest+cLojaDest))
						
							FT7->FT7_CONTAT := FSC->FSC_CONTAT
													
						EndIf
					
					EndIf
					
				EndIf
				
				FT7->(MsUnlock())

				FS7->(DbOrderNickName("FS7_CODIGO"))
				FS7->(DbSeek(xFilial("FS7")+FT7->FT7_CODIGO))
				
				While !FS7->(Eof()) .And. FS7->FS7_FILIAL+FS7->FS7_CODIGO = xFilial("FS7")+FT7->FT7_CODIGO
				
					If (nPosAss := aScan(aAssuntos,{ | _aAss | _aAss[1] == FS7->FS7_ASSUNT } )) > 0
					
						FS7->(RecLock("FS7",.F.))
						FS7->FS7_ASSUNT := aAssuntos[nPosAss][2]
						FS7->FS7_CONTRA := mv_par03                          
						FS7->(MsUnlock())
						
					EndIf

					FS7->(DbSkip())
					
				EndDo

			End Transaction

		EndIf
	
	EndIf

Next nCount

aSelectMark := {}
	
RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao     ³GVM008TrfA³ Autor ³ Jose Lucas              ³ Data ³ 12/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descrição ³ Preparar dados para a transferencia de Assuntos...           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³  Void GAV008GrvA(ExpA1,ExpA2,ExpA3,ExpA4)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³  ExpA1 := Array com os assuntos selecionados...              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Returno   ³  Logico   			  							             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ GAVM008                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM008TrfA(nRecnoFSB,lTemPre,aAssuntos)

Local aArea 		:= GetArea()
Local aNaoAltera 	:= { "D_E_L_E_T_", "R_E_C_D_E_L_", "R_E_C_N_O_" }
Local nCampos 		:= 0
Local aCampos 		:= {}
Local cContatDest 	:= ""
Local aRecnosFSL	:= {}
Local aRecnosFSI	:= {}
Local aRecnosFSR	:= {}
Local aRecnosFTB	:= {}
Local cNewAssunt	:= ""
Local lRet			:= .T.
Local lGvm00801		:= ExistBlock( "GVM00801" )	//Ponto de entrada para codigo de assuntos com clientes diferentes
Local lGVM00802  	:= ExistBlock( "GVM00802" ) //Ponto de entrada na efetivacao da Transferencia
DEFAULT aAssuntos 	:= {} // Array de assuntos transferidos

FSB->(DbGoTo(nRecnoFSB))

FSC->(DbOrderNickName("FSC_CODIGO"))
FSC->(DbSeek(xFilial("FSC")+mv_par03))

// Verifica a existencia de Apontamentos de Horas...                      
aRecnosFSL := GVM008AH(FSB->FSB_CODIGO)

// Verifica a existencia de Apontamento de Despesas...                    
aRecnosFSI := GVM008AD(FSB->FSB_CODIGO)
	
// Verifica a existencia de Apontamento de Eventos...                     
aRecnosFSR := GVM008AE(FSB->FSB_CODIGO)

aAdd(aAssuntos,{FSB->FSB_CODIGO,''})	

If cClienteDest+cLojaDest != FSB->FSB_CODCLI+FSB->FSB_LOJA .and. lGvm00801 // Clientes diferentes e tem p.e. para codificacao

	cNewAssunt := ExecBlock("GVM00801",.F.,.F.,{FSB->FSB_CODIGO,FSB->FSB_CODCLI,FSB->FSB_LOJA,cClienteDest,cLojaDest})
														 
	If ValType(cNewAssunt) != "C" .or. Empty(cNewAssunt)

		cNewAssunt := FSB->FSB_CODIGO
		
	EndIf
	
Else

	cNewAssunt := FSB->FSB_CODIGO

EndIf

If GVM008Found(cNewAssunt) // Novo codigo de assunto e já esta cadastrado

	aAdd(aLogErro,STR0018 +cNewAssunt+STR0019+mv_par03+".") //"Codigo de Assunto "###" já cadastrado no contrato destino "
	lRet := .F.

Else

	aAssuntos[Len(aAssuntos)][2] := cNewAssunt
	
	// Verifica se existe o contato para o novo contrato. Se nao existir, utiliza o do contrato.
	AC8->(DbSetOrder(1))
	
	If AC8->(DbSeek(xFilial("AC8")+FSB->FSB_CONTAT+"SA1"+xFilial("SA1")+cClienteDest+cLojaDest))
	
		cContatDest := FSB->FSB_CONTAT
		
	Else
	
		cContatDest := FSC->FSC_CONTAT
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Iniciar a gravação do Assunto Destino.                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCampos := 1 To FSB->(FCount())
		AADD(aCampos,FSB->(FieldGet(nCampos)))
	Next nCampos
	
	FSB->(RecLock("FSB",.T.))
	
	For nCampos := 1 To Len(aCampos)    
	
		If ASCAN(aNaoAltera,FieldName(nCampos)) == 0
	
			FSB->(FieldPut(nCampos,aCampos[nCampos]))
	
		EndIf			
	
	Next nCampos
	
//	If lTemPre // Tem pre-fatura(s) que nao estao em aberto, vai copiar para o contrato seguinte
	
		FSB->FSB_DTMOD	:= dDataBase
		FSB->FSB_DTABER := dDataBase
		FSB->FSB_TRANSF := "2" + mv_par02 + FSB->FSB_CODIGO
		
//	EndIf

	FSB->FSB_OK 	:= "  "						 			 //Campo de Controle da Marca
	FSB->FSB_CONTRA	:= mv_par03      //Codigo de Contrato Destino
	FSB->FSB_CODIGO := cNewAssunt
	FSB->FSB_CODCLI := cClienteDest
	FSB->FSB_LOJA 	:= cLojaDest	
	FSB->FSB_CONTAT := cContatDest

	FSB->(MsUnLock())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Substituir Contrato e Assunto na tabela de apontamento de horas.                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aEval(aRecnosFSL, { | _nRec | ;
								FSL->(DbGoTo(_nRec)),;
								FSL->(RecLock("FSL",.F.)),;
								FSL->FSL_CONTRA := FSB->FSB_CONTRA,;
								FSL->FSL_ASSUNT := FSB->FSB_CODIGO,;
								FSL->FSL_CODCLI := FSB->FSB_CODCLI,;
								FSL->FSL_LOJA := FSB->FSB_LOJA,;
								FSL->(MsUnlock()) } )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Substituir Contrato e Assunto na tabela de apontamento de despesas.                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aEval(aRecnosFSI, { | _nRec | ;
								FSI->(DbGoTo(_nRec)),;
								FSI->(RecLock("FSI",.F.)),;
								FSI->FSI_CONTRA := FSB->FSB_CONTRA,;
								FSI->FSI_ASSUNT := FSB->FSB_CODIGO,;
								FSI->FSI_CODCLI := FSB->FSB_CODCLI,;
								FSI->FSI_LOJA := FSB->FSB_LOJA,;
								FSI->(MsUnlock()) } )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Substituir Contrato e Assunto na tabela de apontamento de despesas.                                                      
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aEval(aRecnosFSR, { | _nRec| ;
								FSR->(DbGoTo(_nRec)),;
								FSR->(RecLock("FSR",.F.)),;
								FSR->FSR_CONTRA := FSB->FSB_CONTRA,;
								FSR->FSR_ASSUNT := FSB->FSB_CODIGO,;
								FSR->FSR_CODCLI := FSB->FSB_CODCLI,;
								FSR->FSR_LOJA := FSB->FSB_LOJA,;
								FSR->(MsUnlock()) } )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga ou altera assunto de origem
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FSB->(DbGoto(nRecnoFSB)) // Posiciona registro
	
//	If lTemPre // Tem movimentacao, vai manter assunto original e historico
	
		FTB->(RecLock("FTB",.T.))
		FTB->FTB_FILIAL := xFilial("FTB")
		FTB->FTB_CONTRA := FSB->FSB_CONTRA
		FTB->FTB_ASSUNT := FSB->FSB_CODIGO
		FTB->FTB_DTSTAT := dDataBase
		FTB->FTB_STANTE := FSB->FSB_STATUS
		FTB->FTB_STNOVO := "6"
		FTB->FTB_CODENC := "  "
		FTB->FTB_REABRE := "2"
		MSMM(FTB->FTB_CODOBS,,,STR0020,1,,,"FTB","FTB_OBSERV","FTZ") //"Encerrado por Tranferencia"

		FTB->(MsUnLock())
	
		FSB->(RecLock("FSB",.F.))
	
		FSB->FSB_TRANSF := "1"+ mv_par03 + cNewAssunt
		FSB->FSB_DTMOD	:= dDataBase
		FSB->FSB_STATUS := "6"
		FSB->FSB_OK		:= " "
		If lGVM00802                              
			ExecBlock('GVM00802',.F.,.F.)
		Endif
		FSB->(MsUnlock())
		
/*	Else // Nao tem movimentacao, vai transferir o historico e apagar o registro original
	
		// Armazena Recnos dos historicos 
		FTB->(DbOrderNickName("FTB_ASSUNT"))
		FTB->(DbSeek(xFilial("FTB")+mv_par02+FSB->FSB_CODIGO))
		FTB->(DbEval( { || aAdd(aRecnosFTB,FTB->(Recno())) }, Nil,;
							{ || xFilial("FTB") == FTB->FTB_FILIAL .And.;
									FTB->FTB_CONTRA == mv_par02 .And. FTB->FTB_ASSUNT == FSB->FSB_CODIGO }, ;
							Nil,Nil,.T. ))
	
		aEval(aRecnosFTB,{ | _nReg | ;
									FTB->(DbGoto(_nReg)),;
									FTB->(RecLock("FTB",.F.)),;
									FTB->FTB_CONTRA := mv_par03,;
									FTB->FTB_ASSUNT := cNewAssunt,;
									FTB->(MsUnlock()) } )
		
		FSB->(RecLock("FSB",.F.))
		FSB->FSB_TRANSF := cNewAssunt // Guarda assunto de destino (temporario, apenas para facilitar reversoes "por fora")
		FSB->(MsUnlock())
		FSB->(RecLock("FSB",.F.))
		FSB->(DbDelete()) // Apaga assunto original
		FSB->(MsUnlock())
		
	EndIf*/

EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GAV008AH ³ Autor ³ Jose Lucas            ³ Data ³ 12/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Query para verificar a existencia de apontamentos de horas ³±±
±±³ 		 ³ par ao assunto selecionado.             					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³  ExpL := GAV008HA(ExpC1) 				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  ExpC1 := Código do Assunto 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Returno   ³  ExpL1 := Retorno .T. ou .F.   							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM008                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM008AH(cCodAssunto)

Local aArea 	:= GetArea()
Local cQuery 	:= ""
Local aRecnos 	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  SUMARIO DE ASSUNTOS POR AREA  							   		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If Select("RPTFSL") > 0
	RPTFSL->(DbCloseArea())
EndIf
								
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Query não traz descrição da despesa utilizar o GavIdioma no While para isso											³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		    
cQuery := "Select  R_E_C_N_O_ NUMREC"
cQuery += "  From "
cQuery += RetSqlName("FSL") + " FSL "				
cQuery += "Where FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "  And FSL.FSL_IDPFAT = ' ' "	
cQuery += "  And FSL.D_E_L_E_T_ = ' ' "	
cQuery += "  And FSL.FSL_CONTRA  = '" + mv_par02 + "' "
cQuery += "  And FSL.FSL_ASSUNT =   '" + cCodAssunto + "' "
cQuery += "  And FSL.FSL_FFATU <> '1' "

cQuery := ChangeQuery(cQuery)

DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFSL', .F., .T.)
	
TcSetField("RPTFSL","NUMREC","N", 06,0)
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RPTFSL->(DbGoTop())

RPTFSL->(DbEval( { || AADD(aRecnos, RPTFSL->NUMREC) } ))

RPTFSL->(DbCloseArea())

RestArea(aArea)

Return aRecnos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GAV008AD ³ Autor ³ Jose Lucas            ³ Data ³ 12/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição |Query para verificar a existencia de apontamentos de  	  ³±±
±±³ 		 |despesas para o assunto selecionado.       				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³  ExpL := GAV008AD(ExpC1)  				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|Parametros³  ExpC1 := Código do Assunto 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Returno  ³  ExpL1 := Retorno .T. ou .F.   							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM008                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM008AD(cCodAssunto)

Local aArea 	:= GetArea()
Local cQuery 	:= ""       
Local aRecnos 	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  SUMARIO DE ASSUNTOS POR AREA  							   		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If Select("RPTFSI") > 0
	RPTFSI->(DbCloseArea())
EndIf
								
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Query não traz descrição da despesa utilizar o GavIdioma no While para isso											³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		    
cQuery := "Select R_E_C_N_O_ NUMREC "
cQuery += "  From "
cQuery += RetSqlName("FSI") + " FSI "				
cQuery += "Where FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
cQuery += "  And FSI.FSI_IDPFAT = ' ' "	
cQuery += "  And FSI.D_E_L_E_T_ = ' ' "	
cQuery += "  And FSI.FSI_CONTRA  = '" + mv_par02 + "' "
cQuery += "  And FSI.FSI_ASSUNT = '" + cCodAssunto + "' "
cQuery += "  And FSI.FSI_FFATU <> '1' "

cQuery := ChangeQuery(cQuery)

DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFSI', .F., .T.)
	
TcSetField("RPTFSI","NUMREC","N", 06,0)
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RPTFSI->(DbGoTop())

RPTFSI->(DbEval( { || AADD(aRecnos, RPTFSI->NUMREC) } ))

RPTFSI->(DbCloseArea())

RestArea(aArea)

Return aRecnos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GAV008AE ³ Autor ³ Jose Lucas            ³ Data ³ 12/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição |Query para verificar a existencia de apontamentos de  	  ³±±
±±³ 		 |eventos para o assunto selecionado.       				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³  ExpL := GAV008AE(ExpC1)  				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|Parametros³  ExpC1 := Código do Assunto 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Returno  ³  ExpL1 := Retorno .T. ou .F.   							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM008                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM008AE(cCodAssunto)

Local aArea := GetArea()
Local cQuery := ""       
Local aRecnos := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  SUMARIO DE ASSUNTOS POR AREA  							   		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If Select("RPTFSR") > 0
	RPTFSR->(DbCloseArea())
EndIf
								
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Query não traz descrição da despesa utilizar o GavIdioma no While para isso											³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		    
cQuery := "Select R_E_C_N_O_ NUMREC "
cQuery += "  From "
cQuery += RetSqlName("FSR") + " FSR "				
cQuery += "Where FSR.FSR_FILIAL = '" + xFilial("FSR") + "' "
cQuery += "  And FSR.FSR_IDPFAT = ' ' "	
cQuery += "  And FSR.D_E_L_E_T_ = ' ' "	
cQuery += "  And FSR.FSR_CONTRA  = '" + mv_par02 + "' "
cQuery += "  And FSR.FSR_ASSUNT =  '" + cCodAssunto + "' "
cQuery += "  And FSR.FSR_FFATU <> '1' "

cQuery := ChangeQuery(cQuery)

DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFSR', .F., .T.)
	
TcSetField("RPTFSR","NUMREC","N", 06,0)
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos registros para incremento no Array				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RPTFSR->(DbGoTop())

RPTFSR->(DbEval( { || AADD(aRecnos, RPTFSR->NUMREC) } ))

RPTFSR->(DbCloseArea())

RestArea(aArea)

Return aRecnos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡ao   ³GAV008Found³ Autor³ Jose Lucas            ³ Data ³ 12/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descrição³ Verifica se ja existe assunto com a mesma numeracao.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ExpL := GAV008Found(cAssunto,cContrato)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  ExpC1 := Array com assuntos selecionados.  			  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Returno  ³  ExpL1 := Retorno .T. ou .F.   						      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM008                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM008Found(cAssunto)

Local aArea := BMKArea("FSB")
Local lErro := .F.
      
FSB->(DbSetOrder(3))

If lErro := FSB->(DbSeek(xFilial("FSB")+mv_par03+cAssunto))

	AADD(aLogErro,STR0018 + cAssunto + STR0019+mv_par03+".") //"Codigo de Assunto "###" já cadastrado no contrato destino "

EndIf

BMKArea(aArea)

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM008PFat  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 02/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existe pre-fatura em andamento                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM008PFat(cEntidade,cCodEnt)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Advocaticia                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM008AIsPFat(cCodEnt,cJuncao)

Local aArea 	:= GetArea()
Local aRet 		:= {.F.,.F.}
Local cQuery 	:= ""

DEFAULT cJuncao := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  SUMARIO DE ASSUNTOS POR AREA  							   		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If Select("RPTFTP") > 0
	RPTFTP->(DbCloseArea())
EndIf
								
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Query não traz descrição da despesa utilizar o GavIdioma no While para isso											³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		    
cQuery := "Select  '1' TIPO, Count(*) QUANT "
cQuery += "  From "
cQuery += RetSqlName("FTP") + " FTP, "
cQuery += RetSqlName("FSP") + " FSP "		
cQuery += "Where FTP.FTP_FILIAL = '" + xFilial("FTP") + "' "
cQuery += "  And FTP.FTP_CONTRA = '" + mv_par02 + "' "
cQuery += "  And FTP.FTP_ASSUNT = '" + cCodEnt + "' "
cQuery += "  And FTP.D_E_L_E_T_ = ' ' "	                     
cQuery += "  And FSP.FSP_FILIAL = '" + xFilial("FSP") + "' "
cQuery += "  And FSP.FSP_IDPFAT =  FTP.FTP_IDPFAT "
cQuery += "  And FSP.FSP_STATUS In ('1','2') "
cQuery += "  And FSP.D_E_L_E_T_ = ' ' "	                     
cQuery += "Union "
cQuery += "Select  '2' TIPO, Count(*) QUANT "
cQuery += "  From "
cQuery += RetSqlName("FTP") + " FTP, "
cQuery += RetSqlName("FSP") + " FSP "		
cQuery += "Where FTP.FTP_FILIAL = '" + xFilial("FTP") + "' "
cQuery += "  And FTP.FTP_CONTRA = '" + mv_par02 + "' "
cQuery += "  And FTP.FTP_ASSUNT = '" + cCodEnt + "' "
cQuery += "  And FTP.D_E_L_E_T_ = ' ' "	                     
cQuery += "  And FSP.FSP_FILIAL = '" + xFilial("FSP") + "' "
cQuery += "  And FSP.FSP_IDPFAT =  FTP.FTP_IDPFAT "
cQuery += "  And FSP.FSP_STATUS Not In ('1','2') "
cQuery += "  And FSP.D_E_L_E_T_ = ' ' "
cQuery += "Order By 1 "

cQuery := ChangeQuery(cQuery)

DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'RPTFTP', .F., .T.)
	
TcSetField("RPTFTP","QUANT","N", 12,0)

RPTFTP->(DbGoTop())

// Tem pre-faturas em aberto
If (aRet[1] := RPTFTP->QUANT > 0)

	AADD(aLogErro,STR0015+cCodEnt+; //"Assunto "
			If(!Empty(cJuncao),STR0021 + cJuncao,""); //" da Junção "
			+STR0022)  //" faz parte de Pré-Fatura(s) em aberto. O processo de transferência não poderá ser realizado."

EndIf

RPTFTP->(DbSkip())

// Tem pre-faturas que nao estao em aberto?
aRet[2] := RPTFTP->QUANT > 0

RPTFTP->(DbCloseArea())

RestArea(aArea)
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM008Vali  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 31/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o assunto pode ser transferido                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM008Vali(cAssunto)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Advocaticia                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM008Vali(cAssunto,cJuncao)
Local cExpAux	:= ""
Local lRet		:= .T.

DEFAULT cJuncao := ""

//-- Expressão adicional - Contagem somente de exceções ATIVAS
cExpAux := 	" FT3_VIGFIN = ' '" +;
				" OR FT3_VIGFIN >= '"+DtoS(dDataBase)+"'"
				
If GavQtdCpo("FT3","FT3_ASSUNT",cAssunto,cExpAux) > 0

	AADD(aLogErro,STR0015 +cAssunto+; //"Assunto "
			If(!Empty(cJuncao),STR0021 + cJuncao,""); //" da Junção "
			+ STR0023) //" possui uma ou mais exceções a Honorários."
	lRet := .F.
	
EndIf

//-- Expressão adicional - Contagem somente de exceções ATIVAS
cExpAux := 	" FT1_VIGFIN = ' '" +;
				" OR FT1_VIGFIN >= '"+DtoS(dDataBase)+"'"
				
If GavQtdCpo("FT1","FT1_ASSUNT",cAssunto,cExpAux) > 0

	AADD(aLogErro,STR0015 +cAssunto+; //"Assunto "
			If(!Empty(cJuncao),STR0021 + cJuncao,""); //" da Junção "
			+STR0024) //" possui uma ou mais exceções a Despesas."
	lRet := .F.
	
EndIf
	
If GavQtdCpo("FTQ","FTQ_ASSUNT",cAssunto) > 0
	
	AADD(aLogErro,STR0015 +cAssunto+; //"Assunto "
			If(!Empty(cJuncao),STR0021 + cJuncao,""); //" da Junção "
			+STR0025) //" possui uma ou mais exceções a Eventos Contratuais."
	lRet := .F.
	
EndIf
		
If GavQtdCpo("FT5","FT5_ASSUNO",cAssunto) > 0

	AADD(aLogErro,STR0015 +cAssunto+; //"Assunto "
			If(!Empty(cJuncao),STR0021 + cJuncao,""); //" da Junção "
			+STR0026) //" é Origem de Rateio de Apontamentos."
	lRet := .F.

EndIf

If GavQtdCpo("FS5","FS5_ASSUND",cAssunto) > 0
	
	AADD(aLogErro,STR0015 +cAssunto+; //"Assunto "
			If(!Empty(cJuncao),STR0021 + cJuncao,""); //" da Junção "
			+STR0027) //" é Destino de um ou mais Rateio de Apontamentos."
	lRet := .F.
	
EndIf
			
If GavQtdCpo("FT6","FT6_ASSUNT",cAssunto) > 0
	
	AADD(aLogErro,STR0015 +cAssunto+; //"Assunto "
			If(!Empty(cJuncao),STR0021 + cJuncao,""); //" da Junção "
			+STR0028) //" possui cadastro de Permissão de Apontamentos"
	lRet := .F.
	
EndIf
	
If Empty(cJuncao) .And. GavQtdCpo("FS7","FS7_ASSUNT",cAssunto) > 0
	
	AADD(aLogErro,STR0015 +cAssunto+STR0029) //"Assunto "###" faz parte de Junção de Assuntos"
	lRet := .F.

EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM008Cont  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 20/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa a contagem dos registros exibidos no browse           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM008Cont()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Advocaticia                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM008Count( cAlias, nReg, nOpc )

Local aArea		:= GetArea()
Local cQuery	:= ""
Local cFilQry	:= ""

cFilQry := Upper(cFiltro)
cFilQry := StrTran(cFilQry,".AND.","AND")
cFilQry := StrTran(cFilQry,".OR.","OR")
cFilQry := StrTran(cFilQry,"==","=")

cQuery := "Select Count(*) TOTAL "
cQuery += "  From " + RetSqlName(cAlias) + " "
cQuery += " Where " + cFilQry
cQuery += "   And D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select("TMPBRW") > 0

	TMPBRW->(DbCloseArea)
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'TMPBRW', .F., .T.)

TcSetField("TMPBRW","TOTAL","N",12,0)

MsgAlert(STR0030 + Transform(TMPBRW->TOTAL,"@E 999,999") + CRLF + ; //"Total de registros no browse:    "
			STR0031 + Transform(Len(aSelectMark),"@E 999,999") ) 					 //"Total de registros selecionados: "
			
TMPBRW->(DbCloseArea())

RestArea(aArea)

Eval(bFiltraBrw)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM008Cor ³ Autor ³ Jose Lucas           ³ Data ³ 06.04.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Altera a cor da MarkBrowse e não permitindo a seleção      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM008Cor()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  Void                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM008                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM008Cor()

Local cRet := ''

//-- Verde - Apto a executar
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Status do Assunto                                                     ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ 5 = Nao executar, Assunto encerrado (Horas e apontamentos), vermelho           ³
//³ 6 = Nao executar, Assunto encerrado (Transferido), vermelho                            ³
//³ 1,2,3,4 = Demais Status, executar     // Verde                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Alias() == "FSB" .and. FSB->FSB_STATUS$ "5|6" // Se for browse para transferencia de assuntos

	cRet := 'X'
	
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM008Cli ³ Autor ³ Jose Lucas           ³ Data ³ 06.04.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retornar Código de Nome do Cliente.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := GVM008Cli(ExpC2)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  ExpC2 := Código do Contrato                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM008                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM008MsgCli()	

Local aArea 	:= GetArea()
Local cCliente1 := ""  
Local cCliente2 := ""  
Local lRet 		:= .F.
Local oPanelMsg
Local oDlgMsg

FSC->(DbSetOrder(1))
SA1->(DbSetOrder(1))

FSC->(DbSeek(xFilial("FSC") + mv_par02))

SA1->(DbSeek(xFilial("SA1") + FSC->FSC_CODCLI + FSC->FSC_LOJA))

cCliente1 := SA1->A1_COD + " " + SA1->A1_NOME

FSC->(DbSeek(xFilial("FSC") + mv_par03))

SA1->(DbSeek(xFilial("SA1") + FSC->FSC_CODCLI + FSC->FSC_LOJA))

cCliente2 := SA1->A1_COD + " " + SA1->A1_NOME

DEFINE MSDIALOG oDlgMsg TITLE STR0032 FROM 400, 10 TO 560, 500 of oMainWnd PIXEL //"Atenção"

		oPanelMsg := TPanel():New(,,,oDlgMsg, NIL, .T., .F., NIL, NIL, , , .T., .F. )

		@ 05,15 SAY  STR0033	SIZE	250,07 OF oDlgMsg		 PIXEL //"A transferência será realizada: "
		@ 15,15 SAY  STR0034 + mv_par02 	SIZE	250,07 OF oDlgMsg		 PIXEL	  //"Do contrato: "
		@ 25,15 SAY  STR0035 + cCliente1 SIZE	250,07 OF oDlgMsg		 PIXEL	  //"Cliente: "
		@ 35,15 SAY  STR0036 + mv_par03 	SIZE	250,07 OF oDlgMsg		 PIXEL	  //"Para o contrato "
		@ 45,15 SAY  STR0035 + cCliente2	SIZE	250,07 OF oDlgMsg		 PIXEL	  //"Cliente: "
		
		@ 060,150 BUTTON STR0037 SIZE 40,12 FONT oDlgMsg:oFont ACTION (lRet := .T.,oDlgMsg:End())	OF oDlgMsg PIXEL //"Sim"
		@ 060,200 BUTTON STR0038 SIZE 40,12 FONT oDlgMsg:oFont ACTION (oDlgMsg:End())	OF oDlgMsg PIXEL //"Não"
				
ACTIVATE MSDIALOG oDlgMsg CENTERED

RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM008LEG  | Autor ³ Alexandre B. Silva  ³ Data ³22/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status dos assuntos.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVA008LEG()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA008                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM008LEG()

Local aLegenda := { 	{"BR_VERDE_OCEAN", 	STR0040	},; // "Aberto para todos apontamentos."
							{"BR_BRANCO_OCEAN", 	STR0041	},; // "Aberto para apontam. de horas."
							{"BR_AMARELO_OCEAN", STR0042},; // "Aberto para apontam. de despesas."
							{"BR_VERMELHO_OCEAN",STR0043	} } //  "Fechado todos apontam. Só fatura."

BrwLegenda( STR0044,STR0039 , aLegenda ) //"Status de Assuntos"###"Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef   ºAutor  ³Joeudo Santana		 º Data ³ 27/10/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada para que seja possível                    º±±
±±º          ³ identificar o menu funcional                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM008                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    

Static Function MenuDef

Local aRotina := 	{ 	{ STR0001 , "AxPesqui",    0,	1,	0  },;			 //"Pesquisar"
						{ STR0002 , "GVM008Trans",   0,	3,	0  },;			 //"Transferir"
						{ STR0003 , "GVM008Count",   0,	8,	0  } }			 //"Contador"

Return aRotina
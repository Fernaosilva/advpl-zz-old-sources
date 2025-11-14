#INCLUDE "GAVA005.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVA005  ³ Autor ³ Ricardo Camargo       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de Timekeepers                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GAVA005()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVA005( xRotAuto, nOpcAuto )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define condições para a legenda                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCores := {	{ "!empty(FSA_DTSAI)", "BR_PRETO_OCEAN" },;
						{ "empty(FSA_VIGFIN)", "BR_VERDE_OCEAN"  	 } ,;
					 	{ "!empty(FSA_VIGFIN)", "BR_VERMELHO_OCEAN" } }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina := 	MenuDef()
								
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := STR0001 //"Atualização de Timekeepers

Private lG005Auto := ( xRotAuto <> NIL ) // Variável de controle de execauto
Private aRotAuto  := Nil

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ! AmIIn(65)
	Return .F.
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada - Adiciona rotinas ao aRotina       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRotina := BmkInsOpc( "GVA005MNU", aRotina )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lG005Auto //Rotina Automatica
	Default nOpcAuto := 3
	aRotAuto := xRotAuto
	MBrowseAuto(nOpcAuto,aRotAuto,"FSA",.F.)
Else
	mBrowse(,,,,"FSA",,,,,,aCores)
EndIf

Return NIL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA005Vis ³ Autor ³ Alexandre B. Silva    ³ Data ³ 17/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para visualizacao de Timekeepers                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA005Vis()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                     

Function GVA005Vis(cAlias,nReg,nOpc)

Local aButtons := {	{ 'cliente' , { || GVA005Hon(nOpc)},STR0008, STR0009 }} //"Tabelas de Honorários Associadas"###"Honorários"

AxVisual( cAlias, nReg, nOpc,,,,,aButtons)

Return NIL


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA005Del ³ Autor ³ Ricardo Camargo       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para exclusao de Timekeepers                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA005Del()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION GVA005Del(cAlias,nReg,nOpc)

Local aVldExc 		:= {}
Local cCodTmk		:= FSA->FSA_CODIGO
Local nOpca			:= 0
Local aRecFSA		:= {}
Local lRet    		:= .T. 
Local aButtons 		:= {	{ 'cliente' , { || GVA005Hon(nOpc)},STR0008, STR0009 }} //"Tabelas de Honorários Associadas"###"Honorários"
Local lGva005GR		:= ExistBlock( "GVA005GR" )	//Ponto de entrada chamado apos a gravacao e antes da exclusao
Local ncount		:= 0
Local aRecApon		:= {}
Local oDlgApo
Local oMainWnd
Local oGetApo

If !Empty(FSA->FSA_SEQ)
	MsgAlert(STR0011+DToC(FSA->FSA_VIGFIN)) //"Esse registro não poder ser excluído, pois sua vigência foi até "
	Return Nil
EndIf

If (ncount:= GavQtdCpo("FSA","FSA_CODIGO",cCodTmk)) == 1
	AAdd(aVldExc,{"FS3", 4  , xFilial("FS3")+FSA->FSA_CODIGO})
	AAdd(aVldExc,{"FSB", 5  , xFilial("FSB")+FSA->FSA_CODIGO}) 
	AAdd(aVldExc,{"FSB", 7  , xFilial("FSB")+FSA->FSA_CODIGO})
	AAdd(aVldExc,{"FSB", 8  , xFilial("FSB")+FSA->FSA_CODIGO})
	AAdd(aVldExc,{"FSC", 5  , xFilial("FSC")+FSA->FSA_CODIGO})
//	AAdd(aVldExc,{"FSI", 2  , xFilial("FSI")+FSA->FSA_CODIGO})
//	AAdd(aVldExc,{"FSL", 1  , xFilial("FSL")+FSA->FSA_CODIGO})
//	AAdd(aVldExc,{"FSR", 9  , xFilial("FSR")+FSA->FSA_CODIGO})
	
//	lRet := GavPesqChav(aVldExc)	
	
	If !(lRet := GavPesqChav(aVldExc))
		if ( lRet := Len(aRecApon:=(GavApont(cCodTmk,FSA->FSA_VIGINI)[1])) > 0)  
	
			MsgAlert(STR0027)//"Este timekeeper não poderá ser excluído pois existe(m) relacionamento(s) com  a(s) tabela(s) de apontamentos."
			If (MsgYesNo(STR0028	)) //"Deseja visualizar o(s) apontamento(s) ?"
	
				GVA005Apo(aRecApon)
					
			Endif
		Endif
    Endif
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apontamentos em pré-fatura                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	(lRet := Len(GavApont(cCodTmk,FSA->FSA_VIGINI)[2]) > 0)
		MsgAlert(STR0023) //"Este registro não pode ser excluído pois existe(m) relacionamento(s) com a tabela de apontamentos de honorários e/ou despesas e/ou eventos."		
	Endif		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apontamentos em Aberto                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	if ( Len(aRecApon:=(GavApont(cCodTmk,FSA->FSA_VIGINI)[1])) > 0) .And. !lRet
		
		lRet := !MsgYesNo(STR0024)		
		
	Endif		
	
Endif	
If !lRet

	nOpca := AxDeleta(cAlias,nReg,nOpc,,,aButtons)
	
	If nOpca == 2 .And. ncount > 1 
		Begin Transaction    
	
		If lGva005GR
   		ExecBlock( "GVA005GR", .F., .F., nOpc )
		EndIf

		FSA->(DbOrderNickName("FSA_CODIGO"))
		
		FSA->(DbSeek(xFilial("FSA")+cCodTmk))
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ativa a versão do timekeeper                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			

		 	FSA->(RecLock("FSA",.F.))		
			FSA->FSA_SEQ    := Space(TamSx3("FSA_SEQ")[1])		
			FSA->FSA_VIGFIN := StoD("")
		 	FSA->(MsUnlock())
					
	
			If Len(aRecApon) > 0
			
				Processa ( { || RevApont(aRecApon) },STR0025)//"Revalorização dos apontamentos"
	
			Endif												

						
		End Transaction 
	Else
		//Caso possa deletar o timekeeper...
		If ExistBlock("GVA005DEL")
			ExecBlock( "GVA005DEL", .F., .F., nOpc )	
		Endif
	EndIf
	
EndIf

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA005Inc ³ Autor ³ Ricardo Camargo       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclusao no Cadastro de Timekeepers                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA005Inc()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GVA005Inc(cAlias,nReg,nOpc)

Local nOpca		:= 0	//Retorno da funcao AxInclui
Local lGva005GR	:= ExistBlock( "GVA005GR" )	//Ponto de entrada chamado apos a gravacao e antes da exclusao
Local nSaveSx8  := GetSx8Len()

If lG005Auto //Rotina Automatica
	nOpca := AxIncluiAuto(cAlias,,,nOpc,nReg) // Para Rotina automatica usar AxIncluiAuto
Else
	nOpca := AxInclui(cAlias,nReg,nOpc,,,,"GVA005TOK(nOpc)")
EndIf

If nOpca == 1
	If lGva005GR
   	ExecBlock( "GVA005GR", .F., .F., nOpc )
	EndIf
	Do while GetSX8Len() > nSaveSx8
		ConfirmSX8()
	EndDo

Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza o RollBack do numero sequencial do sistema.                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do While GetSX8Len() > nSaveSx8
		RollBackSx8()
	EndDo
EndIf

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA005Alt ³ Autor ³ Ricardo Camargo       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Alteracao no Cadastro de Timekeepers                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA005Alt()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVA005Alt(cAlias,nReg,nOpc)

Local aFSAOld   := {}
Local aFSANew   := {}
Local nLoop     := 0
Local nOpcA     := 0
Local aCpos     := { "FSA_CATEG", "FSA_ARPRPR" }
Local aCposAux  := {}
Local cCpos     := ""
Local lAlter    := .F.
Local cCod      := FSA->FSA_CODIGO
Local cNewSeq   := ""
Local nRegOri   := nReg
Local aButtons  := {	{ 'cliente' , { || GVA005Hon(nOpc)},STR0008, STR0009 }} //"Tabelas de Honorários Associadas"###"Honorários"
Local lGva005GR := ExistBlock( "GVA005GR" )	//Ponto de entrada chamado apos a gravacao e antes da exclusao
Local cPerg     := 'GVA05A'

Private cNewCodTmk := ""

If ! Empty(FSA->FSA_SEQ)
	If !lG005Auto//Nao For Rotina Automatica
		MsgAlert(STR0012+DToC(FSA->FSA_VIGFIN)) //"Esse registro não poder ser alterado, pois sua vigência foi até "
	EndIf
	Return Nil
EndIf

//Acrescenta ao array os valores dos campos da tabela de Timekeepers
For nLoop := 1 To FCount()

	AAdd( aFSAOld, FieldGet( nLoop ) )
	
Next nLoop

If lG005Auto //Rotina Automatica
 	nOpca := AxAltera(cAlias,nReg,nOpc,Nil,Nil,Nil,Nil,"GVA005TOk(nOpc,@cNewCodTmk)",,,,,aRotAuto)
Else
	nOpca := AxAltera(cAlias,nReg,nOpc,,,,,"GVA005TOk(nOpc,@cNewCodTmk)",,,aButtons,,)
endIf

If nOpca == 1 // Confirmou a alteracao

	If !Empty(cNewCodTmk) // Informou novo codigo de timekeeper
	
		// Pergunta se altera contratos e assuntos encerrados 
		// mv_par01: contratos (1=sim,2=nao)
		// mv_par02: assuntos (1=sim,2=nao)
		Pergunte(cPerg,.T.)

		MsAguarde({ || GVA005Atu(cCod,cNewCodTmk,mv_par01==1,mv_par02==1)},STR0033) // "Aguarde... Atualizando Cadastros..."
	
	EndIF

	If dDataBase > FSA->FSA_VIGINI 
	
		//Verifica se há controle de versão de timekeepers
		If GetNewPar( "MV_GVA005A",.T. )
		
			//Carrega os campos do usuário que causarão a criação de uma versão
			cCpos := GetNewPar("MV_GVA005B","")
			
			If !Empty(cCpos)
				
				//Transforma a string do parametro em array
				aCposAux := GavStr2Arr(cCpos, ",")
				
				//Acrescenta os campos do parametro ao array interno
				For nLoop := 1 To Len( aCposAux )
				
					If aScan(aCpos, aCposAux[ nLoop ] ) == 0
						AAdd(aCpos, aCposAux[ nLoop ] )
					EndIf
					
				Next nLoop	
				
			EndIf
		
			//Verifica se houveram alterações no conteúdo dos campos 
			For nLoop := 1 To Len( aCpos )
				If ! FieldGet( FieldPos( aCpos[ nLoop ] ) ) == aFSAOld[ FieldPos( aCpos[ nLoop ] ) ]
					lAlter := .T.
					Exit
				EndIf
			Next nLoop          
			
			//Caso a condição acima seja satisfeita, cria uma versão do Timekeeper
			If lAlter
				
				dbSetOrder(1)
				dbSeek( xFilial("FSA") + cCod +	Replicate( "0", TamSx3("FSA_SEQ")[1] ), .T.)
				
				If ! FSA->( Eof() ) .and. FSA->FSA_CODIGO == cCod
				
			 		//Recupera a última versão do Timekeeper 
					cNewSeq := strZero( val( FSA->FSA_SEQ ) - 1, TamSx3("FSA_SEQ")[1]	)
					
				Else
	
					//Não existe uma versão do Timekeeper.	
					cNewSeq := replicate( "9", TamSx3("FSA_SEQ")[1] )
					
				EndIf	
				
		 		//Retorna para o registro atual
				FSA->( dbgoto( nRegOri ) )                                 
				
				//Acrescenta à matriz o conteudo dos campos originais
				For nLoop := 1 To FSA->( FCount() )
					AAdd( aFSANew, FieldGet( nLoop ) )		
				Next nLoop
		
				//Modifica a sequencia e da data de vigencia final do Timekeeper de versão anterior
				RecLock("FSA", .F.)
				
					aEval( aFSAOld, { |x,y| FieldPut( y, x ) } )
					FSA_SEQ    := cNewSeq
					FSA_VIGFIN := dDataBase	- 1
					
				MsUnLock()
				
				//Acrescenta uma nova versão do timekeeper
				RecLock("FSA", .T.)
				
					aEval(aFSANew, {|x,y| FieldPut(y, x) })
					FSA_VIGINI := dDataBase	
					
				MsUnLock()
				
			EndIf
	
		EndIf
	
	EndIf // dDataBase > FSA->FSA_VIGINI 

	If lGva005GR
		ExecBlock( "GVA005GR", .F., .F., nOpc )
	EndIf

EndIf // nOpca == 1

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA005Atu ³ Autor ³ Alexandre B. Silva    ³ Data ³20/04/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualizacao de cadastros relativos a timekeeper             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA005Atu(cAntCodTmk,cNewCodTmk)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVA005Atu(cAntCodTmk,cNewCodTmk,lContraEnc,lAssuntEnc)

Local cQuery 	:= ""
Local cAliasQry := GetNextAlias()
Local aArea 	:= GetArea()

Begin Transaction

	If Select(cAliasQry) > 0
	
		(cAliasQry)->(DbCloseArea())
		
	EndIf
	
	cQuery := "Select R_E_C_N_O_ NUMREC "
	cQuery += "  From " + RetSqlName("FSB") + " "
	cQuery += " Where FSB_FILIAL = '" + xFilial("FSB") + "' "
	cQuery += "   And ( FSB_TMKIND = '" + cAntCodTmk + "' "
	cQuery += "         Or FSB_TMKREV = '" + cAntCodTmk + "' " 
	cQuery += "         Or FSB_TMKRES = '" + cAntCodTmk + "') " 	
	If !lAssuntEnc
		cQuery += "   And FSB_STATUS NOT IN ('5','6') "
	EndIf
	cQuery += "  And D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
			
	TcSetField(cAliasQry,'NUMREC','N',12,0)
	
	(cAliasQry)->(DbEval( { || FSB->(DbGoTo((cAliasQry)->NUMREC)),;
								FSB->(RecLock("FSB",.F.)),;
								FSB->FSB_TMKIND := If(FSB->FSB_TMKIND == cAntCodTmk,cNewCodTmk,FSB->FSB_TMKIND),;
								FSB->FSB_TMKREV := If(FSB->FSB_TMKREV == cAntCodTmk,cNewCodTmk,FSB->FSB_TMKREV),;
								FSB->FSB_TMKRES := If(FSB->FSB_TMKRES == cAntCodTmk,cNewCodTmk,FSB->FSB_TMKRES),;
								FSB->(MsUnlock()) } ) )
								
	(cAliasQry)->(DbCloseArea())
	
	cQuery := "Select R_E_C_N_O_ NUMREC "
	cQuery += "  From " + RetSqlName("FSC") + " "
	cQuery += " Where FSC_FILIAL = '" + xFilial("FSC") + "' "
	cQuery += "   And FSC_TMKRES = '" + cAntCodTmk + "' " 	
	If !lContraEnc
		cQuery += "   And FSC_STATUS <> '4' "
	EndIf
	cQuery += "  And D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
			
	TcSetField(cAliasQry,'NUMREC','N',12,0)
	
	(cAliasQry)->(DbEval( { || FSC->(DbGoTo((cAliasQry)->NUMREC)),;
								FSC->(RecLock("FSC",.F.)),;
								FSC->FSC_TMKRES := cNewCodTmk,;
								FSC->(MsUnlock()) } ) )
								
	(cAliasQry)->(DbCloseArea())
	
	
	cQuery := "Select R_E_C_N_O_ NUMREC "
	cQuery += "  From " + RetSqlName("SA1") + " "
	cQuery += " Where A1_FILIAL = '" + xFilial("SA1") + "' "
	cQuery += "   And A1_TIMEKEE = '" + cAntCodTmk + "' " 	
	cQuery += "  And D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
			
	TcSetField(cAliasQry,'NUMREC','N',12,0)
	
	(cAliasQry)->(DbEval( { || SA1->(DbGoTo((cAliasQry)->NUMREC)),;
								SA1->(RecLock("SA1",.F.)),;
								SA1->A1_TIMEKEE := cNewCodTmk,;
								SA1->(MsUnlock()) } ) )
								
	(cAliasQry)->(DbCloseArea())
	
End Transaction

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA005TOk ³ Autor ³ Alexandre B. Silva    ³ Data ³29/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validação total da alteração                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA005TOk()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVA005TOk(nOpc,cNewCodTmk)

Local lRet 		:= .T.
Local cQuery	:= ""
Local aArea		:= GetArea()
Local lGva005Ok	:= ExistBlock( "GVA005OK" )	//Ponto de entrada para adicionar rotinas
Local oNewCodTmk
Local oDlgTmk

DEFAULT cNewCodTmk := ""

If nOpc == 4 // Somente alteração

	If !Empty(M->FSA_DTSAI) .and. Empty(FSA->FSA_DTSAI)
	
		If M->FSA_DTSAI <= M->FSA_DTENTR
		
			MsgStop(STR0021) // "A Data de Saída deve ser maior que a Data de Entrada."
			lRet := .F.
			
		Else
	
			cQuery := "Select COUNT(*) + "
			cQuery += "                  (Select Count(*) "
			cQuery += "                   From " + RetSqlName("FSB") + " FSB "
			cQuery += "                   Where FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "
			cQuery += "                   And ( FSB.FSB_TMKIND = '" + M->FSA_CODIGO + "' "
			cQuery += "                         Or FSB.FSB_TMKREV = '" + M->FSA_CODIGO + "' " 
			cQuery += "                         Or FSB.FSB_TMKRES = '" + M->FSA_CODIGO + "') " 	
			cQuery += "                   And FSB.D_E_L_E_T_ = ' ') "
			cQuery += "                   + (Select COUNT(*) "
			cQuery += "                   	From " + RetSqlName("SA1") + " SA1 "
			cQuery += "                	   Where SA1.A1_FILIAL = '" + xFilial("SA1") + "' "
			cQuery += "	  							And SA1.A1_TIMEKEE = '" + M->FSA_CODIGO + "' "
			cQuery += "	  							And SA1.D_E_L_E_T_ = ' ') TOTAL "
			cQuery += "  From " + RetSqlName("FSC") + " FSC "
			cQuery += "  Where FSC.FSC_FILIAL = '" + xFilial("FSC") + "' "
		  	cQuery += "  And FSC.FSC_TMKRES = '" + M->FSA_CODIGO + "' "
			cQuery += "  And FSC.D_E_L_E_T_ = ' ' "
		
			cQuery := ChangeQuery(cQuery)
			
			If Select("FSATMP") > 0
			
				FSATMP->(DbCloseArea())
				
			EndIf
			
			dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'FSATMP', .F., .T.)
		
			TcSetField("FSATMP","TOTAL","N",12,0)
			
			If FSATMP->TOTAL > 0
			
//				MsgStop(STR0019 +  ; // "Não é possível informar a data de saída do Timekeeper, pois o mesmo "
//							STR0020 ) // "possui relacionamento com Contrato(s), Assunto(s) ou Cliente(s)."
							
				lRet := MsgYesNo(STR0034 + ; // "Este Timekeeper possui relacionamentos com cadastro de Contrato(s), Assunto(s) e/ou Cliente(s)."
									CRLF + STR0035 + ; // "Para informar a data de saída, será necessário indicar outro Timekeeper para estes cadastros."
									CRLF + STR0036) // "Deseja continuar ?"
									
				If lRet
				
					cNewCodTmk := Space(TamSX3("FSA_CODIGO")[1])
					
					DEFINE MSDIALOG oDlgTmk TITLE STR0037 FROM 100, 50 TO 250, 430 of oMainWnd PIXEL // "Novo Timekeeper"
					
					@ 20, 15 SAY STR0038 SIZE 30,10 Of oDlgTmk PIXEL // "Timekeeper"
					@ 18, 50 MSGET oNewCodTmk  VAR cNewCodTmk F3 "FSA" SIZE 50,10 VALID GVA005Tmk(cNewCodTmk) OF oDlgTmk PIXEL
					
					ACTIVATE MSDIALOG oDlgTmk ;
						ON INIT EnchoiceBar( oDlgTmk, { || If((lRet := GVA005Tmk(cNewCodTmk)),oDlgTmk:End(),Nil) }, ;
													{ || lRet := .F., oDlgTmk:End() } ) CENTERED					

				EndIf
				
			EndIf
			
		EndIf // M->FSA_DTSAI <= M->FSA_DTENTR
		
	EndIf

EndIf

If lRet .and. lGVA005Ok

	If ValType(lRet := ExecBlock( "GVA005OK", .F., .F. )) != "L"
	
		lRet := .T.
		
	EndIf

EndIf

RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA005Tmk ³ Autor ³ Alexandre B. Silva    ³ Data ³20/04/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao do novo codigo de timekeeper para os cadastros    ³±±
±±³          ³relacionados                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA005Tmk(cNewCodTmk)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVA005Tmk(cNewCodTmk)

Local lRet := GavTemChav("FSA",cNewCodTmk,"FSA_CODIGO",.F.,.T.)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA005Cop ³ Autor ³ Ricardo Camargo       ³ Data ³26/10/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Copia os valores das variaveis do reg. posicionado no browse³±±
±±³          ³para as variaveis M->????? na tela de inclusao              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA005Cop(cAlias,nReg,nOpc)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVA005Cop(cAlias,nReg,nOpc)

Local bAxInc1 	:= {|| GAVCOPYREG(,,.T.) }
Local bAxInc2 	:= { || .T. }
Local bAxInc3 	:= { || .T. }
Local bAxInc4 	:= { || .T. }

If !Empty(FSA->FSA_SEQ)
	MsgAlert(STR0013+DToC(FSA->FSA_VIGFIN))  //"Esse registro não poder ser copiado, pois sua vigência foi até "
	Return Nil
EndIf

//----------------------------------|    parametro array 'aParam'     |
AxInclui(cAlias,nReg,nOpc,,,,,,,,{ bAxInc1, bAxInc2, bAxInc3, bAxInc4 } )

Return NIL
   
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA005Hon ³ Autor ³ Alexandre B. Silva    ³ Data ³17/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exibe tela com os dados das tabelas de honorários às quais  ³±±
±±³          ³o Timekeeper está associado                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA005Hon(nOpc)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                            

Function GVA005Hon(nOpc)

Local aArea			:= GetArea()
Local aTemp			:= {}
Local oDlgFSZ
Local oGetFSZ
Local aGetFSZ		:= {}
Local cQuery		:= ""
Local aClasseBox	:= RetSX3Box( Posicione( "SX3", 2, "FSZ_CLASSE", "X3CBox()" ),,, 1 )
Local aMoedaBox		:= RetSX3Box( Posicione( "SX3", 2, "FSZ_MOEDA", "X3CBox()" ),,, 1 )
Local cDataVer		:= "" // Para armazenar a data de saída ou de vigencia final do timekeeper

cQuery := "Select FSZ.FSZ_TABELA, FSY.FSY_DESCRI, FSZ.FSZ_MOEDA, "
cQuery += "       FSZ.FSZ_CLASSE, FSZ.FSZ_CATTMK, FSZ.FSZ_AREAPR, "
cQuery += "       FSZ.FSZ_VLRUNI "
cQuery += "  From " + RetSqlName("FSZ") + " FSZ, " + RetSqlName("FSY") + " FSY "
cQuery += " Where FSZ.FSZ_FILIAL = '" + xFilial("FSZ") + "' "
cQuery += "   And FSZ.FSZ_CLASSE = '" + FSA->FSA_CLASSE + "' "
cQuery += "   And FSZ.FSZ_CATTMK = '" + FSA->FSA_CATEG + "' "
cQuery += "   And FSZ.FSZ_CODIGO = FSY.FSY_CODIGO "
cQuery += "   And FSZ.D_E_L_E_T_ = ' ' "
cQuery += "   And FSY.FSY_FILIAL = '" + xFilial("FSY") + "' "
cQuery += "   And FSY.FSY_TABELA = FSZ.FSZ_TABELA "
If Empty(FSA->FSA_DTSAI) .And. Empty(FSA->FSA_VIGFIN) // Timekeeper não saiu da empresa e nao é versao anterior

	cQuery += "   And FSY.FSY_VIGFIN = ' ' "
	cQuery += "   And FSY.FSY_CODIGO = ' ' "
	
Else // Timekeeper desligado ou versao 

	cDataVer := DtoS(If(!Empty(FSA->FSA_DTSAI),FSA->FSA_DTSAI,FSA->FSA_VIGFIN))
	
	cQuery += "   And ( ('" + cDataVer + "' Between FSY.FSY_VIGINI And FSY.FSY_VIGFIN "
	cQuery += "          Or ('" + cDataVer + "' > FSY.FSY_VIGINI And FSY.FSY_VIGFIN = ' ' ) ) "
	cQuery += "         Or '" + DtoS(FSA->FSA_VIGINI) + "' Between FSY.FSY_VIGINI And FSY.FSY_VIGFIN "
	cQuery += "         Or ('" + DtoS(FSA->FSA_VIGINI) + "' < FSY.FSY_VIGINI And "
	cQuery += "             '" + cDataVer + "' > FSY.FSY_VIGFIN "
	cQuery += "              And Not(FSY.FSY_VIGFIN = ' ') ) ) "
	
EndIf
cQuery += "   And FSY.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select("TRBFSZ") > 0

	TRBFSZ->(DbCloseArea())
	
EndIf

dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"TRBFSZ", .F., .F. )
TcSetField("TRBFSZ","FSZ_VLRUNI","N",TamSX3("FSZ_VLRUNI")[1],TamSX3("FSZ_VLRUNI")[2])

TRBFSZ->(DbGoTop())

If !TRBFSZ->(Eof())

	TRBFSZ->(DbEval( { || aAdd(aGetFSZ, {	TRBFSZ->FSZ_TABELA, ;
														TRBFSZ->FSY_DESCRI, ;
														TRBFSZ->FSZ_MOEDA, ;
														TRBFSZ->FSZ_CLASSE, ;
														TRBFSZ->FSZ_CATTMK, ;
														TRBFSZ->FSZ_AREAPR, ;
														TRBFSZ->FSZ_VLRUNI } ) } ) )
	
	If Len(aGetFSZ) == 0
	
		aGetFSZ := {{"","","1","1","","",0.00}}
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para processamento dos Gets          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DEFINE MSDIALOG oDlgFSZ TITLE STR0010 FROM 400, 10 TO 600, 800 of oMainWnd PIXEL // "Tabelas de Honorários"
	              
	@ 01,01 LISTBOX oGetFSZ FIELDS HEADER	AllTrim(TitSX3("FSZ_TABELA")[1]), ;
														AllTrim(TitSX3("FSY_DESCRI")[1]), ;
														AllTrim(TitSX3("FSZ_MOEDA")[1]), ;
														AllTrim(TitSX3("FSZ_CLASSE")[1]), ;
														AllTrim(TitSX3("FSZ_CATTMK")[1]), ;
														AllTrim(TitSX3("FSZ_AREAPR")[1]), ;
														AllTrim(TitSX3("FSZ_VLRUNI")[1]) ;
											SIZE 275,120 PIXEL OF oDlgFSZ
											
	oGetFSZ:SetArray(aGetFSZ)
	oGetFSZ:bLine := { ||	{	aGetFSZ[oGetFSZ:nAt,1],;
										aGetFSZ[oGetFSZ:nAt,2],;
										aMoedaBox[Val(aGetFSZ[oGetFSZ:nAt,3])][3],;
										aClasseBox[Val(aGetFSZ[oGetFSZ:nAt,4])][3],;
										aGetFSZ[oGetFSZ:nAt,5],;
										aGetFSZ[oGetFSZ:nAt,6],;
										TransForm(aGetFSZ[oGetFSZ:nAt,7],PesqPict("FSZ","FSZ_VLRUNI")) } }
										
	AlignObject( oDlgFSZ, { oGetFSZ }, , , {} )
	
	ACTIVATE MSDIALOG oDlgFSZ ON INIT EnchoiceBar( oDlgFSZ, {|| oDlgFSZ:End() },	;
							   									{ || oDlgFSZ:End() }	)

Else

	MsgStop(STR0022) // "Não existe tabela de honorários para a Categoria e/ou Área de Prática deste Timekeeper."
	
EndIf

TRBFSZ->(DbCloseArea())
RestArea(aArea)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVA005LEG  | Autor ³ Alexandre B. Silva  ³ Data ³19/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status dos assuntos.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVA005LEG()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA005                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVA005LEG()

Local aLegenda := { 	{"BR_VERDE_OCEAN", 	STR0016	},; // "Ativo"
							{"BR_VERMELHO_OCEAN",	STR0017	} ,; //"Inativo"
							{"BR_PRETO_OCEAN", STR0018 } } // "Desligado"

BrwLegenda( STR0015, STR0014, aLegenda )	 //"Status de Timekeeper"###"Legenda"

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA005Apo ³ Autor ³ Roberto V. Gomes      ³ Data ³04/12/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exibe tela com os apontamentos referente ao timekeeper      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA005Apo(aRecnos)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                            

Function GVA005Apo(aRecnos)

Local aArea			:= GetArea()
Local aTemp			:= {}
Local oDlgApo
Local oGetHon
Local oGetDes
Local oGetEvc
Local aGetHon		:= {}
Local aGetDes		:= {}
Local aGetEvc		:= {}
Local aClasseBox	:= RetSX3Box( Posicione( "SX3", 2, "FSZ_CLASSE", "X3CBox()" ),,, 1 )
Local aMoedaBox		:= RetSX3Box( Posicione( "SX3", 2, "FSZ_MOEDA", "X3CBox()" ),,, 1 )
Local nLoop			:= 0
Local aTitles		:= {}
Local oFolder        
Local aPages		:= {"HEADER"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definindo Titulos da Folder                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTitles := {OemToAnsi(STR0030),OemToAnsi(STR0031),OemToAnsi(STR0032)}


For nLoop:= 1 to Len(aRecnos)

		If aRecnos[nLoop][1] == 'ABFSL'
	
			FSL->(DbGoTo(aRecnos[nLoop][2]))			
			aAdd(aGetHon, { FSL->FSL_DATA  ,;
								 FSL->FSL_CONTRA,;
								 FSL->FSL_ASSUNT,;					
								 FSL->FSL_TIMEK ,;													 
								 FSL->FSL_HRCENT,;													 								 
								 FSL->FSL_SALDO ,;													 								 								 
								 FSL->FSL_VLRUNI,;													 								 								 								 
								 FSL->FSL_AREAPR,;								 
								 FSL->FSL_MSIDEN	}	)
//								 FSL->FSL_VLRTOT,;													 								 								 								 								 								 	
//								 FSL->FSL_CATEG ,;								 
//								 FSL->FSL_NARRAT,;
		
		Elseif aRecnos[nLoop][1] == 'ABFSI'
		                                             
			FSI->(DbGoTo(aRecnos[nLoop][2]))			
			aAdd(aGetDes, { FSI->FSI_DATA ,;
								 FSI->FSI_CONTRA ,;
								 FSI->FSI_ASSUNT ,;
								 FSI->FSI_TIMEK	,;
								 FSI->FSI_QUANT	,;
								 FSI->FSI_SALDO	,;
								 FSI->FSI_VLRUNI	,;
								 FSI->FSI_MSIDEN	}	)
								 								
//								 FSI->FSI_VLRTOT	,;
//								 FSI->FSI_NARRAT	,;								 								
					
		Elseif aRecnos[nLoop][1] == 'ABFSR'
		
			FSR->(DbGoTo(aRecnos[nLoop][2]))	 
			aAdd(aGetEvc, { FSR->FSR_DATA		,;
								 FSR->FSR_CONTRA	,;
								 FSR->FSR_ASSUNT	,;
								 FSR->FSR_TIMEK	,;
								 FSR->FSR_VLREAL	,;
								 FSR->FSR_TIPEVC	,;
								 FSR->FSR_CODCLI	,;
								 FSR->FSR_LOJA	}	)	
			
		Endif				

Next nLoop


aObjects 	:= {}
aSizeAut	:= MsAdvSize(,.F.,400)
AAdd( aObjects, { 0,    41, .T., .F. } )
AAdd( aObjects, { 100, 100, .T., .T. } )
AAdd( aObjects, { 0,    75, .T., .F. } )

aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ] 	, 3, 3 }

aPosObj := MsObjSize( aInfo, aObjects )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para processamento dos Gets          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
DEFINE MSDIALOG oDlgApo TITLE STR0029 FROM 400, 10 TO 600, 800 of oMainWnd  // "Apontamentos"

oFolder := TFolder():New(20,,aTitles,aPages,oDlgApo,,,, .T., .F.,520,400,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder de Honorários                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
oFolder:aDialogs[1]:oFont := oDlgApo:oFont

oFolder:aDialogs[1]:lActive := Len(aGetHon) > 0
oFolder:aDialogs[2]:lActive := Len(aGetDes) > 0	
oFolder:aDialogs[3]:lActive := Len(aGetEvc) > 0

If oFolder:aDialogs[1]:lActive

	oFolder:SetOption(1)
	
ElseIf oFolder:aDialogs[2]:lActive

	oFolder:SetOption(2)
	
ElseIf oFolder:aDialogs[3]:lActive

	oFolder:SetOption(3)                                 
	
EndIf

@ 01,01 LISTBOX oGetHon FIELDS HEADER	AllTrim(TitSX3("FSL_DATA")[1])	, ;
													AllTrim(TitSX3("FSL_CONTRA")[1]), ;
													AllTrim(TitSX3("FSL_ASSUNT")[1]), ;													  
													AllTrim(TitSX3("FSL_TIMEK")[1]), ;
													AllTrim(TitSX3("FSL_HRCENT")[1]), ;
													AllTrim(TitSX3("FSL_SALDO")[1])	, ;
													AllTrim(TitSX3("FSL_VLRUNI")[1]), ;
													AllTrim(TitSX3("FSL_AREAPR")[1]) ;																																																								
													SIZE 500,250 PIXEL OF oFolder:aDialogs[1]
//													AllTrim(TitSX3("FSL_MSIDEN")[1]) ;
//													AllTrim(TitSX3("FSL_VLRTOT")[1]), ;											
//													AllTrim(TitSX3("FSL_CATEG")[1])	, ;
//													AllTrim(TitSX3("FSL_NARRAT")[1]), ;

If Len(aGetHon) > 0
	oGetHon:SetArray(aGetHon)
	oGetHon:bLine := { ||	{	aGetHon[oGetHon:nAt,1],;
											aGetHon[oGetHon:nAt,2],;
											aGetHon[oGetHon:nAt,3],;
											aGetHon[oGetHon:nAt,4],;										
											Transform(aGetHon[oGetHon:nAt,5],PesqPict("FSL","FSL_HRCENT")) ,;                                                      
											Transform(aGetHon[oGetHon:nAt,6],PesqPict("FSL","FSL_SALDO"))  ,;										
											Transform(aGetHon[oGetHon:nAt,7],PesqPict("FSL","FSL_VLRUNI")) ,;										
											aGetHon[oGetHon:nAt,8]}}//,;										
//										aGetHon[oGetHon:nAt,9] } } 
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder de Despesas                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
oFolder:aDialogs[2]:oFont := oDlgApo:oFont

@ 01,01 LISTBOX oGetDes FIELDS HEADER	AllTrim(TitSX3("FSI_DATA")[1])	, ;
													AllTrim(TitSX3("FSI_CONTRA")[1]), ;
													AllTrim(TitSX3("FSI_ASSUNT")[1]), ;													  
													AllTrim(TitSX3("FSI_TIMEK")[1]), ;
													AllTrim(TitSX3("FSI_QUANT")[1]), ;
													AllTrim(TitSX3("FSI_SALDO")[1])	, ;
													AllTrim(TitSX3("FSI_VLRUNI")[1]) ;
													SIZE 500,250 PIXEL OF oFolder:aDialogs[2]
//													AllTrim(TitSX3("FSI_MSIDEN")[1]) ;
//													AllTrim(TitSX3("FSI_VLRTOT")[1]), ;											
//													AllTrim(TitSX3("FSI_NARRAT")[1]), ;
If Len(aGetDes) > 0 
	oGetDes:SetArray(aGetDes)
	oGetDes:bLine := { ||	{	aGetDes[oGetDes:nAt,1],;
											aGetDes[oGetDes:nAt,2],;
											aGetDes[oGetDes:nAt,3],;
											aGetDes[oGetDes:nAt,4],;										
											aGetDes[oGetDes:nAt,5],;																				
											Transform(aGetDes[oGetDes:nAt,6],PesqPict("FSI","FSI_SALDO"))  ,;										
											Transform(aGetDes[oGetDes:nAt,7],PesqPict("FSI","FSI_VLRUNI")) } }//,;										
	//										aGetDes[oGetDes:nAt,8] } } 
	
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder de Eventos                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
oFolder:aDialogs[3]:oFont := oDlgApo:oFont

@ 01,01 LISTBOX oGetEvc FIELDS HEADER	AllTrim(TitSX3("FSR_DATA")[1])	, ;
													AllTrim(TitSX3("FSR_CONTRA")[1]), ;
													AllTrim(TitSX3("FSR_ASSUNT")[1]), ;													  
													AllTrim(TitSX3("FSR_TIMEK")[1]), ;
													AllTrim(TitSX3("FSR_VLREAL")[1]), ;
													AllTrim(TitSX3("FSR_TIPEVC")[1])	, ;
													AllTrim(TitSX3("FSR_CODCLI")[1]), ;
													AllTrim(TitSX3("FSR_LOJA")[1]) ;
													SIZE 500,250 PIXEL OF oFolder:aDialogs[3]
//													AllTrim(TitSX3("FSI_VLRTOT")[1]), ;											
//													AllTrim(TitSX3("FSI_NARRAT")[1]), ;
If Len(aGetEvc) > 0 
	oGetEvc:SetArray(aGetEvc)
	oGetEvc:bLine := { ||	{	aGetEvc[oGetEvc:nAt,1],;
											aGetEvc[oGetEvc:nAt,2],;
											aGetEvc[oGetEvc:nAt,3],;
											aGetEvc[oGetEvc:nAt,4],;										
											Transform(aGetEvc[oGetEvc:nAt,5],PesqPict("FSR","FSR_VLREAL")),;										
											aGetEvc[oGetEvc:nAt,6],;																				
											aGetEvc[oGetEvc:nAt,7],;																														
											aGetEvc[oGetEvc:nAt,8] } } 
	
Endif
										
AlignObject( oDlgApo, { oGetHon,oGetDes,oGetEvc }, , , {} )

	
ACTIVATE MSDIALOG oDlgApo ON INIT EnchoiceBar( oDlgApo, {|| oDlgApo:End() },	;
							   									{ || oDlgApo:End() }	)



RestArea(aArea)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef   ºAutor  ³Joeudo Santana		 º Data ³ 31/10/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada para que seja possível                    º±±
±±º          ³ identificar o menu funcional                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVA005                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    

Static Function MenuDef()

Local aRotina := {	{ STR0002, "AxPesqui",	0,	1, 0 },;	 			// "Pesquisar"
							{ STR0003, "GVA005Vis",	0,	2, 0 },;		// "Visualizar"
							{ STR0004, "GVA005Inc",	0,	3, 0 },;		// "Incluir"
							{ STR0005, "GVA005Alt",	0,	4, 0 },;		// "Alterar"
							{ STR0006, "GVA005Del",	0,	5, 0 },;		// "Excluir"
							{ STR0007, "GVA005Cop",	0,	4, 0 },;		// "Copiar"
							{ STR0014, "GVA005Leg",	0,	8,	0, .F.	} }		// "Legenda" 
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada - Adiciona rotinas ao aRotina       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRotina := BmkInsOpc( "GVA005MNU", aRotina )

Return aRotina	                                                      
                                                                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GavApont   | Autor ³ Roberto V. Gomes    ³ Data |29/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o array das ocorrencias do apontamentos.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GavApont(cAlias,cNomCampo,cValCampo)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GavApont(cCdTimek,dDtVIni)

Local aRetApAb	:= {}
Local aRetApPf	:= {}
Local cQuery1 	:= ""
Local cQuery2 	:= ""
Local aArea		:= GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apontamentos em aberto.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery1 := "SELECT 'ABFSI' AS ALIAS , R_E_C_N_O_ AS NUMREC"
cQuery1 += "  FROM " + RetSqlName('FSI') + " " 
cQuery1 += " Where FSI_FILIAL = '" + xFilial('FSI') + "' "
cQuery1 += "   And FSI_TIMEK = '" + cCdTimek + "' "
cQuery1 += "   And FSI_DATA >= '" + DtoS(dDtVIni) + "' "
cQuery1 += "   And FSI_IDPFAT = ' ' "
cQuery1 += "   And D_E_L_E_T_ = ' ' "
cQuery1 += " UNION "
cQuery1 += "SELECT 'ABFSL' AS ALIAS , R_E_C_N_O_ AS NUMREC"
cQuery1 += "  FROM " + RetSqlName('FSL') + " " 
cQuery1 += " Where FSL_FILIAL = '" + xFilial('FSL') + "' "
cQuery1 += "   And FSL_TIMEK = '" + cCdTimek + "' "
cQuery1 += "   And FSL_DATA >= '" + DtoS(dDtVIni) + "' "
cQuery1 += "   And FSL_IDPFAT = ' ' "
cQuery1 += "   And D_E_L_E_T_ = ' ' "
cQuery1 += " UNION "
cQuery1 += "SELECT 'ABFSR' AS ALIAS , R_E_C_N_O_ AS NUMREC"
cQuery1 += "  FROM " + RetSqlName('FSR') + " " 
cQuery1 += " Where FSR_FILIAL = '" + xFilial('FSR') + "' "
cQuery1 += "   And FSR_TIMEK = '" + cCdTimek + "' "
cQuery1 += "   And FSR_DATA >= '" + DtoS(dDtVIni) + "' "
cQuery1 += "   And FSR_IDPFAT = ' ' "
cQuery1 += "   And D_E_L_E_T_ = ' ' "
cQuery1 += "ORDER BY ALIAS,NUMREC "


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apontamentos em pré-fatura                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery2 := "SELECT 'PFFSI' AS ALIAS , R_E_C_N_O_ AS NUMREC"
cQuery2 += "  FROM " + RetSqlName('FSI') + " " 
cQuery2 += " Where FSI_FILIAL = '" + xFilial('FSI') + "' "
cQuery2 += "   And FSI_TIMEK = '" + cCdTimek + "' "
cQuery2 += "   And FSI_DATA >= '" + DtoS(dDtVIni) + "' "
cQuery2 += "   And FSI_IDPFAT != ' ' "
cQuery2 += "   And D_E_L_E_T_ = ' ' "
cQuery2 += " UNION "
cQuery2 += "SELECT 'PFFSL' AS ALIAS , R_E_C_N_O_ AS NUMREC"
cQuery2 += "  FROM " + RetSqlName('FSL') + " " 
cQuery2 += " Where FSL_FILIAL = '" + xFilial('FSL') + "' "
cQuery2 += "   And FSL_TIMEK = '" + cCdTimek + "' "
cQuery2 += "   And FSL_DATA >= '" + Dtos(dDtVIni) + "' "
cQuery2 += "   And FSL_IDPFAT != ' ' "
cQuery2 += "   And D_E_L_E_T_ = ' ' "
cQuery2 += " UNION "
cQuery2 += "SELECT 'PFFSR' AS ALIAS , R_E_C_N_O_ AS NUMREC"
cQuery2 += "  FROM " + RetSqlName('FSR') + " " 
cQuery2 += " Where FSR_FILIAL = '" + xFilial('FSR') + "' "
cQuery2 += "   And FSR_TIMEK = '" + cCdTimek + "' "
cQuery2 += "   And FSR_DATA >= '" + DtoS(dDtVIni) + "' "
cQuery2 += "   And FSR_IDPFAT != ' ' "
cQuery2 += "   And D_E_L_E_T_ = ' ' "
cQuery2 += "ORDER BY ALIAS,NUMREC "

cQuery1 := ChangeQuery(cQuery1)

DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery1), 'QRYTMP1', .F., .T.)

QRYTMP1->(DbGoTop())

QRYTMP1->(DbEval( { || AADD(aRetApAb, {QRYTMP1->ALIAS, QRYTMP1->NUMREC}) } ))

cQuery2 := ChangeQuery(cQuery2)

DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery2), 'QRYTMP2', .F., .T.)

QRYTMP2->(DbGoTop())

QRYTMP2->(DbEval( { || AADD(aRetApPf, {QRYTMP2->ALIAS, QRYTMP2->NUMREC}) } ))

QRYTMP1->(DbCloseArea())
QRYTMP2->(DbCloseArea())

RestArea(aArea)

Return {aRetApAb, aRetApPf }


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RevApont   | Autor ³ Roberto V. Gomes    ³ Data |29/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Revaloriza os apontamentos.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RevApont(aRecnos)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RevApont(aRecnos)

Local aValor	:= {}
Local nLoop		:= 0

ProcRegua(Len(aRecnos))

	For nLoop:=1 to Len(aRecnos)
		IncProc(STR0026) //"Revalorizando os apontamentos ..."
		
		If aRecnos[nLoop][1] == 'ABFSL'
	
			FSL->(DbGoTo(aRecnos[nLoop][2]))			
			FSB->(DbGoTo(GavRecAssu(FSL->FSL_ASSUNT,FSL->FSL_DATA)[1]))
			FSA->(DbOrderNickName("FSA_CODIGO"))
			FSA->(DbSeek(xFilial("FSA")+FSL->FSL_TIMEK))	
	
	     
			aValor := GavCTabHon(FSL->FSL_ASSUNT, FSL->FSL_DATA, FSL->FSL_TIMEK, ;
										FSA->FSA_LOCAL, FSL->FSL_AREAPR, FSA->FSA_CLASSE,,FSL->FSL_DATA)
												
			FSL->(RecLock("FSL",.F.))
		
			FSL->FSL_VLRUNI := aValor[1]
			FSL->FSL_VLUREA := aValor[3]
			FSL->FSL_MOEDA  := aValor[4]
			FSL->FSL_DTREVA := FSL->FSL_DATA
												
			FSL->(MsUnlock())						

		Endif				
					
	Next nLoop

Return

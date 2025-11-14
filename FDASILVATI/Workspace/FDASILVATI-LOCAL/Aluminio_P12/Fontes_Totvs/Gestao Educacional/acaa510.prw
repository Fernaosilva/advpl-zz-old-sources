#INCLUDE "Acaa510.ch"
#INCLUDE "FIVEWIN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA510  ³ Autor ³ Marco Aurelio         ³ Data ³ 25/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Curso Vigente x Financeiro                                 ³±±
±±³          ³                                                            ³±±
±±³          ³ Cadastrar as informacoes financeiras do curso em cada      ³±±
±±³          ³ periodo letivo.											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAA510()

Private aRotina     := MenuDef() //Implementa menu funcional
Private cCadastro	:= STR0004 // "Cadastro de Curso Vigente X Financeiro"
Private aObjects	:= {}
Private aPosObj		:= {}
Private aSize		:= MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

aAdd( aObjects, { 100, 050, .T., .T. } )
aAdd( aObjects, { 100, 100, .T., .T. } )

aInfo	:= { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
aPosObj	:= MsObjSize( aInfo, aObjects, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajuste de dicionario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACmBrowse( 6, 1,22,75,"JAR")

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA510Man ³ Autor ³ Marco Aurelio         ³ Data ³ 25/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de manutencao de Curso Vigente x financeiro         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA510Man(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA510                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA510Man(cAlias,nReg,nOpc)
Local oDlg  		// Janela de dados
Local nOpca		:= 0  	// Valor retornado na saida da DIALOG
local i
Local aCpoUsr
Local cParc     := ""

private aCpoEnc		:= {}
private oGetDados
private aCols		:= {}
private aHeader		:= {}

private aTela[0][0]
private aGets[0] 
                     
JAH->(DbSetOrder(1)) //JAH_FILIAL, JAH_CODIGO, R_E_C_N_O_, D_E_L_E_T_
JAH->(DBSeek(xFilial("JAH") + JAR->JAR_CODCUR ))

If JAH->(FieldPos("JAH_TPPARC")) > 0 
	If JAH->JAH_TPPARC == '2'
		Aviso(STR0008, STR0013, {"OK"} ) //"O curso Vigente não utiliza como regras de pagamento o Calendário Financeiro."
		Return .F. 
	EndIf
EndIf	

if JAH->JAH_VALOR == "2" //Curso Nao cobra Valor
	Aviso(STR0008, STR0014, {"OK"} ) //"Atenção"###"Este curso está configurado para não cobrar valor."
	Return .F.
endif


// Alimenta o array aCpoEnc com os campos que devem compor a Enchoice

aAdd( aCpoEnc, "JB5_CODCUR" )
aAdd( aCpoEnc, "JB5_DCURSO" )
aAdd( aCpoEnc, "JB5_PERLET" )
aAdd( aCpoEnc, "JB5_DPERLE" )
aAdd( aCpoEnc, "JB5_HABILI" )
aAdd( aCpoEnc, "JB5_DHABIL" )
aAdd( aCpoEnc, "JB5_CODFIN" )
aAdd( aCpoEnc, "JB5_DCALEN" )
aAdd( aCpoEnc, "JB5_MATPAG" )
aAdd( aCpoEnc, "JB5_BANCO" )
aAdd( aCpoEnc, "JB5_AGENCI" )
aAdd( aCpoEnc, "JB5_NUMCON" )

if ExistBlock( "AC510Enc" )
	aCpoUsr := ExecBlock("AC510Enc",.F.,.F.)
	for i := 1 to len( aCpoUsr )
		aAdd( aCpoEnc, aCpoUsr[i] )
	next i
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis de memoria e gera o aHeader do arquivo JB5³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory("JB5",.F.)

SX3->( dbSetOrder(1) )
SX3->( dbSeek("JB5") )
while !SX3->( eof() ) .and. SX3->X3_ARQUIVO == "JB5"
	
	if X3Uso( SX3->X3_USADO ) .and. SX3->X3_NIVEL <= cNivel
		if aScan( aCpoEnc, Alltrim(SX3->X3_CAMPO) ) == 0
			aAdd( aHeader, {Alltrim(SX3->( X3Titulo() ))	,;
			SX3->X3_CAMPO					,;
			SX3->X3_PICTURE					,;
			SX3->X3_TAMANHO					,;
			SX3->X3_DECIMAL					,;
			SX3->X3_VALID					,;
			SX3->X3_USADO					,;
			SX3->X3_TIPO					,;
			SX3->X3_ARQUIVO 				,;
			SX3->X3_CONTEXT 				} )
		endif
	endif
	
	SX3->( dbSkip() )
end

JB5->( dbSetOrder(1) )	// Codigo do curso + Periodo letivo
if JB5->( dbSeek( xFilial("JB5")+JAR->JAR_CODCUR+JAR->JAR_PERLET+JAR->JAR_HABILI ) )
	
	for i := 1 to len(aCpoEnc)
		if Posicione( "SX3", 2, aCpoEnc[i], "X3_CONTEXT" ) != "V"
			&("M->"+aCpoEnc[i]) := JB5->( FieldGet( FieldPos( aCpoEnc[i] ) ) )
		else
			&("M->"+aCpoEnc[i]) := JB5->( CriaVar( aCpoEnc[i] ) )
		endif
	next i
	
	JCC->( dbSetOrder(4) )
	JCC->( dbSeek( xFilial("JCC")+M->JB5_CODFIN ) )

	while JCC->( !eof() .and. JCC_FILIAL == xFilial("JCC") .and. JCC_CODFIN == M->JB5_CODFIN )
		If JCC->JCC_PARCEL <> cParc
			cParc := JCC->JCC_PARCEL
		 
			aAdd( aCols, Array(len(aHeader)+1) )
		
			JB5->( dbSeek( xFilial("JB5")+JAR->JAR_CODCUR+JAR->JAR_PERLET+JAR->JAR_HABILI+JCC->JCC_PARCEL ) )
			for i := 1 to len( aHeader )
				if aHeader[i][10] <> "V" .and. JB5->(Found())
					aCols[len(aCols)][i] := JB5->( FieldGet( FieldPos( aHeader[i][2] ) ) )
				else
					aCols[len(aCols)][i] := JB5->( CriaVar( aHeader[i][2] ) )
				endif
			next i
		
			aCols[len(aCols)][len(aHeader)+1] := .F.
		
			GDFieldPut( "JB5_PARCEL", JCC->JCC_PARCEL, Len(aCols) )
		EndIf
		JCC->( dbSkip() )
	end
else
	for i := 1 to len(aCpoEnc)
		&("M->"+aCpoEnc[i]) := JB5->( CriaVar( aCpoEnc[i] ) )
	next i
	
	M->JB5_CODCUR := JAR->JAR_CODCUR
	M->JB5_PERLET := JAR->JAR_PERLET
	M->JB5_HABILI := JAR->JAR_HABILI
	
endif

M->JB5_DCURSO := Posicione("JAH",1,xFilial("JAH")+M->JB5_CODCUR,"JAH_DESC")
M->JB5_DPERLE := JAR->JAR_DPERLE
M->JB5_DHABIL := Posicione("JDK",1,xFilial("JDK")+M->JB5_HABILI,"JDK_DESC")

if !Empty( M->JB5_CODFIN )
	M->JB5_DCALEN := Posicione("JCB", 2, xFilial("JCB")+M->JB5_CODFIN, "JCB_DESC")
endif

if len( aCols ) == 0
	aAdd( aCols, Array(len(aHeader)+1) )
	
	for i := 1 to len( aHeader )
		aCols[len(aCols)][i] := JB5->( CriaVar( aHeader[i][2] ) )
	next i
	
	aCols[len(aCols)][len(aHeader)+1] := .F.
	GDFieldPut( "JB5_PARCEL", "01", Len(aCols) )
endif

M->JB5_PARCEL := "01"

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

EnChoice( "JB5", JB5->( Recno() ), nOpc,,,, aCpoEnc, aPosObj[1],,,,,,,,.T.)

oGetDados := MsGetDados():New( aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4], nOpc,,,, .F.,,,,Len(aCols) )

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. A510VldTudo(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()})

if nOpcA == 1 // Operacao de inclusao confirmada
	begin Transaction
	A510Grava(nOpc)
	end Transaction
endif

dbSelectArea(cAlias)

Return nOpca

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A510Grava  ³ Autor ³ Marco Aurelio            ³ Data ³ 22/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao dos dados na tabela JB5 (C.Vigente x Financeiro) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A510Grava()   	    				    				       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA090	        										       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A510Grava()
local i, j
Local cParcela := ""

JB5->( dbSetOrder(1) ) //JB5_FILIAL, JB5_CODCUR, JB5_PERLET, JB5_HABILI, JB5_PARCEL, R_E_C_N_O_, D_E_L_E_T_

for i := 1 to len(aCols)
	cParcela := GDFieldGet("JB5_PARCEL", i)
	
	if GDFieldGet("JB5_VALOR", i) == 0 .and. JB5->( dbSeek(xFilial("JB5")+M->JB5_CODCUR+M->JB5_PERLET+M->JB5_HABILI+cParcela) )
		
		JB5->( RecLock("JB5", .F.) )
		JB5->( dbDelete() )
		JB5->( msUnlock() )
		
	elseif GDFieldGet("JB5_VALOR", i) > 0
		if JB5->( dbSeek(xFilial("JB5")+M->JB5_CODCUR+M->JB5_PERLET+M->JB5_HABILI+cParcela) )
			JB5->( RecLock("JB5",.F.) )
		else
			JB5->( RecLock("JB5",.T.) )
			JB5->JB5_FILIAL := xFilial("JB5")
		endIf
		
		for j := 1 to len(aCpoEnc)
			JB5->( FieldPut(FieldPos(aCpoEnc[j]), &("M->"+aCpoEnc[j])) )
		next j
		
		for j := 1 to len(aHeader)
			JB5->( FieldPut( FieldPos( aHeader[j][2] ), GDFieldGet( aHeader[j][2], i ) ) )
		next j
		
		JB5->( MsUnLock() )
		
	endif
	
next i              
                                         
//Verifica se sobrou parcelas na JB5 ao alterar o calendario para um que tem menos parcela que a anterior e deleta as que estao sobrando
JB5->( dbSeek(xFilial("JB5")+M->JB5_CODCUR+M->JB5_PERLET+M->JB5_HABILI) )
while JB5->(!Eof()) .and. JB5->(JB5_FILIAL + JB5_CODCUR+ JB5_PERLET + JB5_HABILI ) == xFilial("JB5")+M->JB5_CODCUR+M->JB5_PERLET+M->JB5_HABILI
	If Alltrim(JB5->JB5_CODFIN) <> Alltrim(M->JB5_CODFIN) 
		Reclock("JB5", .F.)
		JB5->( DBDelete() )
		JB5->( MsUnlock() )
	EndIf
	JB5->( DBSkip() )
EndDo
                    
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A510VldTudo³ Autor ³ Marcos Cesar             ³ Data ³ 23/05/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consiste os campos.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A510VldTudo()           	    				    			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA510                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A510VldTudo()

Local lRet     := .T.
local i
Local cCurso   := ""
Local cPerlet  := ""
Local cHabili  := ""
Local cCodFin  := ""
Local cAnoLet  := ""
Local cAnoCal  := ""
                    
cCurso  := Padr(M->JB5_CODCUR,TamSx3("JB5_CODCUR")[1])
cPerlet := Padr(M->JB5_PERLET,TamSx3("JB5_PERLET")[1])
cHabili := Padr(M->JB5_HABILI,TamSx3("JB5_HABILI")[1])
cCodFin := Padr(M->JB5_CODFIN,TamSx3("JB5_CODFIN")[1])


for i := 1 to len(aCols)
	
	lRet := lRet .and. ( (Empty( GDFieldGet( "JB5_PAGTO1", i ) )  .And. Empty( GDFieldGet( "JB5_TPPAG1", i ) )) .or. (!Empty( GDFieldGet( "JB5_PAGTO1", i ) ) .And. !Empty( GDFieldGet( "JB5_TPPAG1", i ) )) )
	lRet := lRet .and. ( (Empty( GDFieldGet( "JB5_PAGTO2", i ) )  .And. Empty( GDFieldGet( "JB5_TPPAG2", i ) )) .or. (!Empty( GDFieldGet( "JB5_PAGTO2", i ) ) .And. !Empty( GDFieldGet( "JB5_TPPAG2", i ) )) )
	lRet := lRet .and. ( (Empty( GDFieldGet( "JB5_PAGTO3", i ) )  .And. Empty( GDFieldGet( "JB5_TPPAG3", i ) )) .or. (!Empty( GDFieldGet( "JB5_PAGTO3", i ) ) .And. !Empty( GDFieldGet( "JB5_TPPAG3", i ) )) )
	
next i

if !lRet
	//Dados incompletos
	//Informe o tipo de pagamento sempre que for informado o dia de pagamento.
	Aviso( STR0005, STR0006, {'Ok'} )
EndIf


JAR->( DbSetOrder(1) )
if JAR->( dbSeek(xFilial("JAR")+cCurso+cPerlet+cHabili) )
      cAnolet := Padr(JAR->JAR_ANOLET,TamSx3("JAR_ANOLET")[1])
endif

JCB->( dbSetOrder(2) )
if JCB->( dbSeek(xFilial("JCB")+cCodFin) ) 
      cAnoCal := Padr(JCB->JCB_ANOLET,TamSx3("JCB_ANOLET")[1])
endif

if cAnoCal # cAnolet 
   // Atenção # Ano Letivo do calendário Financeiro diferente do ano letivo do curso vigente !
   Aviso(STR0008, STR0011, {"OK"})
   lRet := .F.
endif 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se pode ser informado "2=Nao" de acordo com o campo JAR_COBMAT do periodo letivo do curso vigente. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lRet .And. M->JB5_MATPAG == "1" .And. Posicione( "JAR", 1, xFilial("JAR") + M->( JB5_CODCUR + JB5_PERLET ), "JAR_COBMAT" ) == "2"
	// Atenção ## Matricula não pode ser vinculada ao pagamento. ## Verifique se deve gerar a matricula para o curso vigente e período letivo informados.
	Aviso( STR0008, STR0009 + CRLF + STR0010, { "Ok" } )
	lRet := .F.
endif
	
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC510Cal   ³ Autor ³ Rafael Rodrigues         ³ Data ³ 26/07/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Alimenta o GetDados com o numero de linhas correspondente ao     ³±±
±±³          ³numero de parcelas do calendario selecionado.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A510Grava()   	    				    				       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA090	        										       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC510Cal()
local aColsNew	:= {}
local nPosParc	:= aScan( aHeader, {|x| Alltrim(x[2]) == "JB5_PARCEL"} )
local i 
Local cParc	:= "" 
Local nCont	:= 0 
Local cPc	:= ""

JCC->(dbSetOrder(4))
JCC->(dbSeek(xFilial("JCC")+M->JB5_CODFIN))

while !JCC->( eof() ) .and. JCC->JCC_FILIAL == xFilial("JCC") .and. JCC->JCC_CODFIN == M->JB5_CODFIN
	If JCC->JCC_PARCEL <> cParc
		cParc := JCC->JCC_PARCEL
		nCont++	  
		If len(aCols) >= nCont
			If aCols[nCont][nPosParc] <> cPc
		   		aAdd( aColsNew, Array(len(aHeader)+1) )
		 		cPc := aCols[nCont][nPosParc]
		 	Else
		 		cParc :=""
		 		Loop
		 	Endif 
		Else
		 	aAdd( aColsNew, Array(len(aHeader)+1) )
		 
		Endif
		if len(aCols) >= nCont
			aColsNew[len(aColsNew)] := aClone( aCols[nCont] )
		else
			for i := 1 to len( aHeader )
				aColsNew[len(aColsNew)][i] := JB5->( CriaVar( aHeader[i][2] ) )
			next i
			
			aColsNew[len(aColsNew)][len(aHeader)+1] := .F.
			aColsNew[len(aColsNew)][nPosParc] := JCC->JCC_PARCEL
		endif
	Endif
	
	JCC->(dbSkip())
	
end

if len( aColsNew ) == 0
	aAdd( aColsNew, Array(len(aHeader)+1) )
	
	for i := 1 to len( aHeader )
		aColsNew[len(aColsNew)][i] := JB5->( CriaVar( aHeader[i][2] ) )
	next i
	
	aColsNew[len(aColsNew)][len(aHeader)+1] := .F.
	aColsNew[len(aColsNew)][nPosParc] := "01"
endif


aCols := aClone( aColsNew )
n := 1
oGetDados:oBrowse:lDisablePaint := .F.
oGetDados:oBrowse:Refresh(.T.)

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA510Pes ³ Autor ³ Edney Souza           ³ Data ³ 15/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa personalizada de Candidato x Respostas            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA510Pes(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA130Pes                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA510Pes(cAlias,nReg,nOpc)
local nOpcA
local oDlg, oOrdem, oChave, oBtOk, oBtCan, oBtPar
local cOrdem
local cChave	:= Space(255)
local aOrdens	:= {}
local aBlocks	:= {}
local nOrder	:= 1

SIX->( dbSetOrder(1) )
SIX->( dbSeek(cAlias) )

while SIX->( !eof() .and. INDICE == cAlias )
	
	aAdd( aOrdens, Capital( SIXDescricao() ) )
	aAdd( aBlocks, &("{ || "+cAlias+"->(dbSetOrder("+Str(nOrder,2,0)+")), "+cAlias+"->(dbSeek(xFilial('"+cAlias+"')+Rtrim(cChave))) }") )
	
	nOrder++
	
	SIX->( dbSkip() )
end

aAdd( aOrdens, Capital( STR0007 ) )
aAdd( aBlocks, &("{ || "+cAlias+"->(dbSetOrder(1)), "+cAlias+"->(dbSeek(xFilial('"+cAlias+"')+Posicione('JAH',2,xFilial('JAH')+Rtrim(cChave),'JAH_CODIGO')))}") )

define msDialog oDlg title STR0001 from 00,00 TO 100,500 pixel

@ 005, 005 combobox oOrdem var cOrdem items aOrdens size 210,08 of oDlg pixel
@ 020, 005 msget oChave var cChave size 210,08 of oDlg pixel

define sButton oBtOk  from 05,218 type 1 action (nOpcA := 1, oDlg:End()) enable of oDlg pixel
define sButton oBtCan from 20,218 type 2 action (nOpcA := 0, oDlg:End()) enable of oDlg pixel
define sButton oBtPar from 35,218 type 5 when .F. of oDlg pixel

activate msdialog oDlg center

if nOpcA == 1
	
	for nOrder := 1 to len(aOrdens)
		if aOrdens[ nOrder ] == cOrdem
			Eval( aBlocks[ nOrder ] )
		endif
	next i
	
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Wilker Valladares   º Data ³ 10/Nov/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta SX3                                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CURSO VIGENTE X FINANCEIRO                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza o inicializador padrao dos campos bco/agenc/cta  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(2) )
if SX3->( dbSeek( "JB5_BANCO" ) ) .and. SX3->X3_RELACAO <> 'Posicione("JCB",2,xFilial("JCB")+JB5->JB5_CODFIN,"JCB_BANCO")'
	RecLock("SX3", .F.)
	SX3->X3_RELACAO := 'Posicione("JCB",2,xFilial("JCB")+JB5->JB5_CODFIN,"JCB_BANCO")'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JB5_AGENCI" ) ) .and. SX3->X3_RELACAO <> 'Posicione("JCB",2,xFilial("JCB")+JB5->JB5_CODFIN,"JCB_AGENCI")'
	RecLock("SX3", .F.)
	SX3->X3_RELACAO := 'Posicione("JCB",2,xFilial("JCB")+JB5->JB5_CODFIN,"JCB_AGENCI")'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JB5_NUMCON" ) ) .and. SX3->X3_RELACAO <> 'Posicione("JCB",2,xFilial("JCB")+JB5->JB5_CODFIN,"JCB_NUMCON")'
	RecLock("SX3", .F.)
	SX3->X3_RELACAO := 'Posicione("JCB",2,xFilial("JCB")+JB5->JB5_CODFIN,"JCB_NUMCON")'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JB5_PAGTO1" ) ) .and. SX3->X3_RELACAO <> 'Iif(GDFieldGet("JB5_TPPAG1",n)=="3",.T.,Iif(Val(M->JB5_PAGTO1) > 31, .F., .T.))'
	RecLock("SX3", .F.)
	SX3->X3_VALID := 'Iif(GDFieldGet("JB5_TPPAG1",n)=="3",.T.,Iif(Val(M->JB5_PAGTO1) > 31, .F., .T.))'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JB5_PAGTO2" ) ) .and. SX3->X3_RELACAO <> 'Iif(GDFieldGet("JB5_TPPAG2",n)=="3",.T.,Iif(Val(M->JB5_PAGTO2) > 31, .F., .T.))'
	RecLock("SX3", .F.)
	SX3->X3_VALID := 'Iif(GDFieldGet("JB5_TPPAG2",n)=="3",.T.,Iif(Val(M->JB5_PAGTO2) > 31, .F., .T.))'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JB5_PAGTO3" ) ) .and. SX3->X3_RELACAO <> 'Iif(GDFieldGet("JB5_TPPAG3",n)=="3",.T.,Iif(Val(M->JB5_PAGTO3) > 31, .F., .T.))'
	RecLock("SX3", .F.)
	SX3->X3_VALID := 'Iif(GDFieldGet("JB5_TPPAG3",n)=="3",.T.,Iif(Val(M->JB5_PAGTO3) > 31, .F., .T.))'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JB5_TPPAG1" ) ) .and. AllTrim( SX3->X3_CBOX ) <> '1=Corridos;2=Uteis;3=Antecipados;4=Mes Anterior'
	RecLock("SX3", .F.)
	SX3->X3_CBOX := '1=Corridos;2=Uteis;3=Antecipados;4=Mes Anterior'   
	SX3->X3_VALID := 'if(!Empty(GDFieldGet("JB5_PAGTO1")), Pertence("1234"), Vazio())'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JB5_TPPAG2" ) ) .and. AllTrim( SX3->X3_CBOX ) <> '1=Corridos;2=Uteis;3=Antecipados;4=Mes Anterior'
	RecLock("SX3", .F.)
	SX3->X3_CBOX := '1=Corridos;2=Uteis;3=Antecipados;4=Mes Anterior'
	SX3->X3_VALID := 'if(!Empty(GDFieldGet("JB5_PAGTO2")), Pertence("1234"), Vazio())'	
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JB5_TPPAG3" ) ) .and. AllTrim( SX3->X3_CBOX ) <> '1=Corridos;2=Uteis;3=Antecipados;4=Mes Anterior'
	RecLock("SX3", .F.)
	SX3->X3_CBOX := '1=Corridos;2=Uteis;3=Antecipados;4=Mes Anterior'
	SX3->X3_VALID := 'if(!Empty(GDFieldGet("JB5_PAGTO3")), Pertence("1234"), Vazio())'	
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JB5_CODFIN" ) ) .and. AllTrim( SX3->X3_F3 ) <> 'JCB001'
	RecLock("SX3", .F.)
	SX3->X3_F3 := 'JCB001'
	SX3->( msUnlock() )
endif

DbSelectArea("SXB")
DbSetOrder(1)

If SXB->(!dbSeek('JCB001101DB')) 
	RecLock("SXB", .T.)
    SXB->XB_ALIAS	:="JCB001"  
    SXB->XB_TIPO	:="1"
    SXB->XB_SEQ		:="01" 
    SXB->XB_COLUNA	:="DB"
    SXB->XB_DESCRI	:="C. Finan. c/ Filtro "
    SXB->XB_DESCSPA	:="C. Finan. c/ Filtro "
    SXB->XB_DESCENG	:="C. Finan. c/ Filtro "
    SXB->XB_CONTEM	:="JCB"  
	SXB->( msUnlock() )
Endif

If SXB->(!dbSeek('JCB00120102')) 
	RecLock("SXB", .T.)
    SXB->XB_ALIAS	:="JCB001"
    SXB->XB_TIPO	:="2"
    SXB->XB_SEQ		:="01" 
    SXB->XB_COLUNA	:="02"
    SXB->XB_DESCRI	:="Codigo"
    SXB->XB_DESCSPA	:="Codigo"
    SXB->XB_DESCENG	:="Code"
	SXB->( msUnlock() )
Endif

If SXB->(!dbSeek('JCB00120203')) 
	RecLock("SXB", .T.)
    SXB->XB_ALIAS	:="JCB001"
    SXB->XB_TIPO	:="2"
    SXB->XB_SEQ		:="02"
    SXB->XB_COLUNA	:="03"
    SXB->XB_DESCRI	:="Descricao"
    SXB->XB_DESCSPA	:="Descripcion"
    SXB->XB_DESCENG	:="Description"
	SXB->( msUnlock() )
Endif

If SXB->(!dbSeek('JCB00140101')) 
	RecLock("SXB", .T.)
    SXB->XB_ALIAS	:="JCB001"
    SXB->XB_TIPO	:="4"
    SXB->XB_SEQ		:="01" 
    SXB->XB_COLUNA	:="01"
    SXB->XB_DESCRI	:="Codigo Financeiro"
    SXB->XB_DESCSPA	:="Codigo"
    SXB->XB_DESCENG	:="Code"
    SXB->XB_CONTEM	:="JCB->JCB_CODFIN"  
	SXB->( msUnlock() )
Endif

If SXB->(!dbSeek('JCB00140102')) 
	RecLock("SXB", .T.)
    SXB->XB_ALIAS	:="JCB001"
    SXB->XB_TIPO	:="4"
    SXB->XB_SEQ		:="01" 
    SXB->XB_COLUNA	:="02"
    SXB->XB_DESCRI	:="Descricao"
    SXB->XB_DESCSPA	:="Descripcion"
    SXB->XB_DESCENG	:="Description"
    SXB->XB_CONTEM	:="JCB->JCB_DESC"  
	SXB->( msUnlock() )
Endif

If SXB->(!dbSeek('JCB00140103')) 
	RecLock("SXB", .T.)
    SXB->XB_ALIAS	:="JCB001"
    SXB->XB_TIPO	:="4"
    SXB->XB_SEQ		:="01" 
    SXB->XB_COLUNA	:="03"
    SXB->XB_DESCRI	:="Ano Letivo"
    SXB->XB_DESCSPA	:="Ano Lectivo"
    SXB->XB_DESCENG	:="School Year"
    SXB->XB_CONTEM	:="JCB->JCB_ANOLET"  
	SXB->( msUnlock() )
Endif

If SXB->(!dbSeek('JCB00140104')) 
	RecLock("SXB", .T.)
    SXB->XB_ALIAS	:="JCB001"
    SXB->XB_TIPO	:="4"
    SXB->XB_SEQ		:="01"
    SXB->XB_COLUNA	:="04"
    SXB->XB_DESCRI	:="Periodo Ano"
    SXB->XB_DESCSPA	:="Periodo Ano"
    SXB->XB_DESCENG	:="Year Period"
    SXB->XB_CONTEM	:="JCB->JCB_PERLET"  
	SXB->( msUnlock() )
Endif

If SXB->(!dbSeek('JCB00140201')) 
	RecLock("SXB", .T.)
    SXB->XB_ALIAS	:="JCB001"
    SXB->XB_TIPO	:="4"
    SXB->XB_SEQ		:="02"
    SXB->XB_COLUNA	:="01"
    SXB->XB_DESCRI	:="Codigo Financeiro"
    SXB->XB_DESCSPA	:="Codigo"
    SXB->XB_DESCENG	:="Codigo"
    SXB->XB_CONTEM	:="JCB->JCB_CODFIN"  
	SXB->( msUnlock() )
Endif

If SXB->(!dbSeek('JCB00140202')) 
	RecLock("SXB", .T.)
    SXB->XB_ALIAS	:="JCB001"
    SXB->XB_TIPO	:="4"
    SXB->XB_SEQ		:="02"
    SXB->XB_COLUNA	:="02"
    SXB->XB_DESCRI	:="Descricao"
    SXB->XB_DESCSPA	:="Descricao"
    SXB->XB_DESCENG	:="Descricao"
    SXB->XB_CONTEM	:="JCB->JCB_DESC"  
	SXB->( msUnlock() )
Endif

If SXB->(!dbSeek('JCB00140203')) 
	RecLock("SXB", .T.)
    SXB->XB_ALIAS	:="JCB001"
    SXB->XB_TIPO	:="4"
    SXB->XB_SEQ		:="02" 
    SXB->XB_COLUNA	:="03"
    SXB->XB_DESCRI	:="Ano Letivo"
    SXB->XB_DESCSPA	:="Ano Letivo"
    SXB->XB_DESCENG	:="Ano letivo"
    SXB->XB_CONTEM	:="JCB->JCB_ANOLET"  
	SXB->( msUnlock() )
Endif

If SXB->(!dbSeek('JCB00140204')) 
	RecLock("SXB", .T.)
    SXB->XB_ALIAS	:="JCB001"
    SXB->XB_TIPO	:="4"
    SXB->XB_SEQ		:="02" 
    SXB->XB_COLUNA	:="04"
    SXB->XB_DESCRI	:="Periodo Ano"
    SXB->XB_DESCSPA	:="Periodo Ano"
    SXB->XB_DESCENG	:="Periodo Ano"
    SXB->XB_CONTEM	:="JCB->JCB_PERLET"  
	SXB->( msUnlock() )
Endif

If SXB->(!dbSeek('JCB001501')) 
	RecLock("SXB", .T.)
    SXB->XB_ALIAS	:="JCB001"
    SXB->XB_TIPO	:="5"
    SXB->XB_SEQ		:="01"
    SXB->XB_COLUNA	:=""
    SXB->XB_CONTEM	:="JCB->JCB_CODFIN"  
	SXB->( msUnlock() )
Endif

If SXB->(!dbSeek('JCB001601')) 
	RecLock("SXB", .T.)
    SXB->XB_ALIAS	:="JCB001"
    SXB->XB_TIPO	:="6"
    SXB->XB_SEQ		:="01"
    SXB->XB_CONTEM	:='JCB->JCB_ANOLET == Posicione( "JAR", 1, xFilial( "JAR" )+M->JB5_CODCUR+M->JB5_PERLET+M->JB5_HABILI, "JAR_ANOLET" ) .AND. JCB->JCB_PERLET == Posicione( "JAR", 1, xFilial( "JAR" )+M->JB5_CODCUR+M->JB5_PERLET+M->JB5_HABILI, "JAR_PERIOD" )'
	SXB->( msUnlock() )
Endif

If SXB->(!dbSeek('JCB001801')) 
	RecLock("SXB", .T.)
    SXB->XB_ALIAS	:="JCB001"
    SXB->XB_TIPO	:="8"
    SXB->XB_SEQ		:="01"
    SXB->XB_CONTEM	:="ACA470SXB()"
	SXB->( msUnlock() )
Endif

Return                                                                         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDEF  º Autor ³Karen Honda         º Data ³05/05/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa menu funcional                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menus                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    4 - Altera o registro corrente                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aRotina 	:= 	{ 	{ STR0001, "ACA510Pes" , 0, 1},;		//"Pesquisar"
							{ STR0002, "ACA510Man", 0, 2},;			//"Visualizar"
							{ STR0003, "ACA510Man", 0, 4, 82}};	//"Alterar"


Return aRotina

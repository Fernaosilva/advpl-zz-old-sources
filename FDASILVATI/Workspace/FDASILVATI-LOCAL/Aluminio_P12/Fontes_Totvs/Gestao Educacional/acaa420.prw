#Include "Protheus.ch" 
#Include "ACAA420.ch"

Static nAula	:= 0

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA420  ³ Autor ³ Regiane R. Barreira   ³ Data ³ 10/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Apontamento do Conteudo Programatico Previsto  			  ³±±
±±³          ³                                                            ³±±
±±³          ³ Permite ao usuario informar o conteudo programatico 		  ³±±
±±³          ³ previsto para cada aula.									  ³±±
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
Function ACAA420()

Private aRotina   := MenuDef()      //Implementa menu funcional
Private cCadastro := STR0006		//"Apontamento do Conteudo Programatico Previsto"
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {} 
Private aPosObj   := {} 
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario

Private aMemos 	    := {{"JAZ_CODPRE", "JAZ_CPPREV" }}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o Dicionário de Dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()


AAdd( aObjects, {  50,  70, .T., .F. } )
AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACmBrowse( 6, 1,22,75,"JB3")

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA420Man ³ Autora³ Regiane R. Barreira   ³ Data ³ 10/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina permite a manutencao de Visualizacao, Inclusao,³±±
±±³          ³ Alteracao e Exclusao do Apontamento do Conteudo 			  ³±± 
±±³          ³ Programatico Previsto. 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA420Man(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA420                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA420Man(cAlias,nReg,nOpc)
Local cCampos		:= "JAZ_ITEM|JAZ_CPPREV"				// Auxiliar para criacao das colunas do aCols
Local cSeekWhile    := ""
Local nOpca			:= 0  								// Recebe o valor de saida da DIALOG - Quando "1" 
Local lDup			:= nOpc == 6
Local i             := 0
Local nY            := 0
Local nA            := 0
Local aButtons      := {}
Local lJEF			:= .F.
private aCpoEnc		:= {}
Private aMemos 	    := {{"JAZ_CODPRE", "JAZ_CPPREV" }}

Private aTela[0][0]
Private aGets[0]
Private aHeader[0]
Private oDlg
Private oGetd

Private aCposJEF  
Private lCriaTela := .T.
Private aMatPrev  := {}

if nOpc == 6
	nOpc := 3
endif

SX3->( dbSetOrder( 1 ) )                          
lJEF := SX3->( dbSeek( "JEF" ) )

If lJEF
	aCposJEF := aClone( ApBuildHeader( "JEF" ) )
	AAdd(aButtons,{ "EDIT" , {|| AC420Mat(nOpc)} , "Conteúdo x Materiais Previstos" , "Materiais" })
EndIf	

if nOpc == 4 .Or. nOpc == 5
	if ! ACNivSec( JB3->JB3_CURSO )
		Return( NIL )
	endif	
endif	

aCols	:= {}
aHeader	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis de memoria do Header do Apontamento do Conteudo Programatico - (JAT)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(1) )
SX3->( dbSeek("JAZ") )

while !SX3->( eof() ) .and. SX3->X3_ARQUIVO == "JAZ"

	if X3Uso( SX3->X3_USADO ) .and. SX3->X3_NIVEL <= cNivel
		if Alltrim(SX3->X3_CAMPO)$cCampos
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

SX3->( dbSetOrder(1) )
SX3->( dbSeek("JB3") )

while !SX3->( eof() ) .and. SX3->X3_ARQUIVO == "JB3"

	if X3Uso( SX3->X3_USADO ) .and. SX3->X3_NIVEL <= cNivel
		aAdd( aCpoEnc, Alltrim(SX3->X3_CAMPO) )
	endif

	SX3->( dbSkip() )
end

JAZ->( dbSetOrder(1) )	// JAZ_FILIAL+JAZ_CURSO+JAZ_VERSAO+JAZ_PERLET+JAZ_ITEM

if nOpc <> 3 .or. lDup

	for i := 1 to len(aCpoEnc)
		if Posicione("SX3",2,aCpoEnc[i],"X3_CONTEXT") != "V"
			&("M->"+aCpoEnc[i]) := JB3->( FieldGet( FieldPos( aCpoEnc[i] ) ) )
		else
			&("M->"+aCpoEnc[i]) := JB3->( CriaVar( aCpoEnc[i] ) )
		endif
	next i

	JAZ->( dbSeek(xFilial("JAZ")+JB3->JB3_CURSO+JB3->JB3_VERSAO+JB3->JB3_PERLET+JB3->JB3_HABILI+JB3->JB3_ANO+JB3->JB3_PERIOD+JB3->JB3_CODDIS) )
	
	while !JAZ->( eof() ) .and. JAZ->JAZ_FILIAL+JAZ->JAZ_CURSO+JAZ->JAZ_VERSAO+JAZ->JAZ_PERLET+JAZ->JAZ_HABILI+JAZ->JAZ_ANO+JAZ->JAZ_PERIOD+JAZ->JAZ_CODDIS == xFilial("JAZ")+M->JB3_CURSO+M->JB3_VERSAO+M->JB3_PERLET+M->JB3_HABILI+M->JB3_ANO+M->JB3_PERIOD+M->JB3_CODDIS

		aAdd( aCols, Array(len(aHeader)+1) )

		for i := 1 to len( aHeader )
			if aHeader[i][10] <> "V"
				aCols[len(aCols)][i] := JAZ->( FieldGet( FieldPos( aHeader[i][2] ) ) )
			else
				aCols[len(aCols)][i] := JAZ->( CriaVar( aHeader[i][2] ) )
			endif
		next i

		aCols[len(aCols)][len(aHeader)+1] := .F.
	
		JAZ->( dbSkip() )
	
	end
                          
	If lJEF

		aMatPrev := {}             
		dbSelectArea( "JEF" )
		dbSetOrder( 1 )
	
		For i := 1 to Len( aCols )
	
			If dbSeek( cSeekWhile := xFilial( "JEF" )+M->JB3_CURSO+M->JB3_VERSAO+M->JB3_PERLET+M->JB3_HABILI+M->JB3_CODDIS+aCols[i][GdFieldPos("JAZ_ITEM")] )
				AAdd( aMatPrev, Array(7) )
				aMatPrev[Len(aMatPrev)][1] := M->JB3_CURSO
				aMatPrev[Len(aMatPrev)][2] := M->JB3_VERSAO
				aMatPrev[Len(aMatPrev)][3] := M->JB3_PERLET
				aMatPrev[Len(aMatPrev)][4] := M->JB3_HABILI
				aMatPrev[Len(aMatPrev)][5] := M->JB3_CODDIS
				aMatPrev[Len(aMatPrev)][6] := aCols[i][GdFieldPos("JAZ_ITEM")]
				aMatPrev[Len(aMatPrev)][7] := {}
				
				While !Eof() .And. cSeekWhile == JEF_FILIAL+JEF_CURSO+JEF_VERSAO+JEF_PERLET+JEF_HABILI+JEF_CODDIS+JEF_AULA
					AAdd(aMatPrev[Len(aMatPrev),7],Array(Len(aCposJEF)+1))
					For nY := 1 to Len( aCposJEF )
						aMatPrev[Len(aMatPrev),7,Len(aMatPrev[Len(aMatPrev),7]),nY] := FieldGet(FieldPos(aCposJEF[nY][2]))
					Next nY
					aMatPrev[Len(aMatPrev),7,Len(aMatPrev[Len(aMatPrev),7]),Len(aCposJEF)+1] := .F.
					
					dbSkip()
				End
			EndIf		
		Next i	
    
    EndIf
    
else

	for i := 1 to len(aCpoEnc)
		&("M->"+aCpoEnc[i]) := JB3->( CriaVar( aCpoEnc[i] ) )
	next i

endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para campos Memos Virtuais.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("aMemos") == "A"
	For nA := 1 To Len(aMemos)
		cMemo := aMemos[nA][2]
		If ExistIni(cMemo)
			&cMemo := InitPad(SX3->X3_RELACAO)
		Else
			&cMemo := ""
		EndIf
	Next nA
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o aCols  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if len(aCols) == 0

	aAdd( aCols, Array( Len( aHeader ) + 1 ) )
	                                  
	for i := 1 to len( aHeader )
		If alltrim( aHeader[i,2] ) == "JAZ_ITEM"
			aCols[1][i] := StrZero( 1, TamSX3("JAZ_ITEM")[1], 0 )
		Else
			aCols[1][i] := JAZ->( CriaVar( aHeader[i,2] ) )
		EndIf

	next i

	aCols[1][len(aHeader)+1] := .F.

endif

lCriaTela := .F.

if nOpc == 5	// Exclusao

	if !A420VldDel()
		Return nil
	endif

elseif lDup
	M->JB3_CURSO	:= CriaVar( "JB3_CURSO" )
	M->JB3_VERSAO	:= CriaVar( "JB3_VERSAO" )
	M->JB3_PERLET	:= CriaVar( "JB3_PERLET" )
	M->JB3_ANO		:= CriaVar( "JB3_ANO" )
	M->JB3_PERIOD	:= CriaVar( "JB3_PERIOD" )
	M->JB3_CODDIS	:= CriaVar( "JB3_CODDIS" )
endif

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	oEnchoice:= MsMGet():New("JB3", nReg, nOpc,,,, aCpoEnc, aPosObj[1], , , , , , ,,.T. ) 

	oGetd	:= MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,,,"+JAZ_ITEM",.T.,,,,500,,,,"A420VldDel")

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(!Str(nOpc,1,0)$"34" .or. ( Obrigatorio(aGets,aTela) .and. Ac420TudOk() .and. oGetd:TudoOk() ),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,aButtons) 

IF ( nOpcA == 1 ) .and. ( nOpc # 2 )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua gravacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACA420Grava(nOpc)

Endif

dbSelectArea(cAlias)

Return(Nil)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA420Grava³ Autor ³ Regiane R. Barreira   ³ Data ³ 10/01/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao ou exclui dados referentes ao cadastro de     ³±±
±±³          ³Itens do Apontamento do Conteudo Programatico (JAU) 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA420Grava(nOpc)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc = 3-Inclusao,4-Alteracao,5-Exclusao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA420                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA420Grava(nOpc)
local i, j, k	:= 0
local nCont		:= 0
local nLenCols	:= 0      
local lAchou    := .T.                     
local lJEF		:= .F.		// Indica se existe a tabela JEF
        
SX3->( dbSetOrder( 1 ) )                      
lJEF := SX3->( dbSeek( "JEF" ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procede inclusao, alteracao ou exclusao do Header do Apontamento do Conteudo Programatico ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction

JB3->( dbSetOrder(1) ) //JB3_FILIAL+JB3_CURSO+JB3_VERSAO+JB3_PERLET+JB3_HABILI+JB3_ANO+JB3_PERIOD+JB3_CODDIS                                                                             
lAchou := JB3->( dbSeek(xFilial("JB3")+M->JB3_CURSO+M->JB3_VERSAO+M->JB3_PERLET+M->JB3_HABILI+M->JB3_ANO+M->JB3_PERIOD+M->JB3_CODDIS) )

if nOpc # 5

	if nOpc == 3 .or. ! lAchou
		JB3->( RecLock("JB3", .T.) )
	else
		JB3->( RecLock("JB3", .F.) )
	endif		    
	
	JB3->JB3_FILIAL	:= xFilial("JB3")
	
	for j := 1 to len( aCpoEnc )
		if JB3->(FieldPos(aCpoEnc[j])) > 0
			JB3->( FieldPut( FieldPos(aCpoEnc[j]), &("M->"+aCpoEnc[j]) ) )
		endif
	next j

	JB3->( msUnlock() )

endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza dados referentes aos Itens do Apontamento do Conteudo Programatico³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLenCols := Len( aCols )

JAZ->( dbSetOrder(1) )

for i := 1 to nLenCols
	
	nCont += if( GDDeleted(i), 0, 1 )	// Contador de itens, independente dos deletados...
	
	If JAZ->(dbSeek(xFilial("JAZ")+M->JB3_CURSO+M->JB3_VERSAO+M->JB3_PERLET+M->JB3_HABILI+M->JB3_ANO+M->JB3_PERIOD+M->JB3_CODDIS+GDFieldGet("JAZ_ITEM", i)))

		JAZ->( RecLock("JAZ",.F.) )
   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nOpc == 5) .or. GDDeleted( i )

			JAZ->( dbDelete() )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exclui campos memos virtuais³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MSMM(JAZ->JAZ_CODPRE,,,,2)

		Else

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando Alteracao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JAZ->JAZ_ITEM	:= StrZero( nCont, TamSX3("JAZ_ITEM")[1] )
			JAZ->JAZ_CURSO	:= M->JB3_CURSO
			JAZ->JAZ_VERSAO	:= M->JB3_VERSAO
			JAZ->JAZ_PERLET	:= M->JB3_PERLET
			JAZ->JAZ_HABILI	:= M->JB3_HABILI
			JAZ->JAZ_ANO	:= M->JB3_ANO
			JAZ->JAZ_PERIOD	:= M->JB3_PERIOD
			JAZ->JAZ_CODDIS	:= M->JB3_CODDIS
			
			MSMM(JAZ->JAZ_CODPRE,80,,GDFieldGet("JAZ_CPPREV", i ),1,,,"JAZ","JAZ_CODPRE") 
			
		EndIf
		
		JAZ->( msUnlock() )

	Else
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclui se a linha do aCols nao estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !GDDeleted( i )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclusao de registros e atualizacao de campos chave  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JAZ->( RecLock("JAZ",.T.) )
	
			JAZ->JAZ_FILIAL	:= xFilial("JAZ")
			JAZ->JAZ_ITEM	:= StrZero( nCont, TamSX3("JAZ_ITEM")[1] )
			JAZ->JAZ_CURSO	:= M->JB3_CURSO
			JAZ->JAZ_VERSAO	:= M->JB3_VERSAO
			JAZ->JAZ_PERLET	:= M->JB3_PERLET
			JAZ->JAZ_HABILI	:= M->JB3_HABILI
			JAZ->JAZ_ANO	:= M->JB3_ANO
			JAZ->JAZ_PERIOD	:= M->JB3_PERIOD
			JAZ->JAZ_CODDIS	:= M->JB3_CODDIS

			MSMM(JAZ->JAZ_CODPRE,80,,GDFieldGet("JAZ_CPPREV", i ),1,,,"JAZ","JAZ_CODPRE") 

			JAZ->( msUnlock() )
			
		EndIf
	EndIf
	
next i

If lJEF

	dbSelectArea( "JEF" )                       
	dbSetOrder( 1 )
	If !Empty( aMatPrev )
		For i := 1 to Len( aMatPrev )
			For j := 1 to Len( aMatPrev[i][7] )
				If aTail(aMatPrev[i][7][j]) .Or. nOpc == 5
					If dbSeek( xFilial( "JEF" )+aMatPrev[i][1]+aMatPrev[i][2]+aMatPrev[i][3]+aMatPrev[i][4]+aMatPrev[i][5]+aMatPrev[i][6]+aMatPrev[i][7][j][GDFieldPos("JEF_ITEM",aCposJEF)] )
						RecLock( "JEF", .F. )
						dbDelete()
						MsUnlock()
					EndIf
				Else
					dbSeek( xFilial( "JEF" )+aMatPrev[i][1]+aMatPrev[i][2]+aMatPrev[i][3]+aMatPrev[i][4]+aMatPrev[i][5]+aMatPrev[i][6]+aMatPrev[i][7][j][GDFieldPos("JEF_ITEM",aCposJEF)] )
					RecLock( "JEF", !Found() )
					
					JEF_FILIAL := cFilial
					JEF_CURSO  := aMatPrev[i][1]
					JEF_VERSAO := aMatPrev[i][2]
					JEF_PERLET := aMatPrev[i][3]
					JEF_HABILI := aMatPrev[i][4]
					JEF_CODDIS := aMatPrev[i][5]
					JEF_AULA   := aMatPrev[i][6]
					
					For k := 1 To Len(aCposJEF)
						FieldPut(FieldPos(aCposJEF[k][2]),aMatPrev[i][7][j][k])
					Next k
					
					MsUnlock()
				EndIf
			Next j
		Next i
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exclui o header (JB3) apos a exclusao dos itens (JAZ) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpc == 5
	JB3->( RecLock("JB3", .F.) )
	JB3->( dbDelete() )
	JB3->( msUnlock() )
endif

End Transaction

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A420VldDel  ³ Autor ³ Marcos Cesar        ³ Data ³ 26/05/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a exclusao do registro no aCols pode ser realiza-³±±
±±³          ³ da.                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A420VldDel()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa420                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A420VldDel()
local lRet		:= .T.
local aVigentes	:= {}
local i         := 0

JAR->( dbSetOrder(1) )
JAH->( dbSetOrder(4) )

JAH->( dbSeek(xFilial("JAH")+M->JB3_CURSO+M->JB3_VERSAO) )
while JAH->( !eof() .and. JAH_FILIAL+JAH_CURSO+JAH_VERSAO == xFilial("JAH")+M->JB3_CURSO+M->JB3_VERSAO )

	JAR->( dbSeek( xFilial("JAR")+JAH->JAH_CODIGO+M->JB3_PERLET+M->JB3_HABILI ) )
	if JAR->JAR_ANOLET <> M->JB3_ANO .or. JAR->JAR_PERIOD <> M->JB3_PERIOD
		JAH->( dbSkip() )
		loop
	endif

	if JAH->JAH_STATUS == "1" .and. aScan( aVigentes, JAH->JAH_CODIGO ) == 0
		aAdd( aVigentes, JAH->JAH_CODIGO )
	endif
	
	JAH->( dbSkip() )
end

JAU->( dbSetOrder(1) )	// JAU_FILIAL+JAU_CODCUR+JAU_PERLET+JAU_CODDIS+JAU_TURMA+JAU_ITEM+JAU_DATA
for i := 1 to len( aVigentes )
	lRet := lRet .and. !JAU->( dbSeek( xFilial("JAU")+aVigentes[i]+M->JB3_PERLET+M->JB3_HABILI+M->JB3_CODDIS ) )
next i

if !lRet
	Aviso( STR0009, STR0010, {"Ok"} )
endif

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac420SXB01  ³ Autor ³ Rafael Rodrigues    ³ Data ³ 07/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza o filtro da consulta SXB J20, para selecao dos cursos³±±
±±³          ³ corretos.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac420SXB01()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional - Consulta J20 do SXB.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac420SXB01()
local lRet	:= .F.

JAH->( dbSetOrder(4) ) // Curso + Versao

lRet := !FunName()$"ACAA420" .or. JAH->( dbSeek(xFilial("JAH")+JAF->JAF_COD+JAF->JAF_VERSAO) .and. JAH_STATUS == "1" )

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac420SXB02  ³ Autor ³ Rafael Rodrigues    ³ Data ³ 08/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza o filtro da consulta SXB J16, para selecao das       ³±±
±±³          ³ disciplinas.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac420SXB02()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional - Consulta J16 do SXB.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac420SXB02()
local lRet	:= .T.

if FunName() == "ACAA420"
	JAY->( dbSetOrder(1) ) // JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_CODDIS
	lRet := JAY->( dbSeek(xFilial("JAY")+M->JB3_CURSO+M->JB3_VERSAO+M->JB3_PERLET+M->JB3_HABILI+JAE->JAE_CODIGO) )
elseif FunName() == "ACAA120"
	lRet := JAE->JAE_APLICA == "2"
endif

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac420Curso  ³ Autor ³ Rafael Rodrigues    ³ Data ³ 07/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a digitacao do curso.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac420Curso()
local lRet	:= .T.

if !Empty(M->JB3_VERSAO)
	
	JAH->( dbSetOrder(4) ) // Curso + Versao
	JAH->( dbSeek(xFilial("JAH")+M->JB3_CURSO+M->JB3_VERSAO) )
	lRet := .F.
	while !lRet .and. JAH->( !eof() .and. JAH_FILIAL+JAH_CURSO+JAH_VERSAO == xFilial("JAH")+M->JB3_CURSO+M->JB3_VERSAO )
		lRet := JAH->JAH_STATUS == "1"
		JAH->( dbSkip() )
	end

	if !lRet
		Aviso( STR0009, STR0011, {"Ok"})
	endif

endif

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac420Per    ³ Autor ³ Rafael Rodrigues    ³ Data ³ 07/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a digitacao dos periodos.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac420Per( cVar )
local lRet		:= .F.
local aVigentes	:= {}
local i         := 0

default cVar := ReadVar()

if Empty(M->JB3_CURSO) .or. Empty(M->JB3_VERSAO)

	Aviso( STR0009, STR0012, {"Ok"})

elseif Empty(M->JB3_PERLET) .and. !cVar$"M->JB3_PERLET/M->JB3_HABILI"

	Aviso( STR0009, STR0013, {"Ok"})
	
elseif Empty(M->JB3_ANO) .and. !cVar$"M->JB3_ANO/M->JB3_PERLET/M->JB3_HABILI"

	Aviso( STR0009, STR0014, {"Ok"})

elseif cVar == "M->JB3_PERLET" .Or. (cVar == "M->JB3_HABILI" .And. !Empty(M->JB3_PERLET))
	
	JAH->( dbSetOrder(4) )
	JAH->( dbSeek(xFilial("JAH")+M->JB3_CURSO+M->JB3_VERSAO) )
	while JAH->( !eof() .and. JAH_FILIAL+JAH_CURSO+JAH_VERSAO == xFilial("JAH")+M->JB3_CURSO+M->JB3_VERSAO )
		if JAH->JAH_STATUS == "1" .and. aScan( aVigentes, JAH->JAH_CODIGO ) == 0
			aAdd( aVigentes, JAH->JAH_CODIGO )
		endif
		
		JAH->( dbSkip() )
	end

	JAR->( dbSetOrder(1) ) // Codigo + PerLet
	for i := 1 to len( aVigentes )
		lRet := lRet .or. JAR->( dbSeek(xFilial("JAH")+aVigentes[i]+M->JB3_PERLET + If( Empty(M->JB3_HABILI),"", M->JB3_HABILI ) ) )
	next i

	if !lRet
		Aviso( STR0009, STR0015, {"Ok"})
	endif

elseif cVar == "M->JB3_HABILI" .And. Empty(M->JB3_PERLET)
	lRet := .T.

elseif cVar == "M->JB3_ANO"
	
	JAH->( dbSetOrder(4) )
	JAH->( dbSeek(xFilial("JAH")+M->JB3_CURSO+M->JB3_VERSAO) )
	while JAH->( !eof() .and. JAH_FILIAL+JAH_CURSO+JAH_VERSAO == xFilial("JAH")+M->JB3_CURSO+M->JB3_VERSAO )
		if JAH->JAH_STATUS == "1" .and. aScan( aVigentes, JAH->JAH_CODIGO ) == 0
			aAdd( aVigentes, JAH->JAH_CODIGO )
		endif
		
		JAH->( dbSkip() )
	end

	JAR->( dbSetOrder(1) ) // Codigo + PerLet
	for i := 1 to len( aVigentes )
		lRet := lRet .or. JAR->( dbSeek(xFilial("JAR")+aVigentes[i]+M->JB3_PERLET+M->JB3_HABILI) .and. JAR_ANOLET == M->JB3_ANO )
	next i

	if !lRet
		Aviso( STR0009, STR0016, {"Ok"})
	endif

elseif cVar == "M->JB3_PERIOD"

	JAH->( dbSetOrder(4) )
	JAH->( dbSeek(xFilial("JAH")+M->JB3_CURSO+M->JB3_VERSAO) )
	while JAH->( !eof() .and. JAH_FILIAL+JAH_CURSO+JAH_VERSAO == xFilial("JAH")+M->JB3_CURSO+M->JB3_VERSAO )
		if JAH->JAH_STATUS == "1" .and. aScan( aVigentes, JAH->JAH_CODIGO ) == 0
			aAdd( aVigentes, JAH->JAH_CODIGO )
		endif
		
		JAH->( dbSkip() )
	end

	JAR->( dbSetOrder(1) ) // Codigo + PerLet
	for i := 1 to len( aVigentes )
		lRet := lRet .or. JAR->( dbSeek(xFilial("JAH")+aVigentes[i]+M->JB3_PERLET+M->JB3_HABILI) .and. JAR_ANOLET == M->JB3_ANO .and. JAR_PERIOD == M->JB3_PERIOD)
	next i

	if !lRet
		Aviso( STR0009, STR0017, {"Ok"})
	endif

endif

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac420Dis    ³ Autor ³ Rafael Rodrigues    ³ Data ³ 08/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a digitacao da disciplina.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac420Dis()
local lRet		:= .F.

if Empty(M->JB3_CURSO) .or. Empty(M->JB3_VERSAO)

	Aviso( STR0009, STR0018, {"Ok"})

elseif Empty(M->JB3_PERLET) .or. Empty(M->JB3_ANO) .or. Empty(M->JB3_PERIOD)

	Aviso( STR0009, STR0019, {"Ok"})
	
else

	JAY->( dbSetOrder(1) ) // JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_CODDIS

	lRet := JAY->( dbSeek(xFilial("JAY")+M->JB3_CURSO+M->JB3_VERSAO+M->JB3_PERLET+M->JB3_HABILI+M->JB3_CODDIS) )

	if !lRet
		Aviso( STR0009, STR0025, {"Ok"})
		Return .F.
	endif
	
	
endif	

Return ExistChav("JB3",M->(JB3_CURSO+JB3_VERSAO+JB3_PERLET+JB3_HABILI+JB3_ANO+JB3_PERIOD+JB3_CODDIS)) .And.;
	   FreeForUse("JB3",M->(JB3_CURSO+JB3_VERSAO+JB3_PERLET+JB3_HABILI+JB3_ANO+JB3_PERIOD+JB3_CODDIS))

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac420TudOk  ³ Autor ³ Rafael Rodrigues    ³ Data ³ 08/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida toda a tela.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac420TudOk()
local lRet := .T.

lRet := lRet .and. Ac420Curso()
lRet := lRet .and. Ac420Per("M->JB3_PERLET")
lRet := lRet .and. Ac420Per("M->JB3_ANO")
lRet := lRet .and. Ac420Per("M->JB3_PERIOD")
lRet := lRet .and. Ac420Dis()

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Aca420Apl   ³ Autor ³ Rafael Rodrigues    ³ Data ³ 08/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aplica o conteudo programatico previsto para os cursos       ³±±
±±³          ³ vigentes existentes.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca420Apl(cAlias,nReg,nOpc)
local aSays     := {}
local aButtons  := {}
local nOpca     := 0
local cCadastro := STR0020

Pergunte("ACA420", .F.)

aAdd(aSays, STR0021 )
aAdd(aSays, STR0022 )

aAdd(aButtons, { 5,.T.,{|| Pergunte("ACA420", .T.) }} )
aAdd(aButtons, { 1,.T.,{|| nOpca:= 1, Iif( MsgYesNo( STR0023,STR0024), FechaBatch(), nOpca:=0 ) }} )
aAdd(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )
	
	If nOpca == 1
		Begin Transaction
		Processa( {|| Ac420Aplic()} )
		End Transaction
	EndIf
	
	Return .T.
	
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Aca420Aplic ³ Autor ³ Rafael Rodrigues    ³ Data ³ 08/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aplica o conteudo programatico previsto para os cursos       ³±±
±±³          ³ vigentes existentes.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±³   DATA   ³ Programador   ³Manutencao Efetuada                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 10/01/07 ³THIAGO VOLPIX  ³ TRATAMENTO PARA GRAVAÇÃO DO CODIGO DO PROF.  ³±±
±±³ CONFORME AULA MINISTRADA POR GRADE DIARIA OU SEMANAL.                   ³±±
±±³ TRATAMENTO DA DATA DE INICIO DA DISCIPLINA OU DA AULA, POIS A MESMA     ³±±
±±³ ESTAVA VINCULADA A VIGENCIA DO CURSO (JAR_DATA1) E (JAR_DATA2).         ³±±
±±³ TRATAMENTO DO N. DE AULA X N. DO CONTEUDO PROGRAMÁTICO. POIS O SISTEMA  ³±±
±±³ ESTAVA GERANDO AULAS A MAIS CONFORME QUANTIDADE DO CONTEUDO PROGRAMATICO³±±
±±³ GRAVAÇÃO DO CÓDIGO DO PROFESSOR.                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Ac420Aplic()
local dAula
local aDayOff
local aAulas
local i
local cSeekWhile
local lJEF			:= .F.		// Indica se existe a tabela JEF
local lDiaOk		:= .F.

//-- veririca se existe subturma para validacao
local lSubTurma := (JBL->( FieldPos( "JBL_SUBTUR" ) ) > 0) .And. (Type("mv_par06") <> "U") .And. !Empty(mv_par06)
local lSubTurVal := .F.
local aAulaPer	:= {}
local nAulaLanc	:= 0
local aAreaJBL	:= {}
local aAreaJD2	:= {}
local cMatprf	:= ''
local cSubtur   := ""

SX3->( dbSetOrder( 1 ) )
lJEF := SX3->( dbSeek( "JEF" ) )

ProcRegua( JAZ->(RecCount()) )

mv_par04 := if( mv_par03 == 1, mv_par04, "")
mv_par05 := if( mv_par03 == 1, mv_par05, "")

JAH->( dbSetOrder(4) )	// Filial + Curso + Versao
JAR->( dbSetOrder(1) )	// Filial + Curso Vigente + Periodo Letivo
JAT->( dbSetOrder(1) )	//
JAU->( dbSetOrder(1) )	//
JAZ->( dbSetOrder(1) )	// JAZ_FILIAL+JAZ_CURSO+JAZ_VERSAO+JAZ_PERLET+JAZ_ANO+JAZ_PERIOD+JAZ_CODDIS+JAZ_ITEM
JB3->( dbSetOrder(2) )	// JB3_FILIAL+JB3_ANO+JB3_PERIOD+JB3_CURSO+JB3_VERSAO+JB3_PERLET+JB3_CODDIS
JBL->( dbSetOrder(4) )	// JBL_FILIAL+JBL_CODDIS+JBL_CODCUR+JBL_PERLET+JBL_TURMA
JBV->( dbSetOrder(1) )	// JBV_FILIAL+JBV_COD+JBV_ITEM

JB3->( dbSeek(xFilial("JB3")+mv_par01+mv_par02+mv_par04+mv_par05, .T.) )

while JB3->( !eof() .and. JB3_FILIAL+JB3_ANO+JB3_PERIOD == xFilial("JB3")+mv_par01+mv_par02 )
	
	// Finaliza o laco para ativacao de curso especifico.
	if mv_par03 == 1 .and. JB3->JB3_CURSO+JB3->JB3_VERSAO <> mv_par04+mv_par05
		exit
	endif
	
	IncProc(STR0026) //"Procurando cursos..."
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Percorre os cursos vigentes ativos para o curso e versao em uso.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAH->( dbSetOrder(4) )
	JAH->( dbSeek(xFilial("JAH")+JB3->JB3_CURSO+JB3->JB3_VERSAO) )
	
	while JAH->( !eof() .and. JAH_FILIAL+JAH_CURSO+JAH_VERSAO == xFilial("JAH")+JB3->JB3_CURSO+JB3->JB3_VERSAO )
		
		IncProc(STR0027) //"Analisando cursos vigentes..."
		
		if JAH->JAH_STATUS != "1"
			
			JAH->( dbSkip() )
			loop
			
		endif
		
		JAR->( dbSetOrder(1) )
		JAR->( dbSeek(xFilial("JAR")+JAH->JAH_CODIGO+JB3->JB3_PERLET+JB3->JB3_HABILI) )
		if JAR->JAR_ANOLET <> JB3->JB3_ANO .or. JAR->JAR_PERIOD <> JB3->JB3_PERIOD
			
			JAH->( dbSkip() )
			loop
			
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta array aDayOut com os feriados do calendario academico em uso.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBV->( dbSetOrder(1) )
		JBV->( dbSeek(xFilial("JBV")+JAR->JAR_CALACA) )
		
		aDayOff := {}
		
		while JBV->( !eof() .and. JBV_FILIAL+JBV_COD == xFilial("JBV")+JAR->JAR_CALACA )
			
			IncProc(STR0028) //"Analisando feriados do calendário acadêmico..."
			
			aAdd( aDayOff, { JBV->JBV_DTINI, JBV->JBV_DTFIM } )
			JBV->( dbSkip() )
			
		end
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Percorre a grade de aulas do curso vigente em uso.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBL->( dbSetOrder(4) )
		JBL->( dbSeek(xFilial("JBL")+JB3->JB3_CODDIS+JAH->JAH_CODIGO+JB3->JB3_PERLET+JB3->JB3_HABILI) )
		
		aAulas	:= {}
		
		while JBL->( !eof() .and. JBL_FILIAL+JBL_CODDIS+JBL_CODCUR+JBL_PERLET+JBL->JBL_HABILI == xFilial("JBL")+JB3->JB3_CODDIS+JAH->JAH_CODIGO+JB3->JB3_PERLET+JB3->JB3_HABILI )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Busca somente a Subturma escolhida³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if lSubTurma .And. !Empty(JBL->JBL_SUBTUR) .And. JBL->JBL_SUBTUR != mv_par06
				JBL->( dbSkip() )
				Loop
			endif
			
			IncProc(STR0029) //"Analisando as aulas da grade..."
			
			if aScan( aAulas, {|x| x[1] == JBL->JBL_TURMA} ) == 0
				aAdd( aAulas, {JBL->JBL_TURMA, { Val(JBL->JBL_DIASEM) } } )
			else
				aAdd( aAulas[aScan( aAulas, {|x| x[1] == JBL->JBL_TURMA} )][2]	, Val(JBL->JBL_DIASEM) )
			endif
			
			If lSubturma
				cSubtur := JBL->JBL_SUBTUR
			EndIf	
			
			JBL->( dbSkip() )
		end
		
		for i := 1 to len( aAulas )
			
			// Retorna a data de Inicio da Disciplina
			dAula 		:= AC420DTINI(JAH->JAH_CODIGO, JB3->JB3_PERLET, JB3->JB3_HABILI, aAulas[i][1] , JB3->JB3_CODDIS, JB3->JB3_CURSO, JB3->JB3_VERSAO,cSubtur)
			// Retorna no N. de Aulas P/ Conteúdo Programatico
			aAulaPer	:= AC420NAulP(JAH->JAH_CODIGO, JB3->JB3_PERLET, JB3->JB3_HABILI, aAulas[i][1] , JB3->JB3_CODDIS, JB3->JB3_CURSO, JB3->JB3_VERSAO,cSubtur)
			nAulaLanc	:= 0
			
			JD2->(dbSetOrder(1))
			JD2->(dbSeek(xFilial("JD2")+JAH->JAH_CODIGO+JB3->JB3_PERLET+JB3->JB3_HABILI))
			
			JAZ->( dbSetOrder(1) )
			JAZ->( dbSeek(xFilial("JAZ")+JB3->JB3_CURSO+JB3->JB3_VERSAO+JB3->JB3_PERLET+JB3->JB3_HABILI+JB3->JB3_ANO+JB3->JB3_PERIOD+JB3->JB3_CODDIS) )
			while JAZ->( !eof() .and. JAZ_FILIAL+JAZ_CURSO+JAZ_VERSAO+JAZ_PERLET+JAZ_HABILI+JAZ_ANO+JAZ_PERIOD+JAZ_CODDIS == xFilial("JAZ")+JB3->JB3_CURSO+JB3->JB3_VERSAO+JB3->JB3_PERLET+JB3->JB3_HABILI+JB3->JB3_ANO+JB3->JB3_PERIOD+JB3->JB3_CODDIS )
				
				IncProc(STR0030) //"Calculando data da aula..."
				
				dAula 	:= ProxAula( dAula, aAulas[i][2], aDayOff )
				nAulaLanc++
				lDiaOk	:= .T.
				
				If Len(aAulaPer) >= nAulaLanc
					
					If aScan( aAulaPer, {|x| x[1] == dAula } ) > 0
						lDiaOk	:= .T.
					Else
						
						While .T.
							
							// Caso Localizou a Data Certa Ou a Data da Aula Tenha sido Ultrapassada pela Vigência do Curso
							If aScan( aAulaPer, {|x| x[1] == dAula } ) > 0
								Exit
							ElseIf dAula > JAR->JAR_DATA2
								lDiaOk	:= .F.
								Exit
							Endif
							
							dAula := ProxAula( dAula, aAulas[i][2], aDayOff )
						Enddo
						
					Endif
					
				Endif
				
				IncProc(STR0031) //"Gravando aplicação dos conteúdos..."
				
				//-- Sub-Turma Valida
				lSubTurVal := lSubTurma .And. ACSubTurma( JAH->JAH_CODIGO, JB3->JB3_PERLET, JB3->JB3_HABILI, aAulas[i][1], JB3->JB3_CODDIS, mv_par06, 2, .F. )
				
				If dAula >= JAR->JAR_DATA1 .And. dAula <= JAR->JAR_DATA2 .And. nAulaLanc <= Len(aAulaPer) .And. lDiaOk
					
					// JAT_FILIAL+JAT_CODCUR+JAT_PERLET+JAT_TURMA+JAT_CODDIS+JAT_MATPRF
					If JAT->( !dbSeek(xFilial("JAT")+JAH->JAH_CODIGO+JB3->JB3_PERLET+JB3->JB3_HABILI+JB3->JB3_CODDIS+aAulas[i][1]+if(lSubTurVal, mv_par06, "")) )
						JAT->( RecLock("JAT", .T.) )
						JAT->JAT_FILIAL	:= xFilial("JAT")
						JAT->JAT_CODCUR	:= JAH->JAH_CODIGO
						JAT->JAT_PERLET	:= JB3->JB3_PERLET
						JAT->JAT_HABILI	:= JB3->JB3_HABILI
						JAT->JAT_TURMA	:= aAulas[i][1]
						JAT->JAT_CODDIS	:= JB3->JB3_CODDIS
						
						if lSubTurVal
							JAT->JAT_SUBTUR	:= mv_par06
						endif
						
						JAT->( msUnlock() )
					EndIf
					
					aAreaJBL	:= JBL->(GetArea())
					aAreaJD2	:= JD2->(GetArea())
					
					cMatprf		:= ''
					
					If JAF->JAF_TIPGRD == '1'
						
						JBL->(dbSetOrder(1))
						JBL->(dbSeek(xFilial("JBL")+JAH->JAH_CODIGO+JB3->JB3_PERLET+JB3->JB3_HABILI+aAulas[i][1]+JB3->JB3_CODDIS))
						While ! JBL->(Eof()) .And. JBL->JBL_FILIAL+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+JBL->JBL_TURMA+JBL->JBL_CODDIS == ;
							xFilial("JBL")+JAH->JAH_CODIGO+JB3->JB3_PERLET+JB3->JB3_HABILI+aAulas[i][1]+JB3->JB3_CODDIS
							
							If Alltrim(Str(Dow(dAula))) == JBL->JBL_DIASEM
								cMatprf := JBL->JBL_MATPRF
							Endif
							
							JBL->(dbSkip())
						Enddo
						
					Else
						
						//JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_AULA
						JD2->(dbSetOrder(3))
						JD2->(dbSeek(xFilial("JD2")+JAH->JAH_CODIGO+JB3->JB3_PERLET+JB3->JB3_HABILI+aAulas[i][1]+Alltrim(Str(Dow(dAula)))))
						While ! JD2->(Eof()) .And. JD2->JD2_FILIAL+JD2->JD2_CODCUR+JD2->JD2_PERLET+JD2->JD2_HABILI+JD2->JD2_TURMA+JD2->JD2_DIASEM == ;
							xFilial("JD2")+JAH->JAH_CODIGO+JB3->JB3_PERLET+JB3->JB3_HABILI+aAulas[i][1]+Alltrim(Str(Dow(dAula)))
							
							If dAula == JD2->JD2_DATA
								cMatprf := JD2->JD2_MATPRF
							Endif
							
							JD2->(dbSkip())
						Enddo
						
					Endif
					
					If ! Empty(Alltrim(JAZ->JAZ_CODPRE))
						
						//JAU_FILIAL+JAU_CODCUR+JAU_PERLET+JAU_HABILI+JAU_CODDIS+JAU_TURMA+JAU_ITEM+DTOS(JAU_DATA)
						JAU->( dbSetOrder(1) )
						If JAU->( !dbSeek(xFilial("JAU")+JAH->JAH_CODIGO+JB3->JB3_PERLET+JB3->JB3_HABILI+JB3->JB3_CODDIS+aAulas[i][1]+JAZ->JAZ_ITEM+if(lSubTurVal, mv_par06, "")) )
							
							JAU->( RecLock("JAU", .T. ))
							
							JAU->JAU_FILIAL	:= xFilial("JAU")
							JAU->JAU_CODCUR	:= JAH->JAH_CODIGO
							JAU->JAU_PERLET	:= JB3->JB3_PERLET
							JAU->JAU_HABILI	:= JB3->JB3_HABILI
							JAU->JAU_TURMA	:= aAulas[i][1]
							JAU->JAU_CODDIS	:= JB3->JB3_CODDIS
							JAU->JAU_ITEM	:= JAZ->JAZ_ITEM
							JAU->JAU_DATA	:= dAula
							JAU->JAU_MATPRF	:= cMatprf
							
							//-- Se for subturma e a disciplina aceitar sub-turma...
							if lSubTurVal
								JAU->JAU_SUBTUR	:= mv_par06
							endif
							
							
							If !GetNewPar("MV_ACAUCP",.T.)
								//Caso seja .F. o coordenador nao precisa autorizar o Conteudo Programatico Alterado
								//Sendo assim, o sistema realizara a autorizacao
								JAU->JAU_STATUS	:= "1"
							Endif
							
							JAU->(MSMM(, 80,, MSMM(JAZ->JAZ_CODPRE), 1,,, "JAU", "JAU_CODPRE" ))
							JAU->(MSMM(, 80,, MSMM(JAZ->JAZ_CODPRE), 1,,, "JAU", "JAU_CODREA" ))
							
							JAU->( msUnlock() )
							
						Else
							
							JAU->( RecLock("JAU", .F. ) )
							
							JAU->JAU_DATA	:= dAula
							JAU->JAU_MATPRF	:= cMatprf
							
							//-- Se for subturma e a disciplina aceitar sub-turma...
							if lSubTurVal
								JAU->JAU_SUBTUR	:= mv_par06
							endif
							
							
							If !GetNewPar("MV_ACAUCP",.T.)
								//Caso seja .F. o coordenador nao precisa autorizar o Conteudo Programatico Alterado
								//Sendo assim, o sistema realizara a autorizacao
								JAU->JAU_STATUS	:= "1"
							Endif
							
							JAU->(MSMM(, 80,, MSMM(JAZ->JAZ_CODPRE), 1,,, "JAU", "JAU_CODPRE" ))
							JAU->(MSMM(, 80,, MSMM(JAZ->JAZ_CODPRE), 1,,, "JAU", "JAU_CODREA" ))
							
							JAU->( msUnlock() )
							
						Endif
					Endif
					
					If lJEF
						
						JEF->( dbSetOrder( 1 ))
						If JEF->( dbSeek( cSeekWhile := xFilial( "JEF" )+JB3->(JB3_CURSO+JB3_VERSAO+JB3_PERLET+JB3_HABILI+JB3_CODDIS)+JAZ->JAZ_ITEM ) )
							While JEF->( !Eof() ) .And. cSeekWhile == JEF->(JEF_FILIAL+JEF_CURSO+JEF_VERSAO+JEF_PERLET+JEF_HABILI+JEF_CODDIS+JEF_AULA)
								JEG->( RecLock( "JEG", .T. ))
								JEG->JEG_FILIAL := xFilial( "JEG" )
								JEG->JEG_CODCUR := JAU->JAU_CODCUR
								JEG->JEG_PERLET := JAU->JAU_PERLET
								JEG->JEG_HABILI := JAU->JAU_HABILI
								JEG->JEG_TURMA  := JAU->JAU_TURMA
								JEG->JEG_CODDIS := JAU->JAU_CODDIS
								JEG->JEG_AULA   := JEF->JEF_AULA
								JEG->JEG_ITEM   := JEF->JEF_ITEM
								JEG->JEG_CODMAT := JEF->JEF_CODMAT
								JEG->JEG_QTDE   := JEF->JEF_QTDE
								JEG->JEG_QTDALU := JEF->JEF_QTDALU
								JEG->( MsUnlock() )
								JEF->( dbSkip() )
							End
						EndIf
					EndIf
					
					JBL->(RestArea(aAreaJBL))
					JD2->(RestArea(aAreaJD2))
					
				Else
					MsgAlert(STR0033+JB3->JB3_CODDIS+"/"+JAH->JAH_CODIGO+STR0034+JAZ->JAZ_ITEM+STR0035)//"Não existe aula prevista para a disciplina/curso: "+JB3->JB3_CODDIS+"/"+JAH->JAH_CODIGO+". Verifique o item do conteúdo programatico: "+JAZ->JAZ_ITEM+". Este registro não será gravado." 
				EndIf
				
				JAZ->( dbSkip() )
				
			EndDo
		Next i
		
		JAH->( dbSkip() )
	EndDo
	
	JB3->( dbSkip() )
EndDo

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ProxAula    ³ Autor ³ Rafael Rodrigues    ³ Data ³ 08/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aplica o conteudo programatico previsto para os cursos       ³±±
±±³          ³ vigentes existentes.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProxAula( dAula, aAulas, aDayOff)

If Empty( aAulas )
	Return dAula
EndIf

nAula ++

If nAula > len(aAulas)
	nAula := 1
	dAula ++
EndIf

While .T.
	If dow(dAula) == aAulas[nAula]
		If aScan( aDayOff, {|x| dAula >= x[1] .and. dAula <= x[2]} ) == 0
			Exit
		ElseIf nAula == Len(aAulas)
			nAula := 1
			dAula++
		Else
			nAula++
		EndIf
	Else
		dAula++
	EndIf
EndDo

Return dAula

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC420Mat  ºAutor  ³Fernando Salvatori  º Data ³ 23/08/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Conteudo x Materiais Previstos                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA420                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC420Mat( nOpc )
Local oDlg
Local aGetDados   := {}
Local aSize		  := MsAdvSize(,.F.,200)
Local aObjects	  := {}
Local aInfo		  := {}
Local aPosObj	  := {}
Local nX          := 0
Local bOk         := {|| IIf(AC420Salva(nBkpN, aBkpCols, aBkpHead),oDlg:End(),Nil) }
Local aBkpGet     := aClone( aGets )
Local aBkpTela    := aClone( aTela )
Local aBkpCols    := aClone( aCols )
Local aBkpHead    := aClone( aHeader )
Local nBkpN       := N

Private oGetDados

aHeader := {}
aCols   := {}
aGets   := {}
aTela   := {}
N       := 1

aHeader := aClone( aCposJEF )

If (nX := aScan( aMatPrev, {|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == ;
						M->JB3_CURSO+;
						M->JB3_VERSAO+;
						M->JB3_PERLET+;
						M->JB3_HABILI+;
						M->JB3_CODDIS+;
						GdFieldGet("JAZ_ITEM",nBkpN,,aBkpHead,aBkpCols) })) > 0
						
	aCols := aClone( aMatPrev[nX][7] )
Else
	AAdd( aCols, Array( Len( aHeader )+1 ) )
	For nX := 1 to Len( aHeader )
		aCols[Len( aCols )][nX] := CriaVar( aHeader[nX][2] )
	Next nX
	aCols[Len( aCols )][Len( aHeader )+1] := .F.
	aCols[Len( aCols )][GDFieldPos("JEF_ITEM")] := StrZero( 1, TamSX3("JEF_ITEM")[1],0)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as dimensoes dos objetos.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aObjects, { 100, 100,.T.,.T. } )
aInfo    := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
aPosObj  := MsObjSize( aInfo, aObjects,.T. )

DEFINE MSDIALOG oDlg TITLE "Conteúdo x Materiais Previstos" FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL

oGetDados := MsNewGetDados():New(aPosObj[1][1],aPosObj[1][2],aPosObj[1][3],aPosObj[1][4],GD_INSERT+GD_DELETE+GD_UPDATE,"AllwaysTrue()",,"+JEF_ITEM",,,120,,,,oDlg,aHeader,aCols)

ACTIVATE MSDIALOG oDlg ON INIT (CursorWait(),EnchoiceBar( oDlg, bOK, {|| oDlg:End() } ),oGetDados:oBrowse:SetFocus(),CursorArrow()) CENTER

N       := nBkpN
aCols   := aClone( aBkpCols )
aHeader := aClone( aBkpHead )
aGets   := aClone( aBkpGet )
aTela   := aClone( aBkpTela )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC420SalvaºAutor  ³Fernando Salvatori  º Data ³  08/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua a gravacao dos dados em memoria (aMatPrev)          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA420                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC420Salva(nBkpN, aBkpCols, aBkpHead)
Local nX := 0
Local lRet := AC420TdOk()
                                       
If lRet
	If (nX := aScan( aMatPrev, {|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == ;
							M->JB3_CURSO+;
							M->JB3_VERSAO+;
							M->JB3_PERLET+;
							M->JB3_HABILI+;
							M->JB3_CODDIS+;
							GdFieldGet("JAZ_ITEM",nBkpN,,aBkpHead,aBkpCols) })) > 0
		aMatPrev[nX][7] := {}
		aMatPrev[nX][7] := aClone( oGetDados:aCols )
	Else
		AAdd( aMatPrev, {   M->JB3_CURSO,;
							M->JB3_VERSAO,;
							M->JB3_PERLET,;
							M->JB3_HABILI,;
							M->JB3_CODDIS,;
							GdFieldGet("JAZ_ITEM",nBkpN,,aBkpHead,aBkpCols),;
							oGetDados:aCols } )
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA420   ºAutor  ³Microsiga           º Data ³  08/25/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC420TdOk()
Return .T.  



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX   ºAutor  ³Denis Dias         º Data ³  14/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta consulta J1Z - Consulta de Disciplinas               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestão Educacional										  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()

SXB->( DbSetOrder(1) )

if SXB->( DbSeek("J1Z   701") ) .AND. SXB->XB_CONTEM # 'xFilial("JAY")+M->JB3_CURSO+M->JB3_VERSAO+M->JB3_PERLET'
	SXB->( Reclock("SXB", .F.) )
	SXB->XB_CONTEM := 'xFilial("JAY")+M->JB3_CURSO+M->JB3_VERSAO+M->JB3_PERLET'
	SXB->( MsUnlock() )
endif

if SXB->( DbSeek("J1Z   702") ) .AND. SXB->XB_CONTEM # 'xFilial("JAY")+M->JB3_CURSO+M->JB3_VERSAO+M->JB3_PERLET'
	SXB->( Reclock("SXB", .F.) )
	SXB->XB_CONTEM := 'xFilial("JAY")+M->JB3_CURSO+M->JB3_VERSAO+M->JB3_PERLET'
	SXB->( MsUnlock() )
endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA420   ºAutor  ³THIAGO VOLPI        º Data ³  08/01/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ RETORNA A DATA DE INICIO DA DISCIPLINA CONFORME CURSO,     º±±
±±º          ³ PERLET, HABILITAÇÃO, TURMA E DISCIPLINA.                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GESTÃO EDUCACIONAL                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC420DTINI(cCurso, cPerlet, cHabili, cTurma, cDiscip, cCurPd, cVersao,cSubtur)

local cQuery	:= ''
local dDataRet	:= CtoD('  /  /  ')
local aAreaJD2	:= JD2->(GetArea())
local aAreaJAU	:= JAU->(GetArea())
local AaREAJAZ	:= JAZ->(GetArea())
local AaREAJAF	:= JAF->(GetArea())
local lSubTurma := JBL->( FieldPos( "JBL_SUBTUR" ) ) > 0

Default cSubtur := ""

JAF->(dbSetOrder(1))
JAF->(dbSeek(xFilial("JAF")+cCurPd+cVersao))

// Tipo de Grade Semanal
If JAF->JAF_TIPGRD == '2'
	
	cQuery	:= " SELECT MIN(JD2_DATA) DT_MIN "
	cQuery	+= " FROM " + 	RetSqlName("JD2")
	cQuery	+= " WHERE JD2_CODCUR = '"+cCurso+"' "
	cQuery	+= " AND JD2_PERLET = '"+cPerlet+"' "
	cQuery	+= " AND JD2_HABILI = '"+cHabili+"' "
	cQuery	+= " AND JD2_TURMA = '"+cTurma+"' "
	cQuery	+= " AND JD2_CODDIS = '"+cDiscip+"' "
	cQuery	+= " AND JD2_FILIAL = '"+xFilial("JD2")+"' "
	If lSubturma .and. !Empty(cSubtur)
		cQuery += " AND JD2_SUBTUR = '" + cSubtur + "' "
	EndIf	
	cQuery	+= " AND D_E_L_E_T_ <> '*' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)
	
	QRY->( DbGoTop() )
	
	dDataRet	:= StoD(QRY->DT_MIN)-1
	
	QRY->(dbCloseArea())
	
Else
	 

	If lSubturma .and. !Empty(cSubtur)	
		JBL->(dbSetOrder(16))  //JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_SUBTUR+JBL_CODDIS
		JBL->(dbSeek(xFilial("JBL")+cCurso+cPerlet+cHabili+cTurma+cSubtur+cDiscip))
	Else
		JBL->(dbSetOrder(1)) //JBL_FILIAL, JBL_CODCUR, JBL_PERLET, JBL_HABILI, JBL_TURMA, JBL_CODDIS, JBL_MATPRF, R_E_C_N_O_, D_E_L_E_T_
		JBL->(dbSeek(xFilial("JBL")+cCurso+cPerlet+cHabili+cTurma+cDiscip))
	EndIf
	
	If !Empty(JBL->JBL_DATA1)
		dDataRet	:= JBL->JBL_DATA1 -1 
	EndIf	
	
	If Empty(dDataRet)
		
		JAR->(dbSetOrder(1))
		JAR->(dbSeek(xFilial('JAR')+cCurso+cPerlet+cHabili))
		
			dDataRet	:= 	JAR->JAR_DATA1 -1
		
	Endif
	
Endif

      
JD2->(RestArea(aAreaJD2))
JAU->(RestArea(aAreaJAU))
JAZ->(RestArea(aAreaJAZ))
JAF->(RestArea(AaREAJAF))

Return(dDataRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC240NAULPºAutor  ³THIAGO VOLPI        º Data ³  09/01/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ RETORNA O NUMERO DE AULAS SEM VERIFICAR AS JANELAS QUE     º±±
±±º          ³ OCORREM NO MESMO CONFORME CONTEUDO PROGRAMATICO.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GESTÃO EDUCACIONAL                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC420NAulP(cCurso, cPerlet, cHabili, cTurma, cDiscip, cCurPd, cVersao, cSubtur)

local aRetAula2	:= {}
local aRetAula	:= {}
local cQuery	:= ''
local n1		:= 0
local dDataF	:= CtoD('  /  /  ')
local dDataI	:= CtoD('  /  /  ')
local aAreaJBL	:= JBL->(GetArea())
local aAreaJAR	:= JAR->(GetArea())
local lSubTurma := JBL->( FieldPos( "JBL_SUBTUR" ) ) > 0

Default cSubTur := ""
                 
If lSubturma .and. !Empty(cSubtur)	
	JBL->(dbSetOrder(16))  //JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_SUBTUR+JBL_CODDIS
	JBL->(dbSeek(xFilial("JBL")+cCurso+cPerlet+cHabili+cTurma+cSubtur+cDiscip))
Else
	JBL->(dbSetOrder(1)) //JBL_FILIAL, JBL_CODCUR, JBL_PERLET, JBL_HABILI, JBL_TURMA, JBL_CODDIS, JBL_MATPRF, R_E_C_N_O_, D_E_L_E_T_
	JBL->(dbSeek(xFilial("JBL")+cCurso+cPerlet+cHabili+cTurma+cDiscip))
EndIf


dDataI	:= JBL->JBL_DATA1
dDataF	:= JBL->JBL_DATA2

If Empty(dDataI) .Or. Empty(dDataF)
	
	JAR->(dbSetOrder(1))
	JAR->(dbSeek(xFilial("JAR")+cCurso+cPerlet+cHabili))

		dDataI	:= JAR->JAR_DATA1
		dDataF	:= JAR->JAR_DATA2
	
Endif
                                                                                    
aRetAula2	:= ACAulas( cCurso, cPerlet, cTurma, cHabili, cDiscip, dDataI, dDataF, cSubTur,,,.T. )

for n1 := 1 to Len(aRetAula2)
	If ! aScan( aRetAula , {|x| x[1] == aRetAula2[n1][2] } ) > 0
		AAdd ( 	aRetAula , { aRetAula2[n1][2] } )
	Endif
Next

JAR->(RestArea(aAreaJAR))
JBL->(RestArea(aAreaJBL))

Return(aRetAula)     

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
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aRotina 	:= 	{ 	{ STR0001, "AxPesqui" , 0, 1},;	 		 //"Pesquisar"
						  	{ STR0002, "ACA420Man", 0, 2},;	 		 //"Visualizar"
						  	{ STR0003, "ACA420Man", 0, 3, 81},;	 //"Incluir"
					  	  	{ STR0004, "ACA420Man", 0, 4, 82},;	 //"Alterar"
					  	  	{ STR0005, "ACA420Man", 0, 5, 3},;	 	 //"Excluir"
					  	  	{ STR0032, "ACA420Man", 0, 6},;	 		 //"Duplicar"
					  	  	{ STR0008, "ACA420Apl", 0, 7}}	 		 //"Aplicar"

Return aRotina
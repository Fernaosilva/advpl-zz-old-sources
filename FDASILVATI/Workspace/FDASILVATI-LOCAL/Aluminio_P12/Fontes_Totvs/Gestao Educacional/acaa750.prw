#include "ACAA750.CH" 
#include "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ ACAA750  ณ Autor ณ Rafael Rodrigues      ณ Data ณ 23/08/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Atividades por Avaliacao.                                  ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ                                   					      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ Void                                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAESP                                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ            ณ        ณ      ณ                                          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAA750()

Private aRotina   := MenuDef() // Implementa menu funcional
private cCadastro := STR0011 //"Atividades por Avalia็ใo"
private aSize	  := MsAdvSize(,.F.,430)
private aObjects  := {} 
private aPosObj   := {} 
private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private lReplicar := .F.  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()


AAdd( aObjects, { 100, 80, .T., .F. } )
AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects ) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Endereca a funcao de BROWSE     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACmBrowse( 6, 1,22,75,"JD9")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA750Man บAutor  ณRafael Rodrigues    บ Data ณ  23/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA750Man(cAlias, nReg, nOpc, lReplic)
local oDlg
local i		 := 0
local nOpca	 := 0
local aAux	 := {}
local cCampo := ""
local cSeek  := ""
local nInd   := 0

private aTela[0][0]
private aGets[0]
private oGetd     
private aHeader	:= {}
private aCols	:= {}

Private lSubTurma 	:= JD9->( FieldPos( "JD9_SUBTUR" ) ) > 0
Private lExistSubT	:= .F. 
Private lOrigRepl	:= .F.

lReplic  := If(ValType(lReplic)=="L",lReplic,.F.)	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Function Ajusta SX3					ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AjustaSX3()

if nOpc == 4 .Or. nOpc == 5
	If ExistBlock("AC750ALT")
		If !ExecBlock("AC750ALT")
			Return
		Endif
	EndIf
Endif	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMuda caracteristica da manutencao quando opcao Duplicar registro para ณ
//ณinicializacao de variaveis como sendo alteracao						 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lReplic
	INCLUI := .F.
EndIf
lOrigRepl := lReplic
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria variaveis de memoria do Header ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RegToMemory( cAlias, nOpc == 3 )

SX3->( dbSetOrder(1) )
SX3->( dbSeek("JDA") )
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Gera o aHeader para os campos da GetDados ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
while SX3->( !eof() .and. X3_ARQUIVO == "JDA" )
	
	if X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
	    
	 	cCampo := SX3->X3_CAMPO
	 	If AllTrim( cCampo ) == "JD9_CODCUR"
	 		If lReplic
	 			M->&(cCampo) := CriaVar(SX3->X3_CAMPO)
	 		EndIf
    	EndIf
	 
		SX3->( Aadd(aHeader,{ alltrim( X3Titulo() )	,;
			         		AllTrim(X3_CAMPO)	,; 
							X3_PICTURE			,;
							X3_TAMANHO			,;
							X3_DECIMAL			,;
							X3_VALID			,;
							X3_USADO			,;
							X3_TIPO				,;
							X3_ARQUIVO			,;
							X3_CONTEXT			} ))
	endIf

	SX3->( dbSkip() )
	
end

if nOpc <> 3	// Nao sendo inclusao

	JDA->( dbSetOrder(1) )
	JDA->( dbSeek(xFilial("JDA")+JD9->JD9_CODCUR+JD9->JD9_PERLET+JD9->JD9_HABILI+JD9->JD9_TURMA+JD9->JD9_CODDIS+JD9->JD9_CODAVA) )

	while !JDA->( eof() ) .and. JDA->( JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA ) == xFilial("JDA")+JD9->JD9_CODCUR+JD9->JD9_PERLET+JD9->JD9_HABILI+JD9->JD9_TURMA+JD9->JD9_CODDIS+JD9->JD9_CODAVA
		
		if lSubTurma .And. JDA->JDA_SUBTUR <> JD9->JD9_SUBTUR
			JDA->( dbSkip() )
			Loop
		endif

	
		aAux := Array( len(aHeader)+1 )
	
		for i := 1 to len( aHeader )
			if aHeader[i][10] == "V"  // Campo virtual
				aAux[i] := CriaVar( aHeader[i][2] )
			else
				aAux[i] := JDA->( FieldGet( FieldPos( aHeader[i][2] ) ) )
			endIf	
		next i
	
		aAux[len(aHeader)+1] := .F.
	
		aAdd( aCols, aClone(aAux) )
	
		JDA->( dbSkip() )
		
	end

ElseIf lReplic
	
	M->JD9_CODCUR    := JD9->JD9_CODCUR
	M->JD9_PERLET    := JD9->JD9_PERLET
	M->JD9_HABILI    := JD9->JD9_HABILI	
	M->JD9_TURMA     := JD9->JD9_TURMA	
	M->JD9_CODDIS    := JD9->JD9_CODDIS	
	M->JD9_CODAVA    := JD9->JD9_CODAVA			
	M->JD9_MATPRF    := JD9->JD9_MATPRF
	
EndIf

cSeekJDA := JD9->JD9_CODCUR+JD9->JD9_PERLET+JD9->JD9_HABILI+JD9->JD9_TURMA+JD9->JD9_CODDIS+JD9->JD9_CODAVA

if Empty( aCols ) .And. !lReplic

	aAux := Array( len(aHeader)+1 )

	for i := 1 to len( aHeader )
		aAux[i] := CriaVar( aHeader[i][2] )
	next i

	aAux[len(aHeader)+1] := .F.
	
	aAdd( aCols, aClone( aAux ) )

	GDFieldPut("JDA_ATIVID", "01", 1)

ElseIf lReplic
    
	dbSelectArea("JDA")
	JDA->( dbSetOrder(1) )
	JDA->( dbSeek( xFilial("JDA")+cSeekJDA) )

	while !JDA->( eof() ) .and. JDA->( JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA ) == xFilial("JD9")+cSeekJDA
		
		AADD(aCols,Array(Len(aHeader)+1))
		
		For nInd:=1 To Len(aHeader)
			
			cCampo := Alltrim(aHeader[nInd,2])
			
			If aHeader[nInd,10] # "V"
				aCols[Len(aCols)][nInd] := FieldGet(FieldPos(cCampo))
			Else
				aCols[Len(aCols)][nInd] := CriaVar(cCampo)
			Endif
			
		Next nInd
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAtribui .F. para a coluna que determina se alinha do aCols esta deletada ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
		
		JDA->( dbSkip() )
		
	EndDo

EndIf

n := 1
	
dbSelectArea( cAlias )

define msDialog oDlg title cCadastro from aSize[7],0 to aSize[6],aSize[5] of oMainWnd pixel
	EnChoice( cAlias, nReg,nOpc,,,,, aPosObj[1], , , , , , , ,.T. )

	oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"AC750LOk","AC750TOk","+JDA_ATIVID",iif(nOpc == 5,.F.,.T.))
activate msDialog oDlg on init EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. oGetd:TudoOk() .and. A750Block() .and. A750VldDel(nOpc), (nOpca:=1,oDlg:End()), nOpca := 0) }, {||oDlg:End()} )

if ( nOpcA == 1 ) .and. ( nOpc # 2 )

	ACA750Grv( nOpc )

endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC750Lok  บAutor  ณRafael Rodrigues    บ Data ณ  27/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao da linha da GetDados.                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC750LOk()
local lRet := .T.

if !GDDeleted( n )
	if Empty( GDFieldGet( "JDA_DESC" ) ) .or. Empty( GDFieldGet( "JDA_DATA1" ) ) .or. Empty( GDFieldGet( "JDA_DATA2" ) )
		Help("", 1, "OBRIGAT")
		lRet := .F.
	endif
           
    if lRet
    
	    JBQ->( dbSetOrder( 3 ) )
		JBQ->( dbSeek( xFilial( "JBQ" ) + M->( JD9_CODCUR + JD9_PERLET + JD9_HABILI + JD9_CODAVA ) ) )
		
		If !Empty(JBQ->JBQ_DTAPON)	
			if GDFieldGet( "JDA_DTAPON" ) > JBQ->JBQ_DTAPON
	                  
				Aviso( STR0003, STR0013, {"Ok"} )
				lRet := .F.
			
			elseif GDFieldGet("JDA_DTAPON") < JBQ->JBQ_DATA
							
				Aviso( STR0003, STR0014, {"Ok"} )
				lRet := .F.
		
			endif
		EndIf
	endif

endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC750Tok  บAutor  ณRafael Rodrigues    บ Data ณ  27/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao da linha da GetDados.                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC750Tok()
local lRet := .T.
local nOld := n
local nInd := 0		// Variavel com o conteudo da variavel n, pois no comando For precisamos usar uma variavel local.

for nInd := 1 to len(aCols)
	lReplicar := .F.
	If !aCols[nInd][Len(aHeader)+1]
		n    := nInd
		lRet := lRet .and. AC750LOk()
		lRet := lRet .and. AC750Data()
	EndIf	
next n

n := nOld

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA750Grv บAutor  ณRafael Rodrigues    บ Data ณ  26/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGravacao das informacoes.                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA750Grv( nOpc )
local i
local j

if nOpc == 5	// Excluir

	JD9->( dbSetOrder(1) )
	if JD9->( dbSeek( xFilial("JD9")+M->(JD9_CODCUR+JD9_PERLET+JD9_HABILI+JD9_TURMA+JD9_CODDIS+JD9_CODAVA)+if(lSubTurma, M->JD9_SUBTUR ,"") ) )

		begin transaction
		
		JDA->( dbSetOrder(1) )
		JDA->( dbSeek( xFilial("JDA")+JD9->(JD9_CODCUR+JD9_PERLET+JD9_HABILI+JD9_TURMA+JD9_CODDIS+JD9_CODAVA) ) )

		while !JDA->( eof() ) .and. JDA->( JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA ) == xFilial("JDA")+JD9->JD9_CODCUR+JD9->JD9_PERLET+JD9->JD9_HABILI+JD9->JD9_TURMA+JD9->JD9_CODDIS+JD9->JD9_CODAVA

			if lSubTurma .And. JDA->JDA_SUBTUR <> JD9->JD9_SUBTUR
				JDA->( dbSkip() )
				Loop
			endif
		
			RecLock("JDA", .F.)
			JDA->( dbDelete() )
			JDA->( msUnlock() )

			JDA->( dbSkip() )
		end
	
		RecLock( "JD9", .F. )
		JD9->( dbDelete() )
		JD9->( msUnlock() )
		
		end transaction
	endif
	
else

	JD9->( dbSetOrder(1) )
	JD9->( dbSeek( xFilial("JD9")+M->(JD9_CODCUR+JD9_PERLET+JD9_HABILI+JD9_TURMA+JD9_CODDIS+JD9_CODAVA)+if(lSubTurma, M->JD9_SUBTUR ,"") ) )

	begin transaction
			
	RecLock( "JD9", JD9->( !Found() ) )

	if JD9->( !Found() )
		JD9->JD9_FILIAL := xFilial("JD9")
	endif
	
	for i := 1 to JD9->( FCount() )
		if Type("M->"+FieldName(i)) <> "U" .and. !("FILIAL"$Upper(JD9->(FieldName(i)))) 
			JD9->( FieldPut( i, &("M->"+FieldName(i)) ) )
		endif
	next i

	JD9->( msUnlock() )
		
	JDA->( dbSetOrder(1) )
		
	for i := 1 to len( aCols )

		JDA->( dbSeek( xFilial("JDA")+M->(JD9_CODCUR+JD9_PERLET+JD9_HABILI+JD9_TURMA+JD9_CODDIS+JD9_CODAVA)+GDFieldGet("JDA_ATIVID",i)+if(lSubTurma, M->JD9_SUBTUR ,"") ) )

		RecLock( "JDA", JDA->( !Found() ) )

		if GDDeleted( i ) .and. JDA->( Found() )

			JDA->( dbDelete() )

		elseif !GDDeleted( i )

			if JDA->( !Found() )
				JDA->JDA_FILIAL	:= xFilial("JDA")
				JDA->JDA_CODCUR	:= JD9->JD9_CODCUR
				JDA->JDA_PERLET	:= JD9->JD9_PERLET
				JDA->JDA_HABILI	:= JD9->JD9_HABILI
				JDA->JDA_TURMA	:= JD9->JD9_TURMA
				JDA->JDA_CODDIS	:= JD9->JD9_CODDIS
				JDA->JDA_CODAVA	:= JD9->JD9_CODAVA
				if lSubTurma
					JDA->JDA_SUBTUR	:= JD9->JD9_SUBTUR
				endif
			endif

			for j := 1 to len( aHeader )
				JDA->( FieldPut( FieldPos(aHeader[j][2]), aCols[i][j] ) )
			next j

		endif

		JDA->( msUnlock() )

	next i

	end transaction	
	
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC750Chav บAutor  ณRafael Rodrigues    บ Data ณ  27/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se ja existe registro com a chave informada.         บฑฑ
ฑฑบ          ณValida se a avaliacao esta definida como sendo por atividadeบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC750Chav()
local lRet := .T.
Local cCampo := ReadVar()

if !Empty( M->JD9_CODCUR ) .and. !Empty( M->JD9_PERLET ) .and. !Empty( M->JD9_TURMA ) .and. !Empty( M->JD9_CODDIS ) .and. !Empty( M->JD9_CODAVA ) .and. (!lReplicar .Or. Inclui .Or. cCampo <> "M->JD9_CODCUR")

	lRet := ExistChav( "JD9", M->( JD9_CODCUR+JD9_PERLET+JD9_HABILI+JD9_TURMA+JD9_CODDIS+JD9_CODAVA )+if(lSubTurma, M->JD9_SUBTUR ,"") ) .And.;
			FreeForUse( "JD9", M->( JD9_CODCUR+JD9_PERLET+JD9_HABILI+JD9_TURMA+JD9_CODDIS+JD9_CODAVA ) )

	If lRet .And. lSubTurma
		If AllTrim( ReadVar() ) == "M->JD9_SUBTUR"
			If ACSubTurma( M->JD9_CODCUR, M->JD9_PERLET, M->JD9_HABILI, M->JD9_TURMA, M->JD9_CODDIS, M->JD9_SUBTUR , 1 )
				Return( .F. )
			EndIf
		EndIf
	EndIf

	if lRet
		if JBQ->JBQ_ATIVID # "1"

			// "Problema"###"Esta avalia็ใo nใo foi definida como atividade."		
			Aviso( STR0003,STR0012, {"Ok"} ) 
			lRet := .f.
	
		endif

	endif

elseif !Empty( M->JD9_CODCUR ) .and. !Empty( M->JD9_PERLET ) .and. !Empty( M->JD9_TURMA ) .and. !Empty( M->JD9_CODDIS ) .and. (!lReplicar .Or. Inclui .Or. cCampo <> "M->JD9_CODCUR")
	
	if Posicione( "JAS", 2, xFilial("JAS") + M->( JD9_CODCUR + JD9_PERLET + JD9_HABILI + JD9_CODDIS ), "JAS_TIPNOT" ) # "3"
		// "Esta disciplina nใo estแ definida como apontamento por atividades." ### "Verifique o tipo de nota da disciplina no curso vigente."
		Help("", 1, "ACAA750_02")
		lRet := .f.		
	endif	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณlReplic - Variแvel l๓gica que realmente s๓ encontra-se comoณ
//ณ.T. nos casos de Replica็ใo de Avalia็๕es Atividades.      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
elseif (lOrigRepl .and. lReplicar .or. !Inclui) .and. cCampo == "M->JD9_CODCUR"

	M->JD9_PERLET := Space(TamSX3("JD9_PERLET")[1])
	M->JD9_HABILI := Space(TamSX3("JD9_HABILI")[1])	
	M->JD9_TURMA  := Space(TamSX3("JD9_TURMA")[1])
	M->JD9_CODDIS := Space(TamSX3("JD9_CODDIS")[1])
	M->JD9_CODAVA := Space(TamSX3("JD9_CODAVA")[1])
	M->JD9_MATPRF := Space(TamSX3("JD9_MATPRF")[1])

endif

If lRet .And. cCampo == "M->JD9_HABILI"
	If (!Empty(M->JD9_PERLET) .And. !ExistCpo("JAR",M->JD9_CODCUR+M->JD9_PERLET+&(ReadVar()),1)) .Or.;
		(!Empty(M->JD9_TURMA)  .And. !ExistCpo("JBO",M->JD9_CODCUR+M->JD9_PERLET+&(ReadVar())+M->JD9_TURMA,1))  .Or.;
		(!Empty(M->JD9_CODDIS) .And. !ExistCpo("JAS",M->JD9_CODCUR+M->JD9_PERLET+&(ReadVar())+M->JD9_CODDIS,2)) .Or.;
		(!Empty(M->JD9_CODAVA) .And. !ExistCpo("JBQ",M->JD9_CODCUR+M->JD9_PERLET+&(ReadVar())+M->JD9_CODAVA,3))
		lRet := .F.
	EndIf
ElseIf lRet .And. lSubTurma .And. cCampo == "M->JD9_CODDIS"
		lExistSubT    := ACSubTurma( M->JD9_CODCUR, M->JD9_PERLET, M->JD9_HABILI, M->JD9_TURMA, M->JD9_CODDIS, , 2 )
		M->JD9_SUBTUR := Space( Len( M->JD9_SUBTUR ) )
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC750Prof บAutor  ณRafael Rodrigues    บ Data ณ  22/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao no campo JD9_MATPRF, para permitir apenas selecao บฑฑ
ฑฑบ          ณde professores, no SRA ou no JH3.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC750Prof()

local cProf	   := &(ReadVar())
local lRet

If TCCanOpen(RetSqlName( "JH3" ))	// Valida Existencia da Tabela JH3 - Cad. de Professores
	JH3->( dbSetOrder(1) )
	lRet := JH3->( dbSeek(xFilial("JH3")+cProf) )
Else
	SRA->( dbSetOrder(1) )
	lRet := SRA->( dbSeek(xFilial("SRA")+cProf) )
EndIf

if !lRet
	Aviso( STR0001, STR0002, {"Ok"} )
Else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Pesquisa o Arquivo JBL (Itens da Grade de Aulas). ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JBL")
	dbSetOrder(1)
	dbSeek(xFilial() + M->JD9_CODCUR + M->JD9_PERLET + M->JD9_HABILI + M->JD9_TURMA + M->JD9_CODDIS + cProf)

	If !Found()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ O Professor nao ministra essa disciplina para essa turma. ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Help("", 1, "ACAA750_01")

		lRet := .F.
	EndIf

EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC750DAva บAutor  ณRafael Rodrigues    บ Data ณ  22/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera o conteudo de browse (X3_INITBRW) para o campo virtual บฑฑ
ฑฑบ          ณJD9_DCODAV.                                                 บฑฑ
ฑฑบ          ณFoi utilizada funcao porque a expressao eh maior que o campoบฑฑ
ฑฑบ          ณX3_INITBRW.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณX3_INITBRW do campo JD9_DCODAV                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC750DAva()
local cRet

cRet := Posicione("JBQ",3,xFilial("JBQ")+JD9->JD9_CODCUR+JD9->JD9_PERLET+JD9->JD9_HABILI+JD9->JD9_CODAVA,"JBQ_DESC")

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC750Data บAutor  ณRafael Rodrigues    บ Data ณ  23/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao das datas das atividades por avaliacao.           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional - Atividades por Avaliacao               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC750Data()
local lRet		:= .F.
local dData1	:= if( ReadVar() == "M->JDA_DATA1", &(ReadVar()), GDFieldGet("JDA_DATA1", n) )
local dData2	:= if( ReadVar() == "M->JDA_DATA2", &(ReadVar()), GDFieldGet("JDA_DATA2", n) )
local cDataIni  := ""
local cDataFim  := ""

if !Empty( M->JD9_CODCUR ) .and. !Empty( M->JD9_PERLET ) .and. !Empty( M->JD9_CODAVA ) .and. !lReplicar

	lRet := .T.

	JBQ->( dbSetOrder(3) )
	JBQ->( dbSeek( xFilial("JBQ") + M->( JD9_CODCUR + JD9_PERLET + JD9_HABILI + JD9_CODAVA ) ) )

	cDataIni := dToc(JBQ->JBQ_DATA)
	cDataFim := dToc(JBQ->JBQ_DATA2)
	
	if !Empty( dData1 ) .and. !Empty( dData2 )
		if dData1 > dData2
			lRet := .F.
			Aviso( STR0003, STR0004, {"Ok"} )
		endif
	endif

	if lRet .and. !Empty( dData1 ) .and. !lReplicar 
		if dData1 < JBQ->JBQ_DATA .or. dData1 > JBQ->JBQ_DATA2
			lRet := .F. 		
			Aviso( STR0003, STR0005 + STR0020 + cDataIni + STR0021 + cDataFim, {"Ok"} )
		endif
	endif

	if lRet .and. !Empty( dData2 ) .and. !lReplicar 
		if dData2 < JBQ->JBQ_DATA .or. dData2 > JBQ->JBQ_DATA2
			lRet := .F.
			Aviso( STR0003, STR0005 + STR0020 + cDataIni + STR0021 + cDataFim, {"Ok"} )    
		endif
	endif

ElseIf lReplicar
	lRet := .T.
endif

lReplicar := .T.

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC750J12  บAutor  ณRafael Rodrigues    บ Data ณ  26/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFiltro na consulta J12 do SXB, para ser utilizada em mais deบฑฑ
ฑฑบ          ณuma rotina.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC750J12()
local cRet := ""

if FunName() == "ACAA750"
	cRet := xFilial("JAS")+M->JD9_CODCUR+M->JD9_PERLET+M->JD9_HABILI
elseif FunName() == "ACAA760"
	cRet := xFilial("JAS")+M->JDB_CODCUR+M->JDB_PERLET+M->JDB_HABILI
else
	cRet := xFilial("JAS")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI
endif

Return cRet




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ A750Block      ณ Autor ณ Marco Aurelio        ณ Data ณ 17/02/03ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Valida existencia de ponto de entrada                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ A750Block()                                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Acaa750                                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function A750Block()
Local lRet := .t.

If ExistBlock("ACAA750A")
	lRet := U_ACAA750A() 
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ A750VldDel บ Autor ณ Gustavo Henrique บ Data ณ  17/08/04   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida se existem notas apontadas para alunos nesta        บฑฑ
ฑฑบ          ณ atividade.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPN1 - Opcao da ACmBrowse.                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A750VldDel(nOpc)
                   
local nInd := 0
local nLen := len(aCols)
local lRet := .T.

for nInd := 1 to nLen
              
	if nOpc == 5 .or. GDDeleted(nInd)

		JDB->( dbSetOrder( 1 ) )     		                                                                                                                
		
		lRet := ! JDB->( dbSeek( xFilial("JDB") + M->(JD9_CODCUR+JD9_PERLET+JD9_HABILI+JD9_TURMA+JD9_CODDIS+JD9_CODAVA)+GDFieldGet("JDA_ATIVID",nInd)) )
			
		if ! lRet
			
			// Problema ### Atividade ### nใo pode ser excluํda pois jแ tem apontamento de nota. ### Existem atividades com apontamento de notas. Opera็ใo de exclusใo nใo poderแ ser realizada.
			Aviso( STR0003, iif( nOpc # 5, STR0015 + AllTrim(GDFieldGet("JDA_DESC",nInd)) + STR0016, STR0017 ), {"Ok"} )
			exit
	
		endif

	endif

next nInd

Return( lRet )        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca750ExaบAutora ณFlavia Monzano      บ Data ณ 03/07/2006   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณNao permitir que uma Avaliacao de Exame substitua ela mesma.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA750                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca750Exa()
Local lRet := .T.	//Variavel de Retorno da Function

JBQ->( dbSetOrder(3) )
JBQ->( dbSeek( xFilial("JBQ") + M->( JD9_CODCUR + JD9_PERLET + JD9_HABILI + JD9_CODAVA ) ) )

if JBQ->JBQ_TIPO == "2"
	lRet := .F.
	//Aviso( STR0003, STR0018, {"Ok"} ) // "Problema - Essa avalia็ใo ้ do Tipo Exame, sendo assim, a atividade selecionada nใo poderแ ser substituido por ela."
endif

Return(lRet)    
   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX3 บAutor  ณFlavia Monzano      บ Data ณ 03/07/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que faz a correcao do dicionario de dados			  นฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA750                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX3()    
Local cUsadoOpc := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza X3_VALID do campo JDA_EXASUB           	                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("SX3")
SX3->( dbSetOrder(2) )  

If SX3->( dbSeek( "JDA_EXASUB" ) )                                                                             
	if !AllTrim(SX3->X3_VALID) == 'Pertence("12") .and. Aca750Exa()'
		RecLock( "SX3", .F. )
		Replace SX3->X3_VALID With 'Pertence("12") .and. Aca750Exa()'
 		SX3->( MsUnlock() )
 	endif    
EndIf                     

DbSelectArea("SXB")
SXB->( dbSetOrder(1) )

if JD9->( FieldPos( "JD9_MATPRF" ) ) > 0
	//Cria Nova consulta padrao Especifica (SRA003) - Filtro para selecao de professores para atividades da avaliacao
	if !SXB->( dbSeek("SRA003") )
	    Reclock( "SXB", .T.)
	    SXB->XB_ALIAS  	:= "SRA003"
	    SXB->XB_TIPO	:= "1"
	    SXB->XB_SEQ		:= "01"
	    SXB->XB_COLUNA	:= "RE"
	    SXB->XB_DESCRI	:= "Professor/Faltas"
	    SXB->XB_CONTEM	:= "SX5"
	    SXB->( MsUnlock() )
	    
	    Reclock( "SXB", .T.)
	    SXB->XB_ALIAS  	:= "SRA003"
	    SXB->XB_TIPO	:= "2"
	    SXB->XB_SEQ		:= "01"
	    SXB->XB_COLUNA	:= "01"
	    SXB->XB_DESCRI	:= ""
	    SXB->XB_CONTEM	:= "A750MATPRF()"
	    SXB->( MsUnlock() )
	    
	    Reclock( "SXB", .T.)
	    SXB->XB_ALIAS  	:= "SRA003"
	    SXB->XB_TIPO	:= "5"
	    SXB->XB_SEQ		:= "01"
	    SXB->XB_COLUNA	:= ""
	    SXB->XB_DESCRI	:= ""
	    SXB->XB_CONTEM	:= "SRA->RA_MAT"
	    SXB->( MsUnlock() )
	    
	    Reclock( "SXB", .T.)
	    SXB->XB_ALIAS  	:= "SRA003"
	    SXB->XB_TIPO	:= "5"
	    SXB->XB_SEQ		:= "02"
	    SXB->XB_COLUNA	:= ""
	    SXB->XB_DESCRI	:= ""
	    SXB->XB_CONTEM	:= "SRA->RA_NOME"
	    SXB->( MsUnlock() )
	endif
endif
If SX3->( dbSeek( "JD9_MATPRF" ) ) .and. Alltrim(SX3->X3_F3) <> "SRA003" 
	//Altera a consulta F3 de J2B para SRA003
	Reclock("SX3", .F.)
	SX3->X3_F3 := "SRA003"
	SX3->(MSUnlock())

EndIf        

//Ajuste para deixar o campo JD9_SUBTUR como "usado"
If SX3->( dbSeek( "JBR_SUBTUR" ) )
	cUsadoOpc := SX3->X3_USADO
	If SX3->( dbSeek( "JD9_SUBTUR" ) ) .And. SX3->X3_USADO <> cUsadoOpc
		RecLock("SX3", .F.)
		SX3->X3_USADO := cUsadoOpc
		SX3->( MsUnlock() )
	EndIf
EndIf

//Ajuste para deixar o campo JD9_SUBTUR visivel no Browse
If SX3->( dbSeek( "JD9_SUBTUR" ) ) .And. SX3->X3_BROWSE <> "S"
	RecLock("SX3", .F.)
	SX3->X3_BROWSE := "S"
	SX3->( MsUnlock() )
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณACA750Rep  | Autor ณ Fernando G. Cruz Jr.  ณ Data ณ 25/09/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Possibilita a inclusao de Atividades por Avaliacao a partir ณฑฑ
ฑฑณ          ณ de um ja existente                                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACA210Dup(cAlias,nReg,nOpc)                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ cAlias= Alias do arquivo                                    ณฑฑ
ฑฑณ          ณ nReg  = Numero do registro                                  ณฑฑ
ฑฑณ          ณ nOpc  = Opcao selecionada                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ACAA750                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACA750Rep(cAlias,nReg,nOpc)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ---------------------ฤฤฤฟ
//ณEfetua a chamada da rotina de inclusao de  Atividades por Avaliacao |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ-----------------------ฤู
lReplicar := .T.
ACA750Man(cAlias,nReg,3,.T.)

Return(Nil)      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA750MATPRFบAutor  ณKaren Honda         บ Data ณ 28/Fev/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Montagem de Consulta tipo RE relativa a sele็ใo de         บฑฑ
ฑฑบ          ณ Professor para atividades da avaliacao                     บฑฑ
ฑฑบ          ณ Utilizada na consulta padrao SRA003                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/      
Function A750MATPRF()
Local oDlgSXB, oCmbPesq, oGetSeek, oBtnSeek, oGridSel, oBtnOk, oBtnCancel
Local aArea 	:= GetArea()
Local aStru 	:= {}
Local aCpos 	:= {}
Local cTRB750PF := ""
Local cAlias 	:= GetNextAlias()
Local cQuery 	:= ""
Local nRecno	:= 0
Local lRet 		:= .T.
Local cGrade 	:= A590BuscaGrade(M->JD9_CODCUR) //Busca o tipo de grade de aulas do curso (Semanal ou Diaria)
         

If lSubTurma 
	If ACSubTurma( M->JD9_CODCUR, M->JD9_PERLET, M->JD9_HABILI, M->JD9_TURMA, M->JD9_CODDIS, , 2, .F. ) .and. Empty(M->JD9_SUBTUR)
		Aviso(STR0025, STR0026, {"OK"}) // aten็ใo "Esta disciplina possui subturma. Favor informar a subturma." 
		Return .F.
	EndIf	
	
EndIf

//Estrutura do Arquivo
AADD(aStru,{ "RA_MAT",	"C", TamSx3("RA_MAT")[1], 0})
AADD(aStru,{ "RA_NOME",	"C", TamSx3("RA_NOME")[1], 0})

//Campos
SX3->( dbSetOrder(2))
SX3->( dbSeek("RA_MAT") )
aAdd( aCpos, { "RA_MAT"	,, Trim(SX3->(X3Titulo())), PesqPict("SRA","RA_MAT"	) } )

SX3->( dbSeek("RA_NOME") )
aAdd( aCpos, { "RA_NOME"	,, Trim(SX3->(X3Titulo())), PesqPict("SRA","RA_NOME") } )


cTRB750PF := CriaTrab( aStru, .T. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe a area estiver aberta, fecha   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Select("TRB750PF") > 0
	TRB750PF->( dbCloseArea() )
EndIf

dbUseArea( .T., "DBFCDX", cTRB750PF, "TRB750PF", .F., .F. )

//Seleciona os Professores diponiveis
If cGrade == '1' // 1 - Grade semanal
	cQuery := "SELECT DISTINCT RA_MAT, RA_NOME "
	cQuery += "  FROM " 
	cQuery += RetSQLName("JBL")+ " JBL, "
	cQuery += RetSQLName("SRA")+ " SRA "
	cQuery += " WHERE JBL_FILIAL = '"+xFilial("JBL")+"'"
	cQuery += "   AND RA_FILIAL  = '"+xFilial("SRA")+"'"
	cQuery += "   AND JBL_CODCUR = '"+M->JD9_CODCUR+"'"
	cQuery += "   AND JBL_PERLET = '"+M->JD9_PERLET+"'"
	cQuery += "   AND JBL_HABILI = '"+M->JD9_HABILI+"'"
	cQuery += "   AND JBL_TURMA  = '"+M->JD9_TURMA+"'"
	cQuery += "   AND JBL_CODDIS = '"+M->JD9_CODDIS+"'"
	cQuery += "   AND JBL_MATPRF <> '"+Space(TamSx3("JBL_MATPRF")[1])+"'"
	if lSubTurma
		cQuery += "   AND JBL_SUBTUR = '"+M->JD9_SUBTUR+"'"
	endif
	cQuery += "   AND JBL_MATPRF = RA_MAT"
	cQuery += "   AND JBL.D_E_L_E_T_ = ' '"
	cQuery += "   AND SRA.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY RA_MAT"
		
else //2=Grade diaria

		cQuery := "SELECT DISTINCT RA_MAT, RA_NOME "
		cQuery += "  FROM " 
		cQuery += RetSQLName("JD2")+ " JD2, "
		cQuery += RetSQLName("SRA")+ " SRA "
		cQuery += " WHERE JD2_FILIAL = '"+xFilial("JD2")+"'"
		cQuery += "   AND RA_FILIAL  = '"+xFilial("SRA")+"'"
		cQuery += "   AND JD2_CODCUR = '"+M->JD9_CODCUR+"'"
		cQuery += "   AND JD2_PERLET = '"+M->JD9_PERLET+"'"
		cQuery += "   AND JD2_HABILI = '"+M->JD9_HABILI+"'"
		cQuery += "   AND JD2_TURMA  = '"+M->JD9_TURMA+"'"
		cQuery += "   AND JD2_CODDIS = '"+M->JD9_CODDIS+"'"
		cQuery += "   AND JD2_MATPRF <> '"+Space(TamSx3("JD2_MATPRF")[1])+"'"
		if lSubTurma
			cQuery += "   AND JD2_SUBTUR = '"+M->JD9_SUBTUR+"'"
		endif
		cQuery += "   AND JD2_MATPRF = RA_MAT"
		cQuery += "   AND JD2.D_E_L_E_T_ = ' '"
		cQuery += "   AND SRA.D_E_L_E_T_ = ' '"
		cQuery += " ORDER BY RA_MAT"
endif

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

dbSelectArea("SRA")
SRA->( dbSetOrder(1) ) //RA_FILIAL+RA_MAT

//Adiciona registros no TRB750PF
if (cAlias)->( Eof() ) //Se nao encontrar nenhum registro, adiciona uma linha em branco
	RecLock( "TRB750PF", .T. )
	TRB750PF->RA_MAT 	:= Space(TamSX3("RA_MAT")[1])
	TRB750PF->RA_NOME 	:= Space(TamSX3("RA_NOME")[1])
  	TRB750PF->( MsUnlock() )
else
	While (cAlias)->( !Eof() )
		RecLock( "TRB750PF", .T. )
		if (cAlias)->RA_MAT == M->JD9_MATPRF
			nRecno := TRB750PF->( RECNO() ) //Pega o Recno para ja posicionar no professor escolhido anteriormente
		endif
		TRB750PF->RA_MAT 	:= (cAlias)->RA_MAT
		TRB750PF->RA_NOME  	:= (cAlias)->RA_NOME
	  	TRB750PF->( MsUnlock() )
	  	(cAlias)->( dbSkip() )
	Enddo
endif

(cAlias)->( dbCloseArea() )

TRB750PF->( dbGoTop() )

oDlgSXB	:= MSDIALOG():Create()
oDlgSXB:cName := "oDlgSXB"
oDlgSXB:cCaption := STR0023 //"Professor"
oDlgSXB:nLeft := 0
oDlgSXB:nTop := 0
oDlgSXB:nWidth := 450
oDlgSXB:nHeight := 380
oDlgSXB:lShowHint := .F.
oDlgSXB:lCentered := .F.

@ 10,02 Say STR0024 Size 120,21 PIXEL OF oDlgSXB //"Selecione o(a) professor(a):"

oGridSel := MsSelect():New( "TRB750PF", , , aCpos, , , { 020, 002, 150, 220 } ,,, oDlgSXB )
oGridSel:oBrowse:BLDBLCLICK := {|| lRet := .T., SRA->( dbSeek(xFilial("SRA")+TRB750PF->RA_MAT) ), oDlgSXB:End() } 

oBtnOk:= TButton():Create(oDlgSXB)
oBtnOk:cName := "oBtnOk"
oBtnOk:cCaption := "Ok"
oBtnOk:nLeft := 05
oBtnOk:nTop  := 315
oBtnOk:nHeight := 20
oBtnOk:nWidth := 90
oBtnOk:lShowHint := .F.
oBtnOk:lReadOnly := .F.
oBtnOk:Align := 0
oBtnOk:bAction := {|| lRet := .T., SRA->( dbSeek(xFilial("SRA")+TRB750PF->RA_MAT) ), oDlgSXB:End() } 

//Posiciona no TRB caso a matricula do professor ja tenha sido informado antes
if nRecno > 0
	TRB750PF->( dbGoTo(nRecno) )
	SRA->( dbSeek(xFilial("SRA")+TRB750PF->RA_MAT) )
else
	//Desposiciona do primeiro registro a tabela SRA, pois qdo. monta o botao [OK] ja deixa posicionado no primeiro registro da SRA
	SRA->( dbSeek(xFilial("SRA")+Space(TamSX3("RA_MAT")[1])) )
endif

oBtnCancel := TButton():Create(oDlgSXB)
oBtnCancel:cName := "oBtnCancel"
oBtnCancel:cCaption := STR0022 //"Cancelar"
oBtnCancel:nLeft := 100
oBtnCancel:nTop  := 315
oBtnCancel:nHeight := 20
oBtnCancel:nWidth := 90
oBtnCancel:lShowHint := .F.
oBtnCancel:lReadOnly := .F.
oBtnCancel:Align := 0
oBtnCancel:bAction := {|| lRet := .F., oDlgSXB:End() } 

oDlgSXB:lCentered := .T.
oDlgSXB:Activate()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณApaga o arquivoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
TRB750PF->( dbCloseArea() )
FErase( cTRB750PF + GetDBExtension() )

RestArea( aArea )

Return lRet
                      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MenuDEF  บ Autor ณKaren Honda         บ Data ณ05/05/2009   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Implementa menu funcional                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Menus                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef()


Local  aRotina		:= 	{ 	{ STR0006, "axPesqui" 	, 0, 1},; 			 //"Pesquisar"
						  	{ STR0007, "ACA750Man"	, 0, 2},;		 	 //"Visualizar"
					  	  	{ STR0008, "ACA750Man"	, 0, 3, 81},; 		 //"Incluir"
					  	  	{ STR0009, "ACA750Man"	, 0, 4, 82},; 		 //"Alterar"
					  	  	{ STR0010, "ACA750Man"	, 0, 5, 3},; 		 //"Excluir"
					  	  	{ STR0019, "ACA750Rep"	, 0, 3}} 		     //"Replicar"					  	  	


Return aRotina
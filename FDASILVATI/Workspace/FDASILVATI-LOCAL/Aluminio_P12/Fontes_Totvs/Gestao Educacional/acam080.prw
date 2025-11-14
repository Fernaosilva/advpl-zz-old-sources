#Include "Protheus.ch"
#Include "Acam080.ch"                                                                                         
                                                                                                         
Static oAzul  		:= LoadBitmap( GetResources(), "BR_AZUL" )                                           
Static oVerde  		:= LoadBitmap( GetResources(), "BR_VERDE" )
Static oAmarelo		:= LoadBitmap( GetResources(), "BR_AMARELO" )                                                                                                                                                                                                                                                                                                                                                                                                                              
Static oVermelho	:= LoadBitmap( GetResources(), "BR_VERMELHO" )
Static oNoMarked  	:= LoadBitmap( GetResources(), 'LBNO' )
Static oMarked	  	:= LoadBitmap( GetResources(), 'LBOK' )
Static aAgrupar		:= {{.F.,STR0012}, {.F.,STR0013}, {.F.,STR0014}, {.F.,STR0178}} //Alunos / Curso / Unidade / "Responsแvel"



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAM080   บAutor  ณFernando Amorim     บ Data ณ 05/Mar/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de integracao entre o Gestao Educacional e o Fiscal, บฑฑ
ฑฑบ          ณcom geracao de notas fiscais a partir dos titulos da SE1.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ PROGRAMADOR ณ DATA    ณ BOPS ณ  MOTIVO DA ALTERACAO                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณIcaro Queirozณ27/Jul/07ณxxxxxxณ Revisao e tratamento de adequacao para ณฑฑ
ฑฑณ             ณ         ณ      ณ n Banco de Dados.                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ACAM080()

Local aCores 		:= {{ "JJ1_STATUS == '1'", "BR_AMARELO"	},;		// Simulacao
						{ "JJ1_STATUS == '2'", "BR_VERDE"  	},;		// Nota fiscal gerada 
						{ "JJ1_STATUS == '3'", "BR_AZUL"  	} }		// Em Andamento 
						
					

Private lMSSQL		:= "MSSQL"$Upper(TCGetDB())
Private lMySQL		:= "MYSQL"$Upper(TCGetDB())
Private lOracle		:= "ORACLE"$Upper(TCGetDB()) 
      
Private lExistJJ6	:= TCCanOpen(RetSqlName("JJ6"))
Private lExisE1PR	:= SE1->( FieldPos("E1_VLPROU") ) > 0

Private cCadastro	:= STR0001 						//Integra็ใo GE x Fiscal
Private aRotina		:= MenuDef()
Private nTamCur		:= TamSX3("JBE_CODCUR")[1]
Private nTamPer		:= TamSX3("JBE_PERLET")[1]
private cTES		:= GetNewPar("MV_ACFISTS", "")	// Tipo de Saida
private cProd		:= GetNewPar("MV_ACFISPR", "")	// Produto
private cCliente	:= GetNewPar("MV_ACFISCL", "")	// Cliente/Loja
private cCond		:= GetNewPar("MV_ACFISCP", "")	// Condicao de pagamento   
private lSimples	:= GetNewPar("MV_ACFISES", .F.) // Verifica se usa um filtro mais simples e sem valida็ใo se o aluno estแ ativo.
Private lMsErroAuto := .F.
Private lAluno      := .F. 
Private lRespo      := .F.
Private nTipFil		
Private nAgrupar

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()

//Ajusta Dicionario de Dados
AjustaSx()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAjuste de Base de Dadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
A080AtuBas()

dbSelectArea("JJ1")
dbSelectArea("JJ2")
dbSelectArea("JJ3")
dbSelectArea("JJ4")
dbSelectArea("JJ5")


ACmBrowse( 6, 1, 22, 75, "JJ1",,,,,, aCores )

Return( NIL )
             


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAM080   บAutor  ณFernando Amorim     บ Data ณ 05/Mar/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao de manutencao das simulacoes de integracao entre o   บฑฑ
ฑฑบ          ณGE e Fiscal. Inclusao, alteracao e visualizacao. Para       บฑฑ
ฑฑบ          ณexclusao e cancelamento ha funcoes especificas.             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACM080Man( cAlias, nReg, nOpc )
Local lRet			:= .F.
Local nSaveSX8		:= GetSX8Len()
Local aGrupos		:= {}
Local aUnidades		:= {}
Local aCursos		:= {{.F.,"",""}}
Local dData1		:= ctod( space(8) )
Local dData2		:= ctod( space(8) )
Local nValor		:= 1
Local lBolsas		:= .F.
Local lBaixa		:= .F.
Local aDefPrefs		:= ACPrefixo()
Local cQuery
Local lTdGrupos		:= .F.
Local lTdUnidades	:= .F.
Local lTdCursos		:= .F.
Local i  
Local aAlunos		:= {{"",""}}    
Local cRA			:= space(TamSx3("JBE_NUMRA")[1])
Local cPer			:= space(TamSx3("JBE_PERLET")[1])
Local cPerAnt		:= cPer
Local cAno			:= space(TamSx3("JBE_ANOLET")[1])   
Local cPerLetDe 	:= space(TamSx3("JBE_PERLET")[1])
Local cPerLetAte 	:= "ZZ"
Local cPerDeAnt 	:= cPerLetDe
Local cPerAteAnt 	:= cPerLetAte
Local cAnoAnt		:= cAno
Local oDlgFil,oAgrup,oGrdDef,oAgrupar,oLbData1,oData1,oLbData2,oData2,oLbValor,oValor,oBolsa,oLbAgrupar,oLbPrefixos,oFiltros,oLbGrupos,oGrupos,oUnidades,oLbUnidades,oLbCursos,oCursos,oBtCancel,oTdGrupos,oTdUnidades,oTdCursos,oBtProsseguir,oTipdata,oSeldata,oSelaluno,oTipFil,oSelTip,oAlunos,oRa,oBtAdd,oBtRemov,oLbAno,oPer,oAno,oLot,oLote,oBaixa,oLbPerLetD,oLbPerLetA,oPerLetDe,oPerLetAte
Local cUsado  		:= ""

Private cNumPro		:= if( nOpc == 3, CriaVar("JJ1_NUMPRO"), JJ1->JJ1_NUMPRO )
Private nTipdata 
Private cLote 
Private oPrefixos
Private aPrefixos	:= {}
Private oTdPrefixos
Private lTdPrefixos	:= .F.
Private aHeader := {}
Private aCols := {}

If nOpc == 3
	cLote := space(TamSx3("JJ1_LOTE")[1])
Endif
        
// Ponto de Entrada utilizado para realizar o processamento para a regra de diferimento, 
// conforme customizacao solicitada para o cliente IBTA.
// Ponto criado e rotina customizada em 22/01/08 por Carlos Queiroz/Bruno Borges.
	If ExistBlock("ACADIF80")
		if ExecBlock("ACADIF80",.f.,.f.)
			return .f.
		endif
	ENDIF
// busca os filtros do processo
JJ3->( dbSetOrder(1) )

aAgrupar := {{.F.,STR0012}, {.F.,STR0013}, {.F.,STR0014}, {.F.,STR0178}}
if nOpc <> 3
	for i := 1 to len( aAgrupar )
		if JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"AG"+Str(i,1) ) )
		    aAgrupar[i,1] := .T. 
		    If aAgrupar[i,1]
		    	nAgrupar := i
		    Endif
		endif
	next i

	if JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"D1" ) )
		dData1 := stod( JJ3->JJ3_CONTEU )
	endif

	if JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"D2" ) )
		dData2 := stod( JJ3->JJ3_CONTEU )
	endif

	if JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"TV" ) )
		nValor := val( JJ3->JJ3_CONTEU )
	endif

	if JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"BO" ) )
		lBolsas := &(JJ3->JJ3_CONTEU)
	endif    
		
	if JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"VE" ) )
		nTipdata := val(JJ3->JJ3_CONTEU)
	endif 
	
	if JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"AN" ) )
		cAno := JJ3->JJ3_CONTEU
	endif 
	
	if JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"PE" ) )
		cPer := JJ3->JJ3_CONTEU
	endif  
	
	if JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"PD" ) )
		cPerLetDe := JJ3->JJ3_CONTEU
	endif
	
	if JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"PA" ) )
		cPerLetAte := JJ3->JJ3_CONTEU
	endif
	
	if JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"LO" ) )
		cLote := JJ3->JJ3_CONTEU	 
	Endif

	if JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"BA" ) )
		lBaixa := &(JJ3->JJ3_CONTEU)	 
	Endif
	
	If JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"DP" ) )
		nTipFil := val(JJ3->JJ3_CONTEU) 
	EndIf	
	
endif

// Ponto de Entrada para adicionar Prefixos Customizados pelo Cliente 27/04/2007 - Anhembi Morumbi.
If ExistBlock( "AM080Pre" )
	aDefPrefs := ExecBlock( "AM080Pre", .f., .f., {aDefPrefs} )
Endif

// Alimenta a aCols com os prefixos disponiveis no GE
// para integracao, somente estes prefixos serao validos
aEval( aDefPrefs, {|x| aAdd( aCols, {oNoMarked, x, "3", .F.} ) } )
if nOpc == 3
	aEval( aCols, {|x| x[1] := oMarked } )
else
	for i:=1 to len(aCols)
		if JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"PR"+aCols[i][2] ) )
			aCols[i][1] := oMarked
			aCols[i][3] := SubStr(JJ3->JJ3_CONTEU,5,1)
		endif
	next i
endif
lTdPrefixos := aScan( aCols, {|x| x[1]==oNoMarked } ) == 0

aPrefixos := aClone( aCols )

// Alimenta grupos de cursos
cQuery := "select distinct X5_CHAVE CHAVE, X5_DESCRI DESCRI"
cQuery += "  from "+RetSQLName("SX5")
cQuery += " where X5_FILIAL = '"+xFilial("SX5")+"' and D_E_L_E_T_ = ' '"
cQuery += "   and X5_TABELA = 'FC'"
cQuery += " ORDER BY X5_DESCRI "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRY080", .F., .F.)

while QRY080->( !eof() )
	aAdd( aGrupos, {nOpc <> 3 .and. JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"GR"+QRY080->CHAVE ) ), QRY080->DESCRI, QRY080->CHAVE} )
	QRY080->( dbSkip() )
end

if Empty( aGrupos )
	aAdd( aGrupos, {.F., '', ''} )
endif
lTdGrupos := aScan( aGrupos, {|x| !x[1] } ) == 0
QRY080->( dbCloseArea() )

// Alimenta unidades
cQuery := "select distinct JA3_CODLOC CHAVE, JA3_DESLOC DESCRI"
cQuery += "  from "+RetSQLName("JA3")
cQuery += " where JA3_FILIAL = '"+xFilial("JA3")+"' and D_E_L_E_T_ = ' '"

cQuery += " order by JA3_DESLOC "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRY080", .F., .F.)

while QRY080->( !eof() )
	aAdd( aUnidades, {nOpc <> 3 .and. JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"UN"+QRY080->CHAVE ) ), QRY080->DESCRI, QRY080->CHAVE} )
	QRY080->( dbSkip() )
end
if Empty( aUnidades )
	aAdd( aUnidades, {.F., '', ''} )
endif
lTdUnidades := aScan( aUnidades, {|x| !x[1] } ) == 0
QRY080->( dbCloseArea() )


// Seta uma area de trabalho qualquer
dbSelectArea("JJ1")

oDlgFil := MSDIALOG():Create()
oDlgFil:cName := "oDlgFil"
oDlgFil:cCaption := STR0001 + " - " +STR0006+STR0018+cNumPro
oDlgFil:nLeft := 0
oDlgFil:nTop := 0
oDlgFil:nWidth := 990
oDlgFil:nHeight := 480
oDlgFil:lShowHint := .F.
oDlgFil:lCentered := .T.

oDefinicoes := TGROUP():Create(oDlgFil)
oDefinicoes:cName := "oDefinicoes"
oDefinicoes:cCaption := STR0019 //Defini็๕es
oDefinicoes:nLeft := 2
oDefinicoes:nTop := 2
oDefinicoes:nWidth := 980
oDefinicoes:nHeight := 185
oDefinicoes:lShowHint := .F.
oDefinicoes:lReadOnly := .F.
oDefinicoes:Align := 0
oDefinicoes:lVisibleControl := .T.

oLbAgrupar := TGROUP():Create(oDlgFil)
oLbAgrupar:cName := "oLbAgrupar"
oLbAgrupar:cCaption := STR0020 //Agrupar por:
oLbAgrupar:nLeft := 9
oLbAgrupar:nTop := 16
oLbAgrupar:nWidth := 115
oLbAgrupar:nHeight := 164
oLbAgrupar:lShowHint := .F.
oLbAgrupar:lReadOnly := .F.
oLbAgrupar:Align := 0
oLbAgrupar:lVisibleControl := .T.

If nOpc == 3 
	nAgrupar := 1   
	aAgrupar[1][1] := .T.
Endif 
  		
oAgrupar:= TRADMENU():Create(oDlgFil)
oAgrupar:cName := "oAgrupar"
oAgrupar:nLeft := 12
oAgrupar:nTop := 40
oAgrupar:nWidth := 100
oAgrupar:nHeight := 140
oAgrupar:lShowHint := .F.
oAgrupar:Align := 0
oAgrupar:cVariable := "nAgrupar"
oAgrupar:bSetGet := {|u| If(PCount()>0,nAgrupar:=u,nAgrupar) }
oAgrupar:lVisibleControl := .T. 
oAgrupar:aItems := { STR0012, STR0013, STR0014, STR0178}     // "Alunos"--"Cursos"--"Unidade"--"Responsแvel"
oAgrupar:nOption := nAgrupar
oAgrupar:bChange := { || ac080VaGru(nOpc, @oAlunos, @aAlunos, @oCursos, @aCursos, cAno, cPer, oTdCursos, @lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte) }
oAgrupar:bWhen:={ ||If(nOpc==3,.T.,.F.) }

oSelAluno := TSAY():Create(oDlgFil)
oSelAluno :cName := "oSelAluno"
oSelAluno :cCaption := STR0179 //"RA do Aluno:"
oSelAluno :nLeft :=150
oSelAluno :nTop := 18
oSelAluno :nWidth := 100
oSelAluno :nHeight := 16
oSelAluno :lShowHint := .F.
oSelAluno :lReadOnly := .F.
oSelAluno :Align := 0
oSelAluno :lVisibleControl := .T.
oSelAluno :lWordWrap := .F.
oSelAluno :lTransparent := .F.

oRa := TGET():Create(oDlgFil)
oRa :cName := "oRa"
oRa :nLeft := 220
oRa :nTop := 18
oRa :nWidth := 120
oRa :nHeight := 20
oRa :lShowHint := .F.
oRa :Align := 0
oRa :cVariable := "cRa"
oRa :bSetGet := {|u| If(PCount()>0,cRa:=u,cRa) }
oRa :lVisibleControl := .T.
oRa :lPassword := .F.
oRa :Picture := "@!"
oRa :lHasButton := .F.
oRa :cF3:="JA2"
oRa :bWhen:={ ||If(nOpc==3,.T.,.F.) } 

oAlunos := TWBrowse():New( 40/2/*<nRow>*/, 150/2/*<nCol>*/, 386/2/*<nWidth>*/, 135/2/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, {STR0205,STR0206} /*"R.A. ", "Nome do Aluno"[\{<aHeaders>\}]*/, {70, 180}/*[\{<aColSizes>\}]*/, oDlgFil/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //"Op็๕es"
oAlunos :SetArray(aAlunos)
oAlunos :bLine := {|| { aAlunos[oAlunos:nAt,1], aAlunos[oAlunos:nAt,2] } }

If nOpc <> 3
	Ac80FilAlu(cNumPro,@aAlunos, @oAlunos)
Endif	

oBtAdd	:= TBtnBmp2():New( 20, 360, 30, 20, "DOWN"  , /*<cResName2>*/, /*<cBmpFile1>*/, /*<cBmpFile2>*/, {|| ac080Add(nOpc,@oAlunos,@aAlunos,@cRa,@oRa) } , oDlgFil, STR0180 /*"Adicionar" <cMsg>*/,{ ||If(nOpc==3,.T.,.F.) }, /*<.adjust.>*/, /*<.lUpdate.>*/ ) //"Mover para cima"
oBtRemov:= TBtnBmp2():New( 20, 380, 30, 20, "UP"  , /*<cResName2>*/, /*<cBmpFile1>*/, /*<cBmpFile2>*/, {|| ac080Remov(nOpc,@oAlunos,@aAlunos) } , oDlgFil, STR0181  /*"Remover" <cMsg>*/, { ||If(nOpc==3,.T.,.F.) }/*{|| oListVar:nAt > 1 }*/ /*<{uWhen}>*/, /*<.adjust.>*/, /*<.lUpdate.>*/ ) //"Mover para cima"			

    
oSeldata:= TGROUP():Create(oDlgFil)
oSeldata:cName := "oSeldata"
oSeldata:cCaption := STR0182 //"Por data"
oSeldata:nLeft := 560
oSeldata:nTop := 14
oSeldata:nWidth := 145
oSeldata:nHeight := 100
oSeldata:lShowHint := .F.
oSeldata:lReadOnly := .F.
oSeldata:Align := 0
oSeldata:lVisibleControl := .T.

If nOpc == 3
	nTipdata	:= 1 
Endif

oTipdata := TRADMENU():Create(oDlgFil)
oTipdata:cName := "oTipdata"
oTipdata:nLeft := 565
oTipdata:nTop := 22
oTipdata:nWidth := 100
oTipdata:nHeight := 40
oTipdata:lShowHint := .F.
oTipdata:Align := 0
oTipdata:cVariable := "ntipdata"
oTipdata:bSetGet := {|u| If(PCount()>0,nTipdata:=u,nTipdata) }
oTipdata:lVisibleControl := .T.
oTipdata:aItems := {STR0183,STR0184} //Emissใo, Vencimento
oTipdata:nOption := nTipdata
oTipdata:bWhen :={ ||If(nOpc==3,.T.,.F.) }	

oLbData1 := TSAY():Create(oDlgFil)
oLbData1:cName := "oLbData1"
oLbData1:cCaption := STR0021 //Data inicial:
oLbData1:nLeft := 565
oLbData1:nTop := 58
oLbData1:nWidth := 70
oLbData1:nHeight := 16
oLbData1:lShowHint := .F.
oLbData1:lReadOnly := .F.
oLbData1:Align := 0
oLbData1:lVisibleControl := .T.
oLbData1:lWordWrap := .F.
oLbData1:lTransparent := .F.
				
oData1 := TGET():Create(oDlgFil)
oData1:cName := "oData1"
oData1:nLeft := 620
oData1:nTop := 56
oData1:nWidth := 70
oData1:nHeight := 21
oData1:lShowHint := .F.
oData1:Align := 0
oData1:cVariable := "dData1"
oData1:bSetGet := {|u| If(PCount()>0,dData1:=u,dData1) }
oData1:lVisibleControl := .T.
oData1:lPassword := .F.
oData1:Picture := "@D"
oData1:lHasButton := .F.
oData1:bWhen :={ ||If(nOpc==3,.T.,.F.) }	

oLbData2 := TSAY():Create(oDlgFil)
oLbData2:cName := "oLbData2"
oLbData2:cCaption := STR0022 //Data final:
oLbData2:nLeft := 565
oLbData2:nTop := 83
oLbData2:nWidth := 65
oLbData2:nHeight := 16
oLbData2:lShowHint := .F.
oLbData2:lReadOnly := .F.
oLbData2:Align := 0
oLbData2:lVisibleControl := .T.
oLbData2:lWordWrap := .F.
oLbData2:lTransparent := .F.

oData2 := TGET():Create(oDlgFil)
oData2:cName := "oData2"
oData2:nLeft := 620
oData2:nTop := 81
oData2:nWidth := 70
oData2:nHeight := 21
oData2:lShowHint := .F.
oData2:Align := 0
oData2:cVariable := "dData2"
oData2:bSetGet := {|u| If(PCount()>0,dData2:=u,dData2) }
oData2:lVisibleControl := .T.
oData2:lPassword := .F.
oData2:Picture := "@D"
oData2:lHasButton := .F.
oData2:bWhen :={ ||If(nOpc==3,.T.,.F.) }	        
		        
oLbValor := TSAY():Create(oDlgFil)
oLbValor:cName := "oLbValor"
oLbValor:cCaption := "Valor a considerar: " 
oLbValor:nLeft := 565
oLbValor:nTop := 115
oLbValor:nWidth := 145
oLbValor:nHeight := 16
oLbValor:lShowHint := .F.
oLbValor:lReadOnly := .F.
oLbValor:Align := 0
oLbValor:lVisibleControl := .T.
oLbValor:lWordWrap := .F.
oLbValor:lTransparent := .F. 

oValor := TRADMENU():Create(oDlgFil)
oValor:cName := "oValor"
oValor:nLeft := 565
oValor:nTop := 130
oValor:nWidth := 60
oValor:nHeight := 40
oValor:lShowHint := .F.
oValor:Align := 0
oValor:cVariable := "nValor"
oValor:bSetGet := {|u| If(PCount()>0,nValor:=u,nValor) }
oValor:lVisibleControl := .T.
oValor:aItems := {STR0024,STR0025} //Lํquido,Bruto
oValor:nOption := nValor
oValor:bWhen :={ ||If(nOpc==3,.T.,.F.) }

oBaixa := TCHECKBOX():Create(oDlgFil)
oBaixa:cName := "oBaixa"
oBaixa:cCaption := "Baixados"
oBaixa:nLeft := 630
oBaixa:nTop := 130
oBaixa:nWidth := 70
oBaixa:nHeight := 16
oBaixa:lShowHint := .F.
oBaixa:Align := 0
oBaixa:cVariable := "lBaixa"
oBaixa:bSetGet := {|u| If(PCount()>0,lBaixa:=u,lBaixa) }
oBaixa:lVisibleControl := .T.
oBaixa:bChange := {|| AcChgPrfx(lBaixa) }
oBaixa:bWhen :={ ||If(nOpc==3,.T.,.F.) }

oBolsa := TCHECKBOX():Create(oDlgFil)
oBolsa:cName := "oBolsa"
oBolsa:cCaption := "Desc. bolsas"
oBolsa:nLeft := 630
oBolsa:nTop := 150
oBolsa:nWidth := 90
oBolsa:nHeight := 16
oBolsa:lShowHint := .F.
oBolsa:Align := 0
oBolsa:cVariable := "lBolsas"
oBolsa:bSetGet := {|u| If(PCount()>0,lBolsas:=u,lBolsas) }
oBolsa:lVisibleControl := .T.
oBolsa:bWhen :={ ||If(nOpc==3,.T.,.F.) }	

oLbPrefixos := TSAY():Create(oDlgFil)
oLbPrefixos:cName := "oLbPrefixos"
oLbPrefixos:cCaption := STR0026 //Prefixos:
oLbPrefixos:nLeft := 725
oLbPrefixos:nTop := 16
oLbPrefixos:nWidth := 50
oLbPrefixos:nHeight := 16
oLbPrefixos:lShowHint := .F.
oLbPrefixos:lReadOnly := .F.
oLbPrefixos:Align := 0
oLbPrefixos:lVisibleControl := .T.
oLbPrefixos:lWordWrap := .F.
oLbPrefixos:lTransparent := .F.

oTdPrefixos := TCHECKBOX():Create(oDlgFil)
oTdPrefixos:cName := "oTdPrefixos"
oTdPrefixos:cCaption := STR0027 //Todos
oTdPrefixos:nLeft := 920
oTdPrefixos:nTop := 15
oTdPrefixos:nWidth := 55
oTdPrefixos:nHeight := 16
oTdPrefixos:lShowHint := .F.
oTdPrefixos:Align := 0
oTdPrefixos:cVariable := "lTdPrefixos"
oTdPrefixos:bSetGet := {|u| If(PCount()>0,lTdPrefixos:=u,lTdPrefixos) }
oTdPrefixos:lVisibleControl := .T.
oTdPrefixos:bChange := {|| AcMkAllPfx() }
oTdPrefixos:bWhen :={ ||If(nOpc==3,.T.,.F.) }

dbSelectArea("SX3")
dbSetOrder(2)
SX3->( dbSeek("JAI_PROEFI") )
cUsado := SX3->X3_USADO

//				Titulo		, Campo			, Picture, Tamanho, Decimal , Valid			, Usado	 , Tipo, Arquivo, Contexto 
Aadd(aHeader,{ " "			, "CMP_MRKPFX"	, "@BMP" , 		 1, 	0	, nil			, nil    , nil , nil    , " " } )
Aadd(aHeader,{ "Prefixo"	, "CMP_PREFIX"	, "@!"	 , 		 3, 	0	, nil  			, nil  	 , "C" , nil    , " " } )
Aadd(aHeader,{ "Considerar"	, "CMP_TIPSEL"	, "@!"	 , 		 1,		0	, "Ac080Clona()", cUsado , "C" , nil	, " " } )

//GetDados PREFIXOS
oPrefixos := MsGetDados():New(18,360,87,488,3,,,,.F.,,,,Len(aCols)) 
oPrefixos:LCANEDITLINE := .F.
oPrefixos:aInfo[3][2] := STR0262 //"1=Baixados;2=Nใo Baixados;3=Todos"
oPrefixos:OBROWSE:aColumns[3]:bData := {|| GETX3BOX(STR0262,3,1) } //"1=Baixados;2=Nใo Baixados;3=Todos"
//When para controlar quando sera editavel cada campo da GetDados de Prefixos
oPrefixos:aInfo[1,4] := 'AM080EdCol()'
oPrefixos:aInfo[2,4] := '.F.' //Nao permite editar a 2a. coluna
oPrefixos:aInfo[3,4] := 'AM080EdCol()'
oPrefixos:OBROWSE:BWHEN := { || nOpc==3 }

oFiltros := TGROUP():Create(oDlgFil)
oFiltros:cName := "oFiltros"
oFiltros:cCaption := STR0028 //Filtros
oFiltros:nLeft := 2
oFiltros:nTop := 200
oFiltros:nWidth := 980
oFiltros:nHeight := 200
oFiltros:lShowHint := .F.
oFiltros:lReadOnly := .F.
oFiltros:Align := 0
oFiltros:lVisibleControl := .T.

oLbGrupos := TSAY():Create(oDlgFil)
oLbGrupos:cName := "oLbGrupos"
oLbGrupos:cCaption := STR0029 //Grupos de cursos:
oLbGrupos:nLeft := 9
oLbGrupos:nTop := 213
oLbGrupos:nWidth := 100
oLbGrupos:nHeight := 16
oLbGrupos:lShowHint := .F.
oLbGrupos:lReadOnly := .F.
oLbGrupos:Align := 0
oLbGrupos:lVisibleControl := .T.
oLbGrupos:lWordWrap := .F.
oLbGrupos:lTransparent := .F.

oTdGrupos := TCHECKBOX():Create(oDlgFil)
oTdGrupos:cName := "oTdGrupos"
oTdGrupos:cCaption := STR0027 //Todos
oTdGrupos:nLeft := 184
oTdGrupos:nTop := 210
oTdGrupos:nWidth := 55
oTdGrupos:nHeight := 16
oTdGrupos:lShowHint := .F.
oTdGrupos:Align := 0
oTdGrupos:cVariable := "lTdGrupos"
oTdGrupos:bSetGet := {|u| If(PCount()>0,lTdGrupos:=u,lTdGrupos) }
oTdGrupos:lVisibleControl := .T.
oTdGrupos:bChange := {|| Todos( @oGrupos, @aGrupos, lTdGrupos ), Ac080VlCur(@oCursos,@aCursos,cAno,cPer,nOpc, oTdCursos, @lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte) }
oTdGrupos:bWhen :={ ||If(nOpc==3,.T.,.F.) }

oGrupos := TWBrowse():New( 230/2/*<nRow>*/, 9/2/*<nCol>*/, 230/2/*<nWidth>*/, 148/2/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, {" ", ""}/*[\{<aHeaders>\}]*/, {12, 180}/*[\{<aColSizes>\}]*/, oDlgFil/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //"Op็๕es"
oGrupos:SetArray(aGrupos)
oGrupos:bLine := {|| { if(aGrupos[oGrupos:nAt,1], oMarked, oNoMarked), aGrupos[oGrupos:nAt,2] } }
oGrupos:bLDblClick := {|| Click( @oGrupos, @aGrupos, @lTdGrupos ), oTdGrupos:Refresh(), Ac080VlCur(@oCursos,@aCursos,cAno,cPer,nOpc, oTdCursos, @lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte) }

oGrupos:lHScroll := .F.
oGrupos:lNoHScroll := .T.
oGrupos:lReadOnly := .F.
oGrupos:bWhen :={ ||If(nOpc==3,.T.,.F.) }	

oLbUnidades := TSAY():Create(oDlgFil)
oLbUnidades:cName := "oLbUnidades"
oLbUnidades:cCaption := STR0030 //Unidades:
oLbUnidades:nLeft := 247
oLbUnidades:nTop := 213
oLbUnidades:nWidth := 65
oLbUnidades:nHeight := 16
oLbUnidades:lShowHint := .F.
oLbUnidades:lReadOnly := .F.
oLbUnidades:Align := 0
oLbUnidades:lVisibleControl := .T.
oLbUnidades:lWordWrap := .F.
oLbUnidades:lTransparent := .F.

oTdUnidades := TCHECKBOX():Create(oDlgFil)
oTdUnidades:cName := "oTdUnidades"
oTdUnidades:cCaption := STR0027 //Todos
oTdUnidades:nLeft := 410
oTdUnidades:nTop := 210
oTdUnidades:nWidth := 55
oTdUnidades:nHeight := 16
oTdUnidades:lShowHint := .F.
oTdUnidades:Align := 0
oTdUnidades:cVariable := "lTdUnidades"
oTdUnidades:bSetGet := {|u| If(PCount()>0,lTdUnidades:=u,lTdUnidades) }
oTdUnidades:lVisibleControl := .T.
oTdUnidades:bChange := {|| Todos( @oUnidades, @aUnidades, lTdUnidades ), Ac080VlCur(@oCursos,@aCursos,cAno,cPer,nOpc, oTdCursos, @lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte) }
oTdUnidades:bWhen :={ ||If(nOpc==3,.T.,.F.) }

oUnidades := TWBrowse():New( 230/2/*<nRow>*/, 247/2/*<nCol>*/, 220/2/*<nWidth>*/, 148/2/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, {" ", ""}/*[\{<aHeaders>\}]*/, {12, 180}/*[\{<aColSizes>\}]*/, oDlgFil/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //"Op็๕es"
oUnidades:SetArray(aUnidades)
oUnidades:bLine := {|| { if(aUnidades[oUnidades:nAt,1], oMarked, oNoMarked), aUnidades[oUnidades:nAt,2] } }
oUnidades:bLDblClick := {|| Click( @oUnidades, @aUnidades, @lTdUnidades ), oTdUnidades:Refresh(), Ac080VlCur(@oCursos,@aCursos,cAno,cPer,nOpc, oTdCursos, @lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte), .T. }

oUnidades:lHScroll := .F.
oUnidades:lNoHScroll := .T.
oUnidades:lReadOnly := .F.
oUnidades:bWhen :={ ||If(nOpc==3,.T.,.F.) }	

oLbCursos := TSAY():Create(oDlgFil)
oLbCursos:cName := "oLbCursos"
oLbCursos:cCaption := STR0031 //Cursos:
oLbCursos:nLeft := 475
oLbCursos:nTop := 213
oLbCursos:nWidth := 65
oLbCursos:nHeight := 16
oLbCursos:lShowHint := .F.
oLbCursos:lReadOnly := .F.
oLbCursos:Align := 0
oLbCursos:lVisibleControl := .T.
oLbCursos:lWordWrap := .F.
oLbCursos:lTransparent := .F.

oLbAno := TSAY():Create(oDlgFil)
oLbAno:cName := "oLbAno"
oLbAno:cCaption := STR0185    //Ano / Perํodo
oLbAno:nLeft := 550
oLbAno:nTop := 213
oLbAno:nWidth := 65
oLbAno:nHeight := 16
oLbAno:lShowHint := .F.
oLbAno:lReadOnly := .F.
oLbAno:Align := 0
oLbAno:lVisibleControl := .T.
oLbAno:lWordWrap := .F.
oLbAno:lTransparent := .F. 

oAno := TGET():Create(oDlgFil)
oAno :cName := "oAno"
oAno :nLeft := 620
oAno :nTop := 210
oAno :nWidth := 40
oAno :nHeight := 20
oAno :lShowHint := .F.
oAno :Align := 0
oAno :cVariable := "cAno"
oAno :bSetGet := {|u| If(PCount()>0,cAno:=u,cAno) }
oAno :lVisibleControl := .T.
oAno :lPassword := .F.
oAno :Picture := "@!"
oAno :lHasButton := .F. 
oAno :bValid := {|| if(cAnoAnt<>cAno, cPer:=Space(TamSx3("JBE_PERLET")[1]), Nil), cAnoAnt:=cAno }	
oAno :bWhen :={ ||If(nOpc==3,.T.,.F.) }
	
oPer := TGET():Create(oDlgFil)
oPer :cName := "oPer"
oPer :nLeft := 667
oPer :nTop := 210
oPer :nWidth := 30
oPer :nHeight := 20
oPer :lShowHint := .F.
oPer :Align := 0
oPer :cVariable := "cPer"
oPer :bSetGet := {|u| If(PCount()>0,cPer:=u,cPer) }
oPer :lVisibleControl := .T.
oPer :lPassword := .F.
oPer :Picture := "@!"
oPer :lHasButton := .F.
oPer :bValid := {|| if(cPerAnt<>cPer,Ac080VlCur(@oCursos,@aCursos,cAno,cPer,nOpc, @oTdCursos, @lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte),Nil), cPerAnt:=cPer }	
oPer :bWhen :={ ||If(nOpc==3,.T.,.F.) }	

oLbPerLetD:= TSAY():Create(oDlgFil)
oLbPerLetD:cName := "oLbPerLetD"
oLbPerLetD:cCaption := STR0263 //"Per.Let. De:"
oLbPerLetD:nLeft := 740
oLbPerLetD:nTop := 213
oLbPerLetD:nWidth := 65
oLbPerLetD:nHeight := 16
oLbPerLetD:lShowHint := .F.
oLbPerLetD:lReadOnly := .F.
oLbPerLetD:Align := 0
oLbPerLetD:lVisibleControl := .T.
oLbPerLetD:lWordWrap := .F.
oLbPerLetD:lTransparent := .F. 

oPerLetDe:= TGET():Create(oDlgFil)
oPerLetDe:cName := "oPerLetDe"
oPerLetDe:nLeft := 797
oPerLetDe:nTop := 210
oPerLetDe:nWidth := 30
oPerLetDe:nHeight := 20
oPerLetDe:lShowHint := .F.
oPerLetDe:Align := 0
oPerLetDe:cVariable := "cPerLetDe"
oPerLetDe:bSetGet := {|u| If(PCount()>0,cPerLetDe:=u,cPerLetDe) }
oPerLetDe:lVisibleControl := .T.
oPerLetDe:lPassword := .F.
oPerLetDe:Picture := "@!"
oPerLetDe:lHasButton := .F. 
oPerLetDe:bValid := {|| if(cPerDeAnt<>cPerLetDe,Ac080VlCur(@oCursos,@aCursos,cAno,cPer,nOpc, @oTdCursos, @lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte),nil), cPerDeAnt:=cPerLetDe }	
oPerLetDe:bWhen :={ ||If(nOpc==3,.T.,.F.) }

oLbPerLetA:= TSAY():Create(oDlgFil)
oLbPerLetA:cName := "oLbPerLetA"
oLbPerLetA:cCaption := STR0264 //"At้:"
oLbPerLetA:nLeft := 838
oLbPerLetA:nTop := 213
oLbPerLetA:nWidth := 65
oLbPerLetA:nHeight := 16
oLbPerLetA:lShowHint := .F.
oLbPerLetA:lReadOnly := .F.
oLbPerLetA:Align := 0
oLbPerLetA:lVisibleControl := .T.
oLbPerLetA:lWordWrap := .F.
oLbPerLetA:lTransparent := .F. 
	
oPerLetAte:= TGET():Create(oDlgFil)
oPerLetAte:cName := "oPerLetAte"
oPerLetAte:nLeft := 860
oPerLetAte:nTop := 210
oPerLetAte:nWidth := 30
oPerLetAte:nHeight := 20
oPerLetAte:lShowHint := .F.
oPerLetAte:Align := 0
oPerLetAte:cVariable := "cPerLetAte"
oPerLetAte:bSetGet := {|u| If(PCount()>0,cPerLetAte:=u,cPerLetAte) }
oPerLetAte:lVisibleControl := .T.
oPerLetAte:lPassword := .F.
oPerLetAte:Picture := "@!"
oPerLetAte:lHasButton := .F.
oPerLetAte:bValid := {|| if(cPerAteAnt<>cPerLetAte,Ac080VlCur(@oCursos,@aCursos,cAno,cPer,nOpc, @oTdCursos, @lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte),nil), cPerAteAnt:=cPerLetAte }
oPerLetAte:bWhen :={ ||If(nOpc==3,.T.,.F.) }	

oTdCursos := TCHECKBOX():Create(oDlgFil)
oTdCursos:cName := "oTdCursos"
oTdCursos:cCaption := STR0027 //Todos
oTdCursos:nLeft := 925
oTdCursos:nTop := 210
oTdCursos:nWidth := 55
oTdCursos:nHeight := 16
oTdCursos:lShowHint := .F.
oTdCursos:Align := 0
oTdCursos:cVariable := "lTdCursos"
oTdCursos:bSetGet := {|u| If(PCount()>0,lTdCursos:=u,lTdCursos) }
oTdCursos:lVisibleControl := .T.
oTdCursos:bChange := {|| if(len(aCursos)==1 .and. empty(aCursos[1][2]), (lTdCursos:=.F., oTdCursos:Refresh()), Todos( @oCursos, @aCursos, lTdCursos ) ) }
oTdCursos:bWhen :={ ||If(nOpc==3,.T.,.F.) }

oCursos := TWBrowse():New( 115/*<nRow>*/, 238/*<nCol>*/, 250/*<nWidth>*/, 74/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, {" ", "", " "}/*[\{<aHeaders>\}]*/, {12, 240, 25}/*[\{<aColSizes>\}]*/, oDlgFil/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //"Op็๕es"
oCursos:SetArray(aCursos)
oCursos:bLine := {|| {if(aCursos[oCursos:nAt,1], oMarked, oNoMarked), aCursos[oCursos:nAt,2], aCursos[oCursos:nAt,3] } }
oCursos:bLDblClick := {|| if(len(aCursos)==1 .and. empty(aCursos[1][2]), Nil, (Click(@oCursos, @aCursos, @lTdCursos), oTdCursos:Refresh()) ) }

oCursos:lHScroll := .F.
oCursos:lNoHScroll := .T.
oCursos:lReadOnly := .F.
oCursos:bWhen :={ ||If(nOpc==3,.T.,.F.) }
	
If nOpc <> 3
	Ac080VlCur(@oCursos,@aCursos,cAno,cPer,nOpc, oTdCursos, @lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte)
Endif		
	
oLot := TSAY():Create(oDlgFil)
oLot :cName := "oLot"
oLot :cCaption := STR0186 //"Lote:"
oLot :nLeft :=360
oLot :nTop := 430
oLot :nWidth := 35
oLot :nHeight := 16
oLot :lShowHint := .F.
oLot :lReadOnly := .F.
oLot :Align := 0
oLot :lVisibleControl := .T.
oLot :lWordWrap := .F.
oLot :lTransparent := .F.

oLote := TGET():Create(oDlgFil)
oLote :cName := "oLote"
oLote :nLeft := 390
oLote :nTop := 430
oLote :nWidth := 121
oLote :nHeight := 20
oLote :lShowHint := .F.
oLote :Align := 0
oLote :cVariable := "cLote"
oLote :bSetGet := {|u| If(PCount()>0,cLote:=u,cLote) }
oLote :lVisibleControl := .T.
oLote :lPassword := .F.
oLote :Picture := "@!"
oLote :lHasButton := .F.
oLote :bWhen:={ ||If(nOpc==3,.T.,.F.) } 
   		
oSelTip:= TGROUP():Create(oDlgFil)
oSelTip:cName := "oSelTip"
oSelTip:cCaption := STR0187 //"Selecionar alunos: "
oSelTip:nLeft := 535
oSelTip:nTop := 398
oSelTip:nWidth := 113
oSelTip:nHeight := 53
oSelTip:lShowHint := .F.
oSelTip:lReadOnly := .F.
oSelTip:Align := 0
oSelTip:lVisibleControl := .T.

If nOpc == 3		
	nTipFil	:= 1  //"1=Padrใo"; "2=Diferimento"
Endif

oTipFil := TRADMENU():Create(oDlgFil)
oTipFil:cName := "oTipFil"
oTipFil:nLeft := 545
oTipFil:nTop := 410
oTipFil:nWidth := 100
oTipFil:nHeight := 40
oTipFil:lShowHint := .F.
oTipFil:Align := 0
oTipFil:cVariable := "nTipFil"
oTipFil:bSetGet := {|u| If(PCount()>0,nTipFil:=u,nTipFil) }
oTipFil:lVisibleControl := .T.
oTipFil:aItems := {STR0188,STR0189} //"Padrใo"###"Diferimento"
oTipFil:nOption := nTipFil
oTipFil:bWhen :={ ||If(nOpc==3,.T.,.F.) }	
oTipFil:bChange:= { || Ac080VlCur(@oCursos,@aCursos,cAno,cPer,nOpc, oTdCursos, @lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte) }

if nOpc == 3
	oBtProsseguir := TButton():Create(oDlgFil)
	oBtProsseguir:cName := "oBtProsseguir"
	oBtProsseguir:cCaption := STR0190  //"Gravar Simula็ใo"
	oBtProsseguir:nLeft := 658
	oBtProsseguir:nTop := 427
	oBtProsseguir:nWidth := 90
	oBtProsseguir:nHeight := 25
	oBtProsseguir:lShowHint := .F.
	oBtProsseguir:lReadOnly := .F.
	oBtProsseguir:Align := 0
	oBtProsseguir:bAction := {|| LJMsgRun(STR0260,STR0203,{|| if(VldFiltros( aAgrupar, dData1, dData2, nValor, lBolsas, aGrupos, aUnidades, aCursos, lBaixa, cPerLetDe, cPerLetAte ) .and. Prosseguir( cNumPro, nOpc, aAgrupar, dData1, dData2, nValor, lBolsas, aGrupos, aUnidades, aCursos, nSaveSX8, aAlunos, cPer, cAno, ntipdata, lBaixa, cPerLetDe, cPerLetAte ), (lRet := .T., oDlgFil:End()), nil ) })  }
Endif
	
oBtCancel := TButton():Create(oDlgFil)
oBtCancel:cName := "oBtCancel"
oBtCancel:cCaption := STR0034 //&Voltar
oBtCancel:nLeft := 750
oBtCancel:nTop := 427
oBtCancel:nWidth := 90
oBtCancel:nHeight := 25
oBtCancel:lShowHint := .F.
oBtCancel:lReadOnly := .F.
oBtCancel:Align := 0
oBtCancel:bAction := {|| oDlgFil:End() }

//activate msdialog oDlgfil center
oDlgFil:Activate()

while GetSX8Len() > nSaveSX8
	RollbackSX8()
end

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc080VlCurบAutor  ณFernando Amorim     บ Data ณ 05/Mar/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a valida็ใo do campo periodo para trazer apenas os      บฑฑ
ฑฑบ          ณpertencentes ao ano e periodo informado.                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac080VlCur(oCursos,aCursos,cAno,cPer, nOpc, oTdCursos, lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte)
Local lRet		:= .T.
Local cQuery 	:=""
Local nCont	
Local cInGrpCur := ""
Local cInUnidad := ""

aEval( aGrupos, {|x| if( x[1], cInGrpCur += "'"+x[3]+"',", nil )} )
cInGrpCur := Left( cInGrpCur, Len(cInGrpCur)-1 )
if empty(cInGrpCur)
	cInGrpCur := "' '"
endif

aEval( aUnidades, {|x| if( x[1], cInUnidad += "'"+x[3]+"',", nil )} )
cInUnidad := Left( cInUnidad, Len(cInUnidad)-1 )
if empty(cInUnidad)
	cInUnidad := "' '"
endif

// Alimenta cursos
cQuery := "select distinct JAF_COD CHAVE, JAF_DESC DESCRI"
cQuery += "  from "+RetSQLName("JAF")+" JAF, "
cQuery +=           RetSQLName("JAH")+" JAH, "
cQuery +=           RetSQLName("JAR")+" JAR "
cQuery += " where JAF.JAF_FILIAL = '"+xFilial("JAF")+"'"  
cQuery += "   and JAR.JAR_FILIAL = '"+xFilial("JAR")+"'"
cQuery += "   and JAH.JAH_FILIAL = '"+xFilial("JAH")+"'"  
cQuery += "   and JAF.JAF_COD    = JAH.JAH_CURSO "
cQuery += "   and JAF.JAF_VERSAO = JAH.JAH_VERSAO "
cQuery += "   and JAR.JAR_CODCUR = JAH.JAH_CODIGO "
cQuery += "   and JAR.JAR_ANOLET = '"+ cAno +"'"		
cQuery += "   and JAR.JAR_PERIOD = '"+ cPer +"'"
cQuery += "   and JAH.JAH_GRUPO  in ("+cInGrpCur+")"
cQuery += "   and JAH.JAH_UNIDAD in ("+cInUnidad+")"
cQuery += "   and JAR.JAR_PERLET between '"+ cPerLetDe +"' and '"+ cPerLetAte +"'"
if nAgrupar == 2 .Or. nAgrupar == 3
	cQuery += " and JAH.JAH_REGESP= '"+ "1" +"'" 
Endif
If nTipFil == 2 //"1=Padrใo"; "2=Diferimento"
	cQuery += " and JAH.JAH_DIFER= '1' "  
Endif	
cQuery += " and JAF.D_E_L_E_T_ = ' '" 
cQuery += " and JAH.D_E_L_E_T_ = ' '" 
cQuery += " and JAR.D_E_L_E_T_ = ' '" 

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRY080", .F., .F.)
 
aCursos:= {}
while QRY080->( !eof() )
   			aAdd( aCursos, {nOpc <> 3 .and. JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"CR"+QRY080->CHAVE ) ), QRY080->DESCRI, QRY080->CHAVE} )
   			QRY080->( dbSkip() )
end
if Empty( aCursos )
   			aAdd( aCursos, {.F., '', ''} )
endif
lTdCursos := aScan( aCursos, {|x| !x[1] } ) == 0 
oCursos:SetArray(aCursos)
oCursos:bLine := {|| {if(aCursos[oCursos:nAt,1], oMarked, oNoMarked), aCursos[oCursos:nAt,2], aCursos[oCursos:nAt,3] } } 
oCursos:Refresh()  
oTdCursos:Refresh()

QRY080->( dbCloseArea() )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACM080Exc บAutor  ณFernando Amorim     บ Data ณ 10/Mar/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExclui uma simulacao de integracao, desde que ainda nao se  บฑฑ
ฑฑบ          ณtenha gerado Nota Fiscal, caso contrario indica o uso de    บฑฑ
ฑฑบ          ณcancelamento (que o usuario e nao permite exclusao)         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACM080Exc( cAlias, nReg, nOpc )
Local lRet 		:= .T.
Local cQuery    := ""

begin transaction 

JJ2->( dbSetOrder(2) )
If JJ2->( dbSeek( xFilial("JJ2")+ JJ1->JJ1_NUMPRO ) ) 

	If Empty(JJ2->JJ2_NOTA)
	
        If MsgYesNo( STR0191 ) //"Deseja relmente cancelar essa Simula็ใo"
        
			while JJ2->( !eof() ).And.	JJ2->JJ2_NUMPRO == JJ1->JJ1_NUMPRO  
	   			RecLock("JJ2", .F.)
		   		JJ2->( dbDelete() )
		  		JJ2->( msUnlock() )
		  		JJ2->( DbSkip() )
			end  
		 
			
			JJ3->( dbSetOrder(1) )
			while JJ3->( dbSeek( xFilial("JJ3")+JJ1->JJ1_NUMPRO ) )
		  		RecLock("JJ3", .F.)
		  		JJ3->( dbDelete() )
		  		JJ3->( msUnlock() )
			end
		    
	  		cQuery := "select R_E_C_N_O_ RecnoSe1 "
	   		cQuery += "  from "+RetSQLName("SE1")
			cQuery += " where E1_FILIAL = '"+xFilial("SE1")+"' "
			cQuery += " and E1_NUMPRO = '"+ JJ1->JJ1_NUMPRO +"' " 
			cQuery += " and D_E_L_E_T_ = ' '         "
			
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYSE1", .F., .F.)
	   		
	   		While QRYSE1 ->( !Eof() )
	   		
	   			SE1->( DbGOTO( QRYSE1->RecnoSe1 ) )  
	   			RecLock("SE1", .F.)
		  		SE1->E1_NUMPRO := ""
		  		SE1->( msUnlock() )
		  		QRYSE1->( DbSkip() )
		  		
		 	End
		 	
		 	QRYSE1->( DbCloseArea() )
		 	
		 	
		 	If lExistJJ6 
		  		cQuery := "select R_E_C_N_O_ RecnoJJ6 "
		   		cQuery += "  from "+RetSQLName("JJ6")
				cQuery += " where JJ6_FILIAL = '"+xFilial("JJ6")+"' "
				cQuery += " and JJ6_NUMPRO = '"+ JJ1->JJ1_NUMPRO +"' " 
				cQuery += " and D_E_L_E_T_ = ' '         "
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYJJ6", .F., .F.)
		   		
		   		While QRYJJ6 ->( !Eof() )
		   		
		   			JJ6->( DbGOTO( QRYJJ6->RecnoJJ6 ) )  
		   			RecLock("JJ6", .F.)
			  		JJ6->JJ6_NUMPRO := " "
			  		JJ6->( msUnlock() )
			  		QRYJJ6->( DbSkip() )
			  		
			 	End
			 	
			 	QRYJJ6->( DbCloseArea() )
			 	
		 	EndIf 
		 	
			RecLock("JJ1", .F.)	
			JJ1->( dbDelete() )
			JJ1->( msUnlock() )
			
		Endif
	Else
		Alert( STR0192 )  //"Nใo ้ permitido o cancelamento dessa simula็ใo, pois jแ foram geradas as notas fiscais"
		
	Endif	
Endif	

end transaction


Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณClick     บAutor  ณRafael Rodrigues    บ Data ณ 19/Mar/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEvento de duplo click nas ListBox                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Click( oList, aArray, lTodos, cOpcao )
Local nInd := 0

Default cOpcao := "" //Identifica de onde foi chamada a funcao para fazer o check

if cOpcao == "1" .and. !aArray[oList:nAt,1] //Opcao="1" -> Foi chamada a partir da Caixa de selecao "Agrupar por"
	for nInd:= 1 to len(aArray)
		if nInd <> oList:nAt
			aArray[nInd,1] := .F.
		endif
	next nInd
endif

aArray[oList:nAt,1] := !aArray[oList:nAt,1]
oList:Refresh()

lTodos := aScan( aArray, {|x| !x[1] } ) == 0
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTodos     บAutor  ณRafael Rodrigues    บ Data ณ 19/Mar/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca/desmarca todos os itens de um listbox                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Todos( oList, aArray, lMarca )
aEval( aArray, {|x| x[1] := lMarca } )
oList:Refresh()
Return( .T. )

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณAcMkAllPfxบAutor  ณAlberto Deviciente  บ Data ณ 07/Fez/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca/desmarca todos os prefixos.                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function AcMkAllPfx( lMarca )
if lTdPrefixos
	aEval( aCols, {|x| x[1] := oMarked } )
else
	aEval( aCols, {|x| x[1] := oNoMarked } )
endif
aPrefixos := aClone(aCols)
oPrefixos:Refresh()
oTdPrefixos:Refresh()
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAM080   บAutor  ณFernando Amorim     บ Data ณ 05/Mar/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua os filtros e exibe o resultado                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Prosseguir( cNumPro, nOpc, aAgrupar, dData1, dData2, nValor, lBolsas, aGrupos, aUnidades, aCursos, nSaveSX8,aAlunos, cPer, cAno, ntipdata, lBaixa, cPerLetDe, cPerLetAte )


Local cStatus, dDtSimu, cHrSimu, cUsSimu, dDtEfet, cHrEfet, cUsEfet
Local aStatus		:= { STR0041, STR0042, STR0043 } //Simula็ใo, NF Geradas, NF Canceladas
Local lRet	:= .T.

lAluno		:= aAgrupar[1,1]
lRespo		:= AAgrupar[4,1] 

if nOpc == 3
	cStatus	:= aStatus[1]
	dDtSimu	:= Date()
	cHrSimu	:= Time()
	cUsSimu	:= Subs( cUsuario, 7, TamSX3("JJ1_USSIMU")[1] )
	dDtEfet	:= ctod(space(8))
	cHrEfet	:= space(8)
	cUsEfet	:= space(TamSX3("JJ1_USEFET")[1])
	
endif


lRet := LoadSE1( aAgrupar, dData1, dData2, nValor, lBolsas, aGrupos, aUnidades, aCursos, aAlunos, nSaveSX8, cStatus, dDtSimu, cUsSimu, dDtEfet, cHrEfet, cUsEfet, cHrSimu, cPer, cAno, ntipdata, lBaixa, cPerLetDe, cPerLetAte) 



Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLoadSE1   บAutor  ณFernando Amorim     บ Data ณ 13/03/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLe os dados da SE1 de acordo com os filtros definidos na    บฑฑ
ฑฑบ          ณprimeira tela.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LoadSE1( aAgrupar, dData1, dData2, nValor, lBolsas, aGrupos, aUnidades, aCursos, aAlunos, nSaveSX8, cStatus, dDtSimu, cUsSimu, dDtEfet, cHrEfet, cUsEfet, cHrSimu, cPer, cAno, ntipdata, lBaixa, cPerLetDe, cPerLetAte)
Local cQuery
Local cInPfxSoBx:= ""
Local cInPfxNoBx:= ""
Local cInPrfxs  := ""
Local cInPfxAll := ""
Local cInGrupo	:= ""
Local cInCurso	:= ""
Local cInUnid	:= "" 
Local cInAluno  := ""
Local lAlun		:= Len( aAlunos ) == 1  .And. Empty( aAlunos[1][1] ) 
Local lRet		:= .T.   
Local nCount  	:= 0  
Local cWhere    := ""

//Prefixos - Considera Titulos Somente Baixados
aEval( aPrefixos, {|x| if( x[1]==oMarked .and. x[3]=="1", cInPfxSoBx += "'"+x[2]+"', ", nil )} )
cInPfxSoBx := Left( cInPfxSoBx, Len(cInPfxSoBx)-2 )
				
//Prefixos - Considera Titulos Nao Baixados
aEval( aPrefixos, {|x| if( x[1]==oMarked .and. x[3]=="2", cInPfxNoBx += "'"+x[2]+"', ", nil )} )
cInPfxNoBx := Left( cInPfxNoBx, Len(cInPfxNoBx)-2 )

//Prefixos - Considera Todos os titulos (Baixados e Nao Baixados)
aEval( aPrefixos, {|x| if( x[1]==oMarked .and. x[3]=="3", cInPfxAll += "'"+x[2]+"', ", nil )} )
cInPfxAll := Left( cInPfxAll, Len(cInPfxAll)-2 )

aEval( aGrupos, {|x| if( x[1], cInGrupo += "'"+x[3]+"', ", nil )} )
cInGrupo := Left( cInGrupo, Len(cInGrupo)-2 )

aEval( aUnidades, {|x| if( x[1], cInUnid += "'"+x[3]+"', ", nil )} )
cInUnid := Left( cInUnid, Len(cInUnid)-2 )

aEval( aCursos, {|x| if( x[1], cInCurso += "'"+x[3]+"', ", nil )} )
cInCurso := Left( cInCurso, Len(cInCurso)-2 )

If !lAlun 
	aEval( aAlunos, {|x| cInAluno += "'"+x[1]+"', " } )
	cInAluno := Left( cInAluno, Len(cInAluno)-2 )
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ1a. Query:                                                                  ณ
//ณQuery para sele็ใo dos titulos referente ao filtro para grava็ใo da SE1     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lSimples
	cQuery := "Select '"+xFilial("JJ2")+"' JJ2_FILIAL, '      ' JJ2_NUMPRO,E1_NUMRA JJ2_NUMRA, E1_NRDOC JJ2_CURSO, "
	
	//-- Ponto de entrada para tratar forma de cแlculo do JJ2_VALOR
	If ExistBlock( "AM080QRY" )
		cQuery += ExecBlock( "AM080QRY", .f., .f., {nValor,lBolsas, lBaixa} )
	Else
		//cQuery += "       E1_VALOR "+if(nValor == 1, "- E1_DESCONT ", "")+if(lBolsas, "- E1_VLBOLSA - E1_VLFIES ", "")+" JJ2_VALOR"
		//Comentado em 16/05/2008: Utilizar o novo ponto de entrada para calculo da deducao
		cQuery += "       E1_VALOR  VALOR"
	EndIf
	
	//Criado em 16/05/208
	//Ponto de entrada p/ retorno da expressao que totaliza as deducoes
	If ExistBlock( "AM080DED" )
		cQuery += ", " + ExecBlock( "AM080DED", .f., .f., {nValor,lBolsas,lBaixa} ) + " DEDUCAO "
	Else                                                                                                                                     
		If nValor == 1 .And. lBolsas .And. !lBaixa//Liquido e Bolsas
			cQuery += " ,(E1_DESCONT + E1_VLBOLSA + E1_VLFIES "
			If lExisE1PR
				cQuery += " + E1_VLPROU "
			Endif 
			cQuery += " ) DEDUCAO " 		
		Elseif nValor == 1 .And. lBolsas .And. lBaixa 
			cQuery += " ,(E1_DESCONT ) DEDUCAO "
		ElseIf nValor == 2 .And. lBolsas //Apenas Bolsas
			cQuery += " ,(E1_VLBOLSA + E1_VLFIES "
			If lExisE1PR
				cQuery += " + E1_VLPROU "
			Endif 
			cQuery += " ) DEDUCAO " 
		ElseIf nValor == 1 .And. !lBolsas //Apenas Liquido
			cQuery += " ,E1_DESCONT DEDUCAO "             
		Else
			cQuery += " ,0 AS DEDUCAO "
		EndIf
	EndIf
	
	cQuery += "       ,E1_VENCTO JJ2_VENCTO, E1_EMISSAO JJ2_EMISSA, ' ' JJ2_SERIE, ' ' JJ2_NOTA,"
	cQuery += "       SE1.R_E_C_N_O_ SE1_RECNO " 
	cQuery += "  from "
	cQuery += RetSQLName("SE1")+" SE1 "
	
	cWhere := "LEFT JOIN " + RetSQLName("JAH")+" JAH "
	cWhere += " ON E1_FILIAL  = '"+xFilial("SE1")+"' and SE1.D_E_L_E_T_ = ' '"
	cWhere += "   and JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' '"
	If lOracle
		cWhere += " and Substr(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+") = JAH_CODIGO "
	Else
		cWhere += " and SubString(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+") = JAH_CODIGO "
	EndIf
	If nTipFil <> 2 //"1=Padrใo"; "2=Diferimento"
		cWhere += " and JAH.JAH_DIFER <> '1' " 
	Else	                                  
		cWhere += " and JAH.JAH_DIFER = '1' " 
	EndIf
	cWhere += "JOIN " + RetSQLName("JBE")+" JBE "
	cWhere += " ON JBE_FILIAL  = '"+xFilial("JBE")+"' and JBE.D_E_L_E_T_ = ' '" 
	cWhere += " and JAH_CODIGO = JBE_CODCUR "
	If ExistBlock( "AM080JBE" )
		cWhere += ExecBlock( "AM080JBE", .f., .f. )     
    Else
		cWhere += " AND JBE.JBE_ATIVO = '1'" 
	EndIf	
	cWhere += "   Where E1_NUMPRO = ' '"
	cWhere += "   and E1_NUMRA <> ' '" 
	
	If nTipFil == 2 //"1=Padrใo"; "2=Diferimento"
		cWhere += " and (E1_VLFIES + E1_VLPROU) <> E1_VALOR "
	Endif
	cWhere += " and JBE.JBE_NUMRA = SE1.E1_NUMRA "
	//-- Ponto de entrada para tratar o filtro de data de busca na SE1
	If ExistBlock( "AM080DTB" )
		cWhere += ExecBlock( "AM080DTB", .f., .f. ) + dtos(dData1)+"' and '"+dtos(dData2)+"'"
	Else 
		If nTipdata	== 1 
			cWhere += "   and E1_EMISSAO between '"+dtos(dData1)+"' and '"+dtos(dData2)+"'"
		Else
			cWhere += "   and E1_VENCTO between '"+dtos(dData1)+"' and '"+dtos(dData2)+"'"
		Endif		
	EndIf
	
	If !Empty(cInCurso)
		cWhere += "   and JAH_CURSO  in ("+cInCurso+")"  
	Endif
	
	cWhere += " and ( "
	
	//Filtro para titulos somente baixados para os prefixos em questao
	If !Empty(cInPfxSoBx)
		cInPrfxs += " ( E1_PREFIXO in ("+cInPfxSoBx+") and E1_STATUS = 'B' ) "  
	Endif
	
	//Filtro para titulos Nao baixados para os prefixos em questao
	If !Empty(cInPfxNoBx)
		if !empty(cInPrfxs)
			cInPrfxs += " OR "
		endif
		cInPrfxs += " ( E1_PREFIXO in ("+cInPfxNoBx+") and E1_STATUS = 'A' ) "  
	Endif
	
	//Filtro para considerar todos os titulos (Baixados e nao baixados) para os prefixos em questao
	If !Empty(cInPfxAll)
		if !empty(cInPrfxs)
			cInPrfxs += " OR "
		endif
		cInPrfxs += " ( E1_PREFIXO in ("+cInPfxAll+")  ) "  
	Endif

	cWhere += cInPrfxs + " ) "
	
	If !Empty(cInGrupo)
		cWhere += "   and JAH_GRUPO  in ("+cInGrupo+")"
	Endif
	If !Empty(cInUnid)
		cWhere += "   and JAH_UNIDAD in ("+cInUnid+")"
	Endif
	
	If (lAluno .And. !lAlun) .Or. (lRespo .And. !lAlun)
		cWhere += "   and E1_NUMRA  in ("+cInAluno+")"
	Endif 
	
	If lAluno //Por Aluno
		cWhere += "   and E1_CLIENTE IN ( SELECT JA2_CLIENT "
		cWhere += "                         FROM "+RetSQLName("JA2")
		cWhere += "                        WHERE JA2_FILIAL = '"+xFilial("JA2")+"'"
		cWhere += "                          AND JA2_NUMRA  = E1_NUMRA"
		cWhere += "                          AND D_E_L_E_T_ = ' ' )"
	ElseIf lRespo //Por Responsavel
		cWhere += "   and E1_CLIENTE NOT IN ( SELECT JA2_CLIENT "
		cWhere += "                             FROM "+RetSQLName("JA2")
		cWhere += "                            WHERE JA2_FILIAL = '"+xFilial("JA2")+"'"
		cWhere += "                              AND JA2_NUMRA  = E1_NUMRA"
		cWhere += "                              AND D_E_L_E_T_ = ' ' )"
	Endif 
	
	if !empty(cInCurso)
		cWhere += "   and JAH_CODIGO IN ( SELECT JAR_CODCUR "
		cWhere += "                         FROM "+RetSQLName("JAR")
		cWhere += "                        WHERE JAR_FILIAL = '"+xFilial("JAR")+"'"
		cWhere += "                          AND JAR_PERLET between '"+ cPerLetDe +"' and '"+ cPerLetAte +"'"
		cWhere += "                          AND JAR_ANOLET = '"+ cAno +"'"
		cWhere += "                          AND JAR_PERIOD = '"+ cPer +"'"
		cWhere += "                          AND D_E_L_E_T_ = ' ' )"
	endif
	
	//Ponto de entrada para desconsiderar Titulos
	if ExistBlock( "AM080FIL" )
		cWhere += ExecBlock( "AM080FIL", .F., .F. )
	endif
	
	cQuery += cWhere
	
Else

	cQuery := "Select '"+xFilial("JJ2")+"' JJ2_FILIAL, '      ' JJ2_NUMPRO,E1_NUMRA JJ2_NUMRA, E1_NRDOC JJ2_CURSO, "
	//-- Ponto de entrada para tratar forma de cแlculo do JJ2_VALOR
	If ExistBlock( "AM080QRY" )
		cQuery += ExecBlock( "AM080QRY", .f., .f., {nValor,lBolsas, lBaixa} )
	Else
		//cQuery += "       E1_VALOR "+if(nValor == 1, "- E1_DESCONT ", "")+if(lBolsas, "- E1_VLBOLSA - E1_VLFIES ", "")+" JJ2_VALOR"
		//Comentado em 16/05/2008: Devera utilizar o novo ponto de entrada para calculo de descontos
		cQuery += "       E1_VALOR  VALOR "
	EndIf

	//Criado em 16/05/208
	//Ponto de entrada p/ retorno da expressao que totaliza as deducoes
	If ExistBlock( "AM080DED" )
		cQuery += ", " + ExecBlock( "AM080DED", .f., .f., {nValor,lBolsas,lBaixa} ) + " DEDUCAO "
	Else                                                                                                                                     
		If nValor == 1 .And. lBolsas .And. !lBaixa //Liquido e Bolsas
			cQuery += " ,(E1_DESCONT + E1_VLBOLSA + E1_VLFIES " 
			If lExisE1PR
				cQuery += " + E1_VLPROU "
			Endif 
			cQuery += " ) DEDUCAO " 
		ElseIf nValor == 1 .And. lBolsas .And. lBaixa
			cQuery += " ,(E1_DESCONT ) DEDUCAO	" 
		
		ElseIf nValor == 2 .And. lBolsas //Apenas Bolsas
			cQuery += " ,(E1_VLBOLSA + E1_VLFIES) DEDUCAO "                    
			
		ElseIf nValor == 1 .And. !lBolsas //Apenas Liquido
			cQuery += " ,E1_DESCONT DEDUCAO "
		Else
			cQuery += " ,0 AS DEDUCAO "
		EndIf
	EndIf
	
	cQuery += "       ,E1_VENCTO JJ2_VENCTO, E1_EMISSAO JJ2_EMISSA, ' ' JJ2_SERIE, ' ' JJ2_NOTA,"
	cQuery += "       SE1.R_E_C_N_O_ SE1_RECNO " 
	cQuery += "  from "
	cQuery += RetSQLName("SE1")+" SE1 "
	
	cWhere := "LEFT JOIN " + RetSQLName("JAH")+" JAH "
	cWhere += " ON JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' '"
	If lOracle
		cWhere += " and JAH_CODIGO = Substr(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+") "
	Else
		cWhere += " and JAH_CODIGO = SubString(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+") "
	EndIf 

	cWhere += "   Where E1_NUMPRO = ' ' and "
	cWhere += "   E1_FILIAL  = '"+xFilial("SE1")+"' and SE1.D_E_L_E_T_ = ' ' "
	cWhere += "   and E1_NUMRA <> ' ' "  
	If lBaixa
		cWhere += " and E1_BAIXA <> ' '" 
		cWhere += " and E1_STATUS = 'B'" 
	Endif
	If nTipFil == 2 //"1=Padrใo"; "2=Diferimento"
		cWhere += " and (E1_VLFIES + E1_VLPROU) <> E1_VALOR "
	EndIf	
	//-- Ponto de entrada para tratar o filtro de data de busca na SE1
	If ExistBlock( "AM080DTB" )
		cWhere += ExecBlock( "AM080DTB", .f., .f. ) + dtos(dData1)+"' and '"+dtos(dData2)+"'"
	Else 
		If nTipdata	== 1 
			cWhere += "   and E1_EMISSAO between '"+dtos(dData1)+"' and '"+dtos(dData2)+"'"
		Else
			cWhere += "   and E1_VENCTO between '"+dtos(dData1)+"' and '"+dtos(dData2)+"'"
		Endif		
	EndIf

	If !Empty(cInCurso)
		cWhere += "   and JAH_CURSO  in ("+cInCurso+")"  
	Endif

	cWhere += " and ( "
	
	//Filtro para titulos somente baixados para os prefixos em questao
	If !Empty(cInPfxSoBx)
		cInPrfxs += " ( E1_PREFIXO in ("+cInPfxSoBx+") and E1_STATUS = 'B' ) "  
	Endif
	
	//Filtro para titulos Nao baixados para os prefixos em questao
	If !Empty(cInPfxNoBx)
		if !empty(cInPrfxs)
			cInPrfxs += " OR "
		endif
		cInPrfxs += " ( E1_PREFIXO in ("+cInPfxNoBx+") and E1_STATUS = 'A' ) "  
	Endif
	
	//Filtro para considerar todos os titulos (Baixados e nao baixados) para os prefixos em questao
	If !Empty(cInPfxAll)
		if !empty(cInPrfxs)
			cInPrfxs += " OR "
		endif
		cInPrfxs += " ( E1_PREFIXO in ("+cInPfxAll+")  ) "  
	Endif

	cWhere += cInPrfxs + " ) "

	If !Empty(cInGrupo)
		cWhere += "   and JAH_GRUPO  in ("+cInGrupo+")"
	Endif
	If !Empty(cInUnid)
		cWhere += "   and JAH_UNIDAD in ("+cInUnid+")"
	Endif
	
	If (lAluno .And. !lAlun) .Or. (lRespo .And. !lAlun)
		cWhere += "   and E1_NUMRA  in ("+cInAluno+")"
	Endif
	
	If lAluno //Por Aluno
		cWhere += "   and E1_CLIENTE IN ( SELECT JA2_CLIENT "
		cWhere += "                         FROM "+RetSQLName("JA2")
		cWhere += "                        WHERE JA2_FILIAL = '"+xFilial("JA2")+"'"
		cWhere += "                          AND JA2_NUMRA  = E1_NUMRA"
		cWhere += "                          AND D_E_L_E_T_ = ' ' )"
	ElseIf lRespo //Por Responsavel
		cWhere += "   and E1_CLIENTE NOT IN ( SELECT JA2_CLIENT "
		cWhere += "                             FROM "+RetSQLName("JA2")
		cWhere += "                            WHERE JA2_FILIAL = '"+xFilial("JA2")+"'"
		cWhere += "                              AND JA2_NUMRA  = E1_NUMRA"
		cWhere += "                              AND D_E_L_E_T_ = ' ' )"
	Endif 
	
	if !empty(cInCurso)
		cWhere += "   and JAH_CODIGO IN ( SELECT JAR_CODCUR "
		cWhere += "                         FROM "+RetSQLName("JAR")
		cWhere += "                        WHERE JAR_FILIAL = '"+xFilial("JAR")+"'"
		cWhere += "                          AND JAR_PERLET between '"+ cPerLetDe +"' and '"+ cPerLetAte +"'"
		cWhere += "                          AND JAR_ANOLET = '"+ cAno +"'"
		cWhere += "                          AND JAR_PERIOD = '"+ cPer +"'"
		cWhere += "                          AND D_E_L_E_T_ = ' ' )"
	endif
	
	//Ponto de entrada para desconsiderar Titulos
	if ExistBlock( "AM080FIL" )
		cWhere += ExecBlock( "AM080FIL", .F., .F. )
	endif
	
	cQuery += cWhere
	
Endif		

cQuery := ChangeQuery(cQuery)                                   
memowrite("C:\ACAM080.sql", cQuery)

dbUseArea(.T., "TopConn", TCGenQry(,,cQuery),"QRY080", .F., .F.)
TCSetField("QRY080", "JJ2_VENCTO", "D")
TCSetField("QRY080", "JJ2_EMISSA", "D")


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ2a. Query:                                                                  ณ
//ณQuery para somar os titulos do alunos contido no filtro para grava็ใo da JJ2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lSimples	
	If lRespo
		cQuery := "Select "
		If ExistBlock( "AM080JJ2" )
			cQuery += ExecBlock( "AM080JJ2", .f., .f., {nValor,lBolsas, lBaixa} )
		Else
			//cQuery += " SUM(E1_VALOR " +if(nValor == 1, "- E1_DESCONT ", "")+if(lBolsas, "- E1_VLBOLSA - E1_VLFIES ", "")+") VALOR, "
			//Comentado em 16/05/2008: Devera utilizar o novo ponto de entrada para calculo de descontos
			cQuery += "   SUM(E1_VALOR)  VALOR, "
		Endif
		If lOracle
			cQuery += " E1_CLIENTE CLIENTE, E1_NUMRA RA, Substr(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+") CURSO, MIN(SE1A.E1_VENCTO) VENCTO "
		Else
			cQuery += " E1_CLIENTE CLIENTE, E1_NUMRA RA, Substring(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+") CURSO, MIN(SE1A.E1_VENCTO) VENCTO "
		Endif			                                                                                                                             
		
		//Criado em 16/05/208
		//Ponto de entrada p/ retorno da expressao que totaliza as deducoes
		If ExistBlock( "AM080DE2" )
			cQuery += " ,SUM(" + ExecBlock( "AM080DE2", .f., .f., {nValor,lBolsas, lBaixa} ) + ") DEDUCAO "
		Else                                                                                                                                     
			If nValor == 1 .And. lBolsas .And. !lBaixa //Liquido e Bolsas
				cQuery += " ,SUM(E1_DESCONT + E1_VLBOLSA + E1_VLFIES "
				If lExisE1PR
					cQuery += " + E1_VLPROU "
				Endif 
				cQuery += " ) DEDUCAO "
			ElseIf nValor == 1 .And. lBolsas .And. lBaixa 
				cQuery += " ,SUM(E1_DESCONT) DEDUCAO "				
			ElseIf nValor == 2 .And. lBolsas //Apenas Bolsas
				cQuery += " ,SUM(E1_VLBOLSA + E1_VLFIES) DEDUCAO "
			ElseIf nValor == 1 .And. !lBolsas //Apenas Liquido
				cQuery += " ,SUM(E1_DESCONT) DEDUCAO "        
			Else
				cQuery += " ,0 DEDUCAO "
			EndIf
		EndIf
		
	Else
		cQuery := "Select "
		If ExistBlock( "AM080JJ2" )
			cQuery += ExecBlock( "AM080JJ2", .f., .f., {nValor,lBolsas,lBaixa} )
		Else
			//cQuery += " SUM(E1_VALOR " +if(nValor == 1, "- E1_DESCONT ", "")+if(lBolsas, "- E1_VLBOLSA - E1_VLFIES ", "")+") VALOR, "
			//Comentado em 16/05/2008: Devera utilizar o novo ponto de entrada para calculo de descontos
			cQuery += "   SUM(E1_VALOR)  VALOR, "

		Endif
		If lOracle
			cQuery += " E1_NUMRA RA, Substr(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+") CURSO, MIN(SE1A.E1_VENCTO) VENCTO "  
		Else
			cQuery += " E1_NUMRA RA, Substring(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+") CURSO, MIN(SE1A.E1_VENCTO) VENCTO "  
		Endif

		//Criado em 16/05/208
		//Ponto de entrada p/ retorno da expressao que totaliza as deducoes
		If ExistBlock( "AM080DE2" )
			cQuery += " ,SUM(" + ExecBlock( "AM080DE2", .f., .f., {nValor,lBolsas,lBaixa} ) + ") DEDUCAO "
		Else                                                                                                                                     
			If nValor == 1 .And. lBolsas .And. !lBaixa //Liquido e Bolsas
				cQuery += " ,SUM(E1_DESCONT + E1_VLBOLSA + E1_VLFIES "
				If lExisE1PR
					cQuery += " + E1_VLPROU "
				Endif 
				cQuery += " ) DEDUCAO "
			ElseIf nValor == 1 .And. lBolsas .And. lBaixa 
				cQuery += " ,SUM(E1_DESCONT) DEDUCAO "		
			ElseIf nValor == 2 .And. lBolsas //Apenas Bolsas
				cQuery += " ,SUM(E1_VLBOLSA + E1_VLFIES) DEDUCAO "
			ElseIf nValor == 1 .And. !lBolsas //Apenas Liquido
				cQuery += " ,SUM(E1_DESCONT) DEDUCAO "
			Else
				cQuery += " , 0 DEDUCAO "
			EndIf
		EndIf

	Endif
	cQuery += "  from "
	cQuery += RetSQLName("SE1")+" SE1A "
	cQuery += " WHERE SE1A.R_E_C_N_O_ in (	SELECT SE1.R_E_C_N_O_ RECSE1"
	cQuery += "  from "
	cQuery += RetSQLName("SE1")+" SE1 "
	
	cQuery += cWhere //Mesma Condicao de filtro da 1a. Query
		
	cQuery += " ) " 
  
	If lRespo
		If lOracle
			cQuery += " Group by E1_CLIENTE , E1_NUMRA, Substr(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+")"
		Else
			cQuery += " Group by E1_CLIENTE , E1_NUMRA, Substring(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+")" 
		Endif
	Else 
		If lOracle
	   		cQuery += " Group by E1_NUMRA , Substr(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+")"
	 	Else
	 		cQuery += " Group by E1_NUMRA , Substring(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+")" 
	 	Endif		
	Endif

Else
	If lRespo
		cQuery := "Select "
		If ExistBlock( "AM080JJ2" )
			cQuery += ExecBlock( "AM080JJ2", .f., .f., {nValor,lBolsas,lBaixa} )
		Else
			//cQuery += " SUM(E1_VALOR " +if(nValor == 1, "- E1_DESCONT ", "")+if(lBolsas, "- E1_VLBOLSA - E1_VLFIES ", "")+") VALOR, "
			//Comentado em 16/05/2008: Devera utilizar o novo ponto de entrada para calculo de descontos
			cQuery += "   SUM(E1_VALOR) VALOR, "
			
		Endif
		If lOracle
			cQuery += " E1_CLIENTE CLIENTE, E1_NUMRA RA, Substr(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+") CURSO, MIN(SE1A.E1_VENCTO) VENCTO "
		Else
			cQuery += " E1_CLIENTE CLIENTE, E1_NUMRA RA, Substring(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+") CURSO, MIN(SE1A.E1_VENCTO) VENCTO "
		Endif			

		//Criado em 16/05/208
		//Ponto de entrada p/ retorno da expressao que totaliza as deducoes
		If ExistBlock( "AM080DE2" )
			cQuery += " ,SUM(" + ExecBlock( "AM080DE2", .f., .f., {nValor,lBolsas,lBaixa} ) + ") DEDUCAO "
		Else                                                                                                                                     
			If nValor == 1 .And. lBolsas .And. !lBaixa //Liquido e Bolsas
				cQuery += " ,SUM(E1_DESCONT + E1_VLBOLSA + E1_VLFIES "
				If lExisE1PR
					cQuery += " + E1_VLPROU "
				Endif 
				cQuery += " ) DEDUCAO "
			ElseIf nValor == 1 .And. lBolsas .And. lBaixa 
				cQuery += " ,SUM(E1_DESCONT) DEDUCAO "		
			ElseIf nValor == 2 .And. lBolsas //Apenas Bolsas
				cQuery += " ,SUM(E1_VLBOLSA + E1_VLFIES) DEDUCAO "
			ElseIf nValor == 1 .And. !lBolsas //Apenas Liquido
				cQuery += " ,SUM(E1_DESCONT) DEDUCAO "
			Else
				cQuery += " , 0 DEDUCAO "
			EndIf
		EndIf

	Else
		cQuery := "Select "
		If ExistBlock( "AM080JJ2" )
			cQuery += ExecBlock( "AM080JJ2", .f., .f., {nValor,lBolsas, lBaixa} )
		Else
			//cQuery += " SUM(E1_VALOR " +if(nValor == 1, "- E1_DESCONT ", "")+if(lBolsas, "- E1_VLBOLSA - E1_VLFIES ", "")+") VALOR, "
			//Comentado em 16/05/2008: Devera utilizar o novo ponto de entrada para calculo de descontos
			cQuery += "   SUM(E1_VALOR) VALOR, "
		Endif
		If lOracle
			cQuery += " E1_NUMRA RA, Substr(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+") CURSO, MIN(SE1A.E1_VENCTO) VENCTO "  
		Else
			cQuery += " E1_NUMRA RA, Substring(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+") CURSO, MIN(SE1A.E1_VENCTO) VENCTO "  
		Endif

		//Criado em 16/05/208
		//Ponto de entrada p/ retorno da expressao que totaliza as deducoes
		If ExistBlock( "AM080DE2" )
			cQuery += " ,SUM(" + ExecBlock( "AM080DE2", .f., .f., {nValor,lBolsas, lBaixa} ) + ") DEDUCAO "
		Else                                                                                                                                     
			If nValor == 1 .And. lBolsas .And. !lBaixa  //Liquido e Bolsas
				cQuery += " ,SUM(E1_DESCONT + E1_VLBOLSA + E1_VLFIES "
				If lExisE1PR
					cQuery += " + E1_VLPROU "
				Endif 
				cQuery += " ) DEDUCAO "
			ElseIf nValor == 1 .And. lBolsas .And. lBaixa 
				cQuery += " ,SUM(E1_DESCONT) DEDUCAO "		
			ElseIf nValor == 2 .And. lBolsas //Apenas Bolsas
				cQuery += " ,SUM(E1_VLBOLSA + E1_VLFIES) DEDUCAO "
			ElseIf nValor == 1 .And. !lBolsas //Apenas Liquido
				cQuery += " ,SUM(E1_DESCONT) DEDUCAO "
			Else
				cQuery += " , 0 DEDUCAO "
			EndIf
		EndIf

	Endif

	cQuery += "  from "
	cQuery += RetSQLName("SE1")+" SE1A "
	cQuery += " WHERE SE1A.R_E_C_N_O_ in (	SELECT SE1.R_E_C_N_O_ RECSE1"
	cQuery += "  from "
	cQuery += RetSQLName("SE1")+" SE1 "
	
	cQuery += cWhere //Mesma Condicao de filtro da 1a. Query
	
	cQuery += " ) "	
	
	If lRespo
		If lOracle
			cQuery += " Group by E1_CLIENTE , E1_NUMRA, Substr(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+")"
		Else
			cQuery += " Group by E1_CLIENTE , E1_NUMRA, Substring(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+")" 
		Endif
	Else 
		If lOracle
	   		cQuery += " Group by E1_NUMRA , Substr(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+")"
	 	Else
	 		cQuery += " Group by E1_NUMRA , Substring(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+")" 
	 	Endif		
	Endif
	
Endif	

cQuery := ChangeQuery(cQuery)                                   
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery),"QRY080JJ2", .F., .F.)
TCSetField( "QRY080JJ2", "VALOR"  , "N", TamSx3("JJ2_VALOR")[1], 2 )

QRY080JJ2->( dbEval( {|| nCount++ } ) )
QRY080JJ2->( dbGoTop() )



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFiltros para diferimentosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lExistJJ6 .and. nTipFil == 2 //"1=Padrใo"; "2=Diferimento"
	If !lSimples
		cQuery := "Select '"+xFilial("JJ6")+"' JJ6_FILIAL, '      ' JJ6_NUMPRO,JJ6_NUMRA NUMRA, JJ6_CURSO CURSO, "
		
		//-- Ponto de entrada para tratar forma de cแlculo do JJ6_VALOR
		If ExistBlock( "AM080QJ6" )
			cQuery += ExecBlock( "AM080QJ6", .f., .f., {nValor,lBolsas} )
		Else
			//cQuery += "       E1_VALOR "+if(nValor == 1, "- E1_DESCONT ", "")+if(lBolsas, "- E1_VLBOLSA - E1_VLFIES ", "")+" JJ2_VALOR"
			//Comentado em 16/05/2008: Utilizar o novo ponto de entrada para calculo da deducao
			cQuery += "       JJ6_VALOR  VALOR"
		EndIf
		
		//Criado em 16/05/208
		//Ponto de entrada p/ retorno da expressao que totaliza as deducoes
		If ExistBlock( "AM080DE3" )
			cQuery += ", " + ExecBlock( "AM080DE3", .f., .f., {nValor,lBolsas} ) + " DEDUCAO "
		Else                                                                                                                                     
			If nValor == 1 .And. lBolsas //Liquido e Bolsas
				cQuery += " ,(JJ6_DESCON + JJ6_VLBOL + JJ6_VLPROU) DEDUCAO "
			ElseIf nValor == 2 .And. lBolsas //Apenas Bolsas
				cQuery += " ,(JJ6_VLBOL + JJ6_VLPROU) DEDUCAO "
			ElseIf nValor == 1 .And. !lBolsas //Apenas Liquido
				cQuery += " ,JJ6_DESCON DEDUCAO "             
			Else
				cQuery += " ,0 AS DEDUCAO "
			EndIf
		EndIf
		
		cQuery += "       ,JJ6_VENCTO VENCTO,  ' ' JJ6_SERIE, ' ' JJ6_NOTA,"
		cQuery += "       JJ6.R_E_C_N_O_ JJ6_RECNO " 
		cQuery += "  from "
		cQuery += RetSQLName("JJ6")+" JJ6 "
		cQuery += "LEFT JOIN " + RetSQLName("JAH")+" JAH "
		cQuery += " ON JJ6_FILIAL  = '"+xFilial("JJ6")+"' and JJ6.D_E_L_E_T_ = ' '"
		cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' '"
		cQuery += " and JJ6_CURSO = JAH_CODIGO "
		cQuery += " and JAH.JAH_DIFER = '1'" 
		cQuery += "JOIN " + RetSQLName("JBE")+" JBE "
		cQuery += " ON JBE_FILIAL  = '"+xFilial("JBE")+"' and JBE.D_E_L_E_T_ = ' '" 
		cQuery += " and JAH_CODIGO = JBE_CODCUR "
		If ExistBlock( "AM080JBE" )
			cQuery += ExecBlock( "AM080JBE", .f., .f. )     
	    Else
			cQuery += " and JBE.JBE_ATIVO = '1'" 
		Endif	
		cQuery += "   Where JJ6_NUMPRO = ' '"
		cQuery += " and JBE.JBE_NUMRA = JJ6.JJ6_NUMRA "
		cQuery += "   and JJ6_VENCTO between '"+dtos(dData1)+"' and '"+dtos(dData2)+"'"
		
		If !Empty(cInCurso)
			cQuery += "   and JAH_CURSO  in ("+cInCurso+")"
			cQuery += "   and JAH_CODIGO IN ( SELECT JAR_CODCUR "
			cQuery += "                         FROM "+RetSQLName("JAR")
			cQuery += "                        WHERE JAR_FILIAL = '"+xFilial("JAR")+"'"
			cQuery += "                          AND JAR_PERLET between '"+ cPerLetDe +"' and '"+ cPerLetAte +"'"
			cQuery += "                          AND JAR_ANOLET = '"+ cAno +"'"
			cQuery += "                          AND JAR_PERIOD = '"+ cPer +"'"
			cQuery += "                          AND D_E_L_E_T_ = ' ' )"
		Endif
		If !Empty(cInGrupo)
			cQuery += "   and JAH_GRUPO  in ("+cInGrupo+")"
		Endif
		If !Empty(cInUnid)
			cQuery += "   and JAH_UNIDAD in ("+cInUnid+")"
		Endif
		
		If (lAluno .And. !lAlun) .Or. (lRespo .And. !lAlun)
			cQuery += "   and JJ6_NUMRA  in ("+cInAluno+")"
		Endif
		
		cQuery := ChangeQuery(cQuery)                                   
		dbUseArea(.T., "TopConn", TCGenQry(,,cQuery),"QRYJJ6", .F., .F.)
		TCSetField("QRYJJ6", "JJ6_VENCTO", "D")
		
	Endif
Endif	

if lExistJJ6 .and. nTipFil == 2 //"1=Padrใo"; "2=Diferimento"
	If !lSimples	
	
		cQuery := "Select "
		If ExistBlock( "AM080JJ6" )
			cQuery += ExecBlock( "AM080JJ6", .f., .f., {nValor,lBolsas} )
		Else
			//cQuery += " SUM(E1_VALOR " +if(nValor == 1, "- E1_DESCONT ", "")+if(lBolsas, "- E1_VLBOLSA - E1_VLFIES ", "")+") VALOR, "
			//Comentado em 16/05/2008: Devera utilizar o novo ponto de entrada para calculo de descontos
			cQuery += "   SUM(JJ6_VALOR)  VALOR, "
	
		Endif
		
		cQuery += " JJ6_NUMRA RA, JJ6_CURSO CURSO,JJ6_PERLET CURSO, MIN(JJ6_VENCTO) VENCTO "  
		
	
		//Criado em 16/05/208
		//Ponto de entrada p/ retorno da expressao que totaliza as deducoes
		If ExistBlock( "AM080DE3" )
			cQuery += " ,SUM(" + ExecBlock( "AM080DE3", .f., .f., {nValor,lBolsas} ) + ") DEDUCAO "
		Else                                                                                                                                     
			If nValor == 1 .And. lBolsas //Liquido e Bolsas
				cQuery += " ,SUM(JJ6_DESCON + JJ6_VLBOL + JJ6_VLPROU) DEDUCAO "
			ElseIf nValor == 2 .And. lBolsas //Apenas Bolsas
				cQuery += " ,SUM(JJ6_VLBOL + JJ6_VLPROU) DEDUCAO "
			ElseIf nValor == 1 .And. !lBolsas //Apenas Liquido
				cQuery += " ,SUM(JJ6_DESCON) DEDUCAO "
			Else
				cQuery += " , 0 DEDUCAO "
			EndIf
		EndIf
	
	
		cQuery += "  from "
		cQuery += RetSQLName("JJ6")+" JJ6A "
		cQuery += " WHERE JJ6A.R_E_C_N_O_ in (	SELECT JJ6.R_E_C_N_O_ RECJJ6"
		cQuery += "  from "
		cQuery += RetSQLName("JJ6")+" JJ6 "
		cQuery += "LEFT JOIN " + RetSQLName("JAH")+" JAH "
		cQuery += " ON JJ6_FILIAL  = '"+xFilial("JJ6")+"' and JJ6.D_E_L_E_T_ = ' '"
		cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' '"
		cQuery += " and JJ6_CURSO = JAH_CODIGO "
		cQuery += " and JAH.JAH_DIFER = '1'" 
		cQuery += "JOIN " + RetSQLName("JBE")+" JBE "
		cQuery += " ON JBE_FILIAL  = '"+xFilial("JBE")+"' and JBE.D_E_L_E_T_ = ' '" 
		cQuery += " and JAH_CODIGO = JBE_CODCUR "
		If ExistBlock( "AM080JBE" )
			cQuery += ExecBlock( "AM080JBE", .f., .f. )     
	    Else
			cQuery += " and JBE.JBE_ATIVO = '1'" 
		EndIf	
		cQuery += "   Where JJ6_NUMPRO =' '" 
		cQuery += " and JBE.JBE_NUMRA = JJ6.JJ6_NUMRA "
		cQuery += "   and JJ6_VENCTO between '"+dtos(dData1)+"' and '"+dtos(dData2)+"'"
		If !Empty(cInCurso)
			cQuery += "   and JAH_CURSO  in ("+cInCurso+")"
			cQuery += "   and JAH_CODIGO IN ( SELECT JAR_CODCUR "
			cQuery += "                         FROM "+RetSQLName("JAR")
			cQuery += "                        WHERE JAR_FILIAL = '"+xFilial("JAR")+"'"
			cQuery += "                          AND JAR_PERLET between '"+ cPerLetDe +"' and '"+ cPerLetAte +"'"
			cQuery += "                          AND JAR_ANOLET = '"+ cAno +"'"
			cQuery += "                          AND JAR_PERIOD = '"+ cPer +"'"
			cQuery += "                          AND D_E_L_E_T_ = ' ' )"
		Endif
		If !Empty(cInGrupo)
			cQuery += "   and JAH_GRUPO  in ("+cInGrupo+")"
		Endif
		If !Empty(cInUnid)
			cQuery += "   and JAH_UNIDAD in ("+cInUnid+")"
		Endif
		If (lAluno .And. !lAlun) .Or. (lRespo .And. !lAlun)
			cQuery += "   and JJ6_NUMRA in ("+cInAluno+")"
		Endif
		cQuery += " ) " 
		cQuery += " Group by JJ6_NUMRA , JJ6_CURSO, JJ6_PERLET
	   
		cQuery := ChangeQuery(cQuery)                                   
		dbUseArea(.T., "TopConn", TCGenQry(,,cQuery),"QRY080JJ6", .F., .F.)
		TCSetField( "QRY080JJ6", "VALOR"  , "N", TamSx3("JJ6_VALOR")[1], 2 ) 
		 	 
	Endif
Endif		
		
		
Processa( { |lEnd| lRet := Grava( cNumPro, dDtSimu, cHrSimu, cUsSimu, aAgrupar, dData1, dData2, nValor, lBolsas, aGrupos, aUnidades, aCursos, nSaveSX8, cStatus, dDtSimu, cUsSimu, dDtEfet, cHrEfet, cUsEfet, nCount, aAlunos, cPer, cAno, ntipdata, lBaixa, cPerLetDe, cPerLetAte ) }, STR0203 )   //"Aguarde o processamento..."

QRY080->( dbCloseArea() )
QRY080JJ2->( dbCloseArea() ) 
If lExistJJ6  .And. !lSimples .and. nTipFil == 2 //"1=Padrใo"; "2=Diferimento"
	QRYJJ6->( dbCloseArea() )
	QRY080JJ6->( dbCloseArea() )
Endif
dbSelectArea("JJ2")

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldFiltrosบAutor  ณRafael Rodrigues    บ Data ณ 19/Mar/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida os filtros informados na tela inicial                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VldFiltros( aAgrupar, dData1, dData2, nValor, lBolsas, aGrupos, aUnidades, aCursos ,lBaixa, cPerLetDe, cPerLetAte)
Local lRet	:= .T.

if aScan( aAgrupar, {|x| x[1] } ) == 0
	lRet := .F.
	//Problema, Nenhum agrupamento foi selecionado. Selecione os agrupamentos que deseja utilizar antes de prosseguir.
	Aviso( STR0046, STR0079, {"Ok"} )
elseif lRet .and. aScan( aPrefixos, {|x| x[1]==oMarked } ) == 0  .And. ( nAgrupar <> 1 .And. nAgrupar <> 4 )
	lRet := .F.
	//Nenhum prefixo foi selecionado. Selecione os prefixos que deseja considerar antes de prosseguir.
	Aviso( STR0046, STR0080, {"Ok"} )
elseif lRet .and. aScan( aGrupos, {|x| x[1] } ) == 0 .And. ( nAgrupar <> 1 .And. nAgrupar <> 4 )
	lRet := .F.
	//Nenhum grupo de cursos foi selecionado. Selecione os grupos de cursos que deseja considerar antes de prosseguir.
	Aviso( STR0046, STR0081, {"Ok"} )
elseif lRet .and. aScan( aUnidades, {|x| x[1] } ) == 0  .AND. !lSimples  //.And. ( nAgrupar <> 1 .And. nAgrupar <> 4 )
	lRet := .F.
	//Nenhuma unidade foi selecionada. Selecione as unidades que deseja considerar antes de prosseguir.
	Aviso( STR0046, STR0082, {"Ok"} )
elseif lRet .and. aScan( aCursos, {|x| x[1] } ) == 0 .And. ( nAgrupar <> 1 .And. nAgrupar <> 4 )
	lRet := .F.
	//Nenhum curso foi selecionado. Selecione os cursos que deseja considerar antes de prosseguir.
	Aviso( STR0046, STR0083, {"Ok"} )
elseif lRet .and. Empty(dData1)
	lRet := .F.
	//Data inicial nใo foi informada. Informe uma data inicial antes de prosseguir.
	Aviso( STR0046, STR0084, {"Ok"} )
elseif lRet .and. Empty(dData2)
	lRet := .F.
	//Data final nใo foi informada. Informe uma data final antes de prosseguir.
	Aviso( STR0046, STR0085, {"Ok"} )
elseif lRet .and. dData2 < dData1
	lRet := .F.
	//A data final nใo pode ser menor que a data inicial. Informe um perํodo de datas vแlido antes de prosseguir
	Aviso( STR0046, STR0086, {"Ok"} ) 
elseif lRet .and. aScan( aCursos, {|x| x[1] } ) > 0 .and. cPerLetDe > cPerLetAte
	lRet := .F.
	//O Per. Let. De nใo pode ser maior que Per. Let. At้. Informe o Per. Let. De/At้ vแlido antes de prosseguir
	Aviso( STR0046, STR0265, {"Ok"} )  //"O Per. Let. De nใo pode ser maior que Per. Let. At้. Informe o Per. Let. De/At้ vแlido antes de prosseguir"
Endif

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGrava     บAutor  ณFernando Amorim     บ Data ณ 10/Mar/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava os dados da simulacao na base.                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Grava( cNumPro, dDtSimu, cHrSimu, cUsSimu, aAgrupar, dData1, dData2, nValor, lBolsas, aGrupos, aUnidades, aCursos, nSaveSX8, cStatus, dDtSimu, cUsSimu, dDtEfet, cHrEfet, cUsEfet, nCount, aAlunos, cPer, cAno, ntipdata, lBaixa, cPerLetDe, cPerLetAte )
Local i
Local lFound 
Local lTemTIt 	:= .F.
Local nCont	  	:= 0   
Local lRet		:= .T.
Local cSeek		:= ""  
Local cAgrupa	:= ""  
Local cDtVenc	:= ""
Local cTipo     := 1  

DbSelectarea("SE1")
begin transaction 

lTemTit := QRY080->( !Eof() )

If lExistJJ6 .and. lTemTit .and. nTipFil == 2 //"1=Padrใo"; "2=Diferimento"
	If !lSimples
		lTemTit := QRYJJ6->( !Eof() )
	Endif
EndIf

If !lTemTit  
	MsgAlert( STR0193 )    //"Nใo hแ titulos para esse filtro"
	lRet:= .F.
Endif

If lTemTit
	
	//Atualiza registros da tabela SE1 com o numero do processo
	SE1->( dbSetOrder(1) )
	While QRY080->( !Eof() )
		SE1->(DbGOTO(QRY080->SE1_RECNO))
		RecLock("SE1",.F.)
	    SE1->E1_NUMPRO := cNumPro
	    SE1->( msUnlock() )                
	    QRY080->( dbSkip() ) 
	End
	
	// Agora grava/atualiza quem permanece no processo
	JJ1->( dbSetOrder(1) )
	if JJ1->( !dbSeek( xFilial("JJ1")+cNumPro ) )
		RecLock("JJ1", .T. )
		JJ1->JJ1_FILIAL	:= xFilial("JJ1")
		JJ1->JJ1_NUMPRO	:= cNumPro
		If nTipFil == 1 //"1=Padrใo"; "2=Diferimento"
			JJ1->JJ1_STATUS	:= "1"
		Else
			JJ1->JJ1_STATUS	:= "3"  
		Endif
	else
		RecLock("JJ1", .F. )
	endif
	JJ1->JJ1_DTSIMU	:= dDtSimu
	JJ1->JJ1_HRSIMU	:= cHrSimu
	JJ1->JJ1_USSIMU	:= cUsSimu
	JJ1->JJ1_LOTE	:= cLote
	JJ1->( msUnlock() )
	   
    
   	//ฺฤฤฤฤฤฤฤฤฤฟ
	//ณGrava JJ2ณ
	//ภฤฤฤฤฤฤฤฤฤู
  	ProcRegua( nCount )
	IncProc()		    	
	
    If nTipFil == 1 //"1=Padrใo"; "2=Diferimento"
    	ctipo := "PAD"
		While QRY080JJ2->( !Eof() ) 

			JJ2->( dbSetOrder(1) ) 
			cSeek := QRY080JJ2->RA + PADR(QRY080JJ2->CURSO, TamSx3("JJ2_CURSO")[1]) + cNumPro + If(lRespo,QRY080JJ2->CLIENTE,"")
			cCurso :=  QRY080JJ2->CURSO
			cCurso := SubStr( cCurso, 1, TAMSX3("JAH_CODIGO")[1])
	
			nCont++
	   	     	  
	   	   	IncProc( STR0194 +AllTrim(str(nCont)) + " / " +AllTrim(str(nCount)))    //"Gerando simula็ใo: "
		    
		    If nCont == 1
		    	        
		    	if nAgrupar == 1
		    		cAgrupa := "A"         
		    	Elseif nAgrupar == 2
		    		cAgrupa := "C" 
		    	Elseif nAgrupar == 3
		    		cAgrupa := "U"
		    	Elseif nAgrupar == 4
		    		cAgrupa := "R"
		    	Endif
		    Endif
		   			
			if JJ2->( !dbSeek( xFilial("JJ2")+ cSeek ) )
				RecLock("JJ2", .T. )
				JJ2->JJ2_FILIAL	:= xFilial("JJ2")
				JJ2->JJ2_NUMPRO	:= cNumPro
			else
				RecLock("JJ2", .F. )
			endif                                                   
			if nCont == 1 .And. nTipFil == 1 //"1=Padrใo"; "2=Diferimento"
				cDtVenc := QRY080JJ2->VENCTO
			Endif 
	
			JJ2->JJ2_VALOR		:= QRY080JJ2->VALOR
			JJ2->JJ2_NUMRA		:= QRY080JJ2->RA
			JJ2->JJ2_CURSO		:= QRY080JJ2->CURSO
			JJ2->JJ2_CLIENTE   	:= If(lRespo,QRY080JJ2->CLIENTE,"")
			JJ2->JJ2_UNIDAD		:= Posicione("JAH",1,xfilial("JAH")+ cCurso,"JAH_UNIDAD" )
			JJ2->JJ2_LOTE  		:= cLote 
			JJ2->JJ2_TIPFIL		:= cTipo
			JJ2->JJ2_AGRUP		:= cAgrupa
			JJ2->JJ2_VENCTO		:= sTod(cDtVenc)
			JJ2->JJ2_ATIVO		:= "1"
			JJ2->JJ2_DEDUC		:= QRY080JJ2->DEDUCAO
			JJ2->( msUnlock() )	
	   	
		              
		  
			QRY080JJ2->(DbSkip())
			
		End 
   	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณDiferimentoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤู
   		JJ6->( dbSetOrder(1) )
   		ctipo := "DIF"	  
		nCont := 0
		QRYJJ6->( DBGotop() ) 
		If lExistJJ6 .And. !lSimples
			While QRYJJ6->( !Eof() ) 
					
				JJ2->( dbSetOrder(4) ) //JJ2_FILIAL, JJ2_NUMRA, JJ2_CURSO, JJ2_NUMPRO, JJ2_VENCTO, R_E_C_N_O_, D_E_L_E_T_
				cSeek := QRYJJ6->NUMRA + padr(QRYJJ6->CURSO,TamSx3("JJ2_CURSO")[1]) + cNumPro + QRYJJ6->VENCTO
					
				cCurso :=  QRYJJ6->CURSO
				
				nCont ++   
			    If nCont == 1
			    	        
			    	if nAgrupar == 1
			    		cAgrupa := "A"         
			    	Elseif nAgrupar == 2
			    		cAgrupa := "C" 
			    	Elseif nAgrupar == 3
			    		cAgrupa := "U"
			    	Elseif nAgrupar == 4
			    		cAgrupa := "R"
			    	Endif
			    Endif
			   			
				if JJ2->( !dbSeek( xFilial("JJ2")+ cSeek ) )
					RecLock("JJ2", .T. )
					JJ2->JJ2_FILIAL	:= xFilial("JJ2")
					JJ2->JJ2_NUMPRO	:= cNumPro
				else
					RecLock("JJ2", .F. )
				endif                                                   
				//if nCont == 1 
					cDtVenc := QRYJJ6->VENCTO
				//Endif 
		
				JJ2->JJ2_VALOR		:= QRYJJ6->VALOR
				JJ2->JJ2_NUMRA		:= QRYJJ6->NUMRA
				JJ2->JJ2_CURSO		:= QRYJJ6->CURSO
			   	JJ2->JJ2_CLIENTE   	:= If(lRespo,QRY080JJ2->CLIENTE,"")
				JJ2->JJ2_UNIDAD		:= Posicione("JAH",1,xfilial("JAH")+ cCurso,"JAH_UNIDAD" )
				JJ2->JJ2_LOTE  		:= cLote
				JJ2->JJ2_TIPFIL		:= cTipo 
				JJ2->JJ2_AGRUP		:= cAgrupa
				JJ2->JJ2_VENCTO		:= sTod(cDtVenc)
				JJ2->JJ2_ATIVO		:= "1"
				JJ2->JJ2_DEDUC		:= QRYJJ6->DEDUCAO
				JJ2->( msUnlock() )	 
				
				JJ6->(DbGOTO(QRYJJ6->JJ6_RECNO))
				RecLock("JJ6",.F.)
			    JJ6->JJ6_NUMPRO := cNumPro
		    	JJ6->( msUnlock() )                
			  
				QRYJJ6->(DbSkip())
				
			End
		Endif
	EndIf			
	// Grava JJ3
	JJ3->( dbSetOrder(1) )
	
	// aGrupamentos
	for i := 1 to len( aAgrupar )
		lFound := JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"AG"+Str(i,1) ) )
		if lFound .and. !aAgrupar[i,1]
			RecLock("JJ3",.F.)
			JJ3->( dbDelete() )
			JJ3->( msUnlock() )
		elseif aAgrupar[i,1] .and. !lFound
			RecLock("JJ3",.T.)
			JJ3->JJ3_FILIAL	:= xFilial("JJ3")
			JJ3->JJ3_NUMPRO	:= cNumPro
			JJ3->JJ3_TIPFIL	:= "AG"
			JJ3->JJ3_CONTEU	:= Str(i,1)
			JJ3->( msUnlock() )
		endif
	next i
	
	// Alunos
	for i := 1 to len( aAlunos )
		lFound := JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"AL"+aAlunos[i,1] ) )
		if lFound 
			RecLock("JJ3",.F.)
			JJ3->( dbDelete() )
			JJ3->( msUnlock() )
		else
			RecLock("JJ3",.T.)
			JJ3->JJ3_FILIAL	:= xFilial("JJ3")
			JJ3->JJ3_NUMPRO	:= cNumPro
			JJ3->JJ3_TIPFIL	:= "AL"
			JJ3->JJ3_CONTEU	:= aAlunos[i,1] 
			JJ3->( msUnlock() )
		endif
	next i
	
	// Tipo de Data
	if JJ3->( !dbSeek( xFilial("JJ3")+cNumPro+"VE" ) )
		RecLock("JJ3",.T.)
		JJ3->JJ3_FILIAL	:= xFilial("JJ3")
		JJ3->JJ3_NUMPRO	:= cNumPro
		JJ3->JJ3_TIPFIL	:= "VE"
	else
		RecLock("JJ3",.F.)
	endif
	JJ3->JJ3_CONTEU	:= str( ntipdata, 1 )
	JJ3->( msUnlock() )
	
	
	// Data inicial
	if JJ3->( !dbSeek( xFilial("JJ3")+cNumPro+"D1" ) )
		RecLock("JJ3",.T.)
		JJ3->JJ3_FILIAL	:= xFilial("JJ3")
		JJ3->JJ3_NUMPRO	:= cNumPro
		JJ3->JJ3_TIPFIL	:= "D1"
	else
		RecLock("JJ3",.F.)
	endif
	JJ3->JJ3_CONTEU	:= dtos( dData1 )
	JJ3->( msUnlock() )
	
	// Data final
	if JJ3->( !dbSeek( xFilial("JJ3")+cNumPro+"D2" ) )
		RecLock("JJ3",.T.)
		JJ3->JJ3_FILIAL	:= xFilial("JJ3")
		JJ3->JJ3_NUMPRO	:= cNumPro
		JJ3->JJ3_TIPFIL	:= "D2"
	else
		RecLock("JJ3",.F.)
	endif
	JJ3->JJ3_CONTEU	:= dtos( dData2 )
	JJ3->( msUnlock() )
	
	// Tipo de valor
	if JJ3->( !dbSeek( xFilial("JJ3")+cNumPro+"TV" ) )
		RecLock("JJ3",.T.)
		JJ3->JJ3_FILIAL	:= xFilial("JJ3")
		JJ3->JJ3_NUMPRO	:= cNumPro
		JJ3->JJ3_TIPFIL	:= "TV"
	else
		RecLock("JJ3",.F.)
	endif
	JJ3->JJ3_CONTEU	:= str( nValor, 1 )
	JJ3->( msUnlock() )
	
	// Considera bolsas
	if JJ3->( !dbSeek( xFilial("JJ3")+cNumPro+"BO" ) )
		RecLock("JJ3",.T.)
		JJ3->JJ3_FILIAL	:= xFilial("JJ3")
		JJ3->JJ3_NUMPRO	:= cNumPro
		JJ3->JJ3_TIPFIL	:= "BO"
	else
		RecLock("JJ3",.F.)
	endif
	JJ3->JJ3_CONTEU	:= if( lBolsas, ".T.", ".F." )
	JJ3->( msUnlock() )
	                    
	// Considera Baixados
	if JJ3->( !dbSeek( xFilial("JJ3")+cNumPro+"BA" ) )
		RecLock("JJ3",.T.)
		JJ3->JJ3_FILIAL	:= xFilial("JJ3")
		JJ3->JJ3_NUMPRO	:= cNumPro
		JJ3->JJ3_TIPFIL	:= "BA"
	else
		RecLock("JJ3",.F.)
	endif
	JJ3->JJ3_CONTEU	:= if( lBaixa, ".T.", ".F." )
	JJ3->( msUnlock() )
	
	// Prefixos
	for i := 1 to len( aPrefixos )
		lFound := JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"PR"+aPrefixos[i,2] ) )
		if lFound .and. aPrefixos[i,1]==oNoMarked
			RecLock("JJ3",.F.)
			JJ3->( dbDelete() )
			JJ3->( msUnlock() )
		elseif aPrefixos[i,1]==oMarked .and. !lFound
			RecLock("JJ3",.T.)
			JJ3->JJ3_FILIAL	:= xFilial("JJ3")
			JJ3->JJ3_NUMPRO	:= cNumPro
			JJ3->JJ3_TIPFIL	:= "PR"
			JJ3->JJ3_CONTEU	:= aPrefixos[i,2]+"|"+aPrefixos[i,3]
			JJ3->( msUnlock() )
		endif
	next i
	
	// Grupos
	for i := 1 to len( aGrupos )
		lFound := JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"GR"+aGrupos[i,3] ) )
		if lFound .and. !aGrupos[i,1]
			RecLock("JJ3",.F.)
			JJ3->( dbDelete() )
			JJ3->( msUnlock() )
		elseif aGrupos[i,1] .and. !lFound
			RecLock("JJ3",.T.)
			JJ3->JJ3_FILIAL	:= xFilial("JJ3")
			JJ3->JJ3_NUMPRO	:= cNumPro
			JJ3->JJ3_TIPFIL	:= "GR"
			JJ3->JJ3_CONTEU	:= aGrupos[i,3]
			JJ3->( msUnlock() )
		endif
	next i
	
	// Unidades
	for i := 1 to len( aUnidades )
		lFound := JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"UN"+aUnidades[i,3] ) )
		if lFound .and. !aUnidades[i,1]
			RecLock("JJ3",.F.)
			JJ3->( dbDelete() )
			JJ3->( msUnlock() )
		elseif aUnidades[i,1] .and. !lFound
			RecLock("JJ3",.T.)
			JJ3->JJ3_FILIAL	:= xFilial("JJ3")
			JJ3->JJ3_NUMPRO	:= cNumPro
			JJ3->JJ3_TIPFIL	:= "UN"
			JJ3->JJ3_CONTEU	:= aUnidades[i,3]
			JJ3->( msUnlock() )
		endif
	next i
	
	// Ano
	if JJ3->( !dbSeek( xFilial("JJ3")+cNumPro+"AN" ) )
		RecLock("JJ3",.T.)
		JJ3->JJ3_FILIAL	:= xFilial("JJ3")
		JJ3->JJ3_NUMPRO	:= cNumPro
		JJ3->JJ3_TIPFIL	:= "AN"
	else
		RecLock("JJ3",.F.)
	endif
	JJ3->JJ3_CONTEU	:= cAno
	JJ3->( msUnlock() )
	
	//Periodo	
	if JJ3->( !dbSeek( xFilial("JJ3")+cNumPro+"PE" ) )
		RecLock("JJ3",.T.)
		JJ3->JJ3_FILIAL	:= xFilial("JJ3")
		JJ3->JJ3_NUMPRO	:= cNumPro
		JJ3->JJ3_TIPFIL	:= "PE"
	else
		RecLock("JJ3",.F.)
	endif
	JJ3->JJ3_CONTEU	:= cPer
	JJ3->( msUnlock() )
	
	// Per Let "DE"
	if JJ3->( !dbSeek( xFilial("JJ3")+cNumPro+"PD" ) )
		RecLock("JJ3",.T.)
		JJ3->JJ3_FILIAL	:= xFilial("JJ3")
		JJ3->JJ3_NUMPRO	:= cNumPro
		JJ3->JJ3_TIPFIL	:= "PD"
	else
		RecLock("JJ3",.F.)
	endif
	JJ3->JJ3_CONTEU	:= cPerLetDe
	JJ3->( msUnlock() )
	
	// Per Let "ATE"
	if JJ3->( !dbSeek( xFilial("JJ3")+cNumPro+"PA" ) )
		RecLock("JJ3",.T.)
		JJ3->JJ3_FILIAL	:= xFilial("JJ3")
		JJ3->JJ3_NUMPRO	:= cNumPro
		JJ3->JJ3_TIPFIL	:= "PA"
	else
		RecLock("JJ3",.F.)
	endif
	JJ3->JJ3_CONTEU	:= cPerLetAte
	JJ3->( msUnlock() )
	
	// Cursos
	for i := 1 to len( aCursos )
		lFound := JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"CR"+aCursos[i,3] ) )
		if lFound .and. !aCursos[i,1]
			RecLock("JJ3",.F.)
			JJ3->( dbDelete() )
			JJ3->( msUnlock() )
		elseif aCursos[i,1] .and. !lFound
			RecLock("JJ3",.T.)
			JJ3->JJ3_FILIAL	:= xFilial("JJ3")
			JJ3->JJ3_NUMPRO	:= cNumPro
			JJ3->JJ3_TIPFIL	:= "CR"
			JJ3->JJ3_CONTEU	:= aCursos[i,3]
			JJ3->( msUnlock() )
		endif
	next i   
	
	// LOTE
	if JJ3->( !dbSeek( xFilial("JJ3")+cNumPro+"LO" ) )
		RecLock("JJ3",.T.)
		JJ3->JJ3_FILIAL	:= xFilial("JJ3")
		JJ3->JJ3_NUMPRO	:= cNumPro
		JJ3->JJ3_TIPFIL	:= "LO"
	else
		RecLock("JJ3",.F.)
	endif
	JJ3->JJ3_CONTEU	:= cLote
	JJ3->( msUnlock() )
   
	// Tipo de Filtro
	if JJ3->( !dbSeek( xFilial("JJ3")+cNumPro+"DP" ) )
		RecLock("JJ3",.T.)
		JJ3->JJ3_FILIAL	:= xFilial("JJ3")
		JJ3->JJ3_NUMPRO	:= cNumPro
		JJ3->JJ3_TIPFIL	:= "DP"
	else
		RecLock("JJ3",.F.)
	endif
	JJ3->JJ3_CONTEU	:= str( nTipFil, 1 )
	JJ3->( msUnlock() )
	
	
	
	while GetSX8Len() > nSaveSX8
		ConfirmSX8()
	end
Endif	
end transaction

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGeraNF    บAutor  ณFernando Amorim     บ Data ณ 11/03/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChamada para fun็ใo que processarแ a Nota Fiscal            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Function GeraNF()
Local lRet := .T.
Local cSerie		:= ""
Local lSerie		:= .F.   
Local aDifnf 		:= {}  
Local lValid		:= .F. 
Local dDataNf1      := Date() 
Local nCount		:= 0
Local oDlgGeNf, oDifnf, oBtGera, oBtVoltar, oDataNf, oDataNf1
Local cPerg       	:= "ACA080"

AjustaSx1(cPerg)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ mv_par01 - Processo De       ?                               ณ
//ณ mv_par02 - Processo Ate      ?                               ณ
//ณ mv_par03 - Aluno De          ?                               ณ
//ณ mv_par04 - Aluno Ate         ?                               ณ
//ณ mv_par05 - Data Simula็ใo De ?                               ณ
//ณ mv_par06 - Data Simula็ใo Ate?                               ณ
//ณ mv_par07 - Vencimento De     ?                               ณ
//ณ mv_par08 - Vencimento Ate    ?                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If JJ1->JJ1_STATUS <> "2"
	
	//Parametros
	If !Pergunte(cPerg, .T.)
		Return NIL
	EndIf
	
	lSerie := Sx5NumNota(@cSerie,SuperGetMV("MV_TPNRNFS")) 	  
	
	if lSerie
	   
		aDifnf := Ac80Difnf(@nCount)
		
		If nCount > 0
			oDlgGeNf := MSDIALOG():Create()
			oDlgGeNf:cName := "oDlgGeNf"
			oDlgGeNf:cCaption := STR0195  //"Gera็ใo de NFs "
			oDlgGeNf:nLeft := 0
			oDlgGeNf:nTop := 0
			oDlgGeNf:nWidth := 425
			oDlgGeNf:nHeight := 265
			oDlgGeNf:lShowHint := .F.
			oDlgGeNf:lCentered := .T.
			   
				oDifnf := TWBrowse():New( 2/2/*<nRow>*/, 2/2/*<nCol>*/, 415/2/*<nWidth>*/, 200/2/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, {"X",STR0196,STR0197,STR0198,STR0199,STR0200 }/*[\{<aHeaders>\}]*/, {20, 30,30,TamSX3("JJ1_NUMPRO")[1], 35, 40}/*[\{<aColSizes>\}]*/, oDlgGeNf/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //"Op็๕es"
				oDifnf:SetArray(aDifnf)
				oDifnf:bLine := {|| {if(aDifnf[oDifnf:nAt,1], oMarked, oNoMarked), aDifnf[oDifnf:nAt,2], aDifnf[oDifnf:nAt,3], aDifnf[oDifnf:nAt,4], aDifnf[oDifnf:nAt,5],aDifnf[oDifnf:nAt,6] } }
				oDifnf:bLDblClick := {|| Click( @oDifnf, @aDifnf  ) } 
				oDifnf:bHeaderClick := {|x,y| if(y==1, AM020MkAll( @oDifnf, @aDifnf ),nil) }
				
				oDataNf:= TSAY():Create(oDlgGeNf)
				oDataNf:cName := "oDataNf"
				oDataNf:cCaption := STR0201 //"Emissใo NF."
				oDataNf:nLeft := 55
				oDataNf:nTop := 210
				oDataNf:nWidth := 70
				oDataNf:nHeight := 16
				oDataNf:lShowHint := .F.
				oDataNf:lReadOnly := .F.
				oDataNf:Align := 0
				oDataNf:lVisibleControl := .T.
				oDataNf:lWordWrap := .F.
				oDataNf:lTransparent := .F.
								
				oDataNf1:= TGET():Create(oDlgGeNf)
				oDataNf1:cName := "oDataNf1"
				oDataNf1:nLeft := 135
				oDataNf1:nTop := 210
				oDataNf1:nWidth := 80
				oDataNf1:nHeight := 21
				oDataNf1:lShowHint := .F.
				oDataNf1:Align := 0
				oDataNf1:cVariable := "dDataNf1"
				oDataNf1:bSetGet := {|u| If(PCount()>0,dDataNf1:=u,dDataNf1) }
				oDataNf1:lVisibleControl := .T.
				oDataNf1:lPassword := .F.
				oDataNf1:Picture := "@D"
				oDataNf1:lHasButton := .F.
				oDataNf1:bValid := {|| Ac080VldDT(@dDataNf1,@oDataNf1,aDifnf)}
						
				oBtGera:= TButton():Create(oDlgGeNf)
				oBtGera:cName := "oBtGera"
				oBtGera:cCaption := STR0009 //"Gerar NF"
				oBtGera:nLeft := 225
				oBtGera:nTop := 210
				oBtGera:nWidth := 90
				oBtGera:nHeight := 25
				oBtGera:lShowHint := .F.
				oBtGera:lReadOnly := .F.
				oBtGera:Align := 0
				oBtGera:bAction := {|| Processa( { |lEnd| lValid:= AC080VLD( @aDifnf, @oDifnf, @dDataNf1,@oDataNf1 ),if(lValid,lRet := ACM080NF(cSerie, aDifnf, dDataNf1),lRet:=.F.) }, STR0203 ),If(lret,oDlgGeNf:End(),lRet:=.F.) }     //"Aguarde o processamento..."
				 
				
				oBtVoltar:= TButton():Create(oDlgGeNf)
				oBtVoltar:cName := "oBtVoltar"
				oBtVoltar:cCaption := STR0034 //"Voltar"
				oBtVoltar:nLeft := 325
				oBtVoltar:nTop := 210
				oBtVoltar:nWidth := 90
				oBtVoltar:nHeight := 25
				oBtVoltar:lShowHint := .F.
				oBtVoltar:lReadOnly := .F.
				oBtVoltar:Align := 0
				oBtVoltar:bAction := {|| oDlgGeNf:End() }
				 
			oDlgGeNf:Activate() 
		Else
			MSGINFO(STR0266) //"Nใo hแ dados para gera็ใo de nota Fiscal"
		Endif
	Endif	
Else	
	MsgInfo( STR0202 )   //"Para estแ Simula็ใo jแ foram geradas todas as Notas"
Endif

Return( lRet ) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC080CON  บAutor  ณFernando Amorin     บ Data ณ  28/mar/08  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChama a consulta                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC080CON()  

Local lRet := .T.

Processa( { |lEnd| lRet := ACM080CON()}, STR0203 )  // "Aguarde o processamento..."


Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACM080CON บAutor  ณFernando Amorim     บ Data ณ 04/Mar/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera pedidos de vendas para faturar                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACM080CON()
Local aAluno	:= {}
Local cData1	:= JJ1->JJ1_DTSIMU
Local cHora1	:= JJ1->JJ1_HRSIMU
Local cUser1	:= JJ1->JJ1_USSIMU
Local cQuant1	:= ""  
Local cQutAlu1	:= "" 
Local cValor1	:= space(TamSx3("JJ2_VALOR")[1]) 
Local cQutNF1	:= ""
Local oDlgCon,oAluno,oInfPro,oData,oData1,oHora,oHora1,oUser,oUser1,oQuant,oQuant1,oQutAlu,oQutAlu1,oValor,oValor1,oQutNF,oQutNF1,oBtFil,oBtVoltar,oBtVisNf,oBtEx
Local cQuery 	:= ""
Local cQuery1 	:= ""
Local aHeaders  := {}
Local lAM080CM1 := ExistBlock( "AM080CM1" ) //Ponto de Entrada para Adicionar colunas na tela de Consulta da Simulacao
Local aHeadUser := {}
Local aItensUser:= {}
Local nInd 		:= 0
Local nPosInd   := 0
Local nQtdCols  := 0
Local cBLine    := ""
Local cCCusto   := ""
Local cPerLet   := ""
Local nTamCmpCur:= TamSX3("JAH_CODIGO")[1]

//Colunas padrao da tela
aHeaders  := {STR0173,STR0174,STR0207,STR0208,STR0267,STR0209,STR0210,STR0211,STR0273,STR0212,STR0213,STR0215,STR0274,STR0275} //"RA","Nome","Curso","Desc Curso","Per. Let.","Cliente","Processo","Valor","Vlr. Deducao","Serie","Nota","Emissใo","Ativo","C. Custo"

nQtdCols  := len(aHeaders) //Qtd de colunas/campos padrao na tela

//Ponto de Entrada para Adicionar colunas na tela de Consulta da Simulacao
If lAM080CM1
	aHeadUser := ExecBlock( "AM080CM1", .F., .F., { "1", "", "", "" } )
	for nInd:=1 to len(aHeadUser)
		aAdd( aHeaders, aHeadUser[nInd])
	next nInd
EndIf

Ac080Tota(@cQuant1, @cQutAlu1, @cValor1, @cQutNF1 )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRecupera o tipo de filtro     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
JJ3->( DbSetOrder(1) )
If JJ3->( dbSeek( xFilial("JJ3")+JJ1->JJ1_NUMPRO+"DP" ) )
	nTipFil := val(JJ3->JJ3_CONTEU) 
EndIf

if nTipFil == NIL
	nTipFil := 1 //"1=Padrใo"; "2=Diferimento"
endif

cQuery := "Select JJ2_NUMRA RA, JJ2_CURSO CURSOPE ,JJ2_CLIENT CLIENTE ,JJ2_NUMPRO PROCESSO , JJ2_VALOR VALOR, JJ2_DEDUC, JJ2_DTFAT FAT, JJ2_SERIE SERIE, JJ2_NOTA NOTA, JJ2_ATIVO STATU "
If nTipFil == 2 //"1=Padrใo"; "2=Diferimento"
	cQuery += ", JJ2_VENCTO VENCTO "
Endif
cQuery += "  from "+RetSQLName("JJ2")+" JJ2"
cQuery += " where JJ2_FILIAL = '"+xFilial("JJ2")+"'"
cQuery += " and JJ2_NUMPRO = '"+JJ1->JJ1_NUMPRO+"'" 
cQuery += " and D_E_L_E_T_ = ' '"
cQuery += " Order By JJ2_NUMRA " 

cQuery := ChangeQuery( cQuery )
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYCON", .F., .F.)
TCSetField( "QRYCON", "VALOR"  , "N", TamSx3("JJ2_VALOR")[1], 2 )
TCSetField( "QRYCON", "JJ2_DEDUC", "N", TamSx3("JJ2_DEDUC")[1], 2 )

While QRYCON->( !eof() )    
	nPosInd++
	
	Aadd( aAluno, Array(nQtdCols+len(aHeadUser)))
	
	//Busca o Centro de Custo
	cQuery1 := "SELECT E1_CCD FROM " + RetSQLName("SE1")
	cQuery1 += " WHERE E1_FILIAL = '"+xFilial("SE1")+"'"
	cQuery1 += "   AND E1_NUMRA  = '"+QRYCON->RA+"'"
	cQuery1 += "   AND E1_NUMPRO = '"+QRYCON->PROCESSO+"'"
	If lOracle
		cQuery1 += " AND SUBSTR(E1_NRDOC,1,"+alltrim(Str(nTamCmpCur))+") = '"+SubStr(QRYCON->CURSOPE,1,nTamCmpCur)+"'" 
	Else
		cQuery1 += " AND SUBSTRING(E1_NRDOC,1,"+alltrim(Str(nTamCmpCur))+") = '"+SubStr(QRYCON->CURSOPE,1,nTamCmpCur)+"'" 
	Endif
	cQuery1 += "   AND D_E_L_E_T_ = ' '"
	cQuery1 := ChangeQuery( cQuery1 )
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery1), "QRYCCU", .F., .F.)
	
	if QRYCCU->( !EoF() )
		cCCusto := QRYCCU->E1_CCD
	else
		cCCusto := ""
	endif
	QRYCCU->( dbCloseArea() )
	
	//Busca o Periodo Letivo do Aluno
	cQuery1 := "SELECT JBE_PERLET FROM " + RetSQLName("JBE")
	cQuery1 += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"'"
	cQuery1 += "   AND JBE_NUMRA  = '"+QRYCON->RA+"'"
	cQuery1 += "   AND JBE_CODCUR = '"+SubStr(QRYCON->CURSOPE,1,nTamCmpCur)+"'" 
	cQuery1 += "   AND D_E_L_E_T_ = ' '"
	cQuery1 := ChangeQuery( cQuery1 )
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery1), "QRYPERALU", .F., .F.)
	
	if QRYPERALU->( !EoF() )
		cPerLet := QRYPERALU->JBE_PERLET
	else
		cPerLet := ""
	endif
	QRYPERALU->( dbCloseArea() )
	
	aAluno[nPosInd,01] := QRYCON->RA
 	aAluno[nPosInd,02] := Posicione("JA2",1,xfilial("JA2")+ QRYCON->RA,"JA2_NOME" )
 	aAluno[nPosInd,03] := Rtrim(QRYCON->CURSOPE)
 	aAluno[nPosInd,04] := Posicione("JAH",1,xfilial("JAH")+ SubStr( QRYCON->CURSOPE, 1, TAMSX3("JAH_CODIGO")[1]),"JAH_DESC" )
 	aAluno[nPosInd,05] := cPerLet
 	aAluno[nPosInd,06] := Iif( !Empty(QRYCON->CLIENTE),QRYCON->CLIENTE, Posicione("JA2",1,xfilial("JA2")+ QRYCON->RA,"JA2_CLIENT" ) )
 	aAluno[nPosInd,07] := QRYCON->PROCESSO
 	aAluno[nPosInd,08] := Transform(Round(QRYCON->VALOR,2),PesqPict("JJ2","JJ2_VALOR"))
 	aAluno[nPosInd,09] := Transform(Round(QRYCON->JJ2_DEDUC,2),PesqPict("JJ2","JJ2_DEDUC"))
 	aAluno[nPosInd,10] := QRYCON->SERIE
 	aAluno[nPosInd,11] := QRYCON->NOTA
 	aAluno[nPosInd,12] := sTod(QRYCON->FAT)
 	aAluno[nPosInd,13] := AcaX3Combo("JJ2_ATIVO",QRYCON->STATU)
 	aAluno[nPosInd,14] := cCCusto
 	
	//Alimenta dados dos campos adicionados pelo PE "AM080CM1"
	If lAM080CM1
		aItensUser := ExecBlock( "AM080CM1", .F., .F., { "2", aAluno[nPosInd,01], aAluno[nPosInd,06], aAluno[nPosInd,07] } )
		
		for nInd:=1 to len(aItensUser)
			aAluno[nPosInd,nQtdCols+nInd] := aItensUser[nInd]
		next 
	EndIf
 	
	QRYCON->( DbSkip() )
End 

If Empty(aAluno)
	aAluno := {Array(nQtdCols+len(aHeadUser))}
	for nInd:=1 to len(aAluno[1])
		aAluno[1][nInd] := ""
	next nInd
Endif 

		
QRYCON->( dbCloseArea() )

oDlgCon := MSDIALOG():Create()
oDlgCon:cName := "oDlgCon"
oDlgCon:cCaption := STR0204  //"Consultar Simula็ใo"
oDlgCon:nLeft := 0
oDlgCon:nTop := 0
oDlgCon:nWidth := 800
oDlgCon:nHeight := 550
oDlgCon:lShowHint := .F.
oDlgCon:lCentered := .T. 

cBLine := "aAluno[oAluno:nAt,1],aAluno[oAluno:nAt,2],aAluno[oAluno:nAt,3],aAluno[oAluno:nAt,4],aAluno[oAluno:nAt,5],aAluno[oAluno:nAt,6],aAluno[oAluno:nAt,7],aAluno[oAluno:nAt,8],aAluno[oAluno:nAt,9],aAluno[oAluno:nAt,10],aAluno[oAluno:nAt,11],aAluno[oAluno:nAt,12],aAluno[oAluno:nAt,13],aAluno[oAluno:nAt,14]"

if lAM080CM1
	for nInd:=1 to len(aHeadUser)
		cBLine += ",aAluno[oAluno:nAt,"+alltrim(str(nQtdCols+nInd))+"]
	next nInd
endif

oAluno:= TWBrowse():New( 04/2/*<nRow>*/, 04/2/*<nCol>*/, 790/2/*<nWidth>*/, 350/2/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, aHeaders /*[\{<aHeaders>\}]*/, {50,TamSx3("JA2_NOME")[1],30,TamSx3("JAH_DESC")[1],25,30,40,25,35,25,TamSx3("JJ2_NOTA")[1]+20,TamSx3("JJ2_DTFAT")[1]+15,20,50}/*[\{<aColSizes>\}]*/, oDlgCon/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //"Op็๕es"
oAluno:SetArray(aAluno)
oAluno:bLine := &("{|| { "+cBLine+" } }")
oAluno:bLDblClick := {|| AC80Tit(aAluno[oAluno:nAt,1], aAluno[oAluno:nAt,3], aAluno[oAluno:nAt,6], aAluno[oAluno:nAt,7] )}


oInfPro:= TGROUP():Create(oDlgCon)
oInfPro:cName := "oInfPro"
oInfPro:cCaption := STR0216   //" Informa็๕es da Simula็ใo"
oInfPro:nLeft := 4
oInfPro:nTop := 360 
oInfPro:nWidth := 790
oInfPro:nHeight := 125
oInfPro:lShowHint := .F.
oInfPro:lReadOnly := .F.
oInfPro:Align := 0
oInfPro:lVisibleControl := .T.  
	
oData := TSAY():Create(oDlgCon)
oData:cName := "oData"
oData:cCaption := STR0217	//"DATA: "
oData:nLeft := 10
oData:nTop := 374
oData:nWidth := 70
oData:nHeight := 16
oData:lShowHint := .F.
oData:lReadOnly := .F.
oData:Align := 0
oData:lVisibleControl := .T.
oData:lWordWrap := .F.
oData:lTransparent := .F.

oData1 := TGET():Create(oDlgCon)
oData1:cName := "oData1"
oData1:nLeft := 80
oData1:nTop := 374
oData1:nWidth := 70
oData1:nHeight := 21
oData1:lShowHint := .F.
oData1:Align := 0
oData1:cVariable := "cData1"
oData1:bSetGet := {|u| If(PCount()>0,cData1:=u,cData1) }
oData1:lVisibleControl := .T.
oData1:lPassword := .F.
oData1:Picture := "@D"
oData1:lHasButton := .F.
oData1:bWhen := {|| .F.}

oHora := TSAY():Create(oDlgCon)
oHora:cName := "oHora"
oHora:cCaption := STR0218	 //"Hora: "
oHora:nLeft := 10
oHora:nTop := 399
oHora:nWidth := 70
oHora:nHeight := 16
oHora:lShowHint := .F.
oHora:lReadOnly := .F.
oHora:Align := 0
oHora:lVisibleControl := .T.
oHora:lWordWrap := .F.
oHora:lTransparent := .F.
 

oHora1 := TGET():Create(oDlgCon)
oHora1:cName := "oHora1"
oHora1:nLeft := 80
oHora1:nTop := 399
oHora1:nWidth := 70
oHora1:nHeight := 21
oHora1:lShowHint := .F.
oHora1:Align := 0
oHora1:cVariable := "cHora1"
oHora1:bSetGet := {|u| If(PCount()>0,cHora1:=u,cHora1) }
oHora1:lVisibleControl := .T.
oHora1:lPassword := .F.
oHora1:lHasButton := .F. 
oHora1:bWhen := {|| .F.}

oUser := TSAY():Create(oDlgCon)
oUser:cName := "oUser"
oUser:cCaption := STR0219  //"Usuแrio: "
oUser:nLeft := 10
oUser:nTop := 424
oUser:nWidth := 70
oUser:nHeight := 16
oUser:lShowHint := .F.
oUser:lReadOnly := .F.
oUser:Align := 0
oUser:lVisibleControl := .T.
oUser:lWordWrap := .F.
oUser:lTransparent := .F.

oUser1 := TGET():Create(oDlgCon)
oUser1:cName := "oUser1"
oUser1:nLeft := 80
oUser1:nTop := 424
oUser1:nWidth := 200
oUser1:nHeight := 21
oUser1:lShowHint := .F.
oUser1:Align := 0
oUser1:cVariable := "cUser1"
oUser1:bSetGet := {|u| If(PCount()>0,cUser1:=u,cUser1) }
oUser1:lVisibleControl := .T.
oUser1:lPassword := .F.
oUser1:lHasButton := .F.
oUser1:bWhen := {|| .F.}

oQuant := TSAY():Create(oDlgCon)
oQuant:cName := "oQuant"
oQuant:cCaption := STR0220 	//"Qtde. Tํtulos: "
oQuant:nLeft := 420
oQuant:nTop := 374
oQuant:nWidth := 70
oQuant:nHeight := 16
oQuant:lShowHint := .F.
oQuant:lReadOnly := .F.
oQuant:Align := 0
oQuant:lVisibleControl := .T.
oQuant:lWordWrap := .F.
oQuant:lTransparent := .F.

oQuant1 := TGET():Create(oDlgCon)
oQuant1:cName := "oQuant1"
oQuant1:nLeft := 500
oQuant1:nTop := 374
oQuant1:nWidth := 90
oQuant1:nHeight := 21
oQuant1:lShowHint := .F.
oQuant1:Align := 0
oQuant1:cVariable := "cQuant1"
oQuant1:bSetGet := {|u| If(PCount()>0,cQuant1:=u,cQuant1) }
oQuant1:lVisibleControl := .T.
oQuant1:lPassword := .F.
oQuant1:lHasButton := .F.
oQuant1:bWhen := {|| .F.}

oQutAlu:= TSAY():Create(oDlgCon)
oQutAlu:cName := "oQutAlu"
oQutAlu:cCaption := STR0221		//"Qtde. Alunos: "
oQutAlu:nLeft := 420
oQutAlu:nTop := 400
oQutAlu:nWidth := 70
oQutAlu:nHeight := 16
oQutAlu:lShowHint := .F.
oQutAlu:lReadOnly := .F.
oQutAlu:Align := 0
oQutAlu:lVisibleControl := .T.
oQutAlu:lWordWrap := .F.
oQutAlu:lTransparent := .F.

oQutAlu1:= TGET():Create(oDlgCon)
oQutAlu1:cName := "oQutAlu1"
oQutAlu1:nLeft := 500
oQutAlu1:nTop := 400
oQutAlu1:nWidth := 90
oQutAlu1:nHeight := 21
oQutAlu1:lShowHint := .F.
oQutAlu1:Align := 0
oQutAlu1:cVariable := "cQutAlu1"
oQutAlu1:bSetGet := {|u| If(PCount()>0,cQutAlu1:=u,cQutAlu1) }
oQutAlu1:lVisibleControl := .T.
oQutAlu1:lPassword := .F.
oQutAlu1:lHasButton := .F. 
oQutAlu1:bWhen := {|| .F.}

oValor:= TSAY():Create(oDlgCon)
oValor:cName := "oValor"
oValor:cCaption := STR0222			//"Valor Total: "
oValor:nLeft := 420
oValor:nTop := 425
oValor:nWidth := 70
oValor:nHeight := 16
oValor:lShowHint := .F.
oValor:lReadOnly := .F.
oValor:Align := 0
oValor:lVisibleControl := .T.
oValor:lWordWrap := .F.
oValor:lTransparent := .F.

oValor1:= TGET():Create(oDlgCon)
oValor1:cName := "oValor1"
oValor1:nLeft := 500
oValor1:nTop := 425
oValor1:nWidth := 90
oValor1:nHeight := 21
oValor1:lShowHint := .F.
oValor1:Align := 0
oValor1:cVariable := "cValor1"
oValor1:bSetGet := {|u| If(PCount()>0,cValor1:=u,cValor1) }
oValor1:lVisibleControl := .T.
oValor1:lPassword := .F.
oValor1:lHasButton := .F.   
oValor1:bWhen := {|| .F.}

oQutNF:= TSAY():Create(oDlgCon)
oQutNF:cName := "oQutNF"
oQutNF:cCaption := STR0223		//"Qtde. Nfs: "
oQutNF:nLeft := 420
oQutNF:nTop := 450
oQutNF:nWidth := 70
oQutNF:nHeight := 16
oQutNF:lShowHint := .F.
oQutNF:lReadOnly := .F.
oQutNF:Align := 0
oQutNF:lVisibleControl := .T.
oQutNF:lWordWrap := .F.
oQutNF:lTransparent := .F.

oQutNF1:= TGET():Create(oDlgCon)
oQutNF1:cName := "oQutNF1"
oQutNF1:nLeft := 500
oQutNF1:nTop := 450
oQutNF1:nWidth := 90
oQutNF1:nHeight := 21
oQutNF1:lShowHint := .F.
oQutNF1:Align := 0
oQutNF1:cVariable := "cQutNF1"
oQutNF1:bSetGet := {|u| If(PCount()>0,cQutNF1:=u,cQutNF1) }
oQutNF1:lVisibleControl := .T.
oQutNF1:lPassword := .F.
oQutNF1:lHasButton := .F.
oQutNF1:bWhen := {|| .F.} 

oBtEx:= TButton():Create(oDlgCon)
oBtEx:cName := "oBtEx"
oBtEx:cCaption := STR0268 //"Exportar Excel"
oBtEx:nLeft := 400
oBtEx:nTop := 496
oBtEx:nWidth := 90
oBtEx:nHeight := 25
oBtEx:lShowHint := .F.
oBtEx:lReadOnly := .F.
oBtEx:Align := 0
oBtEx:bAction := {|| AC080Excel(aAluno) }
	
oBtFil:= TButton():Create(oDlgCon)
oBtFil:cName := "oBtFil"
oBtFil:cCaption := STR0224		//"Filtro Utilizado"
oBtFil:nLeft := 500
oBtFil:nTop := 496
oBtFil:nWidth := 90
oBtFil:nHeight := 25
oBtFil:lShowHint := .F.
oBtFil:lReadOnly := .F.
oBtFil:Align := 0
oBtFil:bAction := {|| ACM080Man() }
                                          
oBtVisNf:= TButton():Create(oDlgCon)
oBtVisNf:cName := "oBtVisNf"
oBtVisNf:cCaption := STR0225		// "Visualizar NFs"
oBtVisNf:nLeft := 600
oBtVisNf:nTop := 496
oBtVisNf:nWidth := 90
oBtVisNf:nHeight := 25
oBtVisNf:lShowHint := .F.
oBtVisNf:lReadOnly := .F.
oBtVisNf:Align := 0
oBtVisNf:bAction := {|| AC80FilNf() }

oBtVoltar:= TButton():Create(oDlgCon)
oBtVoltar:cName := "oBtVoltar"
oBtVoltar:cCaption := STR0034		//"Voltar"
oBtVoltar:nLeft := 700
oBtVoltar:nTop := 496
oBtVoltar:nWidth := 90
oBtVoltar:nHeight := 25
oBtVoltar:lShowHint := .F.
oBtVoltar:lReadOnly := .F.
oBtVoltar:Align := 0
oBtVoltar:bAction := {|| oDlgCon:End() }

oDlgCon:Activate()


Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC080Add  บAutor  ณFernando Amorim     บ Data ณ 05/Mar/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAdiciona o aluno selecionado no objeto oAlunos, para o      บฑฑ
ฑฑบ          ณfiltro.                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC080Add(nOpc,oAlunos,aAlunos,cRa,oRa)
Local lRet 
Local nX
Local aAlun :=aClone(aAlunos) 
Local lVerif := .F.

If nAgrupar == 1  .Or. nAgrupar == 4 
	JA2->( DbSetOrder(1) )
	If JA2->( DbSeek(xFilial("JA2")+cRa ) )
		for nX := 1 to len( aAlun )
			
			if aAlun[nx][1] == cRa
		   		lVerif := .T.
		    Endif
			
			if Empty(aAlun[nX][1]) .And. len( aAlun )== 1
				aAlun:={}
			Endif
			    
		Next nX
		if !lVerif
			Aadd( aAlun, { cRa, Posicione("JA2",1,xFilial("JA2")+cRa, "JA2_NOME") } )
		Endif
		aAlunos :=aClone(aAlun)
		oAlunos :SetArray(aAlunos)
		oAlunos :bLine := {|| { aAlunos[oAlunos:nAt,1], aAlunos[oAlunos:nAt,2] } }	
		oAlunos :Refresh() 
		
		cRa 	:= space(TamSx3("JBE_NUMRA")[1])
	   	oRa 	:Refresh()	  
	Else
		cRa 	:= space(TamSx3("JBE_NUMRA")[1]) 
		oRa 	:Refresh()
	Endif
Else
	MsgInfo(STR0226)                  //" Somente ้ permitido filtrar alunos n๓s agrupamentos por aluno ou por responsแvel " 
	cRa 	:= space(TamSx3("JBE_NUMRA")[1])
	oRa 	:Refresh()	
Endif	
 

Return(lRet) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC080RemovบAutor  ณFernando Amorim     บ Data ณ  03/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Remove o aluno selecionado do objeto oAlunos               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC080Remov(nOpc,oAlunos,aAlunos)  
Local lRet
Local nInd
Local aAlun :=aClone(aAlunos)

If Empty(aAlun[oAlunos:nAt,1]) .And. len( aAlun )== 1
	 Return ( .T. )			
Endif 

For nInd:= 1 to len(aAlun)  

	if nInd == oAlunos:nAt
	  aDel(aAlun,nInd)
	endif
	
Next nInd  

aAlunos := {}
For nInd:= 1 to len(aAlun)
	If  aAlun[nInd] <> Nil
		Aadd( aAlunos, { aAlun[nInd][1], aAlun[nInd][2] } ) 
	ElseIf aAlun[nInd] == Nil .And. len( aAlun )== 1
		aAlunos := { {"",""} }
    Endif
Next nInd
If Empty(aAlunos[1][1]) .And. len( aAlun )== 1
	 aAlunos := { {"",""} }		
Endif 
oAlunos :SetArray(aAlunos)
oAlunos :bLine := {|| { aAlunos[oAlunos:nAt,1], aAlunos[oAlunos:nAt,2] } }	
oAlunos :Refresh()


Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACM080Rel บAutor  ณFernando Amorim     บ Data ณ 31/Mar/2008 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณlistagem dos alunos pertencentes as NFs selecionadas        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACM080Rel(cAlias, nReg)

Local cString:= "JJ1"
Local aOrd	 := {} 
Local Titulo := STR0227		 //"Lista de ALUNOS X NF"
Local cDesc1 := STR0228 	//"Listagem com todos alunos que "
Local cDesc2 := STR0229		//"totalizam a nota fiscal"
Local Tamanho:= "G"

Private cArqTmp := ""
Private aReturn := { STR0230, 1,STR0231, 2, 2, 1, "",1 } // "Zebrado" ### "Administracao"

Private wnrel   := "ACM080Rel"
Private nomeprog:= "ACM080Rel"
Private nLastKey:= 0
m_pag:= 1
if JJ1->JJ1_STATUS == '1' 
	//Atencao/Este processo nใo estแ efetivado. Somente processos efetivados podem emitir este relat๓rio."
	Aviso(STR0016, STR0093, {"Ok"} )
	Return( NIL )
endif

dbSelectArea( "JJ1" )
wnrel := SetPrint(cString,wnrel,"",@titulo,cDesc1,cDesc2," ",.F.,aOrd,,Tamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

// Chamada da rotina de armazenamento de dados...
Processa({||Rel01Run() })


// Chamada da rotina de impressao do relatขrio...
RptStatus({|lEnd|ImpRel(aOrd,"", "", Titulo,cDesc1, cDesc2, Tamanho )})


Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRel01Run  บAutor  ณRafael Rodrigues    บ Data ณ 20/Mar/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa o relatorio de Notas x Alunos                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Rel01Run()
Local cQuery	:= ""   

cQuery += "select JJ2_NOTA JJ2_CHAVE1, JJ2_SERIE JJ2_CHAVE2, JA2_NUMRA, JA2_NOME, JA2_FRESID, JA2_EMAIL EMAIL, JA2_END, JA2_NUMEND, JA2_COMPLE, JA2_CEP,"
cQuery += "       JA2_BAIRRO, JA2_CIDADE, JA2_EST, JJ2_VALOR, JJ2_DTFAT "
cQuery += "  from "
cQuery += RetSQLName("JJ2")+" JJ2, "
cQuery += RetSQLName("JA2")+" JA2, "
cQuery += RetSQLName("JAH")+" JAH "
cQuery += " where JJ2_FILIAL = '"+xFilial("JJ2")+"' and JJ2.D_E_L_E_T_ = ' '"
cQuery += "   and JA2_FILIAL = '"+xFilial("JA2")+"' and JA2.D_E_L_E_T_ = ' '"
cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' '"
cQuery += "   and JJ2_NOTA in (select distinct JJ2_NOTA NOTA "
cQuery += "  from "
cQuery += RetSQLName("JJ2")+" JJ2 "
cQuery += " where JJ2_FILIAL = '"+xFilial("JJ2")+"' and JJ2.D_E_L_E_T_ = ' '"
cQuery += "   and JJ2_NUMPRO = '"+JJ1->JJ1_NUMPRO+"' )    "
cQuery += "   and JJ2_SERIE in (select distinct JJ2_SERIE SERIE "
cQuery += "  from "
cQuery += RetSQLName("JJ2")+" JJ2 "
cQuery += " where JJ2_FILIAL = '"+xFilial("JJ2")+"' and JJ2.D_E_L_E_T_ = ' '"
cQuery += "   and JJ2_NUMPRO = '"+JJ1->JJ1_NUMPRO+"' )    "
cQuery += "   and JJ2_NUMRA  = JA2_NUMRA"   
cQuery += "   and JJ2_NOTA <> ' '" 
If lOracle
	cQuery += " and Substr(JJ2_CURSO,1,"+Str(TamSX3("JAH_CODIGO")[1])+") = JAH_CODIGO "
Else
	cQuery += " and SubString(JJ2_CURSO,1,"+Str(TamSX3("JAH_CODIGO")[1])+") = JAH_CODIGO "
EndIf
cQuery += " order by JJ2_CHAVE1, JJ2_CHAVE2,JA2_NOME "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYREL", .F., .F.)


dbSelectArea("JJ2")



Return( NIL )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpRel    บAutor  ณRafael Rodrigues    บ Data ณ 22/Mar/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime o relatorio apos a query generica realizada.        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ImpRel( aOrd, Cabec1, Cabec2, Titulo, cDesc1, cDesc2, Tamanho )
Local cChave	:= ""
Local nLin		:= 80
Local nValTot	:= 0
Local nQtdAlu	:= 0
Local nTotAlu	:= 0
Local cQuery    := ""
Local nValNota  := 0

while QRYREL->( !eof() )
     
	cQuery := "Select Sum(JJ2_VALOR)VALOR"
	cQuery += "  from "+RetSQLName("JJ2")+" JJ2"
	cQuery += " where JJ2_FILIAL = '"+xFilial("JJ2")+"'"
	cQuery += " and JJ2_NOTA = '"+QRYREL->JJ2_CHAVE1+"' "
	cQuery += " and JJ2_SERIE = '"+QRYREL->JJ2_CHAVE2+"' "
	cQuery += " and D_E_L_E_T_ = ' '"
	cQuery += " Group By JJ2_NOTA, JJ2_SERIE, JJ2_DTFAT " 

	cQuery := ChangeQuery( cQuery )
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYTOTNF", .F., .F.) 
   
	TCSetField( "QRYTOTNF", "VALOR"  , "N", TamSx3("JJ2_VALOR")[1], 2 )
	
	nValNota := QRYTOTNF->VALOR 
	
	QRYTOTNF->( dbCloseArea() )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica o cancelamento pelo usuario...                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lAbortPrint
	   @nLin,00 PSAY STR0232
	   Exit
	Endif

	// Zera contador de paginas para cara NF                                       
	m_pag := 1
	
	Cabec(Titulo,STR0233 + QRYREL->JJ2_CHAVE1 + STR0234 + Transform(Round(nValNota,2), PesqPict("JJ2","JJ2_VALOR")),STR0235 +QRYREL->JJ2_CHAVE2+ STR0236 + Transform( sTod(QRYREL->JJ2_DTFAT), PesqPict("JJ1","JJ1_DTSIMU") ),NomeProg,Tamanho,If(aReturn[4]==1,15,18))
	
	nLin	:= 09
	nValTot	:= 0
	nQtdAlu	:= 0
	nTotAlu	:= 0

	cChave := QRYREL->( JJ2_CHAVE1+JJ2_CHAVE2 )
	while QRYREL->( !eof() .and. JJ2_CHAVE1+JJ2_CHAVE2 == cChave )
		if nLin > 56
			@ ++nLin, 000 psay PadL( STR0108, 132 ) //continua...
			nLin := 09
			@ nLin++, 000 psay STR0109 //...continua็ใo
			nLin++
		endif
		
		nTotAlu := 0
		
		/*       10        20        30        40        50        60        70        80        90       100       110       120       130
		0123456789/123456789/123456789/123456789/123456789/123456789/123456789/123456789/123456789/123456789/123456789/123456789/123456789/12
		RA               Nome                                       Telefone        Curso                        
		Endere็o                                                    Cidade                        UF  CEP         Valor (R$)*/
		@ nLin, 000 psay Left( STR0237 + QRYREL->JA2_NUMRA, 20 )
		@ nLin, 022 psay Left( STR0238 + QRYREL->JA2_NOME, 56 )
		@ nLin, 079 psay Left( QRYREL->JA2_FRESID, 21 ) picture PesqPict("JA2","JA2_FRESID")
		@ nLin, 108 psay Left( STR0239 + QRYREL->EMAIL, 50 )
		nLin++
		@ nLin, 000 psay Left( Alltrim( STR0240 + QRYREL->JA2_END)+if(!Empty(QRYREL->JA2_NUMEND),", ","")+Alltrim("Nr. " + QRYREL->JA2_NUMEND)+if(!Empty(QRYREL->JA2_COMPLE)," - ","")+Alltrim(QRYREL->JA2_COMPLE), 65 )
		@ nLin, 067 psay Left(STR0241 + QRYREL->JA2_CIDADE, 40 )
		@ nLin, 109 psay Left(QRYREL->JA2_EST, 2 )
		@ nLin, 113 psay QRYREL->JA2_CEP picture "@R 99999-999"

		cAluAnt	:= QRYREL->JA2_NUMRA
		
	  	while QRYREL->( !eof() .and. JJ2_CHAVE1+JJ2_CHAVE2+JA2_NUMRA == cChave+cAluAnt )
		
			nTotAlu += QRYREL->JJ2_VALOR
		 	nValTot += QRYREL->JJ2_VALOR
			
		 	QRYREL->( dbSkip() )
		end

		
			@ nLin, 125 psay PadL( STR0110+Transform( nTotAlu, "@E 99,999.99" ), 37 ) //Total do aluno: 
			nLin++
			nLin++
	
		
		nQtdAlu += 1
	end

	nLin++
	@ nLin, 100 psay PadL( STR0111+Transform( nValTot, "@E 999,999,999.99" ), 37 )+" ("+Alltrim(Str(nQtdAlu))+ STR0168 +if(nQtdAlu > 1, "s)", ")") //Total Geral:  //" aluno"
end

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

QRYREL->( dbCloseArea() )
dbSelectArea("JJ1")

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACM080Leg บAutor  ณRafael Rodrigues    บ Data ณ 21/Mar/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda da rotina                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACM080Leg()

BrwLegenda( STR0001, STR0011, {	{ "BR_AMARELO"	, STR0242 },;		//Integra็ใo GE x Fiscal###Legenda###"Simula็ใo Gerada"
								{ "BR_VERDE"	, STR0112  	},; 		// Nota fiscal gerada
								{ "BR_AZUL"		, STR0261 }})    // "Diferimento"
								
						  

Return( .T. )

                                
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACM080NF  บAutor  ณFernando Amorim     บ Data ณ  10/03/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณJob de Processamento para gera็ใo dos pedidos de venda      บฑฑ
ฑฑบ          ณe Notas Fiscais                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACM080NF(cSerie, aDifnf, dDataNf1)

Local aNotas		:= {}
Local aCabec		:= {}
Local aItem			:= {}
Local aPedidos		:= {}
Local nValPed		:= 0
Local nValDeducao	:= 0
Local j				:= 0
Local x				:= 0
Local n				:= 0
Local cQuery		:= "" 
Local cQuery1		:= ""
Local cRa			:= ""
local aItens		:= {}
local aBloq			:= {}
local aNFs			:= {}
Local cNota			:= ""   
local dDtEfet
local cHrEfet
local cUsEfet 
Local cCurso		:=""
Local nRegs			:= 0
Local lGera			:= .T.
Local lFlag			:= .T.
Local nInd			:= 0             
Local aStruSD2   := SD2->(dbStruct())
Local aStruSF2   := SF2->(dbStruct())	// local -> inserido por carlos queiroz em 20/12/07 para teste no mata461
Local _aItens    := {}	// local -> inserido por carlos queiroz em 20/12/07 para teste no mata461
Local aSF2RecNo  := {}	// local -> inserido por carlos queiroz em 20/12/07 para teste no mata461
Local cSeek		 := ""	
Local lUnidade		
Local lCurso	 
Local nCount		:= 0 
Local nCont			:= 0
Local cProduto		:= "" 
Local i				:= 0
Local cVencto		:= ""   
Local lGravo		:= .T. 
Local cInProc		:= ""
Local cInPro		:= "" 
Local lFaltadt      := .F.
Local lDif			:= .F.     
Local lCur			:= .F.
Local lStatus		:= .T.


DbSelectArea("JJ1")

 


If Len(aDifnf)> 1	
	aEval( aDifnf, {|x| if( x[1], cInProc += "'"+x[4]+"', ", nil )} )
	cInProc := Left( cInProc, Len(cInProc)-2 )
Else
	aEval( aDifnf, {|x| if( x[1], cInProc += "'"+x[4]+"'", nil )} )
Endif

If Len(aDifnf)> 1
	aEval( aDifnf, {|x| if( x[1], cVencto += "'"+dTos(x[5])+"', ", nil )} )
	cVencto := Left( cVencto, Len(cVencto)-2 ) 
Else                                                    
	aEval( aDifnf, {|x| if( x[1], cVencto += "'"+dTos(x[5])+"'", nil )} )
Endif

cInPro := subStr( cInProc, 2,tamSX3("JJ1_NUMPRO")[1])


aAgrupar := {{.F.,STR0012}, {.F.,STR0013}, {.F.,STR0014}, {.F.,STR0178}}

for i := 1 to len( aAgrupar )
		if JJ3->( dbSeek( xFilial("JJ3")+cInPro+"AG"+Str(i,1) ) )
			aAgrupar[i,1] := .T.
		endif
next i   

lAluno		:= aAgrupar[1,1]
lCurso		:= aAgrupar[2,1]
lUnidade	:= aAgrupar[3,1]
lRespo		:= aAgrupar[4,1]


If lCurso
	If lOracle
		cQuery := "Select SUM(JJ2_VALOR) VALOR, Substr(JJ2_CURSO,1,"+Str(TamSX3("JAH_CODIGO")[1])+") CURSO, SUM(JJ2_DEDUC) AS DEDUCAO "
	Else
		cQuery := "Select SUM(JJ2_VALOR) VALOR, Substring(JJ2_CURSO,1,"+Str(TamSX3("JAH_CODIGO")[1])+") CURSO, SUM(JJ2_DEDUC) AS DEDUCAO "
	Endif		
Elseif lAluno
	If lOracle
		cQuery := "Select SUM(JJ2_VALOR) VALOR, JJ2_NUMRA RA, Substr(JJ2_CURSO,1,"+Str(TamSX3("JAH_CODIGO")[1])+") CURSO, SUM(JJ2_DEDUC) AS DEDUCAO "  
	Else
		cQuery := "Select SUM(JJ2_VALOR) VALOR, JJ2_NUMRA RA, Substring(JJ2_CURSO,1,"+Str(TamSX3("JAH_CODIGO")[1])+") CURSO, SUM(JJ2_DEDUC) AS DEDUCAO "  
	Endif	
Elseif lUnidade
	cQuery := "Select SUM(JJ2_VALOR) VALOR, JJ2_UNIDAD UNID, SUM(JJ2_DEDUC) AS DEDUCAO " 
Else
	cQuery := "Select SUM(JJ2_VALOR) VALOR,  JJ2_CLIENT CLIENTE, JJ2_NUMRA RA, JJ2_CURSO CURSO, SUM(JJ2_DEDUC) AS DEDUCAO "
Endif
cQuery += "  from "
cQuery += RetSQLName("JJ2")+" JJ2 "
cQuery += " where JJ2.JJ2_FILIAL  = '"+xFilial("JJ2")+"' and JJ2.D_E_L_E_T_ = ' '" 
cQuery += " and JJ2.JJ2_NUMPRO  in ("+cInProc+") " 
cQuery += " and JJ2.JJ2_VENCTO  in ("+cVencto+") "
cQuery += " and	JJ2.JJ2_ATIVO	= '1' "
cQuery += " and	JJ2.JJ2_NOTA	= ' ' "
cQuery += " and	JJ2.JJ2_SERIE	= ' ' "
If lCurso  
	If lOracle
		cQuery += " Group by Substr(JJ2_CURSO,1,"+Str(TamSX3("JAH_CODIGO")[1])+")" 
	Else
		cQuery += " Group by Substring(JJ2_CURSO,1,"+Str(TamSX3("JAH_CODIGO")[1])+")"
	EndIf
ElseIf lAluno 
	If lOracle
   		cQuery += " Group by JJ2_NUMRA , Substr(JJ2_CURSO,1,"+Str(TamSX3("JAH_CODIGO")[1])+") "  
 	Else
   		cQuery += " Group by JJ2_NUMRA , Substring(JJ2_CURSO,1,"+Str(TamSX3("JAH_CODIGO")[1])+") "  
  	Endif
ElseIf lUnidade
	cQuery += "Group by JJ2_UNIDAD "   
Else
	cQuery += "Group by JJ2_CLIENT , JJ2_NUMRA , JJ2_CURSO "
Endif

dbSelectArea("SA1")
cQuery := ChangeQuery(cQuery)                                   
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery),"QRY080NF", .F., .F.) 

 
QRY080NF->( dbEval( {|| nCount++ } ) )
QRY080NF->( dbGoTop() )
 
  
	ProcRegua( nCount )
   		IncProc()
   
	while QRY080NF->( !eof() )	 
	
	begin transaction	
		nCont++
		
		IncProc( STR0244 +AllTrim(str(nCont)) + " / " +AllTrim(str(nCount)))
   		If !lUnidade
   			If lAluno .Or. lRespo 
   			   
   				cCurso :=  QRY080NF->CURSO
				cCurso := SubStr( cCurso, 1, TAMSX3("JAH_CODIGO")[1])
	   		   
	   			JAH->(dbSetOrder(1)) 		
			   	If JAH->(dbSeek(xFilial("JAH")+cCurso))   
		   			lCur := .T. 
		   		Endif	   			
	        
				If lCur
	   				
			   		JAF->(dbSetOrder(1)) 		
			   		JAF->(dbSeek(xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO))
			   		cProduto := JAF->JAF_PRODUT	   				
			   		SB1->( dbSetOrder(1) )		
			   		SB1->( dbSeek( xFilial("SB1")+ If( Empty(cProduto),cProd, cProduto ) ) )
			  	Else
			  		SB1->( dbSeek( xFilial("SB1")+cProd ) )
			  	Endif 
			Else
				cCurso :=  QRY080NF->CURSO
				cCurso := SubStr( cCurso, 1, TAMSX3("JAH_CODIGO")[1])
				
			   	JAH->(dbSetOrder(1)) 		
			   	JAH->(dbSeek(xFilial("JAH")+cCurso))  
			   	JAF->(dbSetOrder(1)) 		
			   	JAF->(dbSeek(xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO))
			   	cProduto := JAF->JAF_PRODUT	   				
			   	SB1->( dbSetOrder(1) )		
			   	SB1->( dbSeek( xFilial("SB1")+ If( Empty(cProduto),cProd, cProduto ) ) ) 
			Endif	  
		Else
			SB1->( dbSeek( xFilial("SB1")+cProd ) ) 
		Endif  		
		nValPed		:= QRY080NF->VALOR
		nValDeducao	:= QRY080NF->DEDUCAO
		
		
		JA2->(dbSetOrder(1)) 
		If  lAluno 
	   		JA2->(dbSeek(xFilial("JA2")+QRY080NF->RA))
	    
			SA1->(dbSetOrder(1))
			cSeek := SA1->( xFilial("SA1")+JA2->JA2_CLIENT+JA2->JA2_LOJA)
		Elseif lRespo
			cSeek := SA1->( xFilial("SA1")+QRY080NF->CLIENTE)
		Else
		    SA1->(dbSetOrder(1))
			cSeek := SA1->( xFilial("SA1")+ Substr(cCliente,1,TamSX3("A1_COD")[1]) )
		Endif
		If SA1->( dbSeek(cSeek))
			
			aCabec		:= {}
			aItem		:= {}
			aPedidos	:= {}
			aNFs		:= {}
			lGera		:= .T.
			
		 	x := 0
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Rotina alterada em dezembro/2007 retirando o processo de criacao/faturamento do  ณ
			//ณ pedido de venda e inserindo diretamente a nota fiscal com possibilidade de gerar ณ
			//ณ nota fiscal eletronica para a Prefeitura.                                        ณ
			//ณ Customizada em 20/12/08 por Carlos Queiroz para o cliente IBTA.                  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			for j := 1 to len(aStruSF2)
				
				Do Case
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_FILIAL'
						Aadd( aCabec,  xFilial("SF2") )		// Filial
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_CLIENTE'
						Aadd( aCabec, SA1->A1_COD   )		// Cliente
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_LOJA'
						Aadd( aCabec, SA1->A1_LOJA     )	// Loja
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_CLIENT'
						Aadd( aCabec, SA1->A1_COD   )		// Cliente
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_LOJENT'
						Aadd( aCabec, SA1->A1_LOJA     )	// Loja
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_TIPO'
						Aadd( aCabec, "N" )		            // Tipo (Normal)
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_TIPOCLI'
						Aadd( aCabec,  "F" )		        // Tipo de cliente (pessoa fisica/juridica)
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_EMISSAO'
						Aadd( aCabec,  dDataBase  )		    // Data de emissao
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_COND'
						Aadd( aCabec,  cCond	 )	     	// Condicao de pagamento
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_HORA'
						Aadd( aCabec,  SubStr(Time(),1,5)  )// Hora do processamento
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_EST'
						Aadd( aCabec, SA1->A1_EST  ) 	           // Estado
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_NEXTDOC'
						Aadd( aCabec, "      "   )		    // Proximo docto
					Otherwise
						Aadd( aCabec, CriaVar(aStruSF2[j][1]) ) 
						// Campos excedentes do cabecalho da nota fiscal, necessarios na rotina mata461 
						// para geracao de nota sem pedido de venda.
				EndCase
			
			next j
			aItem := {}
			aadd(aItem,{})
			x++   
				
			SF4->(DbSetOrder(1))
			SF4->(DbSeek(xFilial("SF4") + if(Empty(SB1->B1_TS), cTes, SB1->B1_TS ) ))
			
			for j := 1 to len(aStruSD2)
			
				Do Case
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_FILIAL'
						Aadd( aItem[x],  xFilial("SD2") )		// Filial
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_TIPO'
						Aadd( aItem[x], "N"	             )		// Tipo
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_CLIENTE'
						Aadd( aItem[x], SA1->A1_COD     )		// Cliente
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_LOJA'
						Aadd( aItem[x], SA1->A1_LOJA )		// Loja
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_ITEM'
						Aadd( aItem[x],  "01" )		// Item
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_COD'
						Aadd( aItem[x],  SB1->B1_COD )		    // Produto
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_UM'
						Aadd( aItem[x],  SB1->B1_UM	 )		// Unidade de medida
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_QUANT'
						Aadd( aItem[x],  1       )		// Quantidade
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_PRCVEN'
						Aadd( aItem[x], nValPed	 ) 	// Preco unitario
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_TOTAL'
						Aadd( aItem[x], nValPed ) 	// Valor total do item
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_PRUNIT'
						Aadd( aItem[x], nValPed ) 	// Valor unitario do item
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_EMISSAO'
						Aadd( aItem[x], dDataBase )		        // Emissao
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_CF'
						Aadd( aItem[x], SF4->F4_CF )		            // Codigo Fiscal    
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_CODISS'
						Aadd( aItem[x], SB1->B1_CODISS )	        	// Codigo de imposto sobre servicos
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_TES'
						Aadd( aItem[x], if(Empty(SB1->B1_TS), cTes, SB1->B1_TS ) )	// TES
					Case ALLTRIM(aStruSD2[j][1]) == 'D2_ABATISS'
						//para a geracao da NF, nao deve informar o valor da bolsa como dedu็ใo
						//deve-se gerar a nota com o valor normal
						Aadd( aItem[x], 0 )	// Abatimento da base de ISS
					Otherwise
						Aadd( aItem[x], CriaVar(aStruSD2[j][1]) ) // demais campo da estrutura da tabela SD2 necessarios na criacao da nota fiscal sem pedido de vendas
				EndCase
				
			next j
		
			
			//-- Ponto de Entrada para alterar valores nos itens da nota
			If ExistBlock( "AM080SD2" )
				aItem := ExecBlock( "AM080SD2", .f., .f., {aItem, QRY080NF->RA ,JJ1->JJ1_NUMPRO} )
			EndIf
		
		
			/* Ponto de Entrada para Validacao da Nota Fiscal - 08/05/2007.
			Utilizado na Anhembi Morumbi para Tratamento dos Descontos, no Caso do Valor da Deducao ser Maior que o valor do
			titulo o mesmo nao deve ser gerado.
			*/
			If ExistBlock( "A080VlNF" )
				lGera	:= ExecBlock( "A080VlNF", .f., .f., {aCabec, aItem, QRY080NF->RA ,JJ1->JJ1_NUMPRO} )
			EndIf
		
		
			aSF2RecNo := {}

			dbSelectArea("SF2")
			aadd(aSF2RecNo,0)
	    
	   
			If lGera .and. Iif( ExistBlock("AM080Ger"), ExecBlock("AM080Ger",.F., .F., {JJ1->JJ1_NUMPRO,SA1->A1_COD,SA1->A1_LOJA,cCurso,QRY080NF->VALOR,QRY080NF->DEDUCAO, iif(lAluno, QRY080NF->RA, "") }), .T. )     
				cNota := MaNfs2Nfs(,,SA1->A1_COD,SA1->A1_LOJA,cSerie,,,,,,,,,,,,,{|| .T.},aSF2RecNo,aItem,aCabec,.F.,{|| .T.},{||MAFISALT("IT_ABVLISS",SD2->D2_ABATISS,ny)},{|| .T.})
                 			    
			    // Atualiza a JJ2 com o numero da nota
 				cQuery := "select distinct JJ2.R_E_C_N_O_ RECJJ2, JJ2_TIPFIL TIPO"
				cQuery += "  FROM "+RetSQLName("JJ2")+" JJ2"  
				cQuery += " LEFT JOIN " + RetSQLName("JAH")+ " JAH "
				cQuery += " ON JJ2.JJ2_FILIAL = '"+xFilial("JJ2")+"'  and JJ2.D_E_L_E_T_ = ' '" 
				cQuery += " and JAH.JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' '" 
				If ! (lMSSQL .or. lMySQL)
					cQuery += "   and Substr(JJ2.JJ2_CURSO,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = JAH.JAH_CODIGO" 
				Else
					cQuery += "   and Substring(JJ2.JJ2_CURSO,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = JAH.JAH_CODIGO" 
				EndIf
				If !lUnidade
			    	cQuery += "   and JAH.JAH_CODIGO = '"+ cCurso +"'   "  
			 	Endif
			 	if  lUnidade
			 		cQuery += "   and JAH.JAH_UNIDAD = '"+QRY080NF->UNID+"'  "
			 	Endif			 	
			    If lAluno
					cQuery += "   Where JJ2.JJ2_NUMRA = '"+QRY080NF->RA+"'"
					cQuery += "   and JJ2.JJ2_NUMPRO in ("+cInProc+") "
					cQuery += "   and JJ2.JJ2_VENCTO in ("+ cVencto + ")" 
					If !Empty(cCurso)
				   		cQuery += "   and JAH.JAH_CODIGO = '"+ cCurso +"'   " 
				 	Endif
				
				ElseIf lCurso
					
					cQuery += "   Where JJ2.JJ2_NUMPRO in ("+cInProc+")  "
					cQuery += "   and JJ2.JJ2_VENCTO in ("+ cVencto + ") "
					If !Empty(cCurso)
				   		cQuery += "   and JAH.JAH_CODIGO = '"+ cCurso +"'   " 
				 	Endif
				Elseif lRespo
					cQuery += "   Where JJ2.JJ2_CLIENT = '"+QRY080NF->CLIENTE+"' "
					cQuery += "   and JJ2.JJ2_NUMPRO in ("+cInProc+") "
					cQuery += "   and JJ2.JJ2_VENCTO in ("+ cVencto + ") "
				
				Else
			 		cQuery += "   Where JJ2.JJ2_NUMPRO in ("+cInProc+") " 
			  		cQuery += "   and JJ2.JJ2_VENCTO in ("+ cVencto + ") "
				Endif
			
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRY080", .F., .F.)

		 
				While QRY080->( !eof() )
					
				   	JJ2->(DbGoTo(QRY080->RECJJ2))
					RecLock("JJ2",.F.)
													
					JJ2->JJ2_SERIE	:= cSerie
					JJ2->JJ2_NOTA	:= cNota   
					JJ2->JJ2_DTFAT	:= dDataNf1
					
					JJ2->(MsUnlock())
					
					JAH->( DbSetOrder( 1 ) )
	   				If JAH->( DbSeek( xFilial("JAH")+ cCurso) )
	       				lDif := JAH->JAH_DIFER == "1"	    
	  			  	Endif
					
				    If !lDif    
				 		cQuery1 := " UPDATE "
				   		cQuery1 += " " + RetSQLName("SE1") + " "
				   		cQuery1 += " SET E1_SERIE = '"+ JJ2->JJ2_SERIE +"', E1_NUMNOTA = '"+ JJ2->JJ2_NOTA +"' "
						cQuery1 += " where E1_FILIAL = '"+xFilial("SE1")+"' "
						cQuery1 += " and E1_NUMPRO in ("+cInProc+") " 
						if lRespo
							cQuery1 += " and E1_CLIENTE = '"+ QRY080NF->CLIENTE +"' " 
												
						Elseif lAluno
							cQuery1 += " and E1_NUMRA = '"+ QRY080NF->RA +"' "
					   		If !lSimples
					   		
								If ! (lMSSQL .or. lMySQL)
									cQuery1 += "  and Substr(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ QRY080NF->CURSO +"' " 
								Else
							   		cQuery1 += "  and Substring(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ QRY080NF->CURSO +"' " 
								EndIf
						    Endif
						ElseIf lCurso
							If ! (lMSSQL .or. lMySQL)
						   		cQuery1 += "  and Substr(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ QRY080NF->CURSO +"' " 
							Else
						   		cQuery1 += "  and Substring(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ QRY080NF->CURSO +"' " 
							EndIf
	   				   	Endif   
					   	cQuery1 += " and D_E_L_E_T_ = ' '         "  
					   	
						TcSqlExec( cQuery1 )
				   		TcSqlExec( "COMMIT" )
				   
					EndIf			
					QRY080->(dbSkip())
				Enddo
						
			    QRY080->( dbCloseArea() )	   
				
				If lExistJJ6
					cQuery := "select distinct JJ6.R_E_C_N_O_ RECJJ6 "
					cQuery += "  FROM "+RetSQLName("JJ6")+" JJ6"  
					cQuery += " LEFT JOIN " + RetSQLName("JAH")+ " JAH "
					cQuery += " ON JJ6.JJ6_FILIAL = '"+xFilial("JJ6")+"'  and JJ6.D_E_L_E_T_ = ' '" 
					cQuery += " and JAH.JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' '" 
					cQuery += "   and JJ6.JJ6_CURSO = JAH.JAH_CODIGO" 
					If !lUnidade
				    	cQuery += "   and JAH.JAH_CODIGO = '"+ cCurso +"'   "  
				 	Endif
				 	if  lUnidade
				 		cQuery += "   and JAH.JAH_UNIDAD = '"+QRY080NF->UNID+"'  "
				 	Endif			 	
				    If lAluno
						cQuery += "   Where JJ6.JJ6_NUMRA = '"+QRY080NF->RA+"'"
						cQuery += "   and JJ6.JJ6_NUMPRO in ("+cInProc+") "
						cQuery += "   and JJ6.JJ6_VENCTO in ("+ cVencto + ")" 
						If !Empty(cCurso)
					   		cQuery += "   and JAH.JAH_CODIGO = '"+ cCurso +"'   " 
					 	Endif
					
					ElseIf lCurso
						
						cQuery += "   Where JJ6.JJ6_NUMPRO in ("+cInProc+")  "
						cQuery += "   and JJ6.JJ6_VENCTO in ("+ cVencto + ") "
						If !Empty(cCurso)
					   		cQuery += "   and JAH.JAH_CODIGO = '"+ cCurso +"'   " 
					 	Endif
					Elseif lRespo
						cQuery += "   Where JJ6.JJ6_CLIENT = '"+QRY080NF->CLIENTE+"' "
						cQuery += "   and JJ6.JJ6_NUMPRO in ("+cInProc+") "
						cQuery += "   and JJ6.JJ6_VENCTO in ("+ cVencto + ") "
					
					Else
				 		cQuery += "   Where JJ6.JJ6_NUMPRO in ("+cInProc+") " 
				  		cQuery += "   and JJ6.JJ6_VENCTO in ("+ cVencto + ") "
					Endif
				
					cQuery := ChangeQuery(cQuery)
					dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYJJ6080", .F., .F.)
	                
					While QRYJJ6080->( !eof() )
						
					   	JJ6->(DbGoTo(QRYJJ6080->RECJJ6))
						RecLock("JJ6",.F.)
														
						JJ6->JJ6_SERIE	:= cSerie
						JJ6->JJ6_NOTA	:= cNota   
						JJ6->JJ6_DTFAT	:= dDataNf1
						
						JJ6->(MsUnlock())
					
						QRYJJ6080->(dbSkip())
					Enddo
							
				    QRYJJ6080->( dbCloseArea() )	 
				EndIf  
	   		Else
		  
		  		lFlag	:= .F.
	   		Endif
			
		Else
			If lAluno .Or. lRespo
				Alert( STR0245 + QRY080NF->RA )		//"Nao foi localizado o Cliente para o Ra: "
				lGravo:= .F.
			Elseif lCurso
		   		Alert( STR0246 + QRY080NF->CURSO )   //"Nao foi localizado o Cliente para o Curso: "
		   		lGravo:= .F.
			Else
				Alert( STR0247 + QRY080NF->UNID )  //"Nao foi localizado o Cliente para a Unidade: "
				lGravo:= .F.
			EndIf
		Endif
	
	End Transaction 	
	QRY080NF->( dbSkip() )
	
	End
	
	If nCount == 0
		Alert(" Nใo alunos ativos para gera็ใo da nota fiscal" )
	Endif
		
	QRY080NF->( dbCloseArea() )
		

   		
   	dDtEfet	:= dDataNf1
   	cHrEfet	:= Time()
   	cUsEfet	:= Subs( cUsuario, 7, TamSX3("JJ1_USEFET")[1] )  
   
    For i :=1 to len( aDifnf )	 
    	If aDifnf[i][1]
    		If  lGravo 
    			JJ1->(DbSetOrder( 1 ) )
    			JJ1->(DbSeek(xfilial("JJ1")+ aDifnf[i][4]))  
    			JJ2->(DbSetOrder( 2 ) )
    			JJ2->(DbSeek(xfilial("JJ2")+ aDifnf[i][4]))
    			While JJ2->( !eof()) .AND. JJ2->JJ2_NUMPRO == aDifnf[i][4]
    				If JJ2->JJ2_ATIVO == "2"
    					lStatus := .F. 
    					exit
    				Endif
    				JJ2->( dbSkip() )  
    			End
    			If lStatus            
    				If aDifnf[i][2] == "PAD"
	    				RecLock("JJ1",.F.)
						JJ1->JJ1_STATUS	:= "2"
						JJ1->JJ1_DTEFET	:= dDtEfet
						JJ1->JJ1_HREFET	:= cHrEfet
						JJ1->JJ1_USEFET	:= cUsEfet
		   				JJ1->( msUnlock() )
		   			Elseif aDifnf[i][2] == "DIF"
		    			For j := 1 to len( aDifnf )
		    		   		If !aDifnf[j][1]  
		    		   		   	If aDifnf[j][4] == aDifnf[i][4] 
		    		   		   		lFaltadt := .T.
		    		   		   	Endif
		    		   		Endif	 
		    		   	Next j
		    		   										
		    			If len( aDifnf ) == 1 .Or. !lFaltadt
		    				
		    		   		RecLock("JJ1",.F.)
							JJ1->JJ1_STATUS	:= "2"
							JJ1->JJ1_DTEFET	:= dDtEfet
							JJ1->JJ1_HREFET	:= cHrEfet
							JJ1->JJ1_USEFET	:= cUsEfet
				   			JJ1->( msUnlock() )	
				   		Endif 
				   			
		   			EndIf	
	   		    Endif
   			Endif
	 	Endif	
	Next i  



msgInfo( STR0172 )        //"Concluido com Sucesso"

Return( lFlag )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณaC080VaGruบAutor  ณFernando Amorim     บ Data ณ  03/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se o filtro ้ por aluno, caso nใo e limpo o objeto   บฑฑ
ฑฑบ          ณoAlunos                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function aC080VaGru(nOpc, oAlunos, aAlunos, oCursos, aCursos, cAno, cPer, oTdCursos, lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte) 
Local lRet := .T.


If nAgrupar <> 1 .And. nAgrupar <> 4
	aAlunos		:= {{"",""}}
	oAlunos :SetArray(aAlunos)
	oAlunos :bLine := {|| { aAlunos[oAlunos:nAt,1], aAlunos[oAlunos:nAt,2] } }	
	oAlunos :Refresh()
Endif
If nAgrupar == 1 
	aAgrupar[1][1] := .T.
	aAgrupar[2][1] := .F. 
	aAgrupar[3][1] := .F.
	aAgrupar[4][1] := .F.	
	Ac080VlCur(@oCursos,@aCursos,cAno,cPer,nOpc, oTdCursos, @lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte)
Elseif nAgrupar == 2 
	aAgrupar[1][1] := .F.
	aAgrupar[2][1] := .T. 
	aAgrupar[3][1] := .F.
	aAgrupar[4][1] := .F. 
	Ac080VlCur(@oCursos,@aCursos,cAno,cPer,nOpc, oTdCursos, @lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte)
Elseif nAgrupar == 3
	aAgrupar[1][1] := .F.
	aAgrupar[2][1] := .F. 
	aAgrupar[3][1] := .T.
	aAgrupar[4][1] := .F.
	Ac080VlCur(@oCursos,@aCursos,cAno,cPer,nOpc, oTdCursos, @lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte)
Elseif nAgrupar == 4
	aAgrupar[1][1] := .F.
	aAgrupar[2][1] := .F. 
	aAgrupar[3][1] := .F.
	aAgrupar[4][1] := .T.
	Ac080VlCur(@oCursos,@aCursos,cAno,cPer,nOpc, oTdCursos, @lTdCursos, aGrupos, aUnidades, cPerLetDe, cPerLetAte)
Endif
 
Return ( lRet )      


 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc080Tota บAutor  ณFernando Amorim     บ Data ณ  03/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณtotaliza os valores da consulta de simula็ใo                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac080Tota(cQuant1, cQutAlu1, cValor1, cQutNF1 )    

Local lRet 		:= .T. 
Local cQUery	:= "" 


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTotal de alunos da simula็ใoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cQuery := "select Count (distinct JJ2_NUMRA) Aluno"
cQuery += "  from "+RetSQLName("JJ2")
cQuery += " where JJ2_FILIAL = '"+xFilial("JJ2")+"' and D_E_L_E_T_ = ' '"
cQuery += "   and JJ2_NUMPRO = '"+ JJ1->JJ1_NUMPRO +"'"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYALU", .F., .F.)  

cQutAlu1 := QRYALU->Aluno

QRYALU->( DbCloseArea() )  
                          
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValor total  da simula็ใo   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cQuery := "select SUM(JJ2_VALOR) VALOR"
cQuery += "  from "+RetSQLName("JJ2")
cQuery += " where JJ2_FILIAL = '"+xFilial("JJ2")+"' and D_E_L_E_T_ = ' '"
cQuery += "   and JJ2_NUMPRO = '"+ JJ1->JJ1_NUMPRO +"'"


cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYVAL", .F., .F.)  

cValor1 := Transform(QRYVAL->VALOR, PesqPict("JJ2","JJ2_VALOR"))

QRYVAL->( DbCloseArea() ) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuantidade total de NFs da simula็ใo    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lMSSQL
	cQuery := "select Count (distinct JJ2_NOTA + JJ2_SERIE) NF"  
Else
	cQuery := "select Count (distinct JJ2_NOTA || JJ2_SERIE) NF" 
Endif
cQuery += "  from "+RetSQLName("JJ2")
cQuery += " where JJ2_FILIAL = '"+xFilial("JJ2")+"' and D_E_L_E_T_ = ' '"
cQuery += "   and JJ2_NUMPRO = '"+ JJ1->JJ1_NUMPRO +"'"
cQuery += "   and JJ2_NOTA <> ' '"
cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYNF", .F., .F.)  

cQutNF1:= QRYNF->NF

QRYNF->( DbCloseArea() ) 
 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuantidade total de titulos da simula็ใo    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cQuery := "select Count (distinct E1_NUM) TIT "
cQuery += "  from "+RetSQLName("SE1")
cQuery += " where E1_FILIAL = '"+xFilial("SE1")+"' and D_E_L_E_T_ = ' '"
cQuery += "   and E1_NUMPRO = '"+ JJ1->JJ1_NUMPRO +"'"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYTIT", .F., .F.)  

cQuant1:= QRYTIT->TIT

QRYTIT->( DbCloseArea() ) 

Return ( lRet )  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC80Tit   บAutor  ณFernando Amorim     บ Data ณ  12/mar/08  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVisualiza os titulos do aluno selecionado na consulta       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC80Tit(cRa, cCurso ,cClient ,cProcesso)
Local cQuery	:= ""
Local aVisTit	:= {}    
Local i 		:= 0     
Local nCount	:= 0  
Local nValor	:= 1
Local lBolsas	:= .F.
Local lBaixa	:= .F.
Local aHeaders  := {}
Local lAM080CM2 := ExistBlock( "AM080CM2" ) //Ponto de Entrada para Adicionar colunas na tela de Detalhes da Consulta da Simulacao
Local aHeadUser := {}
Local aItensUser:= {}
Local nInd 		:= 0
Local nPosInd   := 0
Local nQtdCols  := 0
Local cBLine    := ""
Local oVisTit,oTit,oBTTit

Default cRa    		:= ""
Default cCurso 		:= "" 
Default cClient		:= ""
Default cProcesso	:= ""


if empty(cProcesso)
	Return .F.
endif

//Campos
aHeaders  := {STR0026,STR0249,STR0250,STR0251,STR0252,STR0253,STR0183,STR0184} //Prefixos,"Num. Tํtulo","Parcela","Natureza","Tipo","Valor","Emissใo", "Vencimento"

SX3->( dbSetOrder(2))
SX3->( dbSeek("E1_DESCONT") )
aAdd( aHeaders, Trim(SX3->(X3Titulo())) )

SX3->( dbSeek("E1_VLBOLSA") )
aAdd( aHeaders, Trim(SX3->(X3Titulo())) )

SX3->( dbSeek("E1_VLFIES") )
aAdd( aHeaders, Trim(SX3->(X3Titulo())) )

nQtdCols  := len(aHeaders) //Qtd de colunas/campos padrao na tela

//Ponto de Entrada para Adicionar colunas na tela de Detalhes da Consulta da Simulacao
If lAM080CM2
	aHeadUser := ExecBlock( "AM080CM2", .F., .F., { "1", "", "", "", "", "", "", "" } )
	for nInd:=1 to len(aHeadUser)
		aAdd( aHeaders, aHeadUser[nInd])
	next nInd
EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRecupera o tipo de agrupamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

JJ3->( DbSetOrder(1) )
for i := 1 to len( aAgrupar )
	if JJ3->( dbSeek( xFilial("JJ3")+cProcesso+"AG"+Str(i,1) ) )
	    aAgrupar[i,1] := .T. 
	    If aAgrupar[i,1]
	    	nAgrupar := i
	    Endif
	endif
next i      

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRecupera o tipo de filtro     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

JJ3->( DbSetOrder(1) )
         
JJ3->( DbSetOrder(1) )
If JJ3->( dbSeek( xFilial("JJ3")+cProcesso+"DP" ) )
	nTipFil := val(JJ3->JJ3_CONTEU) 
EndIf

If JJ3->( dbSeek( xFilial("JJ3")+cProcesso+"TV" ) )
	nValor := val( JJ3->JJ3_CONTEU )
endif

If JJ3->( dbSeek( xFilial("JJ3")+cProcesso+"BO" ) )
	lBolsas := &(JJ3->JJ3_CONTEU)
endif 

If JJ3->( dbSeek( xFilial("JJ3")+cProcesso+"BA" ) )
	lBaixa := &(JJ3->JJ3_CONTEU)
endif   

if JJ3->( dbSeek( xFilial("JJ3")+cProcesso+"AG" ) )
   	nAgrupar := val( JJ3->JJ3_CONTEU )
endif


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณquery para trazer o titulos do  aluno selecionadoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cQuery := "Select  E1_PREFIXO PREFIXO, E1_NUM TIT, E1_PARCELA PARCELA , E1_TIPO TIPO, E1_NATUREZ NATUREZA , E1_VENCTO VENCTO, E1_EMISSAO EMISSAO, E1_DESCONT, E1_VLBOLSA, E1_VLFIES,"
If ExistBlock( "AM080TIT" )
	cQuery += ExecBlock( "AM080TIT", .f., .f., {nValor,lBolsas} )
Else                  
	cQuery += "       E1_VALOR  VALOR "
EndIf
cQuery += "  from "+RetSQLName("SE1")+" SE1"
cQuery += " where E1_FILIAL = '"+xFilial("SE1")+"'"
cQuery += " and E1_NUMRA = '"+cRa+"'" 
If !lSimples
	If lOracle
		cQuery += " and SubStr(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+") = '"+alltrim(cCurso)+"'" 
	Else
		cQuery += " and SubString(E1_NRDOC,1,"+Str(TamSX3("JAH_CODIGO")[1])+") = '"+alltrim(cCurso)+"'" 
	Endif
Endif
If nAgrupar == 4
	cQuery += " and E1_CLIENTE = '"+cClient+"'"
Endif
cQuery += " and E1_NUMPRO = '"+cProcesso+"'" 
If lBaixa
	cQuery += " and E1_BAIXA <> ' '" 
	cQuery += " and E1_STATUS = 'B'" 
Endif 

cQuery += " and D_E_L_E_T_ = ' '"
cQuery += " Order By E1_NUM "  

cQuery := ChangeQuery( cQuery )
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYTIT", .F., .F.)

QRYTIT->( dbEval( {|| nCount++ } ) )
QRYTIT->( dbGoTop() )

While QRYTIT->( !eof() )    
	nPosInd++
	
	Aadd( aVisTit, Array(nQtdCols+len(aHeadUser)))
	
	aVisTit[nPosInd,01] := QRYTIT->PREFIXO
	aVisTit[nPosInd,02] := QRYTIT->TIT
	aVisTit[nPosInd,03] := QRYTIT->PARCELA
	aVisTit[nPosInd,04] := QRYTIT->NATUREZA
	aVisTit[nPosInd,05] := QRYTIT->TIPO
	aVisTit[nPosInd,06] := Transform(QRYTIT->VALOR, PesqPict("JJ2","JJ2_VALOR"))
	aVisTit[nPosInd,07] := sTod(QRYTIT->EMISSAO)
	aVisTit[nPosInd,08] := sTod(QRYTIT->VENCTO)
	aVisTit[nPosInd,09] := Transform(QRYTIT->E1_DESCONT, PesqPict("SE1","E1_DESCONT"))
	aVisTit[nPosInd,10] := Transform(QRYTIT->E1_VLBOLSA, PesqPict("SE1","E1_VLBOLSA"))
	aVisTit[nPosInd,11] := Transform(QRYTIT->E1_VLFIES,  PesqPict("SE1","E1_VLFIES"))
	
	
	//Alimenta dados dos campos adicionados pelo PE "AM080CM2"
	If lAM080CM2
		aItensUser := ExecBlock( "AM080CM2", .F., .F., { "2", cRa,cProcesso,aVisTit[nPosInd,01],aVisTit[nPosInd,02],aVisTit[nPosInd,03],aVisTit[nPosInd,04],aVisTit[nPosInd,05] } )
		
		for nInd:=1 to len(aItensUser)
			aVisTit[nPosInd,nQtdCols+nInd] := aItensUser[nInd]
		next 
	EndIf
	
	QRYTIT->( DbSkip() )
End
QRYTIT->( dbCloseArea() )		

If nCount == 0
	aVisTit := {Array(nQtdCols+len(aHeadUser))}
	for nInd:=1 to len(aVisTit[1])
		aVisTit[1][nInd] := ""
	next nInd
Endif	 


oVisTit:= MSDIALOG():Create()
oVisTit:cName := "oVisTit"
oVisTit:cCaption := STR0248		 //"Consultar Titulos "
oVisTit:nLeft := 0
oVisTit:nTop := 0
oVisTit:nWidth := 500
oVisTit:nHeight := 300
oVisTit:lShowHint := .F.
oVisTit:lCentered := .T.


cBLine := "aVisTit[oTit:nAt,1],aVisTit[oTit:nAt,2],aVisTit[oTit:nAt,3],aVisTit[oTit:nAt,4],aVisTit[oTit:nAt,5],aVisTit[oTit:nAt,6],aVisTit[oTit:nAt,7],aVisTit[oTit:nAt,8],aVisTit[oTit:nAt,9],aVisTit[oTit:nAt,10],aVisTit[oTit:nAt,11]"

if lAM080CM2
	for nInd:=1 to len(aHeadUser)
		cBLine += ",aVisTit[oTit:nAt,"+alltrim(str(nQtdCols+nInd))+"]
	next nInd
endif

oTit := TWBrowse():New( 04/2/*<nRow>*/, 04/2/*<nCol>*/, 490/2/*<nWidth>*/, 240/2/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, aHeaders /*[\{<aHeaders>\}]*/, {25, 55,26,30,30,35,35,35}/*[\{<aColSizes>\}]*/, oVisTit/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //"Op็๕es"
oTit :SetArray(aVisTit)
oTit :bLine := &("{|| { "+cBLine+" } }")
   

oBTTIT:= TButton():Create(oVisTit)
oBTTIT:cName := "oBTTIT"
oBTTIT:cCaption := STR0034		//"Voltar"
oBTTIT:nLeft := 402
oBTTIT:nTop := 250
oBTTIT:nWidth := 90
oBTTIT:nHeight := 25
oBTTIT:lShowHint := .F.
oBTTIT:lReadOnly := .F.
oBTTIT:Align := 0
oBTTIT:bAction := {|| oVisTit:End() }
	
oVisTit:Activate()   

Return .T.          


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc80FilAluบAutor  ณFernando Amorim     บ Data ณ  11/mar/08  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ carrega o array aAlunos para verificar o filtro            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac80FilAlu(cNumPro, aAlunos, oAlunos)
Local lRet := .T. 

aAlunos := {}
If JJ3->( dbSeek( xFilial("JJ3")+cNumPro+"AL" ) )
   	While JJ3->( !eof() ).And.	JJ3->JJ3_TIPFIL == "AL" 
   		Aadd( aAlunos, { JJ3->JJ3_CONTEU, Posicione("JA2",1,xFilial("JA2")+JJ3->JJ3_CONTEU, "JA2_NOME") } )
   		JJ3->( DbSkip() )	
   	End
Endif
oAlunos :SetArray(aAlunos)
oAlunos :bLine := {|| { aAlunos[oAlunos:nAt,1], aAlunos[oAlunos:nAt,2] } }
oAlunos:Refresh() 

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC80FilNf บAutor  ณFernando Amorim     บ Data ณ  11/Mar/08  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Carrega o array com as notas fiscais geradas na simula็ใo บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC80FilNf()

Local lRet 		:= .T.
Local aNotas    := {}
Local cQuery	:= ""
Local nCount	:= 0
Local oDlgNf, oNfs, oBtVoltar

cQuery := "Select Sum(JJ2_VALOR)VALOR,JJ2_NOTA NOTAS, JJ2_SERIE SERIE, JJ2_DTFAT FAT"
cQuery += "  from "+RetSQLName("JJ2")+" JJ2"
cQuery += " where JJ2_FILIAL = '"+xFilial("JJ2")+"'"
cQuery += " and JJ2_NUMPRO = '"+JJ1->JJ1_NUMPRO+"'" 
cQuery += " and JJ2_SERIE <> ' ' "
cQuery += " and D_E_L_E_T_ = ' '"
cQuery += " Group By JJ2_NOTA, JJ2_SERIE, JJ2_DTFAT " 

cQuery := ChangeQuery( cQuery )
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYNFS", .F., .F.)

QRYNFS->( dbEval( {|| nCount++ } ) )
QRYNFS->( dbGoTop() )

While QRYNFS->( !eof() )    
	Aadd( aNotas, { QRYNFS->SERIE, QRYNFS->NOTAS, Transform(QRYNFS->VALOR, PesqPict("JJ2","JJ2_VALOR")), sTod(QRYNFS->FAT) } )
	QRYNfs->( DbSkip() )
End
QRYNFS->( dbCloseArea() )		
                                                                                          
If nCount == 0
	aNotas := { {"","","",""} }
Endif	 

oDlgNf := MSDIALOG():Create()
oDlgNf:cName := "oDlgNf"
oDlgNf:cCaption := STR0254 			//"Consultar Notas fiscais da Simula็ใo"
oDlgNf:nLeft := 0
oDlgNf:nTop := 0
oDlgNf:nWidth := 320
oDlgNf:nHeight := 218
oDlgNf:lShowHint := .F.
oDlgNf:lCentered := .T.   
		                                                                                                                         //"Serie","Nota", "Valor", "Emissใo"
	oNfs := TWBrowse():New( 04/2/*<nRow>*/, 04/2/*<nCol>*/, 310/2/*<nWidth>*/, 150/2/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, {STR0256, STR0255, STR0253, STR0183}/*[\{<aHeaders>\}]*/, {20,40,25,35}/*[\{<aColSizes>\}]*/, oDlgNf/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //"Op็๕es"
	oNfs :SetArray(aNotas)
	oNfs :bLine := {|| { aNotas[oNfs:nAt,1], aNotas[oNfs:nAt,2], aNotas[oNfs:nAt,3], aNotas[oNfs:nAt,4]} }

	oBtVoltar:= TButton():Create(oDlgNf)
	oBtVoltar:cName := "oBtVoltar"
	oBtVoltar:cCaption := STR0034	//"Voltar"
	oBtVoltar:nLeft := 222
	oBtVoltar:nTop := 160
	oBtVoltar:nWidth := 90
	oBtVoltar:nHeight := 25
	oBtVoltar:lShowHint := .F.
	oBtVoltar:lReadOnly := .F.
	oBtVoltar:Align := 0
	oBtVoltar:bAction := {|| oDlgNf:End() }
	
oDlgNf:Activate()   

Return lRet 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc80Difnf บAutor  ณFernando Amorim     บ Data ณ 18/mar/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca os vencimentos disponiveis para montar a lista       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ SIGAGE - ACAM080                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ac80Difnf(nCount)
Local aRet 		:= {}
Local cQuery 	:= ""


cQuery := "Select distinct JJ2_VENCTO VENCTO , JJ2_NUMPRO PROCESSO, JJ2_TIPFIL TIPFIL, JJ2_AGRUP AGRUPA, JJ2_LOTE LOTE"
cQuery += "  from "
cQuery +=   RetSQLName("JJ1")+" JJ1, "
cQuery +=   RetSQLName("JJ2")+" JJ2 "
cQuery += " where JJ1_FILIAL = '"+xFilial("JJ1")+"'"
cQuery += " and JJ2_FILIAL = '"+xFilial("JJ2")+"'"
cQuery += " and JJ1_LOTE = '"+JJ1->JJ1_LOTE+"'"
cQuery += " and JJ1_LOTE = JJ2_LOTE"
cQuery += " and JJ1_NUMPRO between '"+mv_par01+"' and  '"+mv_par02+"'"
cQuery += " and JJ1_NUMPRO = JJ2_NUMPRO"
cQuery += " and JJ2_NUMRA  between '"+mv_par03+"' and  '"+mv_par04+"'"
cQuery += " and JJ1_DTSIMU between '"+dToS(mv_par05)+"' and  '"+dToS(mv_par06)+"'"
cQuery += " and JJ2_VENCTO between '"+dToS(mv_par07)+"' and  '"+dToS(mv_par08)+"'"
cQuery += " and JJ2_DTFAT = ' ' " 
cQuery += " and JJ2_VENCTO <> ' ' "
cQuery += " and JJ2_ATIVO = '1'"
cQuery += " and JJ1.D_E_L_E_T_ = ' '"
cQuery += " and JJ2.D_E_L_E_T_ = ' '"
cQuery += " Order By JJ2_VENCTO "
cQuery := ChangeQuery( cQuery )
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYMARK", .F., .F.) 

QRYMARK->( dbEval( {|| nCount++ } ) )
QRYMARK->( dbGoTop() )
	 
While QRYMARK->( !eof() ) 
	Aadd( aRet, {.F.,QRYMARK->TIPFIL,QRYMARK->LOTE,QRYMARK->PROCESSO,sTod(QRYMARK->VENCTO), QRYMARK->AGRUPA } ) 
	QRYMARK->( DbSkip() )		   
End			

QRYMARK->( dbCloseArea() )

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AC080VLD บAutor  ณFernando Amorim     บ Data ณ  24/mar/08  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se estแ correta a sele็ใo por agrupamento,nใo permi  บฑฑ
ฑฑบ          ณtindo agrupamentos diferentes.                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC080VLD( aDifnf, oDifnf, dDataNf1, oDataNf1 )

Local lRet 	:= .T.
Local i		:= 0  
Local nCont	:= 0
Local cAgru := ""  

lRet := Ac080VldDT(@dDataNf1,@oDataNf1,aDifnf)

If !lRet   
	Return ( lRet )
Endif

For i := 1 to len( aDifnf ) 
	If aDifnf[i][1]
		nCont++
     	If aDifnf[i][6] <> cAgru  
     		cAgru := aDifnf[i][6]	
     		If nCont > 1
     			lRet := .F.
     		Endif
      	Endif
  	Endif
  	
Next i  

If !lRet
	For i := 1 to len( aDifnf )	 
		aDifnf[i][1]:= .F.
	Next
	MsgInfo( STR0257 )			//"Para gera็ใo da Nota fiscal o agrupamento tem que ser do mesmo tipo"
	oDifnf:bLine := {|| {if(aDifnf[oDifnf:nAt,1], oMarked, oNoMarked), aDifnf[oDifnf:nAt,2], aDifnf[oDifnf:nAt,3], aDifnf[oDifnf:nAt,4], aDifnf[oDifnf:nAt,5] } }	
	oDifnf:Refresh()     
Endif
If nCont == 0   
	lRet := .F.
	MsgInfo( STR0258 )	        //"Informe as simula็๕es para gera็ใo da NF"
Endif

Return lRet  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc080VldDTบAutor  ณFernando Amorim     บ Data ณ  27/Mar/08  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณvalida se a data de emissใo da nota ้ valida                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac080VldDT(dDataNf1,oDataNf1,aDifnf)

Local lRet 		:= .T.
Local cQuery	:= ""
Local cInProc 	:= ""
Local dData 	:= Date()

aEval( aDifnf, {|x| if( x[1], cInProc += "'"+x[4]+"', ", nil )} )
cInProc := Left( cInProc, Len(cInProc)-2 )

If !Empty(cInProc)
	cQuery := " Select distinct JJ1_NUMPRO PROCESSO, JJ1_DTSIMU DTSIMU "
	cQuery += " From " + RetSQLName("JJ1")+ " JJ1 "
	cQuery += " Where JJ1_FILIAL = '"+xFilial("JJ1")+"'"
	cQuery += " and JJ1_NUMPRO in ("+cInProc+") " 
	cQuery += " and D_E_L_E_T_ = ' '"
	cQuery += " Order by JJ1_DTSIMU "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYSIMU", .F., .F.) 
		 
	While QRYSIMU->( !eof() ) 
		If  QRYSIMU->DTSIMU < dTos(dData)
			dData := sTod( QRYSIMU->DTSIMU )
		Endif	   
	
		QRYSIMU->( DbSkip() )		   
	End			
	
	QRYSIMU->( dbCloseArea() )
	
	If dDataNf1 <  dData 
		lRet := .F. 
		dDataNf1:= dData
		MsgInfo( STR0259 )       //" A data de emissใo das NFs  nใo pode ser menor que a data das simula็๕es selecionadas"
		oDataNf1:bSetGet := {|u| If(PCount()>0,dDataNf1:=u,dDataNf1) }
		oDataNf1:Refresh()
	Endif

Endif

Return lRet   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณAC080Excel ณ Autor ณ Fernando Amorim      ณ Data ณ 18-07-2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณExporta a planilha de trabalho para o Excel.                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณAcam080                                                       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC080Excel(aAluno)
Local oDlgTipGer, oLbOpcao, oTipOpcao, oBotOK
Local nOpcao 	:= 1
Local lOK    	:= .F.
Local lPEExcel 	:= ExistBlock( "AM080XLS" ) //PE para permitir customizar a exportacao de dados para o Excel
Local aOpcoes 	:= { "Sint้tico", "Analํtico" } //"Sint้tico", "Analํtico"

if lPEExcel
	aAdd( aOpcoes, STR0269 ) //"Customizado"
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Dialog para escolha do tipo de geracao da planilha (Analitica ou Sintetica) ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgTipGer := MSDIALOG():Create()
oDlgTipGer:cName := "oDlgTipGer"
oDlgTipGer:cCaption := STR0270 //"Escolha o Tipo de Exporta็ใo"
oDlgTipGer:nLeft := 0
oDlgTipGer:nTop := 0
oDlgTipGer:nWidth := 450
oDlgTipGer:nHeight := 150
oDlgTipGer:lShowHint := .F.
oDlgTipGer:lCentered := .T.

oLbOpcao= TGROUP():Create(oDlgTipGer)
oLbOpcao:cName := "oLbOpcao"
oLbOpcao:cCaption := STR0271 //" Como deseja exportar? "
oLbOpcao:nLeft := 20
oLbOpcao:nTop := 10
oLbOpcao:nWidth := 200
oLbOpcao:nHeight := 100
oLbOpcao:lShowHint := .F.
oLbOpcao:lReadOnly := .F.
oLbOpcao:Align := 0
oLbOpcao:lVisibleControl := .T.

oTipOpcao:= TRADMENU():Create(oDlgTipGer)
oTipOpcao:cName := "oTipOpcao"
oTipOpcao:nLeft := 50
oTipOpcao:nTop := 45
oTipOpcao:nWidth := 110
oTipOpcao:nHeight := 300
oTipOpcao:lShowHint := .F.
oTipOpcao:Align := 0
oTipOpcao:cVariable := "nOpcao"
oTipOpcao:bSetGet := {|u| If(PCount()>0,nOpcao:=u,nOpcao) }
oTipOpcao:lVisibleControl := .T. 
oTipOpcao:aItems := aOpcoes
oTipOpcao:nOption := nOpcao

oBotOK:= TButton():Create(oDlgTipGer)
oBotOK:cName := "oBotOK"
oBotOK:cCaption := STR0272 //"&Exportar >>"
oBotOK:nLeft := 300
oBotOK:nTop := 85
oBotOK:nWidth := 90
oBotOK:nHeight := 25
oBotOK:lShowHint := .F.
oBotOK:lReadOnly := .F.
oBotOK:Align := 0
oBotOK:bAction := {|| lOK:=.T., oDlgTipGer:End() }

oDlgTipGer:Activate()

if lOK
	if nOpcao == 1 //Gera planilha Sintetica
		Processa( { || A080ExSint(aAluno) } )
	elseif nOpcao == 2 //Gera planilha Analitica
		Processa( { || A080ExAnal(aAluno) } )
	elseif nOpcao == 3 .and. lPEExcel //Gera planilha conforme Customizacao do Cliente
		Processa( { || ExecBlock( "AM080XLS", .f., .f., {JJ1->JJ1_NUMPRO, aAluno} ) } )
	endif
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณA080ExSint ณ Autor ณ                      ณ Data ณ            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณProcessa a exportacao "Sintetica" da planilha de trabalho     ณฑฑ
ฑฑณ          ณpara o Excel.                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณGestao Educacional                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A080ExSint(aAluno)
LOCAL cDirDocs   := MsDocPath() 
Local aStru		:= {}
Local cArquivo := CriaTrab(,.F.)
Local cPath		:= AllTrim(GetTempPath())
Local oExcelApp
Local nHandle
Local cCrLf 	:= Chr(13) + Chr(10)
Local nX

//"RA","Nome","Curso","Desc. Curso","Cliente","Processo","Valor","Vlr. Deducao","Serie","Nota","Emissใo"
aStru := {	{STR0173	, "C", 70, 0},; //"RA"
		 	{STR0174	, "C", 70, 0},; //"Nome"
		 	{STR0207	, "C", 70, 0},; //"Curso"
		 	{STR0208	, "C", 70, 0},; //"Desc. Curso"
		 	{STR0209	, "C", 70, 0},; //"Cliente"
		 	{STR0210	, "C", 70, 0},; //"Processo"
		 	{STR0211	, "C", 70, 0},; //"Valor"
		 	{STR0273	, "C", 70, 0},; //"Vlr. Deducao"
		 	{STR0212	, "C", 70, 0},; //"Serie"
		 	{STR0213	, "C", 70, 0},; //"Nota"
			{STR0215	, "C", 70, 0},; //"Emissใo"
			{STR0274	, "C", 70, 0}}  //"Ativo"
ProcRegua(Len(aAluno)+2)

nHandle := MsfCreate(cDirDocs+"\"+cArquivo+".CSV",0)

If nHandle > 0
	
	// Grava o cabecalho do arquivo
	IncProc( STR0276 ) //"Aguarde! Gerando arquivo de integra็ใo com Excel..."
	aEval(aStru, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(aStru), ";", "") ) } )
	fWrite(nHandle, cCrLf ) // Pula linha
	
	For nX := 1 to Len(aAluno)
		IncProc( STR0276 ) //"Aguarde! Gerando arquivo de integra็ใo com Excel..."
		
	
	   	fWrite(nHandle, Transform(aAluno[nX,01], "@!")+ ";" ) 
	    fWrite(nHandle, Transform(aAluno[nX,02], "@!")+ ";" )
		fWrite(nHandle, Transform(aAluno[nX,03], "@!")+ ";" )
		fWrite(nHandle, Transform(aAluno[nX,04], "@!")+ ";" )
		fWrite(nHandle, Transform(aAluno[nX,06], "@!")+ ";" )
		fWrite(nHandle, Transform(aAluno[nX,07], "@!")+ ";" )
		fWrite(nHandle, aAluno[nX,08] + ";" )
		fWrite(nHandle, aAluno[nX,09] + ";" )
		fWrite(nHandle, Transform(aAluno[nX,10], "@!")+ ";" )
		fWrite(nHandle, Transform(aAluno[nX,11], "@!")+ ";" ) 
		fWrite(nHandle, Transform(aAluno[nX,12], "@!")+ ";" )
		fWrite(nHandle, Transform(aAluno[nX,13], "@!")+ ";" )
		fWrite(nHandle, cCrLf ) // Pula linha
	Next
	
	IncProc( STR0277 ) //"Aguarde! Abrindo o arquivo..."
	
	fClose(nHandle)
	CpyS2T( cDirDocs+"\"+cArquivo+".CSV" , cPath, .T. )
	
	If ! ApOleClient( 'MsExcel' ) 
		MsgAlert( STR0190 ) //'MsExcel nao instalado'
		Return
	EndIf
	
	oExcelApp := MsExcel():New()
	oExcelApp:WorkBooks:Open( cPath+cArquivo+".CSV" ) // Abre uma planilha
	oExcelApp:SetVisible(.T.)
Else
	MsgAlert( STR0278 ) //"Falha na cria็ใo do arquivo"
Endif	

Return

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


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Array contendo as Rotinas a executar do programa      ณ
//ณ ----------- Elementos contidos por dimensao ------------     ณ
//ณ 1. Nome a aparecer no cabecalho                              ณ
//ณ 2. Nome da Rotina associada                                  ณ
//ณ 3. Usado pela rotina                                         ณ
//ณ 4. Tipo de Transao a ser efetuada                          ณ
//ณ    1 - Pesquisa e Posiciona em um Banco de Dados             ณ
//ณ    2 - Simplesmente Mostra os Campos                         ณ
//ณ    3 - Gerar simulacao                                       ณ
//ณ    4 - Remove o registro corrente do Banco de Dados          ณ
//ณ    5 - Gerar NF                                              ณ
//ณ    6 - Relatorios                                            ณ
//ณ    7 - Legenda                                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local aRotina := {}

Aadd( aRotina, { STR0004		, "axPesqui"	,  0, 1 } )	// Pesquisar
Aadd( aRotina, { STR0007   		, "AC080CON"	,  0, 2 } )	// Cons. Simula็ใo
Aadd( aRotina, { STR0006		, "ACM080Man"	,  0, 3 } )	// Gerar Simula็ใo
Aadd( aRotina, { STR0008		, "ACM080Exc"   ,  0, 4} )	// Excluir
Aadd( aRotina, { STR0009		, "GeraNF" 		,  0, 5 } )	// Gerar NF
Aadd( aRotina, { STR0010		, "ACM080Rel"	,  0, 6 } )	// Relat๓rios
Aadd( aRotina, { STR0011		, "ACM080Leg"	,  0, 7 } )	// Legenda                 

Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณA080ExAnal ณ Autor ณ Alberto Deviciente   ณ Data ณ 31/Jan/2010ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณProcessa a exportacao "Analitica" da planilha de trabalho     ณฑฑ
ฑฑณ          ณpara o Excel.                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณGestao Educacional                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A080ExAnal(aAluno)
LOCAL cDirDocs  := MsDocPath() 
Local aStru		:= {}
Local cArquivo 	:= CriaTrab(,.F.)
Local cPath		:= AllTrim(GetTempPath())
Local oExcelApp
Local nHandle
Local cCrLf 	:= Chr(13) + Chr(10)
Local nX
Local cQuery 	:= ""
Local nTamCmpCur:= TamSX3("JAH_CODIGO")[1]
Local cNomeAlu 	:= ""
Local cCodCur 	:= ""
Local cDescCur 	:= ""
Local cCodCli  	:= ""
Local dDtFat

cQuery := "Select DISTINCT JJ2_NUMRA, JJ2_CURSO, JJ2_CLIENT, E1_SERIE, E1_NUMNOTA, JJ2_DTFAT, JJ2_ATIVO, E1_PREFIXO, E1_PARCELA, E1_NUM, E1_VALOR"
cQuery += "  FROM "
cQuery +=  RetSQLName("JJ2") + " JJ2, "
cQuery +=  RetSQLName("SE1") + " SE1 "
cQuery += " WHERE JJ2_FILIAL = '"+xFilial("JJ2")+"'"
cQuery += "   AND E1_FILIAL  = '"+xFilial("SE1")+"'"
cQuery += "   AND JJ2_NUMPRO = '"+JJ1->JJ1_NUMPRO+"'" 
cQuery += "   AND JJ2_NUMPRO = E1_NUMPRO"
If lOracle
	cQuery += " AND SUBSTR(E1_NRDOC,1,"+alltrim(Str(nTamCmpCur))+") = SUBSTR(JJ2_CURSO,1,"+alltrim(str(nTamCmpCur))+")" 
Else
	cQuery += " AND SUBSTRING(E1_NRDOC,1,"+alltrim(Str(nTamCmpCur))+") = SUBSTRING(JJ2_CURSO,1,"+alltrim(str(nTamCmpCur))+")" 
Endif
cQuery += "   AND (JJ2.JJ2_NUMRA = SE1.E1_NUMRA OR JJ2.JJ2_NUMRA = ' ')"
cQuery += "   AND JJ2.D_E_L_E_T_ = ' '"
cQuery += "   AND SE1.D_E_L_E_T_ = ' '"
cQuery += " ORDER BY JJ2_NUMRA, JJ2_CURSO, JJ2_CLIENT, E1_NUMNOTA " 
cQuery := ChangeQuery( cQuery )
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYEXCANAL", .F., .F.) 


//"RA","Nome","Curso","Desc. Curso","Cliente","Processo","Prefixo","Parcela","Valor","Vlr. Deducao","Serie","Nota","Emissใo"
aStru := {	{STR0173	, "C", 70, 0},; //"RA"
		 	{STR0174	, "C", 70, 0},; //"Nome"
		 	{STR0207	, "C", 70, 0},; //"Curso"
		 	{STR0208	, "C", 70, 0},; //"Desc. Curso"
		 	{STR0209	, "C", 70, 0},; //"Cliente"
		 	{STR0210	, "C", 70, 0},; //"Processo"
		 	{STR0249	, "C", 70, 0},; //"Num. Tํtulo"
		 	{STR0122	, "C", 70, 0},; //"Prefixo"
		 	{STR0124	, "C", 70, 0},; //"Parcela"
		 	{STR0211	, "C", 70, 0},; //"Valor"
		 	{STR0212	, "C", 70, 0},; //"Serie"
		 	{STR0213	, "C", 70, 0},; //"Nota"
			{STR0215	, "C", 70, 0},; //"Emissใo"
			{STR0274	, "C", 70, 0}}  //"Ativo"
ProcRegua(Len(aAluno)+2)

nHandle := MsfCreate(cDirDocs+"\"+cArquivo+".CSV",0)

If nHandle > 0
	
	// Grava o cabecalho do arquivo
	IncProc( STR0276 ) //"Aguarde! Gerando arquivo de integra็ใo com Excel..."
	aEval(aStru, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(aStru), ";", "") ) } )
	fWrite(nHandle, cCrLf ) // Pula linha
	
	While QRYEXCANAL->( !eof() ) 
		
		IncProc( STR0276 ) //"Aguarde! Gerando arquivo de integra็ใo com Excel..."
		
		cNomeAlu 	:= Posicione("JA2",1,xfilial("JA2")+ QRYEXCANAL->JJ2_NUMRA,"JA2_NOME" )
		cCodCur 	:= SubStr(QRYEXCANAL->JJ2_CURSO,1,nTamCmpCur)
		cDescCur 	:= Posicione("JAH",1,xfilial("JAH")+ cCodCur, "JAH_DESC")
		cCodCli 	:= Iif( !Empty(QRYEXCANAL->JJ2_CLIENT),QRYEXCANAL->JJ2_CLIENT, Posicione("JA2",1,xfilial("JA2")+ QRYEXCANAL->JJ2_NUMRA,"JA2_CLIENT" ) )
		dDtFat 		:= Iif(!empty(QRYEXCANAL->E1_NUMNOTA),sTod(QRYEXCANAL->JJ2_DTFAT),cToD("  /  /  "))
		
	   	fWrite(nHandle, Transform(QRYEXCANAL->JJ2_NUMRA, "@!")+ ";" )  									//RA
	    fWrite(nHandle, Transform(cNomeAlu, "@!")+ ";" )												//Nome
		fWrite(nHandle, Transform(cCodCur, "@!")+ ";" ) 												//Curso
		fWrite(nHandle, Transform(cDescCur, "@!")+ ";" )												//Desc. Curso
		fWrite(nHandle, Transform(cCodCli, "@!")+ ";" ) 												//Cliente
		fWrite(nHandle, Transform(JJ1->JJ1_NUMPRO, "@!")+ ";" ) 										//Processo
		fWrite(nHandle, Transform(QRYEXCANAL->E1_NUM, "@!")+ ";" ) 										//Num. Tํtulo
		fWrite(nHandle, Transform(QRYEXCANAL->E1_PREFIXO, "@!")+ ";" ) 									//Prefixo
		fWrite(nHandle, Transform(QRYEXCANAL->E1_PARCELA, "@!")+ ";" ) 									//Parcela
		fWrite(nHandle, Transform(Round(QRYEXCANAL->E1_VALOR,2),PesqPict("SE1","E1_VALOR")) + ";" )		//Valor
		fWrite(nHandle, Transform(QRYEXCANAL->E1_SERIE, "@!")+ ";" )									//Serie
		fWrite(nHandle, Transform(QRYEXCANAL->E1_NUMNOTA, "@!")+ ";" ) 									//Nota
		fWrite(nHandle, Transform(dDtFat, "@!")+ ";" ) 													//Data Emissao da NF
		fWrite(nHandle, Transform(AcaX3Combo("JJ2_ATIVO",QRYEXCANAL->JJ2_ATIVO), "@!")+ ";" )			//Ativo
		
		fWrite(nHandle, cCrLf ) // Pula linha
		
		QRYEXCANAL->( DbSkip() )		   
	End			
	
	QRYEXCANAL->( dbCloseArea() )
	
	IncProc( STR0277 ) //"Aguarde! Abrindo o arquivo..."
	
	fClose(nHandle)
	CpyS2T( cDirDocs+"\"+cArquivo+".CSV" , cPath, .T. )
	
	If ! ApOleClient( 'MsExcel' ) 
		MsgAlert( STR0190 ) //'MsExcel nao instalado'
		Return
	EndIf
	
	oExcelApp := MsExcel():New()
	oExcelApp:WorkBooks:Open( cPath+cArquivo+".CSV" ) // Abre uma planilha
	oExcelApp:SetVisible(.T.)
Else
	MsgAlert( STR0278 ) //"Falha na cria็ใo do arquivo"
Endif	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAM020MkAllบAutor  ณ Alberto Deviciente บ Data ณ 30/Jan/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEvento de "Marca Tudo" na ListBox.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AM020MkAll( oList, aArray )
Local nCont := 0

aEval( aArray, { |x| nCont += iif( x[1], 1, 0 ) } )

if nCont == len(aArray)
	aEval( aArray, {|x| x[1] := .F.} )
else
	aEval( aArray, {|x| x[1] := .T.} )
endif

oList:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAM080EdColบAutor  ณ Alberto Deviciente บ Data ณ 06/Fev/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a edicao das colunas da GetDadps de Prefixos.       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - ACAM080                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AM080EdCol()
Local lRet := .T.
Local nColuna := oPrefixos:oBrowse:nColPos

if nColuna == 1 //CheckBox
	//Marca/Desmarca o Prefixo selecionado
	if aCols[oPrefixos:oBrowse:nAt][1] == oMarked
		aCols[oPrefixos:oBrowse:nAt][1] :=  oNoMarked
	else
		aCols[oPrefixos:oBrowse:nAt][1] := oMarked
	endif
	lRet := .F.
	lTdPrefixos := aScan( aPrefixos, {|x| x[1]==oNoMarked } ) == 0
	oTdPrefixos:Refresh()
	aPrefixos := aClone( aCols )
else //ComboBox
	lRet := GDFieldGet("CMP_MRKPFX", n) == oMarked //So permite editar o combobox se o prefixo estiver selecionado
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc080ClonaบAutor  ณ Alberto Deviciente บ Data ณ 07/Fev/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Clona dados alterados na variavel "aCols" para "aPrefixos".บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - ACAM080                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac080Clona()
aPrefixos[n][3] := M->CMP_TIPSEL
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcChgPrfx บAutor  ณ Alberto Deviciente บ Data ณ 07/Fev/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Muda opcao do ComboBox dos Prefixos.                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - ACAM080                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AcChgPrfx(lSoBaixado)
Local nInd := 0
Local cOpcCBox := if(lSoBaixado,"1","3") //1=Baixados; 3=Todos

for nInd:=1 to len(aCols)
	aCols[nInd][3] := cOpcCBox
next nInd
aPrefixos := aClone(aCols)
oPrefixos:oBrowse:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AjustaSX บAutor  ณ Alberto Deviciente บ Data ณ 08/Fev/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ajusta Dicionario de Dados.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - ACAM080                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSx()

// Filtro de Consulta de Processsos de Simulacao
SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("JJ1") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("JJ1",6)
	SXB->XB_TIPO	:= "1"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA 	:= "DB"
	SXB->XB_DESCRI  := "Proc. Simulacao"
	SXB->XB_CONTEM	:= "JJ1"
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("JJ1",6)
	SXB->XB_TIPO	:= "2"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA 	:= "01"
	SXB->XB_DESCRI  := "Proc. Simula็ใo"
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("JJ1",6)
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA 	:= "01"
	SXB->XB_DESCRI  := "Proc. Simula็ใo"
	SXB->XB_CONTEM	:= "JJ1->JJ1_NUMPRO"
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("JJ1",6)
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA 	:= ""
	SXB->XB_DESCRI  := "Proc. Simula็ใo"
	SXB->XB_CONTEM	:= "JJ1->JJ1_NUMPRO"
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("JJ1",6)
	SXB->XB_TIPO	:= "6"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA 	:= ""
	SXB->XB_DESCRI  := ""
	SXB->XB_CONTEM	:= 'JJ1->JJ1_STATUS <> "2"'
	SXB->( msUnlock() )
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX1 บAutor  ณ Alberto Deviciente บ Data ณ 08/Fev/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta perguntas no SX1.                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - ACAM080                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSx1(cPerg)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ mv_par01 - Processo De       ?                               ณ
//ณ mv_par02 - Processo Ate      ?                               ณ
//ณ mv_par03 - Aluno De          ?                               ณ
//ณ mv_par04 - Aluno Ate         ?                               ณ
//ณ mv_par05 - Data Simula็ใo De ?                               ณ
//ณ mv_par06 - Data Simula็ใo Ate?                               ณ
//ณ mv_par07 - Vencimento De     ?                               ณ
//ณ mv_par08 - Vencimento Ate    ?                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

PutSx1(cPerg,"01",STR0279," "," ","mv_ch0","C", 10,0,0,"G","", "JJ1" ,     ,,"mv_par01") //"Processo De"
PutSx1(cPerg,"02",STR0280," "," ","mv_ch1","C", 10,0,0,"G","", "JJ1" ,     ,,"mv_par02") //"Processo Ate"
PutSx1(cPerg,"03",STR0281," "," ","mv_ch2","C", 15,0,0,"G","", "JA2" ,     ,,"mv_par03") //"Aluno De"
PutSx1(cPerg,"04",STR0282," "," ","mv_ch3","C", 15,0,0,"G","", "JA2" ,     ,,"mv_par04") //"Aluno Ate"
PutSx1(cPerg,"05",STR0283," "," ","mv_ch4","D", 08,0,0,"G","", ""    ,     ,,"mv_par05") //"Data Simula็ใo De"
PutSx1(cPerg,"06",STR0284," "," ","mv_ch5","D", 08,0,0,"G","", "" 	 ,     ,,"mv_par06") //"Data Simula็ใo Ate"
PutSx1(cPerg,"07",STR0285," "," ","mv_ch6","D", 08,0,0,"G","", "" 	 ,     ,,"mv_par07") //"Vencimento De"
PutSx1(cPerg,"08",STR0286," "," ","mv_ch7","D", 08,0,0,"G","", "" 	 ,     ,,"mv_par08") //"Vencimento Ate"

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA080AtuBasบAutor  ณ Alberto Deviciente บ Data ณ 09/Fev/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza base de dados.                                    บฑฑ
ฑฑบ          ณ Devido mudancas nesta rotina, houve a necessidade de       บฑฑ
ฑฑบ          ณatualizar a tabela JJ3 (Filtros da Simulacao).              บฑฑ
ฑฑบ          ณ Esta atualizacao sera executada apenas uma vez quando for  บฑฑ
ฑฑบ          ณidentificado que ainda nao houve a atualizacao.             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - ACAM080                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A080AtuBas()
Local cQuery := ""
Local cAlias1 := GetNextAlias()
Local cAlias2 := GetNextAlias()
Local cPerDe := "  "
Local cPerAte:= "ZZ"
Local cValor := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza tabela JJ3, devido novas implementacoes feitas nesta rotinaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//Verifica se ainda nao foi atualizado
cQuery := "SELECT DISTINCT JJ3A.JJ3_NUMPRO NUMPROC"
cQuery += "  FROM "+RetSQLName("JJ3")+" JJ3A"
cQuery += " WHERE JJ3A.JJ3_FILIAL = '"+xFilial("JJ3")+"'"
cQuery += "   AND JJ3A.D_E_L_E_T_ = ' '"
cQuery += "   AND NOT EXISTS ( SELECT JJ3B.JJ3_NUMPRO "
cQuery += "                      FROM "+RetSQLName("JJ3")+" JJ3B "
cQuery += "                     WHERE JJ3B.JJ3_FILIAL = '"+xFilial("JJ3")+"'"
cQuery += "                       AND JJ3B.JJ3_TIPFIL = 'PD'" //Periodo Letivo DE
cQuery += "                       AND JJ3A.JJ3_NUMPRO = JJ3B.JJ3_NUMPRO"
cQuery += "                       AND JJ3B.D_E_L_E_T_ = ' ')"
cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), cAlias1, .F., .F.)
	
while (cAlias1)->( !EoF() )
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza tabela JJ3ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JJ3->( dbSetOrder(1) )

	//Inclui registro de filtro do campo "Per Let DE"
	if JJ3->( !dbSeek( xFilial("JJ3")+(cAlias1)->NUMPROC+"PD" ) )
		RecLock("JJ3",.T.)
		JJ3->JJ3_FILIAL	:= xFilial("JJ3")
		JJ3->JJ3_NUMPRO	:= (cAlias1)->NUMPROC
		JJ3->JJ3_TIPFIL	:= "PD"
		JJ3->JJ3_CONTEU	:= cPerDe
		JJ3->( msUnlock() )
	endif
	
	//Inclui registro de filtro do campo "Per Let ATE"
	if JJ3->( !dbSeek( xFilial("JJ3")+(cAlias1)->NUMPROC+"PA" ) )
		RecLock("JJ3",.T.)
		JJ3->JJ3_FILIAL	:= xFilial("JJ3")
		JJ3->JJ3_NUMPRO	:= (cAlias1)->NUMPROC
		JJ3->JJ3_TIPFIL	:= "PA"
		JJ3->JJ3_CONTEU	:= cPerAte
		JJ3->( msUnlock() )
	endif
	
	if JJ3->( dbSeek( xFilial("JJ3")+(cAlias1)->NUMPROC+"BA" ) )
		cValor := if(&(JJ3->JJ3_CONTEU),"1","3") //1=Baixados; 3=Todos
	endif
	
	//Atualiza registros de Filtro de PREFIXOS
	cQuery := "SELECT R_E_C_N_O_ RECJJ3, JJ3_CONTEU"
	cQuery += "  FROM "+RetSQLName("JJ3")
	cQuery += " WHERE JJ3_FILIAL = '"+xFilial("JJ3")+"'"
	cQuery += "   AND JJ3_NUMPRO = '"+(cAlias1)->NUMPROC+"'"
	cQuery += "   AND JJ3_TIPFIL = 'PR'" //PR=Prefixo
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), cAlias2, .F., .F.)
	
	while (cAlias2)->( !EoF() )
		
		if !("|" $ (cAlias2)->JJ3_CONTEU)
			
			JJ3->(DbGoTo((cAlias2)->RECJJ3))
			
			RecLock("JJ3",.F.)
			JJ3->JJ3_CONTEU	:= Rtrim(JJ3->JJ3_CONTEU)+"|"+cValor
			JJ3->( msUnlock() )
		endif
		
		(cAlias2)->( dbSkip() )
	end
	
	(cAlias2)->( dbCloseArea() )
	
	(cAlias1)->( dbSkip() )
end
	

(cAlias1)->( dbCloseArea() )

dbSelectArea("JJ1")

Return

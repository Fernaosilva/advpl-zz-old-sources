#INCLUDE "Protheus.ch"  
#define DICIO "SIX|SX2|SX3|SX7|SX9|SXA|SXB"

/** {Protheus.doc} UPDARM01
Rotina auxiliar para compatibilização do dicionario da aplicação

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAAGR
*/
Function UPDARM01()

Local oDlg, oSay1, oSay2, oGet1, oGet2, oCheck1, oCheck2
Local bAtualiza 	:= {|| nOpcao := 1, oDlg:End() }
Local bFechar   	:= {|| oDlg:End() }
Local nOpcao    	:= 0
Local nZ        	:= 0
Local oSim      	:= LoadBitmap( GetResources(), "checked_15"  )
Local oNao      	:= LoadBitmap( GetResources(), "unchecked_15" )
Local aStruct   	:= { { "", "Grupo", "Nome" }, { 20, 20, 50 } } //"Grupo"###"Nome"

Local aLista    	:= StaticCall( UPDARM, AbrirSM0Ex )
Local aAux      	:= {}

Private oUpdate 	:= Nil
Private cGrupo  	:= "99"

Private lApagarCB 	:= .f.
Private lApagarMV 	:= .f.
Private lAtualSXS 	:= .f.  

Private aTabelas	:= { }   
				/// (11/03/15 - Marlon) Implementada a coluna Ordem para o compatibilizador criar as tabelas na sequencia correta 
				/// Alias, DICIO , Ordem
				
aAdd( aTabelas, { "ADA", DICIO , 57} )				
aAdd( aTabelas, { "DXW", DICIO , 01} )
aAdd( aTabelas, { "DXX", DICIO , 02} )
aAdd( aTabelas, { "NJ0", DICIO , 03} )
aAdd( aTabelas, { "NJ2", DICIO , 04} )
aAdd( aTabelas, { "NJB", DICIO , 05} )
aAdd( aTabelas, { "NJF", DICIO , 06} )
aAdd( aTabelas, { "NJG", DICIO , 07} )
aAdd( aTabelas, { "NJH", DICIO , 59} )
aAdd( aTabelas, { "NJJ", DICIO , 08} )
aAdd( aTabelas, { "NJK", DICIO , 09} )
aAdd( aTabelas, { "NJL", DICIO , 10} )
aAdd( aTabelas, { "NJM", DICIO , 11} )
aAdd( aTabelas, { "NJP", DICIO , 12} )
aAdd( aTabelas, { "NJR", DICIO , 13} )
aAdd( aTabelas, { "NJT", DICIO , 14} )
aAdd( aTabelas, { "NJU", DICIO , 15} )
aAdd( aTabelas, { "NJV", DICIO , 16} )
aAdd( aTabelas, { "NJX", DICIO , 17} )
aAdd( aTabelas, { "NJY", DICIO , 18} )
aAdd( aTabelas, { "NJZ", DICIO , 19} )
aAdd( aTabelas, { "NK0", DICIO , 20} )
aAdd( aTabelas, { "NK1", DICIO , 21} )
aAdd( aTabelas, { "NK2", DICIO , 22} )
aAdd( aTabelas, { "NK3", DICIO , 24} )
aAdd( aTabelas, { "NK4", DICIO , 27} )
aAdd( aTabelas, { "NK5", DICIO , 23} )
aAdd( aTabelas, { "NK7", DICIO , 25} )
aAdd( aTabelas, { "NK8", DICIO , 26} )
aAdd( aTabelas, { "NKA", DICIO , 28} )
aAdd( aTabelas, { "NKB", DICIO , 47} )
aAdd( aTabelas, { "NKC", DICIO , 39} )
aAdd( aTabelas, { "NKG", DICIO , 43} )
aAdd( aTabelas, { "NKH", DICIO , 44} )
aAdd( aTabelas, { "NKI", DICIO , 66} )
aAdd( aTabelas, { "NKJ", DICIO , 60} )
aAdd( aTabelas, { "NKK", DICIO , 61} )
aAdd( aTabelas, { "NKL", DICIO , 48} )
aAdd( aTabelas, { "NKM", DICIO , 49} )
aAdd( aTabelas, { "NKN", DICIO , 63} )
aAdd( aTabelas, { "NKO", DICIO , 62} )
aAdd( aTabelas, { "NKP", DICIO , 29} )
aAdd( aTabelas, { "NKQ", DICIO , 30} )
aAdd( aTabelas, { "NKR", DICIO , 31} )
aAdd( aTabelas, { "NKS", DICIO , 32} )
aAdd( aTabelas, { "NKT", DICIO , 65} )
aAdd( aTabelas, { "NN0", DICIO , 33} )
aAdd( aTabelas, { "NN5", DICIO , 34} )
aAdd( aTabelas, { "NN6", DICIO , 35} )
aAdd( aTabelas, { "NN7", DICIO , 36} )
aAdd( aTabelas, { "NN8", DICIO , 37} )
aAdd( aTabelas, { "NNC", DICIO , 38} )
aAdd( aTabelas, { "NNF", DICIO , 40} )
aAdd( aTabelas, { "NNG", DICIO , 41} )
aAdd( aTabelas, { "NNH", DICIO , 53} )
aAdd( aTabelas, { "NNI", DICIO , 52} )
aAdd( aTabelas, { "NNJ", DICIO , 54} )
aAdd( aTabelas, { "NNK", DICIO , 55} )
aAdd( aTabelas, { "NNO", DICIO , 42} )
aAdd( aTabelas, { "NNQ", DICIO , 50} )
aAdd( aTabelas, { "NNW", DICIO , 45} )
aAdd( aTabelas, { "NNY", DICIO , 46} )
aAdd( aTabelas, { "SB5", DICIO , 51} )
aAdd( aTabelas, { "SE1", DICIO , 64} )
aAdd( aTabelas, { "SE2", DICIO , 56} )
aAdd( aTabelas, { "SD1", DICIO , 58} )
aAdd( aTabelas, { "SX6", DICIO , 59} )

DEFINE MSDIALOG oDlg TITLE "Grupos de Empresas" PIXEL FROM 180,180 TO 550,700 //"Grupos de Empresas"

	oBrowse:= TCBrowse():New( 001, 001, 260, 118, , aStruct[1], aStruct[2], oDlg, , , , , {||}, , , , , , , .f., , .t., , .f., , , )
	oBrowse:SetArray( aLista )
	oBrowse:bLine 			:= {|| { IIf( aLista[oBrowse:nAt,01] = "1", oSim, oNao ), aLista[oBrowse:nAt,02], aLista[oBrowse:nAt,03] } }
	oBrowse:bLDblClick 	:= {|| { IIf( aLista[oBrowse:nAt,01] = "1", aLista[oBrowse:nAt,01] := "0", aLista[oBrowse:nAt,01] := "1") } }

	oCheck1 := TCheckBox():New( 121, 001, "Apagar tabelas de Cadastros Basicos"	, {|| lApagarCB },oDlg,110,210,,{|| lApagarCB := IIf( lApagarCB, .f., .t. ) },,,,,,.T.,,,) //"Apagar tabelas de Cadastros Basicos"
	oCheck2 := TCheckBox():New( 131, 001, "Apagar tabelas de Movimentacao"     	, {|| lApagarMV },oDlg,110,210,,{|| lApagarMV := IIf( lApagarMV, .f., .t. ) },,,,,,.T.,,,) //"Apagar tabelas de Movimentacao"
	oCheck3 := TCheckBox():New( 141, 001, "Atualizar SXs Padrao"		     		, {|| lAtualSXS },oDlg,110,210,,{|| lAtualSXS := IIf( lAtualSXS, .f., .t. ) },,,,,,.T.,,,) //"Atualizar SXs Padrao"

	TButton():New( 170, 082, "Atualizar"	, oDlg, bAtualiza , 40, 010, , , .F., .T., .F., , .F., , , .F. ) //"Atualizar"
	TButton():New( 170, 142, "Fechar"   	, oDlg, bFechar   , 40, 010, , , .F., .T., .F., , .F., , , .F. ) //"Fechar"

ACTIVATE DIALOG oDlg CENTERED

If nOpcao = 1 .And. Len( aLista ) >= 1
	
	For nZ := 1 to Len( aLista )
		If aLista[ nZ, 1 ] = '1'
			aAdd( aAux, aLista[ nZ ] )
		EndIf
	Next nZ
	
	Eval( { || fUpd001A( aAux ) } )
	
EndIf

Return()


/** {Protheus.doc} FUpd001A
Funcao auxiliar para compatibilização do dicionario da aplicação

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAAGR
*/
Static Function FUpd001A( aLista )
Local nZ 			:= 0
Local nT 			:= Len( aLista )
Local bTitulo 	:= {|| }

For nZ := 1 to nT

	cGrupo := aLista[ nZ, 2 ]

	aAdd( aLog, "--------------------------------------------------------------------------------" )
	aAdd( aLog, "Compatibilização do grupo: " + aLista[ nZ, 2 ] + "-" + aLista[ nZ, 3 ] + " - Inicio: " + DtoC( Date() ) + " " + Time() ) //"Compatibilização do grupo: "###" - Inicio: "
	aAdd( aLog, "--------------------------------------------------------------------------------" )

	oUpdate := MsNewProcess():New( { || AjustaSXS( ) }, "Atualizando Grupo: [ " + AllTrim( Str( nZ ) ) + "/" + AllTrim( Str( nT ) ) +" ]" , "Compatibilizando Empresa: [ " + AllTrim( Str( nZ ) ) + "/" + AllTrim( Str( nT ) ) +" ]", .f. ) //"Atualizando Grupo: [ "###"Compatibilizando Empresa: [ "
	oUpdate:Activate()

	aAdd( aLog, "--------------------------------------------------------------------------------" )
	aAdd( aLog, "Compatibilização do grupo: " + aLista[ nZ, 2 ] + "-" + aLista[ nZ, 3 ] + " - Fim: " + DtoC( Date() ) + " " + Time() ) //"Compatibilização do grupo: "###" - Fim: "
	aAdd( aLog, "--------------------------------------------------------------------------------" )

Next nZ

Return( Nil )


/** {Protheus.doc} AjustaSXS
Funcao auxiliar para compatibilização do dicionario da aplicação

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAAGR
*/
Static Function AjustaSXS( )
Local oDlg			:= Nil
Local bAtualiza 	:= {|| nOpcao := 1, oDlg:End() }
Local bFechar   	:= {|| oDlg:End() }
Local nOpcao    	:= 0
Local nZ        	:= 0
Local oSim      	:= LoadBitmap( GetResources(), "checked_15"  )
Local oNao      	:= LoadBitmap( GetResources(), "unchecked_15" )
Local aStruct   	:= { { "", "Tabela", "" }, { 20, 50, 20 } } //"Tabela"

Local i				:= 0
Local nL			:= Len( aTabelas )
Local bTexto 		:= {|| "Tabela [ " + aLstExe[ i, 1 ] + " ] - Percentual de Conclusão: " + Transform( ( ( i * 100 ) / nL ), "@E 999" ) + "%" } //"Tabela [ "###" ] - Percentual de Conclusão: "

Local aLstTbl		:= {}
Local aLstExe		:= {}

For nZ := 1 to Len( aTabelas )

	aAdd( aLstTbl, {} )
	aAdd( aLstTbl[ nZ ], "0" )
	aAdd( aLstTbl[ nZ ], aTabelas[ nZ, 1 ] )
	aAdd( aLstTbl[ nZ ], " " )
	aAdd( aLstTbl[ nZ ], aTabelas[ nZ, 3 ] )

Next nX

DEFINE MSDIALOG oDlg TITLE "Tabelas a Criar/Atualizar" PIXEL FROM 180,180 TO 550,700 //"Tabelas a Criar/Atualizar"

	oBrowse:= TCBrowse():New( 001, 001, 260, 158, , aStruct[1], aStruct[2], oDlg, , , , , {||}, , , , , , , .f., , .t., , .f., , , )
	oBrowse:SetArray( aLstTbl )
	oBrowse:bLine := {|| { IIf( aLstTbl[oBrowse:nAt,01] = "1", oSim, oNao ), aLstTbl[oBrowse:nAt,02], aLstTbl[oBrowse:nAt,03] } }
	oBrowse:bLDblClick := {|| { IIf( aLstTbl[oBrowse:nAt,01] = "1", aLstTbl[oBrowse:nAt,01] := "0", aLstTbl[oBrowse:nAt,01] := "1") } }

    TButton():New( 160, 001, "Marcar Todos"	, oDlg, {|| MarkAll( oBrowse, aLstTbl ) } , 40, 010, , , .F., .T., .F., , .F., , , .F. ) //"Marcar Todos"
    TButton():New( 160, 051, "Desmarcar Todos"	, oDlg, {|| UnMarkAll( oBrowse, aLstTbl ) } , 40, 010, , , .F., .T., .F., , .F., , , .F. ) //"Desmarcar Todos"
    TButton():New( 170, 082, "Atualizar"		, oDlg, bAtualiza , 40, 010, , , .F., .T., .F., , .F., , , .F. ) //"Atualizar"
    TButton():New( 170, 142, "Fechar"   		, oDlg, bFechar   , 40, 010, , , .F., .T., .F., , .F., , , .F. ) //"Fechar"

ACTIVATE DIALOG oDlg CENTERED

If nOpcao = 0
	
	Return( )
	
Else
	
	aLstTbl := aSort( aLstTbl,,, { | x, y | x[4] < y[4] } )
	
	For nZ := 1 to Len( aLstTbl )
		If aLstTbl[ nZ, 1 ] = "1"
			aAdd( aLstExe, { aLstTbl[ nZ, 2 ], DICIO } )
		EndIf
	Next nZ
	
	nL := Len( aLstExe )
	
EndIf 

Set Deleted Off

#IFDEF TOP
	TCInternal( 5, "*OFF" ) // Desliga Refresh no Lock do Top
#ENDIF

RpcSetType( 2 )
RpcSetEnv( cGrupo )

oUpdate:SetRegua1( 10 )

dbSelectArea("SX1")
dbSetOrder(1)
oUpdate:IncRegua1( "Compatibilizando [ 1/10 ] SX1 - Perguntas" ) //"Compatibilizando [ 1/10 ] SX1 - Perguntas"
oUpdate:SetRegua2( nL )
For i := 1 to Len( aLstExe )
	oUpdate:IncRegua2( Eval( bTexto ) )
	If "SX1" $ aLstExe[ i, 2 ]
		&( "StaticCall( Ajusta" + aLstExe[ i, 1 ] + ", AjustaSX1 )" ) //"StaticCall( Ajusta"
	EndIf
Next i
If lAtualSXS; StaticCall( AjustaSX1, AjustaSX1 ); EndIf
aAdd( aLog, "--------------------------------------------------------------------------------" )

dbSelectArea("SX2")
dbSetOrder(1)
oUpdate:IncRegua1( "Compatibilizando [ 2/10 ] SX2 - Tabelas" ) //"Compatibilizando [ 2/10 ] SX2 - Tabelas"
oUpdate:SetRegua2( nL )
For i := 1 to Len( aLstExe )
	oUpdate:IncRegua2( Eval( bTexto ) )
	If "SX2" $ aLstExe[ i, 2 ]
		&( "StaticCall( Ajusta" + aLstExe[ i, 1 ] + ", AjustaSX2 )" ) //"StaticCall( Ajusta"
	EndIf
Next i
aAdd( aLog, "--------------------------------------------------------------------------------" )

dbSelectArea("SX3")
dbSetOrder(1)
oUpdate:IncRegua1( "Compatibilizando [ 3/10 ] SX3 - Campos" ) //"Compatibilizando [ 3/10 ] SX3 - Campos"
oUpdate:SetRegua2( nL )
For i := 1 to Len( aLstExe )
	oUpdate:IncRegua2( Eval( bTexto ) )
	If "SX3" $ aLstExe[ i, 2 ]
		&( "StaticCall( Ajusta" + aLstExe[ i, 1 ] + ", AjustaSX3 )" )
	EndIf
Next i
If lAtualSXS; StaticCall( AjustaSX3, AjustaSX3 ); EndIf
aAdd( aLog, "--------------------------------------------------------------------------------" )

dbSelectArea("SIX")
dbSetOrder(1)
oUpdate:IncRegua1( "Compatibilizando [ 4/10 ] SIX - Indices" ) //"Compatibilizando [ 4/10 ] SIX - Indices"
oUpdate:SetRegua2( nL )
For i := 1 to nL
	oUpdate:IncRegua2( Eval( bTexto ) )
	If "SIX" $ aLstExe[ i, 2 ]
		&( "StaticCall( Ajusta" + aLstExe[ i, 1 ] + ", AjustaSIX )" )
	EndIf
Next i
/*If lAtualSXS; StaticCall( AjustaSIX, AjustaSIX ); EndIf*/
aAdd( aLog, "--------------------------------------------------------------------------------" )

dbSelectArea("SX5")
oUpdate:IncRegua1( "Compatibilizando [ 5/10 ] SX5 - Tabelas" ) //"Compatibilizando [ 5/10 ] SX5 - Tabelas"
oUpdate:SetRegua2( nL )
For i := 1 to Len( aLstExe )
	oUpdate:IncRegua2( Eval( bTexto ) )
	If "SX5" $ aLstExe[ i, 2 ]
		&( "StaticCall( Ajusta" + aLstExe[ i, 1 ] + ", AjustaSX5 )" )
	EndIf
Next i
If lAtualSXS; StaticCall( AjustaSX5, AjustaSX5 ); EndIf
aAdd( aLog, "--------------------------------------------------------------------------------" )

dbSelectArea("SX6")
dbSetOrder(1)
oUpdate:IncRegua1( "Compatibilizando [ 6/10 ] SX6 - Parametros" ) //"Compatibilizando [ 6/10 ] SX6 - Parametros"
oUpdate:SetRegua2( nL )
For i := 1 to Len( aLstExe )
	oUpdate:IncRegua2( Eval( bTexto ) )
	If "SX6" $ aLstExe[ i, 2 ]
		&( "StaticCall( Ajusta" + aLstExe[ i, 1 ] + ", AjustaSX6 )" )
	EndIf
Next i
If lAtualSXS; StaticCall( AjustaSX6, AjustaSX6 ); EndIf
aAdd( aLog, "--------------------------------------------------------------------------------" )

dbSelectArea("SX7")
dbSetOrder(1)
oUpdate:IncRegua1( "Compatibilizando [ 7/10 ] SX7 - Gatilhos" ) //"Compatibilizando [ 7/10 ] SX7 - Gatilhos"
oUpdate:SetRegua2( nL )
For i := 1 to Len( aLstExe )
	oUpdate:IncRegua2( Eval( bTexto ) )
	If "SX7" $ aLstExe[ i, 2 ]
		&( "StaticCall( Ajusta" + aLstExe[ i, 1 ] + ", AjustaSX7 )" )
	EndIf
Next i
/*If lAtualSXS; StaticCall( AjustaSX7, AjustaSX7 ); EndIf */
aAdd( aLog, "--------------------------------------------------------------------------------" )

dbSelectArea("SX9")
dbSetOrder(1)
oUpdate:IncRegua1( "Compatibilizando [ 8/10 ] SX9 - Relacionamentos" ) //"Compatibilizando [ 8/10 ] SX9 - Relacionamentos"
oUpdate:SetRegua2( nL )
For i := 1 to Len( aLstExe )
	oUpdate:IncRegua2( Eval( bTexto ) )
	If "SX9" $ aLstExe[ i, 2 ]
		&( "StaticCall( Ajusta" + aLstExe[ i, 1 ] + ", AjustaSX9 )" )
	EndIf
Next i
aAdd( aLog, "--------------------------------------------------------------------------------" )

dbSelectArea("SXA")
dbSetOrder(1)
oUpdate:IncRegua1( "Compatibilizando [ 9/10 ] SXA - Pastas" ) //"Compatibilizando [ 9/10 ] SXA - Pastas"
oUpdate:SetRegua2( nL )
For i := 1 to Len( aLstExe )
	oUpdate:IncRegua2( Eval( bTexto ) )
	If "SXA" $ aLstExe[ i, 2 ]
		&( "StaticCall( Ajusta" + aLstExe[ i, 1 ] + ", AjustaSXA )" )
	EndIf
Next i
aAdd( aLog, "--------------------------------------------------------------------------------" )

dbSelectArea("SXB")
dbSetOrder(1)
oUpdate:IncRegua1( "Compatibilizando [ 10/10 ] SXB - Consulta Padrao" ) //"Compatibilizando [ 10/10 ] SXB - Consulta Padrao"
oUpdate:SetRegua2( nL )
For i := 1 to Len( aLstExe )
	oUpdate:IncRegua2( Eval( bTexto ) )
	If "SXB" $ aLstExe[ i, 2 ]
		&( "StaticCall( Ajusta" + aLstExe[ i, 1 ] + ", AjustaSXB )" )
	EndIf
Next i
If lAtualSXS; StaticCall( AjustaSXB, AjustaSXB ); EndIf
aAdd( aLog, "--------------------------------------------------------------------------------" )

RpcClearEnv()

Set Deleted On

Return()

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function MarkAll( oBrw, aAux )
Local nX 		:= 0

For nX := 1 to Len( aAux )
	aAux[ nX, 1 ] := "1"
Next nX

oBrw:Refresh()

Return( )

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function UnMarkAll( oBrw, aAux )
Local nX 		:= 0

For nX := 1 to Len( aAux )
	aAux[ nX, 1 ] := "0"
Next nX

oBrw:Refresh()

Return( )
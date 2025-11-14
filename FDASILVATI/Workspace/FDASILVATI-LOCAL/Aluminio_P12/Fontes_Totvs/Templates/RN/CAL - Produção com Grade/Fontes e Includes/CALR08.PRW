#INCLUDE "CALR08.ch"
#include "rwmake.ch"        
#INCLUDE "TOPCONN.CH"

Template Function Calr08()        
LocPad     := GetMv("MV_LOCPROC")
Masc_Grade := GetMv("MV_MASCGRD")
n1         := AT(",",Masc_Grade)
TamP := Val( Left(Masc_Grade,n1-1) )        //.. Tamanho da Referencia
n2   := AT(",",Substr(Masc_Grade,n1+1) )
Taml := Val( Substr(Masc_Grade,n1+1,n2-1) ) //.. Tamanho das Linhas
TamC := Val( Substr(Masc_Grade,n1+n2+1) )   //.. Tamanho das Colunas

CHKTEMPLATE("CAL")

Pergunte("CALR08",.t.)

ahpedido := {}
aAdd(ahpedido,{ STR0001,     "C6_NUM"      ,""              ,    6,  0,  ".f.",                    " ",  "C",  "SC6"    } ) //"Pedido "
aAdd(ahpedido,{ STR0002,        "C6_ITEM"     ,""              ,    2,  0,  ".f.",                    " ",  "C",  "SC6"    } ) //"Item"
aAdd(ahpedido,{ STR0003 , "C6_PRODUTO"  ,""              , TamP,  0,  ".f.",                    " ",  "C",  "SC6"    } ) //"Referencia"
aAdd(ahpedido,{ STR0004 ,       "C6_QTDVEN"   ,"@e 99,999.99"  ,    9,  2,  ".f.",                    " ",  "N",  "SC6"    } ) //"Qtde"
aAdd(ahpedido,{ STR0005,       "C6_PRCVEN"   ,"@e 999,999.99" ,   11,  2,  ".f.",                    " ",  "N",  "SC6"    } ) //"Preco"
aAdd(ahpedido,{ STR0006,       "C6_QTDVEN"   ,"@e 99,999.99"  ,    9,  2,  ".f.",                    " ",  "N",  "SC6"    } ) //"Saldo"
aAdd(ahpedido,{ STR0007,  "C6_ENTREG"   ,""              ,    8,  0,  ".f.",                    " ",  "D",  "SC6"    } ) //"Dt Entrega"
aAdd(ahpedido,{ STR0008,  "C2_PLANO"    ,""              ,    6,  0,  ".f.",                    " ",  "C",  "SC6"    } ) //"Plano     "
aAdd(ahpedido,{ STR0009, "C6_DATFAT"   ,""              ,    8,  0,  ".f.",                    " ",  "D",  "SC6"    } ) //"Dt Faturada"
aAdd(ahpedido,{ STR0010, "C6_NOTA"     ,""              ,   10,  0,  ".f.",                    " ",  "C",  "SC6"    } ) //"Nota Fiscal"

aTpagos := {}
aAdd(aTpagos,{ STR0011,  "Prefixo",  "",                   3,  0,  "",  " ",  "C",  "SE1" } ) //"Prefixo     "
aAdd(aTpagos,{ STR0012,  "Numero",   "",                   6,  0,  "",  " ",  "C",  "SE1" } ) //"Numero      "
aAdd(aTpagos,{ STR0013,  "Parcela",  "",                   1,  0,  "",  " ",  "C",  "SE1" } ) //"Parcela     "
aAdd(aTpagos,{ STR0014,  "Dtemiss",  "",                   8,  0,  "",  " ",  "D",  "SE1" } ) //"Data Emissao"
aAdd(aTpagos,{ STR0015,  "Vencto",   "",                   8,  0,  "",  " ",  "D",  "SE1" } ) //"Vencimento  "
aAdd(aTpagos,{ STR0016,  "Valnom",   "@e 999,999,999.99", 15,  2,  "",  " ",  "N",  "SE1" } ) //"Val.Nominal "
aAdd(aTpagos,{ STR0017,  "Valjur",   "@e 999,999,999.99", 15,  2,  "",  " ",  "N",  "SE1" } ) //"Valor Juros "
aAdd(aTpagos,{ STR0018,  "Valcor",   "@e 999,999,999.99", 15,  2,  "",  " ",  "N",  "SE1" } ) //"Val.Correcao"
aAdd(aTpagos,{ STR0019,  "Valmul",   "@e 999,999,999.99", 15,  2,  "",  " ",  "N",  "SE1" } ) //"Valor Multa "
aAdd(aTpagos,{ STR0020,  "ValPag",   "@e 999,999,999.99", 15,  2,  "",  " ",  "N",  "SE1" } ) //"Valor Pago  "

aTAbert := {}
aAdd(aTAbert,{ STR0011,  "Prefixo",  "",                   3,  0,  "",  " ",  "C",  "SE1" } ) //"Prefixo     "
aAdd(aTAbert,{ STR0012,  "Numero",   "",                   6,  0,  "",  " ",  "C",  "SE1" } ) //"Numero      "
aAdd(aTAbert,{ STR0013,  "Parcela",  "",                   1,  0,  "",  " ",  "C",  "SE1" } ) //"Parcela     "
aAdd(aTAbert,{ STR0014,  "Dtemiss",  "",                   8,  0,  "",  " ",  "D",  "SE1" } ) //"Data Emissao"
aAdd(aTAbert,{ STR0015,  "Vencto",   "",                   8,  0,  "",  " ",  "D",  "SE1" } ) //"Vencimento  "
aAdd(aTAbert,{ STR0016,  "Valnom",   "@e 999,999,999.99", 15,  2,  "",  " ",  "N",  "SE1" } ) //"Val.Nominal "
aAdd(aTAbert,{ STR0020,  "ValPag",   "@e 999,999,999.99", 15,  2,  "",  " ",  "N",  "SE1" } ) //"Valor Pago  "
aAdd(aTAbert,{ STR0021,  "Saldo",    "@e 999,999,999.99", 15,  2,  "",  " ",  "N",  "SE1" } ) //"Saldo       "

FCliente()
Return

Static Function FCliente()
Pergunte("CALR08",.f.)
DbSelectArea("SA1")
DbsetOrder(1)
aCols := {}

_loja := MV_PAR02

Processa( {|| LCliente() },STR0022,STR0023 ) //"Selecionando os Clientes"###"Aguarde...."

If Len( aCols ) > 0
	nDcli := .t.
	While nDCLi
		aHeader := {}
		aAdd(aHeader ,{ STR0024,              "xxxxx","@s6" , 6,0,"","","C","SA1"} ) //"Codigo"
		aAdd(aHeader ,{ STR0025,                "xxxxx","@s3" , 3,0,"","","C","SA1"} ) //"Loja"
		aAdd(aHeader ,{ STR0026,        "xxxxx","@s40",40,0,"","","C","SA1"} ) //"Razão Social"
		aAdd(aHeader ,{ STR0027,                 "xxxxx","@s15",15,0,"","","C","SA1"} ) //"CGC"
		aAdd(aHeader ,{ STR0028,              "xxxxx","@s30",30,0,"","","C","SA1"} ) //"Cidade"
		
		nDCli := .f.
		@ 100,100 TO 495,810 DIALOG DCALR08C TITLE STR0029 //"Cliente Selecionados"
		@ 005,005 TO 180,350 MultiLine Modify Delete Valid LVal001() FREEZE 1
		@ 180,005 BUTTON STR0030        SIZE 70,20 ACTION FContinua() //"_Pedidos"
		@ 180,095 BUTTON STR0031  SIZE 70,20 ACTION F1_Tpagos() //"_Titulos Pagos"
		@ 180,185 BUTTON STR0032 SIZE 70,20 ACTION F1_TAbertos() //"titulos _Aberto"
		@ 180,275 BUTTON STR0033        SIZE 70,20 ACTION Close(DCALR08C) //"_Retorna"
		aCTIVATE DIALOG DCALR08C CENTERED
	EndDo
Else
	MsgBox( Substr( cUsuario ,7,13) + STR0034,STR0035,"INFO") //",nao encontrei nenhum cliente "###"Informando resultado"
End

Return

Static Function lVal001()

L := 0
Return(.t.)

Static Function LCliente()
NomeCli := Trim(Mv_Par03)
ProcRegua( Reccount() )
DbSeek( xFilial("SA1") + Mv_Par01 + Mv_Par02 , .t. )
aAdd( aCols , { SA1->A1_COD , SA1->A1_LOJA, SA1->A1_NOME, SA1->A1_CGC, SA1->A1_MUNEXEN ,.f.})

Return

/*...
F1_TPAGOS - Titulos pagos por Cliente
... */

Static Function F1_TPAGOS()
nDcLi := .t.
Close( DCalr08c )
aCliente := aClone( aCols )
aHNome   := aClone( aHeader )
cCliente := aCols[ n , 1 ]
cLoja    := aCols[ n , 2 ]
cNome    := aCols[ n , 3 ]
aCols    := {}
aHeader  := aClone( aTpagos )

DbSelectArea( "SE1" )
DbSetOrder(2)
DbSeek(xFilial("SE1") + cCliente + cLoja )
While !eof() .and. E1_cliente + E1_LOJA == cCliente + cLoja
	ValPag := Se1->e1_Valor - Se1->e1_Saldo
	if Se1->E1_Saldo < Se1->E1_Valor
		aAdd ( aCols , { Se1->E1_Prefixo , Se1->E1_Num , Se1->E1_Parcela, ;
		Se1->E1_Emissao , E1_VencRea  , Se1->E1_Valor  , ;
		E1_Juros        , E1_Correc   , E1_Multa  , ValPag ,.f.})
	end
	Dbskip()
End
If Len(aCols) == 0
	MsgBox(STR0036,"Mensagem...") //"Cliente nao tem Titulos Pagos,ok!"
Else
	@ 100,000 TO 310,750 DIALOG Fin0012 TITLE STR0037 + cNome //"Titulos Pagos: "
	@ 10,10 TO 90,350 MULTILINE modify Delete FREEZE 1
	@ 91,100 BMPBUTTON TYPE 1 ACTION Close(Fin0012)
	ACTIVATE DIALOG Fin0012 CENTERED
End
aCols   := aClone( aCliente)
aHeader := aClone( aHNome )
Return

Static Function F1_TAbertos()
nDcLi := .t.
Close( DCalr08c )
aCliente := aClone( aCols )
aHNome   := aClone( aHeader )
cCliente := aCols[ n , 1 ]
cLoja    := aCols[ n , 2 ]
cNome    := aCols[ n , 3 ]
aCols    := {}
aHeader  := aClone( aTAbert )

DbSelectArea( "SE1" )
DbSetOrder(2)
DbSeek(xFilial("SE1") + cCliente + cLoja)
nTat := vTat := nDat := 0
While !eof() .and. E1_cliente + E1_LOJA == cCliente + cLoja
	ValPag := Se1->e1_Valor - Se1->e1_Saldo
	if E1_Saldo > 0
		aAdd ( aCols , { Se1->E1_Prefixo , Se1->E1_Num  , Se1->E1_Parcela, Se1->E1_Emissao, Se1->E1_VencRea,;
		Se1->E1_Valor   , ValPag , Se1->E1_saldo , Iif( E1_VencRea <= DDataBase,.t.,.f.) })
		If E1_VencRea < DdataBase
			nDaT := nDat + ( DdataBase - E1_VencRea )
			nTat := nTat + 1
			vTat := vTat + E1_Saldo
		End
	End
	Dbskip()
End
If Len(aCols) == 0
	MsgBox(STR0038,"Mensagem...") //"Cliente nao Tem Titulos em Aberto,ok!"
Else
	@ 100,000 TO 370,750 DIALOG Fin0013 TITLE STR0039 //"Titulos Abertos"
	@ 10,10 TO 90,350 MULTILINE modify Delete FREEZE 1
	@ 91,100 BMPBUTTON TYPE 1 ACTION Close(Fin0013)
	@ 110 , 010 Say STR0040+Str( nTat,9,2) + ; //"Titulos em atraso - Quantidade "
	STR0041 + str(vTat,9,2) //"      Valores "
	@ 120 , 010 Say STR0042 + Str( nDat ,9,2) + ; //"Media de Atrasos  - Dias "
	STR0041 + Str(vTat/nDat ,9,2) //"      Valores "
	ACTIVATE DIALOG Fin0013 CENTERED
end
aCols   := aClone( aCliente)
aHeader := aClone( aHNome )

Return


Static Function FContinua()
nDcLi := .t.
Close( DCalr08c )
aCliente := aClone( aCols )
aHNome   := aClone( aHeader )
cCliente := aCols[ n , 1 ]
cLoja    := aCols[ n , 2 ]
cNome    := aCols[ n , 3 ]
aCols := {}
aHeader := aClone( aHPedido )

DbSelectArea("SG2")
DbsetOrder(1)
DbSelectArea("SB1")
DbsetOrder(1)
DbSelectArea("SB4")
DbsetOrder(1)
DbSelectArea("SX5")
DbsetOrder(1)
DbSelectArea("LAI")
DbsetOrder(1)
DbSelectArea("SC5")
DbsetOrder(3)
DbSelectArea("SC6")
DbsetOrder(1)

Processa( {|| FSelecta() },STR0043+cNome,STR0044) //"Selec.Pedidos de "###"Aguarde..."

If Len(aCols) > 0
	nD082 := .t.
	While nD082
		nD082 := .f.
		@ 100,100 TO 495,810 DIALOG DCALR082 TITLE STR0045+cNome //"Pedidos.:"
		@ 005,005 TO 180,350 MultiLine modify Delete
		@ 180,010 BUTTON STR0046        SIZE 100,20 ACTION LPosicao() //"_Posicao"
		@ 180,130 BUTTON STR0047       SIZE 100,20 ACTION F1_Imprimir() //"_Imprimir"
		@ 180,250 BUTTON STR0033        SIZE 100,20 ACTION Close(DCALR082) //"_Retorna"
		ACTIVATE DIALOG DCALR082 CENTERED
		
	EndDO
Else
	MsgBox(Substr(cUsuario,7,15) +STR0048,STR0049,"INFO") //",Este cliente nao tem pedidos , ok!"###"Informando......."
End
aCols   := aClone( aCliente)
aHeader := aClone( aHNome )
Return

Static Function FSelecta()
DbSelectArea("SC5")
DbSetOrder(5)
ProcRegua(RecCount() )
DbSeek( xFilial("SC5") + cCliente + cLoja ,.t.)
While !eof() .and. C5_Cliente + C5_LOJACLI == cCliente + cLoja
	IncProc()
	If Empty(Sc5->C5_LiberOk) .or. Mv_par04 == 2
		DbSelectArea("SC6")
		DbSeek( xFilial("SC6") + Sc5->c5_Num)
		cPedido := Sc5->C5_Num
		While !eof() .and. C6_Num == Sc5->C5_Num
			nPedido := C6_Num + c6_Item
			nPreco  := C6_PrcVen
			nProduto:= Left(C6_Produto,tamp)
			Entreg  := DtFim := C6_Entreg
			Saldo   := Quant := 0
			cDatFat := 0
			_plano  := 0
			_pedido := 0
			_item   := 0
			While !Eof() .and. nPedido == C6_Num + c6_Item
				Quant := Quant + Sc6->c6_QtdVen
				Saldo := Saldo + ( Sc6->C6_QtdVen - Sc6->C6_QtdEnt - Sc6->C6_QtdEmp)
				cDatFat := c6_DatFat
				cNota   := c6_Nota
				cSerie  := c6_Serie
				_pedido := c6_num
				_item   := c6_item
				_plano  := ""
				
				cSql := " SELECT SC2.C2_PLANO FROM "  + RetSQLName("SC2") + " SC2 "
				cSql += " WHERE SC2.C2_FILIAL= '" + XFILIAL("SC2") + "' "
				cSql += " AND SC2.C2_PEDIDO = '" + _pedido + "' "
				cSql += " AND SC2.C2_ITEMPV = '" + _item + "' "
				cSql += " AND SC2.C2_SEQUEN = '001' "
				cSql += " AND D_E_L_E_T_ = '' "
				
				TCQUERY cSql NEW ALIAS "PED"
				DbSelectArea("PED")
				DbGoTop()
				_plano := PED->C2_PLANO
				PED->(DbCloseArea())
				DbSelectArea("SC6")
				DbSkip()
			End
			DbSelectArea("LAI")
			DbSeek( xFilial("LAI") + nPedido)
			While !eof() .and. LAI_Num + LAI_Item == nPedido
				DtFim := LAI_Data
				DbSkip()
			End
			
			aAdd( aCols,{ cPedido , Subst(nPedido,7,2), nProduto, Quant, nPreco, Saldo, Entreg, _plano, cDatfat, cNota + "/" + cSerie, IIf( Entreg < Dtfim , .t., .f.) } )
			cPedido := Space(6)
			DbSelectArea("SC6")
		End
		DbSelectArea("SC5")
	End
	DbSkip()
EndDo


Return

Static Function LPosicao()
Local nn
nD082 := .t.
Close( DCALR082 )
aCaux := aClone( aCols )
nAux  := n
nCont := .t.
cProduto := aCols [ n , 3 ]
aPosic := {}

aCTaman:= {}      //.. Codigo do Tamanho
aCCores:= {}      //.. Codigo das Cores
aDCores:= {}      //.. Descricao das cores
aCOpera:= {}      //.. Codigo das Operacoes
aDOpera:= {}      //.. Descricao das Operacoes

aCols  := {}
aHeader:= {}
aGrade := {}
aQuant := {}

//... Busca da Tabela da Referencia para descricao das Cores
DbSelectArea("SB4")
DbSeek( xFilial("SB4") + cProduto )
cTabCor := Iif( Found() , B4_Linha , "18")
cTabTam := Iif( Found() , B4_Coluna , "18")

DbSelectArea("SX5")
DbSeek( xFilial("SX5") + cTabCor )
While !eof() .and. x5_tabela == cTabCor
	DbSelectArea("SB1")
	DbSeek( xFilial("SB1") + cproduto + Left (Sx5->X5_Chave,TamL ))
	If Found()
		aAdd( aCCores , Left(Sx5->X5_Chave,TamL) )
		aAdd( aDCores , Left(sx5->X5_Descri,15 ) )
	End
	DbSelectArea("SX5")
	DbSkip()
End

DbSelectArea("SX5")
DbSeek( xFilial("SX5") + cTabTam )
While !eof() .and. x5_tabela == cTabTam
	aAdd( aCTaman , Left(X5_Chave,TamC) )
	DbSkip()
End

aAdd( aCOpera , "99" )
aAdd( aDOpera , STR0050 ) //"Nao Programado"
aAdd( aCOpera , "  " )
aAdd( aDOpera , STR0051) //"Programdo     "
DbSelectArea("SG2")
DbSeek( xFilial("SG2") + cProduto )
While !eof() .and. Left(G2_Produto,TamP ) == cProduto
	aAdd( aCOpera , G2_Operac )
	aAdd( aDOpera , Left(G2_Descri,15 ) )
	DbSkip()
End
aAdd( aheader ,{ STR0052  ,"QQQQ","",15,0,".f."," ","C", "XXX"} ) //"Fases"
aAdd( aheader ,{ STR0053  ,"QQQQ","",15,0,".f."," ","C", "XXX"} ) //"Cores"
For nn := 1 to Len(aCTaman)
	aAdd( aheader ,{ aCTaman[nn] ,"QQQQ","@e 9999",TamC,0,".f."," ","N", "XXX"} )
Next
For nn := Len(aCTaman)+1 to 50
	aAdd( aheader ,{ Replicate("*",Tamc) ,"QQQQ","@e 9999",TamC,0,".f."," ","N", "XXX"} )
Next

Processa( {|| F1_Posicao() },STR0054,STR0055 ) //"Buscando a posicao do pedido"###"Aguarde"

aSort ( aQuant )
cGrade := Space( 2 + TamL )
cOpera := "**"
For nn := 1 to Len( aQuant )
	If Left( aQuant[ nn ]  ,2 ) <> cOpera
		cOpera := Left( aQuant[nn] ,2 )
		nOpera := ascan( aCOpera , cOpera )
		dOpera := aDOpera [ nOpera ]
	End
	If Left( aQuant[nn] ,2+TamL ) <> cGrade
		cCores := Substr( aQuant[nn] ,3 , TamL )
		nCores := ascan( aCCores , cCores )
		dCores := aDCores[ nCores ]
		cGrade := Left( aQuant[nn] , 2 +TamL )
		
		aAdd( aCols ,{ dOpera , dCores , 0,0,0,0,0,0,0,0,0,0,;
		0,0,0,0,0,0,0,0,0,0,;
		0,0,0,0,0,0,0,0,0,0,;
		0,0,0,0,0,0,0,0,0,0,;
		0,0,0,0,0,0,0,0,0,0,.t.})
		nCol := Len( aCols )
		dOpera := Space(15 )
	End
	
	nTaman := ascan( aCtaman , Substr( aQuant[nn] , 3+TamL , TamC ) )
	aCols [ nCol , nTaman + 2 ] := aCols [ nCol , nTaman + 2 ] + Val( Substr( aQuant[nn] , 3+TamL+TamC ) )
Next

If Len(aCols) > 0
	@ 100,010 TO 530,800 DIALOG DCALR083 TITLE STR0056 //"Posicao dos Pedidos na Producao"
	@ 01,010 BITMAP SIZE 75,45 FILE STR0057 //"CALCADOS.BMP"
	@ 050,010 TO 180,400 MultiLine Modify Delete
	@ 185,010 BUTTON STR0047       SIZE 100,20 ACTION F2_Imprimir() //"_Imprimir"
	@ 185,130 BUTTON STR0033        SIZE 100,20 ACTION Close(DCALR083) //"_Retorna"
	ACTIVATE DIALOG DCALR083 CENTERED
Else
	MsgBox(Substr(CUsuario,7,13) +STR0058,STR0059,"INFO") //",Nenhum registro deste pedido esta em producao"###"Informacao"
End
aCols := aCLone( aCAux )
aheader := aClone( aHPedido )
n  := nAux
Return


Static Function F1_Posicao()

nn := nAux
While .t.
	If !Empty(aCaux[ nn ,1 ] )
		cPedido := aCaux[ nn ,1]
		Exit
	End
	nn := nn - 1
EndDo

DbSelectArea("LAF")
DbSetOrder(1)
DbSelectArea("LAH")
DbSetOrder(2)
DbSelectArea("SC2")

ProcRegua( RecCount() )

DbSetOrder(7)
DbSeek( xFilial("SC2") + cPedido + aCaux[nAux,2] )
While !Eof() .and. C2_Num == cPedido .and. C2_ItemPv == aCaux[nAux,2]
	cCores := Substr(Sc2->C2_Produto,Tamp+1,TamL)
	cTaman := Substr(Sc2->C2_Produto,Tamp+TamL+1,TamC)
	IncProc()
	
	DbSelectArea("LAH")
	If DbSeek( xFilial("LAH") + Sc2->C2_Num + Sc2->C2_Item + Sc2->C2_Sequen)
		While !Eof() .and. LAH_Op ==  Sc2->C2_Num + Sc2->C2_Item + Sc2->C2_Sequen
			DbSelectArea("LAF")
			DbSeek( xFilial("LAF") + LAH->LAH_Lote + LAH->LAH_Talao )
			cOpera  := "  "
			While !eof() .and. LAF_Lote == LAH->LAH_Lote .and. LAF_Talao == LAH->LAH_Talao
				If !Empty(LAF_Inicio)
					cOpera := LAF_Oper
				End
				Dbskip()
			EndDo
			
			cGrade := cOpera + cCores + cTaman
			
			nGrade := Ascan( aGrade , cGrade )
			If nGrade == 0
				aAdd( aGrade ,cGrade  )
				aAdd( aQuant , cGrade + Str(LAH->LAH_Quant,9,2) )
			Else
				cQuant := Val (Substr( aQuant[ nGrade]  , TamC+TamL+3 ) )
				cQuant := cQuant + LAH->LAH_Quant
				aQuant[ nGrade ] := Left( aQuant[ nGrade ],TamC+TamL+2 )  + Str( cQuant , 9,2 )
			End
			
			DbSelectArea("LAH")
			DbSkip()
		EndDo
	Else
		cGrade := "99" + cCores + cTaman
		nGrade := Ascan( aGrade , cGrade )
		If nGrade == 0
			aAdd( aGrade ,cGrade  )
			aAdd( aQuant , cGrade + Str(Sc2->C2_Quant,9,2) )
		Else
			cQuant := Val (Substr( aQuant[ nGrade]  , TamC+TamL+3 ) )
			cQuant := cQuant + Sc2->C2_Quant
			aQuant[ nGrade ] := Left( aQuant[ nGrade ],TamC+TamL+2 )  + Str( cQuant , 9,2 )
		End
	End
	DbSelectArea("SC2")
	DbSkip()
EndDo

Return

Static Function F1_Imprimir()

Titulo:= STR0060 //"Posicao dos Pedidos"
Tamanho:="P"
cDesc1:=OemToAnsi(STR0061) //"Emiss†o da Posicao dos Pedidos sintetico"
Cdesc2:=OemToAnsi("")
Cdesc3:=OemToAnsi("")
aReturn:={"Zebrado",1,STR0062,2,2,1,"",1 } //"Administracao"
aLinha:={ }
NomeProg:="CALR08"
cstring:="LAF"
li:=99
wnrel:="CALR08"


wnrel:=SetPrint(cstring,wnrel,"",titulo,cdesc1,cdesc2,cdesc3,.T.)

If nLastKey == 27
	Return(NIL)        
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return(NIL)        
Endif
Cabec1      :=STR0063 //"Pedido/It Referencia    Quantidade         Preco  Data de Entrega   Dias da"
Cabec2      :="                      Pedida Entregue            Prevista  Alocada  Entrega"
*999999/It 99999999999   9999     9999 999,999.99 99/99/99 99/99/99    9999
*0123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789
*          1          2         3         4         5         6         7         8         9         a         b         c         d
m_pag := 0
Processa( {|| P1_Imprimir() },STR0064,STR0065 ) //"Imprimindo a Posicao dos Pedidos "###"Aguarde....."

Roda(0,"","M")
Set Filter To
If aReturn[5] == 1
	Set Printer To
	Commit
	ourspool(wnrel) //Chamada do Spool de Impressao
Endif
MS_FLUSH() //Libera fila de relatorios em spool
Return

Static Function P1_Imprimir()
Local nn

ProcRegua( Len(aCols) )

For nn := 1 To Len( aCols)
	IncProc()
	If LI > 60
		Li := Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,18) +1 //Impressao do cabecalho
	End
	Li := Li + 1
	@ li ,  0 PSay aCols[nn,1] +"/" + aCols[nn,2] + Space(1) + aCols[nn,3]
	@ li , 24 Psay TransForm(aCols[nn,4],"9999") + Space(5) +Transform(aCols[nn,6],"9999") +;
	Space(1) + Transform(aCols[nn,5],"@e 999,999.99 ") +;
	TransForm(aCols[nn,7],"@e") + Space(1) +;
	TransForm(aCols[nn,8],"@e") + Space(1) +;
	TransForm(aCols[nn,7] - aCols[nn,8],"9999")
	
Next
return


Static Function F2_Imprimir()

//nTaman := Len(aTaman)
//If nTaman <= 10
Tamanho := "P"
//ElseIf nTaman <= 20
//   Tamanho := "M"
//Else
//   Tamanho := "G"
//End

Titulo:= STR0066 //"Producao dos Pedidos"
cDesc1:=OemToAnsi(STR0067) //"Emiss†o da Posicao dos Pedidos em Producao analitico"
Cdesc2:=OemToAnsi("")
Cdesc3:=OemToAnsi("")
aReturn:={"Zebrado",1,STR0062,2,2,1,"",1 } //"Administracao"
aLinha:={ }
NomeProg:="CALR08"
cstring:="LAF"
li:=99
wnrel:="CALR08"


wnrel:=SetPrint(cstring,wnrel,"",titulo,cdesc1,cdesc2,cdesc3,.T.)

If nLastKey == 27
	Return(NIL)        
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return(NIL)        
Endif
Cabec1      :=STR0068 //"Fases           Cores          Tamanhos"
Cabec2      :="                               "
*999999999999999 999999999999999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999
*0123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789
*          1          2         3         4         5         6         7         8         9         a         b         c         d
//For nn := 1 to nTaman
//    Cabec2 := Cabec2 + Space(5 - TamL) + aTaman[nn]
//Next

m_pag := 0
Processa( {|| P2_Imprimir() },STR0064,STR0065 ) //"Imprimindo a Posicao dos Pedidos "###"Aguarde....."

Roda(0,"",Tamanho)

Set Filter To
if aReturn[5] == 1
	Set Printer To
	Commit
	ourspool(wnrel) //Chamada do Spool de Impressao
Endif
MS_FLUSH() //Libera fila de relatorios em spool
Return

Static Function P2_Imprimir()
Local nl, nn

ProcRegua( Len(aCols) )

For nn := 1 To Len( aCols)
	IncProc()
	If LI > 60
		Li := Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,18) +1 //Impressao do cabecalho
	End
	Li := Li + 1
	@ li ,  0 PSay aCols[nn,1] +" " + aCols[nn,2]
	For nl := 1 to nTaman
		@ li , (27+nl*5)  Psay TransForm(aCols[nn,Nl+2],"9999")
	Next
Next
Return
// ษออออออออหออออออออป
// บ Versao บ 29     บ
// ศออออออออสออออออออผ
#Include "PROTHEUS.CH"
#Include "OFIOC470.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ OFIOC470 บ Autor ณ Andre Luis Almeida บ Data ณ  28/06/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Consulta de Pecas (Balcao/Oficina)                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Balcao / Oficina                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function OFIOC470()
Local   aObjects     := {} , aInfo := {}, aPos := {}
Local   aSizeHalf    := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local   aFilAtu      := FWArrFilAtu()
Local   oTecData     := TecData():New()
Private cPrefBAL     := Alltrim(GetNewPar("MV_PREFBAL","BAL")) // Prefixo de Origem ( F2_PREFORI )
Private cPrefOFI     := Alltrim(GetNewPar("MV_PREFOFI","OFI")) // Prefixo de Origem ( F2_PREFORI )
Private aPMVDataSai  := {} // Prazo Medio de venda
Private aPMVDataEnt  := {} // Prazo Medio de venda
Private nPilha       := 0
Private cCadastro    := STR0001 // Consulta de Pecas ( Balcao + Oficina )
Private aNewBotA     := {{"FILTRO" ,{|| FS_FILTRO(.t.,".t.") },STR0023},{"ANALITICO",{|| FS_TPTT() },STR0049},{"BMPGROUP",{|| FS_VENDED() },STR0050},{"GRAF2D",{|| FS_GRAFIC() },STR0051}} // Filtro Alterar / Oficina - Tipo de Publico / Tipo de Tempo / Ranking Vendedor / Graficos
Private aNewBotV1    := {{"FILTRO" ,{|| FS_FILTRO(.f.,".f.") },STR0023},{"ANALITICO",{|| FS_TPTT() },STR0049},{"BMPGROUP",{|| FS_VENDED() },STR0050},{"GRAF2D",{|| FS_GRAFIC() },STR0051}} // Filtro Visualizar / Oficina - Tipo de Publico / Tipo de Tempo / Ranking Vendedor / Graficos
Private aNewBotV2    := {{"FILTRO" ,{|| FS_FILTRO(.f.,".f.") },STR0023},{"ANALITICO",{|| FS_TPTT() },STR0049},{"BMPGROUP",{|| FS_VENDED() },STR0050}} // Filtro Visualizar / Oficina - Tipo de Publico / Tipo de Tempo / Ranking Vendedor
Private aNewBotV3    := {{"FILTRO" ,{|| FS_FILTRO(.f.,".f.") },STR0023}} // Filtro Visualizar 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ LISTBOX - Vetores                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private aVetFilT := {} // Filiais - Total
Private aVetFilB := {} // Filiais - Balcao
Private aVetFilO := {} // Filiais - Oficina

Private aVetDiaT := {} // Dias - Total
Private aVetDiaB := {} // Dias - Balcao
Private aVetDiaO := {} // Dias - Oficina

Private aVetVenT := {} // Vendedores - Total
Private aVetVenB := {} // Vendedores - Balcao
Private aVetVenO := {} // Vendedores - Oficina

Private aVetMarT := {} // Marcas - Total
Private aVetMarB := {} // Marcas - Balcao
Private aVetMarO := {} // Marcas - Oficina

Private aVetGrpT := {} // Grupos - Total
Private aVetGrpB := {} // Grupos - Balcao
Private aVetGrpO := {} // Grupos - Oficina

Private aVetIteT := {} // Itens - Total
Private aVetIteB := {} // Itens - Balcao
Private aVetIteO := {} // Itens - Oficina

Private aVetAnaB := {} // Analitico - Balcao (Orcamento)
Private aVetAnaO := {} // Analitico - Oficina (Ordem de Servico)

Private aVetTPTT := {} // Oficina - ( Tipo de Publico / Tipo de Tempo )
Private aVetVEND := {} // Ranking Vendedores

/////////////////////////
// Colunas dos Vetores //
/////////////////////////
// 01 - Tipo ( Filial / Dia / Grupo / Item / Orcamento/OS / TipoPublico/TipoTempo )
// 02 - Descricao
// 03 - Vlr Venda
// 04 - Vlr Produtos
// 05 - ICMS D/C
// 06 - ICMS ST
// 07 - PIS
// 08 - Cofins
// 09 - Ressarc ICMS ST
// 10 - Ressarc ICMS OP
// 11 - Desconto
// 12 - Frete + Desp
// 13 - Vlr Liquido
// 14 - Custo
// 15 - Lucro Bruto

Private aNFsDev  := {} // Notas Fiscais que serao pesquisadas as devolucoes respectivas

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ FILTRO - Parametros                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private aFiltro  := {}
aAdd(aFiltro,( ( dDataBase - day(dDataBase) ) + 1 ))   // 01 - Data Inical
aAdd(aFiltro, dDataBase )                              // 02 - Data Final
aAdd(aFiltro, space(TamSx3("VAM_REGIAO")[1]) )         // 03 - Regiao Cliente
aAdd(aFiltro, space(TamSx3("A1_PESSOA")[1]) )          // 04 - Pessoa
aAdd(aFiltro, space(TamSx3("A1_TIPO")[1]) )            // 05 - Tipo
aAdd(aFiltro, space(TamSx3("A1_TIPOCLI")[1]) )         // 06 - Tipo Cliente
aAdd(aFiltro, space(TamSx3("VZN_TIPO")[1]) )           // 07 - Tipo de Negocio Cliente
aAdd(aFiltro, space(TamSx3("A1_COD")[1]) )             // 08 - Codigo Cliente
aAdd(aFiltro, space(TamSx3("A1_LOJA")[1]) )            // 09 - Loja Cliente
aAdd(aFiltro, space(255) )           // 10 - Grupo do Item
aAdd(aFiltro, space(TamSx3("B1_CODITE")[1]) )          // 11 - Codigo do Item

If(oTecData:VeOutrosVendedores())
	aAdd(aFiltro, space(TamSx3("F2_VEND1")[1]) )         // 12 - Vendedor
Else
	aAdd(aFiltro, oTecData:cCodVendedor)
EndIf


aAdd(aFiltro, STR0020 )                                // 13 - Devolucoes - nao considerar
aAdd(aFiltro, "" )                                     // 14 - Filial
aAdd(aFiltro, "T" )                                    // 15 - Total/Balcao/Oficina
aAdd(aFiltro, "" )                                     // 16 - Vendedor
aAdd(aFiltro, "" )                                     // 17 - Marca
aAdd(aFiltro, "" )                                     // 18 - Dia
aAdd(aFiltro, "" )                                     // 19 - Grupo
aAdd(aFiltro, "" )                                     // 20 - Item
aAdd(aFiltro, "FIL" )                                  // 21 - Tela Atual

If(oTecData:VeOutrasFiliais())
	aAdd(aFiltro, space(100) )                           // 22 - Filiais desejadas ( contido )
Else
	aAdd(aFiltro, xFilial('SD2') )                       // 22 - Filiais desejadas ( contido )
EndIf

aAdd(aFiltro, 0)   // 23 - % de despesas variaveis de pe็as
aAdd(aFiltro, 'N') // 24 - calcularแ PMV - Lento


Private aSM0 := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. )

Private cFiltGrupo := ""

aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Total
aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Balcao
aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Oficina

aPos := MsObjSize( aInfo, aObjects )

If FS_FILTRO(.f.,".t.") // Levantar Pecas por Filiais

	DEFINE MSDIALOG oConPecFil FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE (cCadastro+" - "+STR0002) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS // Filiais
	oConPecFil:lEscClose := .F.
	////////////////////////////////
	// TOTAL ( BALCAO + OFICINA ) //
	////////////////////////////////
	@ aPos[1,1],aPos[1,2] LISTBOX oLbFilT FIELDS HEADER STR0032,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Filiais ( Balcao + Oficina )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[1,4]-2,aPos[1,3]-aPos[1,1]-3 OF oConPecFil PIXEL ON ;
	DBLCLICK FS_VNDE(aVetFilT[oLbFilT:nAt,01],"T",oLbFilT:nAt,Alltrim(aVetFilT[oLbFilT:nAt,01])+IIf(!Empty(aVetFilT[oLbFilT:nAt,02])," - "+Alltrim(aVetFilT[oLbFilT:nAt,02]),""))
	oLbFilT:SetArray(aVetFilT)
	oLbFilT:bLine := { || { IIf(oLbFilT:nAt<>1,space(5),"")+Alltrim(aVetFilT[oLbFilT:nAt,01])+IIf(!Empty(aVetFilT[oLbFilT:nAt,02])," - "+aVetFilT[oLbFilT:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetFilT[oLbFilT:nAt,03]/aVetFilT[1,03])*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetFilT[oLbFilT:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetFilT[oLbFilT:nAt]) - OC47DespCompra(aVetFilT[oLbFilT:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetFilT[oLbFilT:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetFilT[oLbFilT:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetFilT[oLbFilT:nAt],"FatLiq"), OC47DespCompra(aVetFilT[oLbFilT:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetFilT[oLbFilT:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( 'Todos', aVetFilT, oLbFilT:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetFilT[oLbFilT:nAt]), "@E 9999.99") + "%")	}}
	////////////////////////////////
	// BALCAO                     //
	////////////////////////////////
	@ aPos[2,1],aPos[2,2] LISTBOX oLbFilB FIELDS HEADER STR0033,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Filiais ( Balcao )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[2,4]-2,aPos[2,3]-aPos[2,1]-3 OF oConPecFil PIXEL ON ;
	DBLCLICK FS_VNDE(aVetFilB[oLbFilB:nAt,01],"B",oLbFilB:nAt,Alltrim(aVetFilB[oLbFilB:nAt,01])+IIf(!Empty(aVetFilB[oLbFilB:nAt,02])," - "+Alltrim(aVetFilB[oLbFilB:nAt,02]),""))
	oLbFilB:SetArray(aVetFilB)
	oLbFilB:bLine := { || { IIf(oLbFilB:nAt<>1,space(5),"")+Alltrim(aVetFilB[oLbFilB:nAt,01])+IIf(!Empty(aVetFilB[oLbFilB:nAt,02])," - "+aVetFilB[oLbFilB:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetFilB[oLbFilB:nAt,03]/IIf(oLbFilB:nAt==1,aVetFilT[1,03],aVetFilB[1,03]))*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetFilB[oLbFilB:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetFilB[oLbFilB:nAt]) - OC47DespCompra(aVetFilB[oLbFilB:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetFilB[oLbFilB:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetFilB[oLbFilB:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetFilB[oLbFilB:nAt],"FatLiq"), OC47DespCompra(aVetFilB[oLbFilB:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetFilB[oLbFilB:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( cPrefBAL, aVetFilB, oLbFilB:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetFilB[oLbFilB:nAt]), "@E 9999.99") + "%");
	}}
	////////////////////////////////
	// OFICINA                    //
	////////////////////////////////
	@ aPos[3,1],aPos[3,2] LISTBOX oLbFilO FIELDS HEADER STR0034,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Filiais ( Oficina )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[3,4]-2,aPos[3,3]-aPos[3,1]-3 OF oConPecFil PIXEL ON ;
	DBLCLICK FS_VNDE(aVetFilO[oLbFilO:nAt,01],"O",oLbFilO:nAt,Alltrim(aVetFilO[oLbFilO:nAt,01])+IIf(!Empty(aVetFilO[oLbFilO:nAt,02])," - "+Alltrim(aVetFilO[oLbFilO:nAt,02]),""))
	oLbFilO:SetArray(aVetFilO)
	oLbFilO:bLine := { || { IIf(oLbFilO:nAt<>1,space(5),"")+Alltrim(aVetFilO[oLbFilO:nAt,01])+IIf(!Empty(aVetFilO[oLbFilO:nAt,02])," - "+aVetFilO[oLbFilO:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetFilO[oLbFilO:nAt,03]/IIf(oLbFilO:nAt==1,aVetFilT[1,03],aVetFilO[1,03]))*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetFilO[oLbFilO:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetFilO[oLbFilO:nAt]) - OC47DespCompra(aVetFilO[oLbFilO:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetFilO[oLbFilO:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetFilO[oLbFilO:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetFilO[oLbFilO:nAt],"FatLiq") , OC47DespCompra(aVetFilO[oLbFilO:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetFilO[oLbFilO:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( cPrefOFI, aVetFilO, oLbFilO:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetFilO[oLbFilO:nAt]), "@E 9999.99") + "%");
	}}
	ACTIVATE MSDIALOG oConPecFil ON INIT EnchoiceBar(oConPecFil,{ || oConPecFil:End() }, { || oConPecFil:End() },,aNewBotA)
	OC47RetPilha()
EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑอออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑ Function  OC47Pmv      Autor ณ Vinicius Gati      บ Data ณ  31/07/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑ Descricao ณ Calcula o PMV e retorna o valor                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OC47Pmv(cGrid, aData, nAt)
	Local oFiltro    := Nil
	Local oPMV       := Nil
	Local aFiltros   := Nil
	Local cFiltroEst := Nil

	If aFiltro[24] == STR0069
		// As notas que estใo nos arrays jแ foram filtradas na pr๓pria tela
		oPMV       := Mil_PMV():New(aPMVDataEnt[nPilha], aPMVDataSai[nPilha])
		aFiltros   := {}
		// Filtro realizado no estagio, primeira coluna do grid, sera usada
		//   pra filtrar as notas e calcular o PMV
		cFiltroEst := aData[nAt, 01]
		
		If nAt == 1 .AND. !Empty(aData[nAt, 01])
			AADD(aFiltros, {'Quebra', 'Todos'})
		ElseIf !Empty( cFiltroEst )
			AADD(aFiltros, {'Quebra', cFiltroEst})
		EndIf

		If cGrid == 'Balcao'
			AADD(aFiltros, {'F2_PREFORI', cPrefBAL})
		ElseIf cGrid == 'Oficina'
			AADD(aFiltros, {'F2_PREFORI', cPrefOFI})
		Else
			AADD(aFiltros, {'F2_PREFORI', 'Todos'})
		EndIf

		oFiltro := Mil_DataContainer():New(aFiltros)
		nPMV    := oPMV:Calcular(oFiltro)
	Else
		Return " - "
	EndIf
Return FG_AlinVlrs(Transform(nPMV,"@E 99.99"))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ ออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑ Function  OC47PcDspVar Autor ณ Vinicius Gati      บ Data ณ  31/07/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑ Descricao ณ Percentual de despesa variavel de pe็as                    บฑฑ
ฑฑ descrita na INT do CI 002688                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OC47PcDspVar(nLucro, nDespesa, nPercDespesa)
	Local nRet := 0.0
	nDespesa   := iif( nDespesa < 0, nDespesa*(-1), nDespesa ) // Inverte-se o sinal quando negativo, pois o valor do percentual de despesa sempre ้ positiva, pois abate do resultado.
	nRet       := ( nLucro - nDespesa ) * (nPercDespesa/100.0)
	nRet       := iif(nRet < 0, nRet*(-1), nRet) // inverte-se o sinal caso negativo pois despesa ้ sempre despesa ou seja negativo.
Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ ออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑ Function  OC47ResFinal Autor ณ Vinicius Gati      บ Data ณ  31/07/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑ Descricao ณ Resultado final que consiste no valor da despesa variavel  บฑฑ
ฑฑ sendo removida do lucro bruto de venda das pe็as                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OC47ResFinal(aData, nPercDespesa)
	nLucroBruto  := OC47VlrLucro(aData) - OC47DespCompra(aData)
	nDespesasVar := OC47PcDspVar( OC47VlrLucro(aData,"FatLiq"), OC47DespCompra(aData), nPercDespesa )
Return nLucroBruto - nDespesasVar


// As fun็๕es a seguir foram feitas seguindo recomenda็ใo do Adriano(Maqnelson)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ ออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑ Function  OC47MrgLiq   Autor ณ Vinicius Gati      บ Data ณ  13/05/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑ Descricao ณ Calcula margem da venda liquida de acordo com Adriano      บฑฑ
ฑฑ Maqnelson                                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OC47MrgLiq(aRowData)
	Local nMargemLiq := OC47VlrLucro(aRowData) / OC47VlLiqVenda(aRowData) * 100
Return nMargemLiq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ ออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑ Function  OC47MrgBrut   Autor ณ Vinicius Gati      บ Data ณ  13/05/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑ Descricao ณ Calcula margem bruta de acordo com Adriano Maqnelson       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OC47MrgBrut(aRowData)
	Local nMargemLiq := OC47VlrLucro(aRowData) / aRowData[3] * 100
Return nMargemLiq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ ออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑ Function  OC47Impostos Autor ณ Vinicius Gati     บ Data ณ  13/05/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑ Descricao ณ Retorna a soma de todos os impostos da nota                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OC47Impostos(aRowData)
Return aRowData[05] + aRowData[06] + aRowData[07] + aRowData[08] // ICMS OP / ICMS ST / PIS / COFINS

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ ออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑ Function  OC47Custos  Autor ณ Vinicius Gati      บ Data ณ  13/05/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna a soma de todos os custos   da nota                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OC47Custos(aRowData)
Return aRowData[14] // D1_CUSTO1 E D2_CUSTO1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ ออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑ Function  OC47Ressar  Autor ณ Vinicius Gati      บ Data ณ  13/05/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna a soma de todos os ressarcimentos ou retornosda NF บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OC47Ressar(aRowData)
Return aRowData[09] + aRowData[10] // ICMS ST Ress / ICMS OP Ress

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑอออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑ Function : OC47VlLiqVenda  Autor: Vinicius Gati      Data:   13/05/14   บฑฑ
ฑฑออออออออออุออออออออออสอออออออฯออออออออออออออออออออสอออออออฯอออออออออออออนฑฑ
ฑฑ Descricao: Retorna o valor liquido da venda                            บฑฑ
ฑฑอออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OC47VlLiqVenda(aRowData)
	Local nVlrLiqVenda := (aRowData[03] - OC47Impostos(aRowData)) + OC47Ressar(aRowData) //03 - Vlr Venda
Return nVlrLiqVenda

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑอออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑ Function:  OC47VlrLucro   Autor: Vinicius Gati        Data: 13/05/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑ Descricao: Retorna o valor do Lucro                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OC47VlrLucro(aRowData,cFatLiq)
	Local nVlrLucro := 0
	Default cFatLiq := ""
	nVlrLucro := Iif(cFatLiq=="FatLiq",OC47VlLiqVenda(aRowData), OC47VlLiqVenda(aRowData) - OC47Custos(aRowData))
Return nVlrLucro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑอออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑ Function:  OC47DespCompra   Autor: Vinicius Gati     Data:   13/05/14 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑ Descricao: Retorna o valor do Frete + Despesas extras                  นฑฑ
ฑฑ  (despesas de compra)บฑฑ                                               นฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OC47DespCompra(aRowData)
Return aRowData[12]

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑอออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑ Function:  OC47PercResult   Autor: Vinicius Gati     Data:   30/03/15  นฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑ Percentual do resultado final                                          นฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OC47PercResult(aRowData)
Return ( ( OC47ResFinal(aRowData, aFiltro[23]) ) / aRowData[03] ) * 100

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_FILTRO บ Autor ณ Andre Luis Almeida บ Data ณ  28/06/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Filtra Pecas (Balcao/Oficina)                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_FILTRO(lRefresh,cModif)
Local oTecData := TecData():New()
Local lRet     := .F.
Local aRet     := {}
Local aParamBox:= {}
Local aPPESSOA := X3CBOXAVET("A1_PESSOA","1")
Local aPTIPO   := X3CBOXAVET("A1_TIPO","1")
Local aDevoluc := {STR0020,STR0021,STR0022} // nao considerar / do periodo / referente as Vendas
Local ni       := 0

AADD(aParamBox,{1,STR0007,aFiltro[01],"@D","","",cModif,50,.t.}) // Data Inicial
AADD(aParamBox,{1,STR0008,aFiltro[02],"@D","MV_PAR02>=MV_PAR01","",cModif,50,.t.}) // Data Final
AADD(aParamBox,{1,STR0009,aFiltro[03],"@!",'VAZIO() .or. FG_Seek("VCB","MV_PAR03",1,.f.)',"VCB",cModif,40,.f.}) // Regiao de Atuacao
If cModif == ".t." // Modifica a ParamBox
	AADD(aParamBox,{2,STR0010,aFiltro[04],aPPESSOA,70,"",.f.}) // Pessoa
	AADD(aParamBox,{2,STR0011,aFiltro[05],aPTIPO,70,"",.f.}) // Tipo
Else
	AADD(aParamBox,{1,STR0010,IIf(!Empty(aFiltro[04]),X3CBOXDESC("A1_PESSOA",aFiltro[04]),""),"","","",cModif,70,.f.}) // Pessoa
	AADD(aParamBox,{1,STR0011,IIf(!Empty(aFiltro[05]),X3CBOXDESC("A1_TIPO",aFiltro[05]),""),"","","",cModif,70,.f.}) // Tipo
EndIf
AADD(aParamBox,{1,STR0012,aFiltro[06],"@!",'VAZIO() .or. EXISTCPO("SX5","TC"+MV_PAR06)',"TC",cModif,20,.f.}) // Tipo Cliente
AADD(aParamBox,{1,STR0013,aFiltro[07],"@!",'VAZIO() .or. FG_Seek("VZN","MV_PAR07",1,.f.)',"VZN",cModif,40,.f.}) // Tipo de Necocio Cliente
AADD(aParamBox,{1,STR0014,aFiltro[08],"@!",'VAZIO() .or. FG_Seek("SA1","MV_PAR08",1,.f.)',"SA1",cModif,40,.f.}) // Codigo do Cliente
AADD(aParamBox,{1,STR0015,aFiltro[09],"@!",'',"",cModif,20,.f.}) // Loja do Cliente
AADD(aParamBox,{1,STR0016,aFiltro[10],"@!",'','',cModif,99,.f.}) // Grupo do Item
AADD(aParamBox,{1,STR0017,aFiltro[11],"@!",'VAZIO() .or. FG_POSSB1("MV_PAR11","SB1->B1_CODITE","MV_PAR10")',"SB1",cModif,70,.f.}) // Codigo do Item

cEnabled := If(oTecData:VeOutrosVendedores(), '.T.', '.F.')
AADD(aParamBox,{1,STR0018,aFiltro[12],"@!",'VAZIO() .or. FG_Seek("SA3","MV_PAR12",1,.f.)',"SA3",cEnabled,40,.f.}) // Vendedor

//Combo de devolu็๕es
If cModif == ".t." // Modifica a ParamBox
	AADD(aParamBox, {2, STR0019, aFiltro[13], aDevoluc, 70, "", .F., .T.})
Else
	AADD(aParamBox, {1,STR0019,aFiltro[13],"","","",cModif,70,.f.})
EndIf

cEnabled := If(oTecData:VeOutrasFiliais(), '.T.', '.F.')
AADD(aParamBox,{1,STR0002,aFiltro[22],"@!",'',"",cEnabled,110,.F.}) // Filiais


AADD(aParamBox,{1, STR0066,        0, "@E 99.99", "MV_PAR15 >= 0 .AND. MV_PAR15 < 100", , ".T.", 40, .F.})
AADD(aParamBox,{2, STR0068, STR0070, {STR0069, STR0070}, 30, '.T.', .F.}) // str69 = ~sim e str70 = ~nao
AADD(aParamBox,{1, STR0072, space(100), "@!", "", "", cModif, 99, .F.} ) // "Grupos Considerar"

// Ponto de entrada criado para travar a porcentagem de despesas
if ExistBlock("PEOC4701")
	aParamBox := ExecBlock("PEOC4701",.f.,.f., {aParamBox})
EndIf



If ParamBox(aParamBox,STR0023,@aRet,,,,,,,,.f.) // Filtro
	If cModif == ".t." // Modifica a ParamBox
		lRet    := .t.
		aFiltro := {}
		For ni := 1 to 13
			aAdd(aFiltro, aRet[ni] )  // 01 a 13
		Next
		aAdd(aFiltro, "" )          // 14 - Filial
		aAdd(aFiltro, "T" )         // 15 - Total/Balcao/Oficina
		aAdd(aFiltro, "" )          // 16 - Vendedor  
		aAdd(aFiltro, "" )          // 17 - Marca
		aAdd(aFiltro, "" )          // 18 - Dia
		aAdd(aFiltro, "" )          // 19 - Grupo
		aAdd(aFiltro, "" )          // 20 - Item
		aAdd(aFiltro, "FIL" )       // 21 - Tela Atual
		aAdd(aFiltro, aRet[14])     // 22 - Filiais
		aAdd(aFiltro, aRet[15])     // 23 - % desp variavel itens
		aAdd(aFiltro, aRet[16])     // 24 - Motra PMV ou nใo
		cFiltGrupo := ""
		if !Empty(aFiltro[10])
			cFiltGrupo := Alltrim(aFiltro[10])
			while AT("/",cFiltGrupo) > 0
				nChar := AT("/",cFiltGrupo)
				cFiltGrupo := Left(cFiltGrupo,nChar-1)+"','"+Subs(cFiltGrupo,nChar+1)
			enddo
			cFiltGrupo := "('"+cFiltGrupo+"')"
		endif
		FS_MONTAVET("FIL",STR0035)  // Monta Vetores das Filiais
	EndIf
EndIf
If lRefresh .AND. cModif == ".t."
	////////////////////////////////
	// TOTAL ( BALCAO + OFICINA ) //
	////////////////////////////////
	oLbFilT:SetArray(aVetFilT)
	oLbFilT:bLine := { || { IIf(oLbFilT:nAt<>1,space(5),"")+Alltrim(aVetFilT[oLbFilT:nAt,01])+IIf(!Empty(aVetFilT[oLbFilT:nAt,02])," - "+aVetFilT[oLbFilT:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetFilT[oLbFilT:nAt,03]/aVetFilT[1,03])*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetFilT[oLbFilT:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilT[oLbFilT:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetFilT[oLbFilT:nAt]) - OC47DespCompra(aVetFilT[oLbFilT:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetFilT[oLbFilT:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetFilT[oLbFilT:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetFilT[oLbFilT:nAt],"FatLiq"), OC47DespCompra(aVetFilT[oLbFilT:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetFilT[oLbFilT:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( 'Todos', aVetFilT, oLbFilT:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetFilT[oLbFilT:nAt]), "@E 9999.99") + "%");
	}}
	////////////////////////////////
	// BALCAO                     //
	////////////////////////////////
	oLbFilB:SetArray(aVetFilB)
	oLbFilB:bLine := { || { IIf(oLbFilB:nAt<>1,space(5),"")+Alltrim(aVetFilB[oLbFilB:nAt,01])+IIf(!Empty(aVetFilB[oLbFilB:nAt,02])," - "+aVetFilB[oLbFilB:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetFilB[oLbFilB:nAt,03]/IIf(oLbFilB:nAt==1,aVetFilT[1,03],aVetFilB[1,03]))*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetFilB[oLbFilB:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilB[oLbFilB:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetFilB[oLbFilB:nAt]) - OC47DespCompra(aVetFilB[oLbFilB:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetFilB[oLbFilB:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetFilB[oLbFilB:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetFilB[oLbFilB:nAt],"FatLiq"), OC47DespCompra(aVetFilB[oLbFilB:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetFilB[oLbFilB:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( cPrefBAL, aVetFilB, oLbFilB:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetFilB[oLbFilB:nAt]), "@E 9999.99") + "%");
	}}
	////////////////////////////////
	// OFICINA                    //
	////////////////////////////////
	oLbFilO:SetArray(aVetFilO)
	oLbFilO:bLine := { || { IIf(oLbFilO:nAt<>1,space(5),"")+Alltrim(aVetFilO[oLbFilO:nAt,01])+IIf(!Empty(aVetFilO[oLbFilO:nAt,02])," - "+aVetFilO[oLbFilO:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetFilO[oLbFilO:nAt,03]/IIf(oLbFilO:nAt==1,aVetFilT[1,03],aVetFilO[1,03]))*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetFilO[oLbFilO:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetFilO[oLbFilO:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetFilO[oLbFilO:nAt]) - OC47DespCompra(aVetFilO[oLbFilO:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetFilO[oLbFilO:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetFilO[oLbFilO:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetFilO[oLbFilO:nAt],"FatLiq"), OC47DespCompra(aVetFilO[oLbFilO:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetFilO[oLbFilO:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( cPrefOFI, aVetFilO, oLbFilO:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetFilO[oLbFilO:nAt]), "@E 9999.99") + "%");
	}}
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_MONTAVET บAutor ณ Andre Luis Almeida บ Dataณ  28/06/11  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Monta vetores (Filiais/Dias/)                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_MONTAVET(cTipo,cTitTotal)
Local nPos1    := 0
Local nPos2    := 0
Local cQuebra  := ""
Local cQuebra1 := ""
Local nSlvPos1 := 0
Local ni       := 0
Local ny       := 0
Local nDev     := 0
Local cDescri  := "" // Descricao

Local aAux     := {}
Local cQuery   := ""
Local nCont    := 0
Local cBkpFilAnt  := cFilAnt
Local cSQLAlias   := "SQLALIAS"
Local cSQLAlSD1   := "SQLALSD1"
//
Local cNamSD2     := RetSQLName("SD2")
Local cNamSF2     := RetSQLName("SF2")
Local cNamSD1     := RetSQLName("SD1")
Local cNamSF4     := RetSQLName("SF4")
Local cNamSB1     := RetSQLName("SB1")
Local cNamSBM     := RetSQLName("SBM")
Local cNamSA1     := RetSQLName("SA1")
Local cNamVAM     := RetSQLName("VAM")
Local cNamVZO     := RetSQLName("VZO")
Local cNamVS1     := RetSQLName("VS1")
Local cNamVOO     := RetSQLName("VOO")
Local cNamVOI     := RetSQLName("VOI")
Local cNamVE1     := RetSQLName("VE1")
//
Local cFilSD2     := ""
Local cFilSD1     := ""
Local cFilSF4     := ""
Local cFilSB1     := ""
Local cFilSBM     := ""
Local cFilSA1     := ""
Local cFilVAM     := ""
Local cFilVZO     := ""
Local cFilVS1     := ""
Local cFilVOO     := ""
Local cFilVOI     := ""
Local cFilSA3     := ""
Local cFilSE1     := ""
Local cFilSE2     := ""
Local cFilVE1     := ""
//
Local cEstEmp     := "" // Estado da Empresa/Filial
Local cEstResST := ""
Local cEstResOP := ""
//Local cGruVei     := PadR(AllTrim(GetMv("MV_GRUVEI")),TamSx3("B1_GRUPO")[1]," ") // Grupo do Veiculo
//Local cGruSrv     := PadR(AllTrim(GetMv("MV_GRUSRV")),TamSx3("B1_GRUPO")[1]," ") // Grupo do Veiculo
//
Private nVlr03    := 0
Private nVlr04    := 0
Private nVlr05    := 0
Private nVlr06    := 0
Private nVlr07    := 0
Private nVlr08    := 0
Private nVlr09    := 0
Private nVlr10    := 0
Private nVlr11    := 0
Private nVlr12    := 0
Private nVlr13    := 0
Private nVlr14    := 0
Private nVlr15    := 0
//

Default cTipo     := "FIL"
Default cTitTotal := STR0035 // Total Geral

nPilha += 1
AADD(aPMVDataSai, {})
AADD(aPMVDataEnt, {})


Do Case
	Case cTipo == "FIL" // Filiais
		aVetFilT := {}
		aVetFilB := {}
		aVetFilO := {}
		aAdd( aVetFilT , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		aAdd( aVetFilB , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		aAdd( aVetFilO , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
	Case cTipo == "VNDE" // Vendedores
		aVetVenT := {}
		aVetVenB := {}
		aVetVenO := {}
		aAdd( aVetVenT , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		aAdd( aVetVenB , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		aAdd( aVetVenO , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
	Case cTipo == "MARCA" // Marcas
		aVetMarT := {}
		aVetMarB := {}
		aVetMarO := {}
		aAdd( aVetMarT , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		aAdd( aVetMarB , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		aAdd( aVetMarO , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
	Case cTipo == "DIA" // Dias
		aVetDiaT := {}
		aVetDiaB := {}
		aVetDiaO := {}
		aAdd( aVetDiaT , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		aAdd( aVetDiaB , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		aAdd( aVetDiaO , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
	Case cTipo == "GRP" // Grupos
		aVetGrpT := {}
		aVetGrpB := {}
		aVetGrpO := {}
		aAdd( aVetGrpT , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		aAdd( aVetGrpB , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		aAdd( aVetGrpO , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
	Case cTipo == "ITE" // Itens
		aVetIteT := {}
		aVetIteB := {}
		aVetIteO := {}
		aAdd( aVetIteT , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		aAdd( aVetIteB , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		aAdd( aVetIteO , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
	Case cTipo == "ANA" // Analitico
		aVetAnaB := {}
		aVetAnaO := {}
		aAdd( aVetAnaB , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , "" , 0 } )
		aAdd( aVetAnaO , { cTitTotal , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , "" , 0 } )
	Case cTipo == "TPTT" // Oficina - Tipo de Publico / Tipo de Tempo
		aVetTPTT := {}
		aAdd( aVetTPTT , { cTitTotal , cTitTotal , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
	Case cTipo == "VEND" // Ranking Vendedores
		aVetVEND := {}
		aAdd( aVetVEND , { cTitTotal , "9" , 0 , "" } )
EndCase

For nCont := 1 to Len(aSM0)

	cFilAnt := aSM0[nCont]

	If !Empty(aFiltro[14]) .and. aFiltro[14]<>cFilAnt
			Loop
	EndIf
	//
	cFilSD2 := xFilial("SD2")
	If !Empty(aFiltro[22])
		If !( Alltrim(cFilSD2) $ aFiltro[22] ) // Filiais desejadas
			Loop
		EndIf
	EndIf

	aNFsDev := {} // Notas Fiscais que serao pesquisadas as devolucoes respectivas

	cFilSD1 := xFilial("SD1")
	cFilSF4 := xFilial("SF4")
	cFilSB1 := xFilial("SB1")
	cFilSBM := xFilial("SBM")
	cFilSA1 := xFilial("SA1")

	cFilSE1 := xFilial("SE1")
	cFilSE2 := xFilial("SE2")

	If !Empty(aFiltro[03])
		cFilVAM := xFilial("VAM")
	EndIf
	If !Empty(aFiltro[07])
		cFilVZO := xFilial("VZO")
	EndIf
	If cTipo == "ANA" // Analitico
		cFilVS1 := xFilial("VS1")
		cFilVOO := xFilial("VOO")
	ElseIf cTipo == "TPTT" // Tipo de Tempo
		cFilVOI := xFilial("VOI")
		cFilVOO := xFilial("VOO")
	ElseIf cTipo == "VEND" // Ranking Vendedor
		cFilSA3 := xFilial("SA3")
	ElseIf cTipo == "VNDE" // Vendedores
		cFilSA3 := xFilial("SA3")
	ElseIf cTipo == "MARCA" // MARCA
		cFilVE1 := xFilial("VE1")
	EndIf
	//
	cQuebra1 := ""
	//
 
	cEstEmp := GetMv("MV_ESTADO")  // Estado da Empresa/Filial
	If GetMv("MV_MIL0025",.T.,) // Verifica a existencia do parametro
	   cEstResST := GetMv("MV_MIL0025") // Estados com Ressarcimento ST
	Endif
	If GetMv("MV_MIL0042",.T.,) // Verifica a existencia do parametro
	   cEstResOP := GetMv("MV_MIL0042") // Estados com Ressarcimento OP
	Endif

	//
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ SQL VENDAS - SELECT ( Filiais / Dias / Grupos / Itens )     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	///////////////////
	// CAMPOS  SQL   //
	///////////////////
	cQuery := "SELECT SD2.D2_LOJA, SD2.D2_CLIENTE, SD2.D2_DOC, SD2.D2_SERIE, SD2.D2_FILIAL, SD2.D2_VALBRUT, SF4.F4_SITTRIB , SD2.D2_TOTAL , SD2.D2_COD , SD2.D2_QUANT , "
	cQuery += "SD2.D2_VALICM , SD2.D2_ICMSRET , SD2.D2_VALFRE , SD2.D2_DESPESA , SD2.D2_VALIMP6 , SD2.D2_VALIMP5 , "
	cQuery += "SD2.D2_DESCON , SD2.D2_CUSTO1 , SF2.F2_PREFORI , SF2.F2_EMISSAO , SA1.A1_EST "
	If aFiltro[13] == STR0022 // Devolucoes referente as Vendas no Periodo ( referente as Vendas )
		cQuery += ", SD2.D2_FILIAL , SD2.D2_DOC , SD2.D2_SERIE "
	EndIf
	Do Case
		Case cTipo == "FIL"
			If aFiltro[13] <> STR0022 // diferente de ( referente as Vendas )
				cQuery += ", SD2.D2_FILIAL "
			EndIf
		Case cTipo == "GRP" // Grupos
			cQuery += ", SD2.D2_GRUPO , SBM.BM_DESC "
		Case cTipo == "ITE" // Itens
			cQuery += ", SD2.D2_GRUPO , SB1.B1_CODITE , SB1.B1_DESC "
		Case cTipo == "ANA" // Analitico
			If aFiltro[13] <> STR0022 // diferente de ( referente as Vendas )
				cQuery += ", SD2.D2_FILIAL , SD2.D2_DOC , SD2.D2_SERIE , VS1.VS1_NUMORC , VOO.VOO_NUMOSV , VOO.VOO_TIPTEM "
			Else
				cQuery += ", VS1.VS1_NUMORC , VOO.VOO_NUMOSV , VOO.VOO_TIPTEM "
			EndIf
		Case cTipo == "TPTT" // Oficina - Tipo de Publico / Tipo de Tempo
			If aFiltro[13] <> STR0022 // diferente de ( referente as Vendas )
				cQuery += ", SD2.D2_FILIAL , SD2.D2_DOC , SD2.D2_SERIE , VOI.VOI_SITTPO , VOI.VOI_DESTTE , VOO.VOO_TIPTEM "
			Else
				cQuery += ", VOI.VOI_SITTPO , VOI.VOI_DESTTE , VOO.VOO_TIPTEM "
			EndIf
		Case cTipo == "VEND" // Ranking Vendedores
			cQuery += ", SF2.F2_VEND1 "
		Case cTipo == "VNDE" // Vendedores
			cQuery += ", SF2.F2_VEND1 "
		Case cTipo == "MARCA" // MARCAS
			cQuery += ", COALESCE(VE1.VE1_CODMAR,'-') AS VE1_CODMAR, VE1.VE1_DESMAR "
	EndCase
	///////////////////
	// FROM SD2      //
	///////////////////
	cQuery += "FROM "+cNamSD2+" SD2 "
	///////////////////
	// JOIN SF2      //
	///////////////////
	cQuery += "JOIN "+cNamSF2+" SF2 ON "
	cQuery += "( SF2.F2_FILIAL=SD2.D2_FILIAL AND SF2.F2_DOC=SD2.D2_DOC AND SF2.F2_SERIE=SD2.D2_SERIE AND "
	If cTipo == "TPTT" // Oficina - Tipo de Publico / Tipo de Tempo
		cQuery += "SF2.F2_PREFORI='"+cPrefOFI+"' AND "
	Else
		If aFiltro[15] == "T" // Todos (Balcao/Oficina)
			cQuery += "SF2.F2_PREFORI IN ('"+cPrefBAL+"','"+cPrefOFI+"') AND "
		ElseIf aFiltro[15] == "B" // Balcao
			cQuery += "SF2.F2_PREFORI='"+cPrefBAL+"' AND "
		ElseIf aFiltro[15] == "O" // Oficina
			cQuery += "SF2.F2_PREFORI='"+cPrefOFI+"' AND "
		EndIf
	EndIf
	If !Empty(aFiltro[12]) // Filtra Vendedor
		cQuery += "SF2.F2_VEND1='"+aFiltro[12]+"' AND "
	EndIf
	cQuery += "SF2.D_E_L_E_T_=' ' ) "
	///////////////////
	// JOIN SF4      //
	///////////////////
	cQuery += "JOIN "+cNamSF4+" SF4 ON ( "
	cQuery += "SF4.F4_FILIAL='"+cFilSF4+"' AND "
	cQuery += "SF4.F4_CODIGO=SD2.D2_TES AND SF4.F4_OPEMOV='05' AND SF4.D_E_L_E_T_=' ' ) " // F4_OPEMOV='05' -> Venda
	///////////////////
	// JOIN SBM      //
	///////////////////
	cQuery += "JOIN "+cNamSBM+" SBM ON ( "
	cQuery += "SBM.BM_FILIAL='"+cFilSBM+"' AND "
	cQuery += "SBM.BM_GRUPO=SD2.D2_GRUPO AND SBM.BM_TIPGRU NOT IN ('7','4') AND SBM.D_E_L_E_T_=' ' ) "
	///////////////////
	// JOIN SB1      //
	///////////////////
	cQuery += "JOIN "+cNamSB1+" SB1 ON ( "
	cQuery += "SB1.B1_FILIAL='"+cFilSB1+"' AND "
	cQuery += "SB1.B1_COD=SD2.D2_COD AND SB1.D_E_L_E_T_=' ' ) "
	///////////////////
	// JOIN SA1      //
	///////////////////
	cQuery += "JOIN "+cNamSA1+" SA1 ON ( "
	cQuery += "SA1.A1_FILIAL='"+cFilSA1+"' AND "
	cQuery += "SA1.A1_COD=SF2.F2_CLIENTE AND SA1.A1_LOJA=SF2.F2_LOJA AND "
	If !Empty(aFiltro[04]) // 04 - Pessoa
		cQuery += "SA1.A1_PESSOA='"+aFiltro[04]+"' AND "
	EndIf
	If !Empty(aFiltro[05]) // 05 - Tipo
		cQuery += "SA1.A1_TIPO='"+aFiltro[05]+"' AND "
	EndIf
	If !Empty(aFiltro[06]) // 06 - Tipo Cliente
		cQuery += "SA1.A1_TIPOCLI='"+aFiltro[06]+"' AND "
	EndIf
	cQuery += "SA1.D_E_L_E_T_=' ' ) "
	If !Empty(aFiltro[03]) // 03 - Regiao de Atuacao
		///////////////////
		// LEFT JOIN VAM //
		///////////////////
		cQuery += "LEFT JOIN "+cNamVAM+" VAM ON ( "
		cQuery += "VAM.VAM_FILIAL='"+cFilVAM+"' AND "
		cQuery += "VAM.VAM_IBGE=SA1.A1_IBGE AND VAM.VAM_REGIAO='"+aFiltro[03]+"' AND VAM.D_E_L_E_T_=' ' ) "
	EndIf
	/////////////////////////////////////
	// Filtro                          //
	// 07 - Tipo de Negocio do Cliente //
	/////////////////////////////////////
	If !Empty(aFiltro[07])
		///////////////////
		// JOIN VZO      //
		///////////////////
		cQuery += "JOIN "+cNamVZO+" VZO ON ( "
		cQuery += "VZO.VZO_FILIAL='"+cFilVZO+"' AND "
		cQuery += "VZO.VZO_CLIENT=SF2.F2_CLIENTE AND VZO.VZO_LOJA=SF2.F2_LOJA AND "
		cQuery += "VZO.VZO_TIPO='"+aFiltro[07]+"' AND VZO.D_E_L_E_T_=' ' )"
	EndIf
	If cTipo == "ANA" // Analitico
		///////////////////
		// LEFT JOIN VS1 //
		///////////////////
		cQuery += "LEFT JOIN "+cNamVS1+" VS1 ON ( "
		cQuery += "VS1.VS1_FILIAL='"+cFilVS1+"' AND "
		cQuery += "VS1.VS1_NUMNFI=SD2.D2_DOC AND VS1.VS1_SERNFI=SD2.D2_SERIE AND VS1.D_E_L_E_T_=' ' ) "
		///////////////////
		// LEFT JOIN VOO //
		///////////////////
		cQuery += "LEFT JOIN "+cNamVOO+" VOO ON ( "
		cQuery += "VOO.VOO_FILIAL='"+cFilVOO+"' AND "
		cQuery += "VOO.VOO_NUMNFI=SD2.D2_DOC AND VOO.VOO_SERNFI=SD2.D2_SERIE AND VOO.D_E_L_E_T_=' ' ) "
	EndIf
	If cTipo == "TPTT" // Oficina - Tipo de Publico / Tipo de Tempo
		///////////////////
		// LEFT JOIN VOO //
		///////////////////
		cQuery += "LEFT JOIN "+cNamVOO+" VOO ON ( "
		cQuery += "VOO.VOO_FILIAL='"+cFilVOO+"' AND "
		cQuery += "VOO.VOO_NUMNFI=SD2.D2_DOC AND VOO.VOO_SERNFI=SD2.D2_SERIE AND VOO.D_E_L_E_T_=' ' ) "
		///////////////////
		// LEFT JOIN VOI //
		///////////////////
		cQuery += "LEFT JOIN "+cNamVOI+" VOI ON ( "
		cQuery += "VOI.VOI_FILIAL='"+cFilVOI+"' AND "
		cQuery += "VOI.VOI_TIPTEM=VOO.VOO_TIPTEM AND VOI.D_E_L_E_T_=' ' ) "
	EndIf
		
	///////////////////
	// LEFT JOIN VE1 //
	///////////////////
	cQuery += "LEFT JOIN "+cNamVE1+" VE1 ON ( "
	cQuery += "VE1.VE1_FILIAL='"+cFilVE1+"' AND "
	cQuery += "VE1.VE1_CODMAR=SBM.BM_CODMAR AND VE1.D_E_L_E_T_=' ' ) "
		
	///////////////////
	// WHERE         //
	///////////////////
	cQuery += "WHERE "
	cQuery += "SD2.D2_FILIAL='"+cFilSD2+"' AND "
	If Empty(aFiltro[18]) // Todas os Dias do Periodo
		cQuery += "SD2.D2_EMISSAO>='"+dtos(aFiltro[01])+"' AND SD2.D2_EMISSAO<='"+dtos(aFiltro[02])+"' AND "
	Else // Dia selecionado
		cQuery += "SD2.D2_EMISSAO='"+dtos(ctod(aFiltro[18]))+"' AND "
	EndIf
	If !Empty(aFiltro[10]) // Grupo do Item do Filtro
		cQuery += "SD2.D2_GRUPO IN "+cFiltGrupo+" AND "
	Else
		If !Empty(aFiltro[19]) // Grupo do Item selecionado
			cQuery += "SD2.D2_GRUPO='"+aFiltro[19]+"' AND "
		EndIf
	EndIf
	If !Empty(aFiltro[11]) // Codigo do Item do Filtro
		cQuery += "SB1.B1_CODITE='"+aFiltro[11]+"' AND "
	Else
		If !Empty(aFiltro[20]) // Grupo + Codigo do Item selecionado
			cQuery += "SD2.D2_GRUPO='"+left(aFiltro[20],TamSx3("D2_GRUPO")[1])+"' AND "
			cQuery += "SB1.B1_CODITE='"+substr(aFiltro[20],(TamSx3("D2_GRUPO")[1]+1))+"' AND "
		EndIf
	EndIf
	If !Empty(aFiltro[08]) // Codigo do Cliente
		cQuery += "SD2.D2_CLIENTE='"+aFiltro[08]+"' AND "
	EndIf
	If !Empty(aFiltro[09]) // Loja do Cliente
		cQuery += "SD2.D2_LOJA='"+aFiltro[09]+"' AND "
	EndIf
	If !Empty(aFiltro[16]) // Vendedor
		cQuery += "SF2.F2_VEND1 = '"+aFiltro[16]+"' AND "
	EndIf	
	If !Empty(aFiltro[17]) // Marca
		If Alltrim(aFiltro[17]) == "-"
			cQuery += "VE1.VE1_CODMAR IS NULL AND "
		Else
			cQuery += "VE1.VE1_CODMAR = '"+aFiltro[17]+"' AND "
		EndIf
	EndIf      
	
	//Este ponto de entrada deverแ possibilitar a altera็ใo da clausula 'WHERE' no levantamento das vendas.	
	if ExistBlock("OFC470FIL")
		cQuery := ExecBlock("OFC470FIL",.f.,.f., {cQuery})
	EndIf
	
	cQuery += "SD2.D_E_L_E_T_=' ' ORDER BY "
	///////////////////
	// ORDER BY      //
	///////////////////
	Do Case
		Case cTipo == "FIL" // Filiais
			cQuery += "SD2.D2_FILIAL "
		Case cTipo == "DIA" // Dias
			cQuery += "SF2.F2_EMISSAO "
		Case cTipo == "GRP" // Grupos
			cQuery += "SD2.D2_GRUPO "
		Case cTipo == "ITE" // Itens
			cQuery += "SD2.D2_GRUPO , SB1.B1_CODITE "
		Case cTipo == "ANA" // Analitico
			cQuery += "SD2.D2_FILIAL , SD2.D2_DOC , SD2.D2_SERIE , SD2.D2_COD "
		Case cTipo == "TPTT" // Oficina - Tipo de Publico / Tipo de Tempo
			cQuery += "VOI.VOI_SITTPO , VOO.VOO_TIPTEM , SD2.D2_DOC , SD2.D2_SERIE , SD2.D2_COD , SD2.D2_FILIAL "
		Case cTipo == "VEND" // Ranking Vendedores
			cQuery += "SF2.F2_VEND1 "
		Case cTipo == "VNDE" // Vendedores
			cQuery += "SF2.F2_VEND1 "
		Case cTipo == "MARCA" // MARCAS
			cQuery += "VE1.VE1_CODMAR, VE1.VE1_DESMAR "
	EndCase
	//
	cQuebra := ""
	//
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlias, .F., .T. )
	While !(cSQLAlias)->(Eof())
		If (cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
			If cTipo == "ANA" .or. cTipo == "TPTT" // utilizam VOO -> Analitico ou Oficina - Tipo de Publico / Tipo de Tempo
				If cQuebra == ( (cSQLAlias)->( D2_DOC ) + (cSQLAlias)->( D2_SERIE ) + (cSQLAlias)->( D2_COD ) + (cSQLAlias)->( D2_FILIAL ) )
					(cSQLAlias)->(dbSkip()) // Desconsiderar quando Fechamento Agrupado ( mesmo ITEM da NF )
					Loop
				Else
					cQuebra := ( (cSQLAlias)->( D2_DOC ) + (cSQLAlias)->( D2_SERIE ) + (cSQLAlias)->( D2_COD ) + (cSQLAlias)->( D2_FILIAL ) )
				EndIf
			EndIf
		EndIf

		Do Case
			Case cTipo == "FIL" // Filiais
				If cQuebra1 <> cFilAnt
					nPos1 := aScan(aVetFilT,{|x| x[1] == cFilAnt })
					If nPos1 <= 0
						cDescri := FWFilialName(cEmpAnt,cFilAnt,1)
						aAdd( aVetFilT , { cFilAnt , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						aAdd( aVetFilB , { cFilAnt , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						aAdd( aVetFilO , { cFilAnt , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						nPos1 := len(aVetFilT)
					EndIf
					cQuebra1 := cFilAnt
					nSlvPos1 := nPos1
				Else
					nPos1 := nSlvPos1
				EndIf
			Case cTipo == "VNDE" // Vendedores
				If cQuebra1 <> (cSQLAlias)->( F2_VEND1 )
					nPos1 := aScan(aVetVenT,{|x| x[1] == (cSQLAlias)->( F2_VEND1 ) })
					If nPos1 <= 0
						SA3->(DbSetOrder(1))
						SA3->(MsSeek(cFilSA3+(cSQLAlias)->( F2_VEND1 )))
						cDescri := SA3->A3_NOME
						aAdd( aVetVenT , { (cSQLAlias)->( F2_VEND1 ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						aAdd( aVetVenB , { (cSQLAlias)->( F2_VEND1 ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						aAdd( aVetVenO , { (cSQLAlias)->( F2_VEND1 ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						nPos1 := len(aVetVenT)
					EndIf
					cQuebra1 := (cSQLAlias)->( F2_VEND1 )
					nSlvPos1 := nPos1
				Else
					nPos1 := nSlvPos1
				EndIf
			Case cTipo == "MARCA" // Marca
				If cQuebra1 <> (cSQLAlias)->( VE1_CODMAR )
					nPos1 := aScan(aVetMarT,{|x| x[1] == (cSQLAlias)->( VE1_CODMAR ) })
					If nPos1 <= 0
						cDescri := (cSQLAlias)->( VE1_DESMAR )
						aAdd( aVetMarT , { (cSQLAlias)->( VE1_CODMAR ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						aAdd( aVetMarB , { (cSQLAlias)->( VE1_CODMAR ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						aAdd( aVetMarO , { (cSQLAlias)->( VE1_CODMAR ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						nPos1 := len(aVetMarT)
					EndIf
					cQuebra1 := (cSQLAlias)->( VE1_CODMAR )
					nSlvPos1 := nPos1
				Else
					nPos1 := nSlvPos1
				EndIf
			Case cTipo == "DIA" // Dias
				If cQuebra1 <> (cSQLAlias)->( F2_EMISSAO )
					nPos1 := aScan(aVetDiaT,{|x| x[1] == Transform(stod((cSQLAlias)->( F2_EMISSAO )),"@D") })
					If nPos1 <= 0
						cDescri := DIASEMANA(stod((cSQLAlias)->( F2_EMISSAO )))
						aAdd( aVetDiaT , { Transform(stod((cSQLAlias)->( F2_EMISSAO )),"@D") , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						aAdd( aVetDiaB , { Transform(stod((cSQLAlias)->( F2_EMISSAO )),"@D") , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						aAdd( aVetDiaO , { Transform(stod((cSQLAlias)->( F2_EMISSAO )),"@D") , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						nPos1 := len(aVetDiaT)
					EndIf
					cQuebra1 := (cSQLAlias)->( F2_EMISSAO )
					nSlvPos1 := nPos1
				Else
					nPos1 := nSlvPos1
				EndIf
			Case cTipo == "GRP" // Grupos
				If cQuebra1 <> (cSQLAlias)->( D2_GRUPO )
					nPos1 := aScan(aVetGrpT,{|x| x[1] == (cSQLAlias)->( D2_GRUPO ) })
					If nPos1 <= 0
						aAdd( aVetGrpT , { (cSQLAlias)->( D2_GRUPO ) , (cSQLAlias)->( BM_DESC ) , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						aAdd( aVetGrpB , { (cSQLAlias)->( D2_GRUPO ) , (cSQLAlias)->( BM_DESC ) , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						aAdd( aVetGrpO , { (cSQLAlias)->( D2_GRUPO ) , (cSQLAlias)->( BM_DESC ) , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						nPos1 := len(aVetGrpT)
					EndIf
					cQuebra1 := (cSQLAlias)->( D2_GRUPO )
					nSlvPos1 := nPos1
				Else
					nPos1 := nSlvPos1
				EndIf
			Case cTipo == "ITE" // Itens
				If cQuebra1 <> (cSQLAlias)->( D2_GRUPO )+(cSQLAlias)->( B1_CODITE )
					nPos1 := aScan(aVetIteT,{|x| x[1] == (cSQLAlias)->( D2_GRUPO )+(cSQLAlias)->( B1_CODITE ) })
					If nPos1 <= 0
						aAdd( aVetIteT , { (cSQLAlias)->( D2_GRUPO )+(cSQLAlias)->( B1_CODITE ) , (cSQLAlias)->( B1_DESC ) , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						aAdd( aVetIteB , { (cSQLAlias)->( D2_GRUPO )+(cSQLAlias)->( B1_CODITE ) , (cSQLAlias)->( B1_DESC ) , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						aAdd( aVetIteO , { (cSQLAlias)->( D2_GRUPO )+(cSQLAlias)->( B1_CODITE ) , (cSQLAlias)->( B1_DESC ) , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						nPos1 := len(aVetIteT)
					EndIf
					cQuebra1 := (cSQLAlias)->( D2_GRUPO )+(cSQLAlias)->( B1_CODITE )
					nSlvPos1 := nPos1
				Else
					nPos1 := nSlvPos1
				EndIf
			Case cTipo == "ANA" // Analitico
				If cQuebra1 <> (cSQLAlias)->( D2_FILIAL )+(cSQLAlias)->( D2_DOC )+(cSQLAlias)->( D2_SERIE )
					If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
						nPos1 := aScan(aVetAnaB,{|x| x[1] == (cSQLAlias)->( D2_FILIAL )+(cSQLAlias)->( D2_DOC )+(cSQLAlias)->( D2_SERIE ) })
						If nPos1 <= 0
							cDescri := (cSQLAlias)->( D2_FILIAL )+" / "+(cSQLAlias)->( D2_DOC )+"-"+(cSQLAlias)->( D2_SERIE )+" / "+(cSQLAlias)->( VS1_NUMORC )
							aAdd( aVetAnaB , { (cSQLAlias)->( D2_FILIAL )+(cSQLAlias)->( D2_DOC )+(cSQLAlias)->( D2_SERIE ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , cFilAnt , 0 } )
							nPos1 := len(aVetAnaB)
						EndIf
					Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
						nPos1 := aScan(aVetAnaO,{|x| x[1] == (cSQLAlias)->( D2_FILIAL )+(cSQLAlias)->( D2_DOC )+(cSQLAlias)->( D2_SERIE ) })
						If nPos1 <= 0
							cDescri := (cSQLAlias)->( D2_FILIAL )+" / "+(cSQLAlias)->( D2_DOC )+"-"+(cSQLAlias)->( D2_SERIE )+" / "+(cSQLAlias)->( VOO_NUMOSV )+" - "+(cSQLAlias)->( VOO_TIPTEM )
							aAdd( aVetAnaO , { (cSQLAlias)->( D2_FILIAL )+(cSQLAlias)->( D2_DOC )+(cSQLAlias)->( D2_SERIE ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , cFilAnt , 0 } )
							nPos1 := len(aVetAnaO)
						EndIf
					EndIf
					cQuebra1 := (cSQLAlias)->( D2_FILIAL )+(cSQLAlias)->( D2_DOC )+(cSQLAlias)->( D2_SERIE )
					nSlvPos1 := nPos1
				Else
					nPos1 := nSlvPos1
				EndIf
			Case cTipo == "TPTT" // Oficina - Tipo de Publico / Tipo de Tempo
				If cQuebra1 <> (cSQLAlias)->( VOI_SITTPO )
					nPos1 := aScan(aVetTPTT,{|x| x[1] == (cSQLAlias)->( VOI_SITTPO )+space(10) })
					If nPos1 <= 0
						cDescri := space(5)+UPPER(X3CBOXDESC("VOI_SITTPO",(cSQLAlias)->( VOI_SITTPO )))
						aAdd( aVetTPTT , { (cSQLAlias)->( VOI_SITTPO )+space(10) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
						nPos1 := len(aVetTPTT)
					EndIf
					cQuebra1 := (cSQLAlias)->( VOI_SITTPO )
					nSlvPos1 := nPos1
				Else
					nPos1 := nSlvPos1
				EndIf
				nPos2 := aScan(aVetTPTT,{|x| x[1] == (cSQLAlias)->( VOI_SITTPO )+(cSQLAlias)->( VOO_TIPTEM ) })
				If nPos2 <= 0
					cDescri := space(10)+(cSQLAlias)->( VOO_TIPTEM )+" - "+(cSQLAlias)->( VOI_DESTTE )
					aAdd( aVetTPTT , { (cSQLAlias)->( VOI_SITTPO )+(cSQLAlias)->( VOO_TIPTEM ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
					nPos2 := len(aVetTPTT)
				EndIf
			Case cTipo == "VEND" // Ranking Vendedores
				If cQuebra1 <> (cSQLAlias)->( F2_VEND1 )
					nPos1 := aScan(aVetVEND,{|x| x[2]+x[1] == "1"+(cSQLAlias)->( F2_VEND1 ) })
					If nPos1 <= 0
						SA3->(DbSetOrder(1))
						SA3->(MsSeek(cFilSA3+(cSQLAlias)->( F2_VEND1 )))
						cDescri := " - "+SA3->A3_NOME
						aAdd( aVetVEND , { (cSQLAlias)->( F2_VEND1 ) , "1" , 0 , cDescri } )
						nPos1 := len(aVetVEND)
					EndIf
					cQuebra1 := (cSQLAlias)->( F2_VEND1 )
					nSlvPos1 := nPos1
				Else
					nPos1 := nSlvPos1
				EndIf
		EndCase

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Valores                     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nVlr03 := (cSQLAlias)->( D2_VALBRUT )   // Valor Venda
		nVlr04 := (cSQLAlias)->( D2_TOTAL   )   // Produtos
		nVlr05 := (cSQLAlias)->( D2_VALICM  )   // ICMS Op
		if (cSQLAlias)->F4_SITTRIB  == "10" .OR. (cSQLAlias)->F4_SITTRIB  == "30" .OR. (cSQLAlias)->F4_SITTRIB  == "70" 
			nVlr06 := (cSQLAlias)->( D2_ICMSRET )   // ICMS ST
		Else
			nVlr06 := 0
		Endif
		nVlr07 := (cSQLAlias)->( D2_VALIMP6 )   // PIS
		nVlr08 := (cSQLAlias)->( D2_VALIMP5 )   // COFINS
		nVlr09 := 0                             // ICMS ST (Ressar)
		nVlr10 := 0                             // ICMS OP (Ressar)
		//
		
		If cEstEmp $ cEstResST+cEstResOP .and. (nVlr05+nVlr06) > 0 // Estado da Empresa/Filial esta entre os Estados com Ressarcimentos
		   cQuery := "  SELECT SD1.D1_ICMSRET , SD1.D1_VALICM , SD1.D1_QUANT FROM "+cNamSD1+" SD1 "
		   cQuery += "    JOIN "+cNamSF4+" SF4 ON ( SF4.F4_FILIAL = '"+cFilSF4+"' AND SF4.F4_CODIGO = SD1.D1_TES AND ( SF4.F4_OPEMOV = '01' OR SF4.F4_OPEMOV = '03' ) AND SF4.D_E_L_E_T_=' ' ) "
		   cQuery += "   WHERE SD1.D1_FILIAL='"+cFilSD1+"' AND SD1.D1_COD='"+(cSQLAlias)->( D2_COD )+"' AND SD1.D1_DTDIGIT<='"+(cSQLAlias)->( F2_EMISSAO )+"' AND SD1.D1_ICMSRET > 0 AND SD1.D_E_L_E_T_=' ' "
		   cQuery += "ORDER BY SD1.D1_DTDIGIT DESC "
		   dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlSD1, .F., .T. )
		   If !(cSQLAlSD1)->(Eof())
		   	  If cEstEmp $ cEstResST    
		         nVlr09 := ( ( (cSQLAlSD1)->( D1_ICMSRET ) / (cSQLAlSD1)->( D1_QUANT ) ) * (cSQLAlias)->( D2_QUANT ) ) // ICMS ST (Ressar)
 			  Endif
		   	  If cEstEmp $ cEstResOP
		      	 nVlr10 := ( ( (cSQLAlSD1)->( D1_VALICM  ) / (cSQLAlSD1)->( D1_QUANT ) ) * (cSQLAlias)->( D2_QUANT ) ) // ICMS OP (Ressar)
		   	  EndIf
		   Endif	  
	      (cSQLAlSD1)->(dbCloseArea())
	      
		EndIf
		
		//
		nVlr11 := (cSQLAlias)->( D2_DESCON )                                  // Desconto
		nVlr12 := (cSQLAlias)->( D2_VALFRE ) + (cSQLAlias)->( D2_DESPESA )    // Frete + Desp
		nVlr14 := (cSQLAlias)->( D2_CUSTO1 )                                  // Valor Custo
		
		//////////////////////////////////////////////////////////////////////////////////////////////////
		//                                                                                              //
		// Os valores 13 e 15 forใo trocados e sใo feitos atrav้s de fun็oes estaticas                  //
		// Tamb้m foi removido um bloco contendo valida็ใo de estado com via de ressarcimento.          //
		//                                                                                              //
		//////////////////////////////////////////////////////////////////////////////////////////////////
		
		For ni := 1 to 2
			If ni == 2
				nPos1 := 1 // Total Geral dos Vetores
			EndIf
			Do Case
				Case cTipo == "FIL" // Filiais
					For ny := 3 to 15
						aVetFilT[nPos1,ny] += &("nVlr"+strzero(ny,2))
						If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
							aVetFilB[nPos1,ny] += &("nVlr"+strzero(ny,2))
						Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
							aVetFilO[nPos1,ny] += &("nVlr"+strzero(ny,2))
						EndIf
					Next
				Case cTipo == "VNDE" // Vendedores
					For ny := 3 to 15
						aVetVenT[nPos1,ny] += &("nVlr"+strzero(ny,2))
						If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
							aVetVenB[nPos1,ny] += &("nVlr"+strzero(ny,2))
						Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
							aVetVenO[nPos1,ny] += &("nVlr"+strzero(ny,2))
						EndIf
					Next
				Case cTipo == "MARCA" // Marcas
					For ny := 3 to 15
						aVetMarT[nPos1,ny] += &("nVlr"+strzero(ny,2))
						If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
							aVetMarB[nPos1,ny] += &("nVlr"+strzero(ny,2))
						Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
							aVetMarO[nPos1,ny] += &("nVlr"+strzero(ny,2))
						EndIf
					Next
				Case cTipo == "DIA" // Dias
					For ny := 3 to 15
						aVetDiaT[nPos1,ny] += &("nVlr"+strzero(ny,2))
						If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
							aVetDiaB[nPos1,ny] += &("nVlr"+strzero(ny,2))
						Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
							aVetDiaO[nPos1,ny] += &("nVlr"+strzero(ny,2))
						EndIf
					Next
				Case cTipo == "GRP" // Grupos
					For ny := 3 to 15
						aVetGrpT[nPos1,ny] += &("nVlr"+strzero(ny,2))
						If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
							aVetGrpB[nPos1,ny] += &("nVlr"+strzero(ny,2))
						Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
							aVetGrpO[nPos1,ny] += &("nVlr"+strzero(ny,2))
						EndIf
					Next
				Case cTipo == "ITE" // Itens
					For ny := 3 to 15
						aVetIteT[nPos1,ny] += &("nVlr"+strzero(ny,2))
						If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
							aVetIteB[nPos1,ny] += &("nVlr"+strzero(ny,2))
						Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
							aVetIteO[nPos1,ny] += &("nVlr"+strzero(ny,2))
						EndIf
					Next
				Case cTipo == "ANA" // Analitico
					For ny := 3 to 15
						If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
							aVetAnaB[nPos1,ny] += &("nVlr"+strzero(ny,2))
						Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
							aVetAnaO[nPos1,ny] += &("nVlr"+strzero(ny,2))
						EndIf
					Next
				Case cTipo == "TPTT" // Oficina - Tipo de Publico / Tipo de Tempo
					For ny := 3 to 15
						aVetTPTT[nPos1,ny] += &("nVlr"+strzero(ny,2))
						If nPos1 <> 1 // Total por Tipo de Publico / Tipo de Tempo
							aVetTPTT[nPos2,ny] += &("nVlr"+strzero(ny,2))
						EndIf
					Next
				Case cTipo == "VEND" // Ranking Vendedores
					aVetVEND[nPos1,3] += nVlr03 // Valor Venda
			EndCase
		Next
		If aFiltro[13] == STR0022 // Devolucoes referente as Vendas no Periodo
			nPos1 := aScan(aNFsDev,{|x| x[1]+x[2]+x[3] == (cSQLAlias)->( D2_FILIAL )+(cSQLAlias)->( D2_DOC )+(cSQLAlias)->( D2_SERIE ) })
			If nPos1 <= 0
				aAdd( aNFsDev , { (cSQLAlias)->( D2_FILIAL ) , (cSQLAlias)->( D2_DOC ) , (cSQLAlias)->( D2_SERIE ) } )
			EndIf
		EndIf

		////////////////////////////////////////////////////////////////////
		//                                                                //
		// Adi็ใo das informa็๕es a respeito do prazo m้dio de vendas PMV //
		//                                                                //
		////////////////////////////////////////////////////////////////////
		If aFiltro[24] == STR0069
			cLbl := IIF(!Empty( STOD(cQuebra1) ), DTOC(STOD(cQuebra1)), cQuebra1)// Se for data, sera mostrada quebra como uma data formato br
			If aScan(aPMVDataSai[nPilha],{|x| x:GetValue('Quebra') + x:GetValue('D2_DOC') + x:GetValue('D2_SERIE') + x:GetValue('E1_FILIAL') == cLbl + (cSQLAlias)->(D2_DOC) + (cSQLAlias)->(D2_SERIE) + cFilSE1 }) == 0
				AADD( aPMVDataSai[nPilha], Mil_DataContainer():New({ ;
					{'Quebra'     , cLbl                      },;
					{'D2_LOJA'    , (cSQLAlias)->(D2_LOJA   ) },; 
					{'D2_CLIENTE' , (cSQLAlias)->(D2_CLIENTE) },;
					{'D2_DOC'     , (cSQLAlias)->(D2_DOC)     },; 
					{'D2_SERIE'   , (cSQLAlias)->(D2_SERIE)   },;
					{'F2_PREFORI' , (cSQLAlias)->(F2_PREFORI) },;
					{'E1_FILIAL'  , cFilSE1                 } ;
				}))
			Endif
		Endif
		(cSQLAlias)->(dbSkip())
	EndDo
	(cSQLAlias)->(dbCloseArea())
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ SQL DEVOLUCOES - SELECT ( Filiais / Dias / Grupos / Itens ) ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If aFiltro[13] <> STR0020 // devolucoes diferente de ( nao considerar )
		If aFiltro[13] == STR0021 // Devolucoes referente ao Periodo ( do Periodo )
			aNFsDev := {}
			aAdd(aNFsDev,{"","",""}) // Considerar Todas as devolucoes dentro do Periodo
		EndIf
		For nDev := 1 to len(aNFsDev)
			///////////////////
			// CAMPOS  SQL   //
			///////////////////
			cQuery := "SELECT SD1.D1_LOJA, SD1.D1_FORNECE, SD1.D1_DOC, SD1.D1_SERIE, SD1.D1_FILIAL , SF4.F4_SITTRIB , SD1.D1_TOTAL , SD1.D1_VALIPI , SD1.D1_DESPESA , SD1.D1_SEGURO , "
			cQuery += "SD1.D1_QUANT , SD1.D1_ICMSRET , SD1.D1_VALFRE , SD1.D1_VALICM , SD1.D1_VALIMP5 , "
			cQuery += "SD1.D1_VALIMP6 , SD1.D1_VALDESC , SD1.D1_CUSTO , SF2.F2_PREFORI , SF2.F2_EMISSAO , SD2.D2_ICMSRET, SD2.D2_COD , SD2.D2_VALICM, SD2.D2_QUANT, SA1.A1_EST "
			Do Case
				Case cTipo == "FIL"
					cQuery += ", SD1.D1_FILIAL "
				Case cTipo == "DIA"
					cQuery += ", SD1.D1_DTDIGIT "
				Case cTipo == "GRP" // Grupos
					cQuery += ", SD1.D1_GRUPO , SBM.BM_DESC "
				Case cTipo == "ITE" // Itens
					cQuery += ", SD1.D1_GRUPO , SB1.B1_CODITE , SB1.B1_DESC "
				Case cTipo == "ANA" // Analitico
					cQuery += ", SD1.D1_FILIAL , SD1.D1_NFORI , SD1.D1_SERIORI , SD1.D1_COD , VS1.VS1_NUMORC , VOO.VOO_NUMOSV , VOO.VOO_TIPTEM "
				Case cTipo == "TPTT" // Oficina - Tipo de Publico / Tipo de Tempo
					cQuery += ", SD1.D1_FILIAL , SD1.D1_NFORI , SD1.D1_SERIORI , SD1.D1_COD , VOI.VOI_SITTPO , VOI.VOI_DESTTE , VOO.VOO_TIPTEM "
				Case cTipo == "VEND" // Ranking Vendedores
					cQuery += ", SF2.F2_VEND1 "
				Case cTipo == "VNDE" // Vendedores
					cQuery += ", SF2.F2_VEND1 "
				Case cTipo == "MARCA" // MARCAS
					cQuery += ", COALESCE(VE1.VE1_CODMAR,'-') AS VE1_CODMAR, VE1.VE1_DESMAR "
			EndCase
			///////////////////
			// FROM SD1      //
			///////////////////
			cQuery += "FROM "+cNamSD1+" SD1 "
			///////////////////
			// JOIN SF2      //
			///////////////////
			cQuery += "JOIN "+cNamSF2+" SF2 ON "
			cQuery += "( SF2.F2_FILIAL=SD1.D1_FILIAL AND SF2.F2_DOC=SD1.D1_NFORI AND SF2.F2_SERIE=SD1.D1_SERIORI AND "
			If cTipo == "TPTT" // Oficina - Tipo de Publico / Tipo de Tempo
				cQuery += "SF2.F2_PREFORI='"+cPrefOFI+"' AND "
			Else
				If aFiltro[15] == "T" // Todos (Balcao/Oficina)
					cQuery += "SF2.F2_PREFORI IN ('"+cPrefBAL+"','"+cPrefOFI+"') AND "
				ElseIf aFiltro[15] == "B" // Balcao
					cQuery += "SF2.F2_PREFORI='"+cPrefBAL+"' AND "
				ElseIf aFiltro[15] == "O" // Oficina
					cQuery += "SF2.F2_PREFORI='"+cPrefOFI+"' AND "
				EndIf
			EndIf
			If !Empty(aFiltro[12]) // Filtra Vendedor
				cQuery += "SF2.F2_VEND1='"+aFiltro[12]+"' AND "
			EndIf
			cQuery += "SF2.D_E_L_E_T_=' ' ) "
			///////////////////
			// JOIN SD2      //
			///////////////////
			cQuery += "JOIN "+cNamSD2+" SD2 ON "
			cQuery += "( SD2.D2_FILIAL=SF2.F2_FILIAL AND SD2.D2_DOC=SF2.F2_DOC AND SD2.D2_SERIE=SF2.F2_SERIE AND SD2.D2_COD=SD1.D1_COD AND SD2.D_E_L_E_T_=' ' ) "
			//////////////////////
			// JOIN SF4 ENTRADA //
			//////////////////////
			cQuery += "JOIN "+cNamSF4+" SF4 ON ( "
			cQuery += "SF4.F4_FILIAL='"+cFilSF4+"' AND "
			cQuery += "SF4.F4_CODIGO=SD1.D1_TES AND SF4.F4_OPEMOV='09' AND SF4.D_E_L_E_T_=' ' ) " // F4_OPEMOV='09' -> Devolucao

			////////////////////
			// JOIN SF4 SAIDA //
			////////////////////
			cQuery += "JOIN "+cNamSF4+" SF4SAI ON ( "
			cQuery += "SF4SAI.F4_FILIAL='"+cFilSF4+"' AND "
			cQuery += "SF4SAI.F4_CODIGO=SD2.D2_TES AND SF4SAI.F4_OPEMOV='05' AND SF4SAI.D_E_L_E_T_=' ' ) " // Devolu็ใo de Venda

			///////////////////
			// JOIN SBM      //
			///////////////////
			cQuery += "JOIN "+cNamSBM+" SBM ON ( "
			cQuery += "SBM.BM_FILIAL='"+cFilSBM+"' AND "
			cQuery += "SBM.BM_GRUPO=SD1.D1_GRUPO AND SBM.BM_TIPGRU NOT IN ('7','4') AND SBM.D_E_L_E_T_=' ' ) "
			///////////////////
			// JOIN SB1      //
			///////////////////
			cQuery += "JOIN "+cNamSB1+" SB1 ON ( "
			cQuery += "SB1.B1_FILIAL='"+cFilSB1+"' AND "
			cQuery += "SB1.B1_COD=SD1.D1_COD AND SB1.D_E_L_E_T_=' ' ) "
			///////////////////
			// JOIN SA1      //
			///////////////////
			cQuery += "JOIN "+cNamSA1+" SA1 ON ( "
			cQuery += "SA1.A1_FILIAL='"+cFilSA1+"' AND "
			cQuery += "SA1.A1_COD=SF2.F2_CLIENTE AND SA1.A1_LOJA=SF2.F2_LOJA AND "
			If !Empty(aFiltro[04]) // 04 - Pessoa
				cQuery += "SA1.A1_PESSOA='"+aFiltro[04]+"' AND "
			EndIf
			If !Empty(aFiltro[05]) // 05 - Tipo
				cQuery += "SA1.A1_TIPO='"+aFiltro[05]+"' AND "
			EndIf
			If !Empty(aFiltro[06]) // 06 - Tipo Cliente
				cQuery += "SA1.A1_TIPOCLI='"+aFiltro[06]+"' AND "
			EndIf
			cQuery += "SA1.D_E_L_E_T_=' ' ) "
			If !Empty(aFiltro[03]) // 03 - Regiao de Atuacao
				///////////////////
				// LEFT JOIN VAM //
				///////////////////
				cQuery += "LEFT JOIN "+cNamVAM+" VAM ON ( "
				cQuery += "VAM.VAM_FILIAL='"+cFilVAM+"' AND "
				cQuery += "VAM.VAM_IBGE=SA1.A1_IBGE AND VAM.VAM_REGIAO='"+aFiltro[03]+"' AND VAM.D_E_L_E_T_=' ' ) "
			EndIf
			/////////////////////////////////////
			// Filtro                          //
			// 07 - Tipo de Negocio do Cliente //
			/////////////////////////////////////
			If !Empty(aFiltro[07])
				///////////////////
				// JOIN VZO      //
				///////////////////
				cQuery += "JOIN "+cNamVZO+" VZO ON ( "
				cQuery += "VZO.VZO_FILIAL='"+cFilVZO+"' AND "
				cQuery += "VZO.VZO_CLIENT=SF2.F2_CLIENTE AND VZO.VZO_LOJA=SF2.F2_LOJA AND "
				cQuery += "VZO.VZO_TIPO='"+aFiltro[07]+"' AND VZO.D_E_L_E_T_=' ' )"
			EndIf
			If cTipo == "ANA" // Analitico
				///////////////////
				// LEFT JOIN VS1 //
				///////////////////
				cQuery += "LEFT JOIN "+cNamVS1+" VS1 ON ( "
				cQuery += "VS1.VS1_FILIAL='"+cFilVS1+"' AND "
				cQuery += "VS1.VS1_NUMNFI=SD1.D1_NFORI AND VS1.VS1_SERNFI=SD1.D1_SERIORI AND VS1.D_E_L_E_T_=' ' ) "
				///////////////////
				// LEFT JOIN VOO //
				///////////////////
				cQuery += "LEFT JOIN "+cNamVOO+" VOO ON ( "
				cQuery += "VOO.VOO_FILIAL='"+cFilVOO+"' AND "
				cQuery += "VOO.VOO_NUMNFI=SD1.D1_NFORI AND VOO.VOO_SERNFI=SD1.D1_SERIORI AND VOO.D_E_L_E_T_=' ' ) "
			EndIf
			If cTipo == "TPTT" // Oficina - Tipo de Publico / Tipo de Tempo
				///////////////////
				// LEFT JOIN VOO //
				///////////////////
				cQuery += "LEFT JOIN "+cNamVOO+" VOO ON ( "
				cQuery += "VOO.VOO_FILIAL='"+cFilVOO+"' AND "
				cQuery += "VOO.VOO_NUMNFI=SD1.D1_NFORI AND VOO.VOO_SERNFI=SD1.D1_SERIORI AND VOO.D_E_L_E_T_=' ' ) "
				///////////////////
				// LEFT JOIN VOI //
				///////////////////
				cQuery += "LEFT JOIN "+cNamVOI+" VOI ON ( "
				cQuery += "VOI.VOI_FILIAL='"+cFilVOI+"' AND "
				cQuery += "VOI.VOI_TIPTEM=VOO.VOO_TIPTEM AND VOI.D_E_L_E_T_=' ' ) "
			EndIf

			///////////////////
			// LEFT JOIN VE1 //
			///////////////////
			cQuery += "LEFT JOIN "+cNamVE1+" VE1 ON ( "
			cQuery += "VE1.VE1_FILIAL='"+cFilVE1+"' AND "
			cQuery += "VE1.VE1_CODMAR=SBM.BM_CODMAR AND VE1.D_E_L_E_T_=' ' ) "
			
			///////////////////
			// WHERE         //
			///////////////////
			cQuery += "WHERE "
			If Empty(aNFsDev[nDev,2]) // Considerar Todas as devolucoes dentro do Periodo
				cQuery += "SD1.D1_FILIAL='"+cFilSD1+"' AND "
				If Empty(aFiltro[18]) // Todas os Dias do Periodo
					cQuery += "SD1.D1_DTDIGIT>='"+dtos(aFiltro[01])+"' AND SD1.D1_DTDIGIT<='"+dtos(aFiltro[02])+"' AND "
				Else // Dia selecionado
					cQuery += "SD1.D1_DTDIGIT='"+dtos(ctod(aFiltro[18]))+"' AND "
				EndIf
			Else // Somente a Devolucao referente a venda NF+SERIE
				cQuery += "SD1.D1_FILIAL='"+aNFsDev[nDev,1]+"' AND SD1.D1_NFORI='"+aNFsDev[nDev,2]+"' AND SD1.D1_SERIORI='"+aNFsDev[nDev,3]+"' AND "
			EndIf
			If !Empty(aFiltro[10]) // Grupo do Item do Filtro
				cQuery += "SD1.D1_GRUPO IN "+cFiltGrupo+" AND "
			Else
				If !Empty(aFiltro[19]) // Grupo do Item selecionado
					cQuery += "SD1.D1_GRUPO='"+aFiltro[19]+"' AND "
				EndIf
			EndIf
			If !Empty(aFiltro[11]) // Codigo do Item do Filtro
				cQuery += "SB1.B1_CODITE='"+aFiltro[11]+"' AND "
			Else
				If !Empty(aFiltro[20]) // Grupo + Codigo do Item selecionado
					cQuery += "SD1.D1_GRUPO='"+left(aFiltro[20],TamSx3("D1_GRUPO")[1])+"' AND "
					cQuery += "SB1.B1_CODITE='"+substr(aFiltro[20],(TamSx3("D1_GRUPO")[1]+1))+"' AND "
				EndIf
			EndIf
			If !Empty(aFiltro[08]) // Codigo do Cliente
				cQuery += "SD1.D1_FORNECE='"+aFiltro[08]+"' AND "
			EndIf
			If !Empty(aFiltro[09]) // Loja do Cliente
				cQuery += "SD1.D1_LOJA='"+aFiltro[09]+"' AND "
			EndIf
			If !Empty(aFiltro[16]) // Vendedor
				cQuery += "SF2.F2_VEND1 = '"+aFiltro[16]+"' AND "
			EndIf	
			If !Empty(aFiltro[17]) // Marca
				If aFiltro[17] == "-"
					cQuery += "VE1.VE1_CODMAR IS NULL AND "
				Else
					cQuery += "VE1.VE1_CODMAR = '"+aFiltro[17]+"' AND "
				EndIf
			EndIf
			cQuery += "SD1.D_E_L_E_T_=' ' ORDER BY "
			///////////////////
			// ORDER BY      //
			///////////////////
			Do Case
				Case cTipo == "FIL" // Filiais
					cQuery += "SD1.D1_FILIAL "
				Case cTipo == "DIA" // Dias
					cQuery += "SD1.D1_DTDIGIT "
				Case cTipo == "GRP" // Grupos
					cQuery += "SD1.D1_GRUPO "
				Case cTipo == "ITE" // Itens
					cQuery += "SD1.D1_GRUPO , SB1.B1_CODITE "
				Case cTipo == "ANA" // Analitico
					cQuery += "SD1.D1_FILIAL , SD1.D1_NFORI , SD1.D1_SERIORI , SD1.D1_COD "
				Case cTipo == "TPTT" // Oficina - Tipo de Publico / Tipo de Tempo
					cQuery += "VOI.VOI_SITTPO , VOO.VOO_TIPTEM , SD1.D1_NFORI , SD1.D1_SERIORI , SD1.D1_COD , SD1.D1_FILIAL "
				Case cTipo == "VEND" // Ranking Vendedores
					cQuery += "SF2.F2_VEND1 "
				Case cTipo == "VNDE" // Vendedores
					cQuery += "SF2.F2_VEND1 "
				Case cTipo == "MARCA" // MARCAS
					cQuery += "VE1.VE1_CODMAR, VE1.VE1_DESMAR "
			EndCase
			//
			cQuebra := ""
			//
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlias, .F., .T. )
			While !(cSQLAlias)->(Eof())
				If (cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
					If cTipo == "ANA" .or. cTipo == "TPTT" // utilizam VOO -> Analitico ou Oficina - Tipo de Publico / Tipo de Tempo
						If cQuebra == ( (cSQLAlias)->( D1_NFORI ) + (cSQLAlias)->( D1_SERIORI ) + (cSQLAlias)->( D1_COD ) + (cSQLAlias)->( D1_FILIAL ) )
							(cSQLAlias)->(dbSkip()) // Desconsiderar quando Fechamento Agrupado ( mesmo ITEM da NF )
							Loop
						Else
							cQuebra := ( (cSQLAlias)->( D1_NFORI ) + (cSQLAlias)->( D1_SERIORI ) + (cSQLAlias)->( D1_COD ) + (cSQLAlias)->( D1_FILIAL ) )
						EndIf
					EndIf
				EndIf
				Do Case
					Case cTipo == "FIL" // Filiais
						If cQuebra1 <> cFilAnt
							nPos1 := aScan(aVetFilT,{|x| x[1] == cFilAnt })
							If nPos1 <= 0
								cDescri := FWFilialName(cEmpAnt,cFilAnt,1)
								aAdd( aVetFilT , { cFilAnt , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								aAdd( aVetFilB , { cFilAnt , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								aAdd( aVetFilO , { cFilAnt , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								nPos1 := len(aVetFilT)
							EndIf
							cQuebra1 := cFilAnt
							nSlvPos1 := nPos1
						Else
							nPos1 := nSlvPos1
						EndIf
					Case cTipo == "VNDE" // Vendedores
						If cQuebra1 <> (cSQLAlias)->( F2_VEND1 )
							nPos1 := aScan(aVetVenT,{|x| x[1] == (cSQLAlias)->( F2_VEND1 ) })
							If nPos1 <= 0
								SA3->(DbSetOrder(1))
								SA3->(MsSeek(cFilSA3+(cSQLAlias)->( F2_VEND1 )))
								cDescri := SA3->A3_NOME
								aAdd( aVetVenT , { (cSQLAlias)->( F2_VEND1 ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								aAdd( aVetVenB , { (cSQLAlias)->( F2_VEND1 ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								aAdd( aVetVenO , { (cSQLAlias)->( F2_VEND1 ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								nPos1 := len(aVetVenT)
							EndIf
							cQuebra1 := (cSQLAlias)->( F2_VEND1 )
							nSlvPos1 := nPos1
						Else
							nPos1 := nSlvPos1
						EndIf
					Case cTipo == "MARCA" // Marcas
						If cQuebra1 <> (cSQLAlias)->( VE1_CODMAR )
							nPos1 := aScan(aVetMarT,{|x| x[1] == (cSQLAlias)->( VE1_CODMAR ) })
							If nPos1 <= 0
								cDescri := (cSQLAlias)->( VE1_DESMAR )
								aAdd( aVetMarT , { (cSQLAlias)->( VE1_CODMAR ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								aAdd( aVetMarB , { (cSQLAlias)->( VE1_CODMAR ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								aAdd( aVetMarO , { (cSQLAlias)->( VE1_CODMAR ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								nPos1 := len(aVetMarT)
							EndIf
							cQuebra1 := (cSQLAlias)->( VE1_CODMAR )
							nSlvPos1 := nPos1
						Else
							nPos1 := nSlvPos1
						EndIf
					Case cTipo == "DIA" // Dias
						If cQuebra1 <> (cSQLAlias)->( D1_DTDIGIT )
							nPos1 := aScan(aVetDiaT,{|x| x[1] == Transform(stod((cSQLAlias)->( D1_DTDIGIT )),"@D") })
							If nPos1 <= 0
								cDescri := DIASEMANA(stod((cSQLAlias)->( D1_DTDIGIT )))
								aAdd( aVetDiaT , { Transform(stod((cSQLAlias)->( D1_DTDIGIT )),"@D") , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								aAdd( aVetDiaB , { Transform(stod((cSQLAlias)->( D1_DTDIGIT )),"@D") , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								aAdd( aVetDiaO , { Transform(stod((cSQLAlias)->( D1_DTDIGIT )),"@D") , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								nPos1 := len(aVetDiaT)
							EndIf
							cQuebra1 := (cSQLAlias)->( D1_DTDIGIT )
							nSlvPos1 := nPos1
						Else
							nPos1 := nSlvPos1
						EndIf
					Case cTipo == "GRP" // Grupos
						If cQuebra1 <> (cSQLAlias)->( D1_GRUPO )
							nPos1 := aScan(aVetGrpT,{|x| x[1] == (cSQLAlias)->( D1_GRUPO ) })
							If nPos1 <= 0
								aAdd( aVetGrpT , { (cSQLAlias)->( D1_GRUPO ) , (cSQLAlias)->( BM_DESC ) , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								aAdd( aVetGrpB , { (cSQLAlias)->( D1_GRUPO ) , (cSQLAlias)->( BM_DESC ) , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								aAdd( aVetGrpO , { (cSQLAlias)->( D1_GRUPO ) , (cSQLAlias)->( BM_DESC ) , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								nPos1 := len(aVetGrpT)
							EndIf
							cQuebra1 := (cSQLAlias)->( D1_GRUPO )
							nSlvPos1 := nPos1
						Else
							nPos1 := nSlvPos1
						EndIf
					Case cTipo == "ITE" // Itens
						If cQuebra1 <> (cSQLAlias)->( D1_GRUPO )+(cSQLAlias)->( B1_CODITE )
							nPos1 := aScan(aVetIteT,{|x| x[1] == (cSQLAlias)->( D1_GRUPO )+(cSQLAlias)->( B1_CODITE ) })
							If nPos1 <= 0
								aAdd( aVetIteT , { (cSQLAlias)->( D1_GRUPO )+(cSQLAlias)->( B1_CODITE ) , (cSQLAlias)->( B1_DESC ) , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								aAdd( aVetIteB , { (cSQLAlias)->( D1_GRUPO )+(cSQLAlias)->( B1_CODITE ) , (cSQLAlias)->( B1_DESC ) , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								aAdd( aVetIteO , { (cSQLAlias)->( D1_GRUPO )+(cSQLAlias)->( B1_CODITE ) , (cSQLAlias)->( B1_DESC ) , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								nPos1 := len(aVetIteT)
							EndIf
							cQuebra1 := (cSQLAlias)->( D1_GRUPO )+(cSQLAlias)->( B1_CODITE )
							nSlvPos1 := nPos1
						Else
							nPos1 := nSlvPos1
						EndIf
					Case cTipo == "ANA" // Analitico
						If cQuebra1 <> (cSQLAlias)->( D1_FILIAL )+(cSQLAlias)->( D1_NFORI )+(cSQLAlias)->( D1_SERIORI )
							If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
								nPos1 := aScan(aVetAnaB,{|x| x[1] == (cSQLAlias)->( D1_FILIAL )+(cSQLAlias)->( D1_NFORI )+(cSQLAlias)->( D1_SERIORI ) })
								If nPos1 <= 0
									cDescri := (cSQLAlias)->( D1_FILIAL )+" / "+(cSQLAlias)->( D1_NFORI )+"-"+(cSQLAlias)->( D1_SERIORI )+" / "+(cSQLAlias)->( VS1_NUMORC )
									aAdd( aVetAnaB , { (cSQLAlias)->( D1_FILIAL )+(cSQLAlias)->( D1_NFORI )+(cSQLAlias)->( D1_SERIORI ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , cFilAnt } )
									nPos1 := len(aVetAnaB)
								EndIf
							Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
								nPos1 := aScan(aVetAnaO,{|x| x[1] == (cSQLAlias)->( D1_FILIAL )+(cSQLAlias)->( D1_NFORI )+(cSQLAlias)->( D1_SERIORI ) })
								If nPos1 <= 0
									cDescri := (cSQLAlias)->( D1_FILIAL )+" / "+(cSQLAlias)->( D1_NFORI )+"-"+(cSQLAlias)->( D1_SERIORI )+" / "+(cSQLAlias)->( VOO_NUMOSV )+" - "+(cSQLAlias)->( VOO_TIPTEM )
									aAdd( aVetAnaO , { (cSQLAlias)->( D1_FILIAL )+(cSQLAlias)->( D1_NFORI )+(cSQLAlias)->( D1_SERIORI ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , cFilAnt } )
									nPos1 := len(aVetAnaO)
								EndIf
							EndIf
							cQuebra1 := (cSQLAlias)->( D1_FILIAL )+(cSQLAlias)->( D1_NFORI )+(cSQLAlias)->( D1_SERIORI )
							nSlvPos1 := nPos1
						Else
							nPos1 := nSlvPos1
						EndIf
					Case cTipo == "TPTT" // Oficina - Tipo de Publico / Tipo de Tempo
						If cQuebra1 <> (cSQLAlias)->( VOI_SITTPO )
							nPos1 := aScan(aVetTPTT,{|x| x[1] == (cSQLAlias)->( VOI_SITTPO )+space(10) })
							If nPos1 <= 0
								cDescri := space(5)+UPPER(X3CBOXDESC("VOI_SITTPO",(cSQLAlias)->( VOI_SITTPO )))
								aAdd( aVetTPTT , { (cSQLAlias)->( VOI_SITTPO )+space(10) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
								nPos1 := len(aVetTPTT)
							EndIf
							cQuebra1 := (cSQLAlias)->( VOI_SITTPO )
							nSlvPos1 := nPos1
						Else
							nPos1 := nSlvPos1
						EndIf
						nPos2 := aScan(aVetTPTT,{|x| x[1] == (cSQLAlias)->( VOI_SITTPO )+(cSQLAlias)->( VOO_TIPTEM ) })
						If nPos2 <= 0
							cDescri := space(10)+(cSQLAlias)->( VOO_TIPTEM )+" - "+(cSQLAlias)->( VOI_DESTTE )
							aAdd( aVetTPTT , { (cSQLAlias)->( VOI_SITTPO )+(cSQLAlias)->( VOO_TIPTEM ) , cDescri , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
							nPos2 := len(aVetTPTT)
						EndIf
					Case cTipo == "VEND" // Ranking Vendedores
						If cQuebra1 <> (cSQLAlias)->( F2_VEND1 )
							nPos1 := aScan(aVetVEND,{|x| x[2]+x[1] == "1"+(cSQLAlias)->( F2_VEND1 ) })
							If nPos1 <= 0
								SA3->(DbSetOrder(1))
								SA3->(MsSeek(cFilSA3+(cSQLAlias)->( F2_VEND1 )))
								cDescri := " - "+SA3->A3_NOME
								aAdd( aVetVEND , { (cSQLAlias)->( F2_VEND1 ) , "1" , 0 , cDescri } )
								nPos1 := len(aVetVEND)
							EndIf
							cQuebra1 := (cSQLAlias)->( F2_VEND1 )
							nSlvPos1 := nPos1
						Else
							nPos1 := nSlvPos1
						EndIf
				EndCase

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Valores                     ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				nVlr03 := (cSQLAlias)->( D1_TOTAL ) - (cSQLAlias)->( D1_VALDESC ) + (cSQLAlias)->( D2_ICMSRET ) // + (cSQLAlias)->( D1_VALDESC ) + (cSQLAlias)->( D1_VALIPI ) + (cSQLAlias)->( D1_DESPESA ) + (cSQLAlias)->( D1_SEGURO ) + (cSQLAlias)->( D1_VALFRE ) + (cSQLAlias)->( D2_ICMSRET ) // Valor Devolucao
				nVlr04 := (cSQLAlias)->( D1_TOTAL ) - (cSQLAlias)->( D1_VALDESC ) // Produtos
				nVlr05 := (cSQLAlias)->( D1_VALICM )    // ICMS Op
				if (cSQLAlias)->F4_SITTRIB  == "10" .OR. (cSQLAlias)->F4_SITTRIB  == "30" .OR. (cSQLAlias)->F4_SITTRIB  == "70" 
					nVlr06 := (cSQLAlias)->( D1_ICMSRET )   // ICMS ST
				Else
					nVlr06 := 0
				Endif	
				nVlr07 := (cSQLAlias)->( D1_VALIMP6 )   // PIS
				nVlr08 := (cSQLAlias)->( D1_VALIMP5 )   // COFINS
				nVlr09 := 0                             // ICMS ST (Ressar)
				nVlr10 := 0                             // ICMS OP (Ressar)
				//

				If cEstEmp $ cEstResST+cEstResOP .and. (nVlr05+nVlr06) > 0 // Estado da Empresa/Filial esta entre os Estados com Ressarcimentos
				   cQuery := "  SELECT SD1.D1_ICMSRET , SD1.D1_VALICM , SD1.D1_QUANT FROM "+cNamSD1+" SD1 "
				   cQuery += "    JOIN "+cNamSF4+" SF4 ON ( SF4.F4_FILIAL = '"+cFilSF4+"' AND SF4.F4_CODIGO = SD1.D1_TES AND ( SF4.F4_OPEMOV = '01' OR SF4.F4_OPEMOV = '03' ) AND SF4.D_E_L_E_T_=' ' ) "
				   cQuery += "   WHERE SD1.D1_FILIAL='"+cFilSD1+"' AND SD1.D1_COD='"+(cSQLAlias)->( D2_COD )+"' AND SD1.D1_DTDIGIT<='"+(cSQLAlias)->( F2_EMISSAO )+"' AND SD1.D1_ICMSRET > 0 AND SD1.D_E_L_E_T_=' ' "
				   cQuery += "ORDER BY SD1.D1_DTDIGIT DESC "
				   dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlSD1, .F., .T. )
				   If !(cSQLAlSD1)->(Eof())
				   	  If cEstEmp $ cEstResST    
				         nVlr09 := ( ( (cSQLAlSD1)->( D1_ICMSRET ) / (cSQLAlSD1)->( D1_QUANT ) ) * (cSQLAlias)->( D2_QUANT ) ) // ICMS ST (Ressar)
		 			  Endif
				   	  If cEstEmp $ cEstResOP
				      	 nVlr10 := ( ( (cSQLAlSD1)->( D1_VALICM  ) / (cSQLAlSD1)->( D1_QUANT ) ) * (cSQLAlias)->( D2_QUANT ) ) // ICMS OP (Ressar)
				   	  EndIf
				   Endif	  
			       (cSQLAlSD1)->(dbCloseArea())
				EndIf

				//
				nVlr11 := (cSQLAlias)->( D1_VALDESC )   // Desconto
				nVlr12 := (cSQLAlias)->( D1_VALFRE ) + (cSQLAlias)->( D1_DESPESA )    // Frete + Desp
				nVlr14 := (cSQLAlias)->( D1_CUSTO )   // Valor Custo

				//////////////////////////////////////////////////////////////////////////////////////
				//                                                                                  //
				// Os valores 13 e 15 forใo trocados e sใo feitos atrav้s de fun็๕es estแticas      //
				//                                                                                  //
				//////////////////////////////////////////////////////////////////////////////////////

				For ni := 1 to 2
					If ni == 2
						nPos1 := 1 // Total Geral dos Vetores
					EndIf
					Do Case
						Case cTipo == "FIL" // Filiais
							For ny := 3 to 15
								aVetFilT[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
									aVetFilB[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
									aVetFilO[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								EndIf
							Next
						Case cTipo == "VNDE" // Vendedores
							For ny := 3 to 15
								aVetVenT[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
									aVetVenB[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
									aVetVenO[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								EndIf
							Next
						Case cTipo == "MARCA" // Marcas
							For ny := 3 to 15
								aVetMarT[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
									aVetMarB[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
									aVetMarO[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								EndIf
							Next
						Case cTipo == "DIA" // Dias
							For ny := 3 to 15
								aVetDiaT[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
									aVetDiaB[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
									aVetDiaO[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								EndIf
							Next
						Case cTipo == "GRP" // Grupos
							For ny := 3 to 15
								aVetGrpT[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
									aVetGrpB[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
									aVetGrpO[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								EndIf
							Next
						Case cTipo == "ITE" // Itens
							For ny := 3 to 15
								aVetIteT[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
									aVetIteB[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
									aVetIteO[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								EndIf
							Next
						Case cTipo == "ANA" // Analitico
							For ny := 3 to 15
								If (cSQLAlias)->( F2_PREFORI ) == cPrefBAL // Balcao
									aVetAnaB[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								Else //(cSQLAlias)->( F2_PREFORI ) == cPrefOFI // Oficina
									aVetAnaO[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								EndIf
							Next
						Case cTipo == "TPTT" // Oficina - Tipo de Publico / Tipo de Tempo
							For ny := 3 to 15
								aVetTPTT[nPos1,ny] -= &("nVlr"+strzero(ny,2))
								If nPos1 <> 1 // Total por Tipo de Publico / Tipo de Tempo
									aVetTPTT[nPos2,ny] -= &("nVlr"+strzero(ny,2))
								EndIf
							Next
						Case cTipo == "VEND" // Ranking Vendedores
							aVetVEND[nPos1,3] -= nVlr03 // Valor Devolucao
					EndCase
				Next

				////////////////////////////////////////////////////////////////////
				//                                                                //
				// Adi็ใo das informa็๕es a respeito do prazo m้dio de vendas PMV //
				//                                                                //
				////////////////////////////////////////////////////////////////////
                                                                                                         
				If aFiltro[24] == STR0069
					cLbl := IIF(!Empty( STOD(cQuebra1) ), DTOC(STOD(cQuebra1)), cQuebra1)// Se for data, sera mostrada quebra como uma data formato br
					If aScan(aPMVDataEnt[nPilha],{|x| x:GetValue('Quebra')+ x:GetValue('D1_LOJA')  + x:GetValue('D1_FORNECE')  + x:GetValue('D1_DOC')  + x:GetValue('D1_SERIE')  + x:GetValue('E2_FILIAL') == ;
																					  cLbl                + (cSQLAlias)->(D1_LOJA) + (cSQLAlias)->(D1_FORNECE) + (cSQLAlias)->(D1_DOC) + (cSQLAlias)->(D1_SERIE) + cFilSE2}) == 0
						AADD( aPMVDataEnt[nPilha], Mil_DataContainer():New({ ;
							{'Quebra'     , cLbl                      },;
							{'D1_LOJA'    , (cSQLAlias)->(D1_LOJA)    },;
							{'D1_FORNECE' , (cSQLAlias)->(D1_FORNECE) },;
							{'D1_DOC'     , (cSQLAlias)->(D1_DOC)     },;
							{'D1_SERIE'   , (cSQLAlias)->(D1_SERIE)   },;
							{'D1_PREFORI' , (cSQLAlias)->(F2_PREFORI) },;
							{'E2_FILIAL'  , cFilSE2                   } ;
						}))
	    			Endif
	    			Endif
				(cSQLAlias)->(dbSkip())
			EndDo
			(cSQLAlias)->(dbCloseArea())
		Next
	EndIf
Next
cFilAnt := cBkpFilAnt // Volta Empresa/Filial
Do Case
	Case cTipo == "FIL" // Filiais
		If len(aVetFilT) <= 1
			aAdd( aVetFilT , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			aAdd( aVetFilB , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			aAdd( aVetFilO , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		Else
			aAux := {}
			For ni := 1 to len(aVetFilB)
				If aVetFilB[ni,3] <> 0
					aAdd(aAux,aClone(aVetFilB[ni]))
				EndIf
			Next
			aVetFilB := aClone(aAux)
			If len(aVetFilB) == 0
				aAdd( aVetFilB , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			EndIf
			aAux := {}
			For ni := 1 to len(aVetFilO)
				If aVetFilO[ni,3] <> 0
					aAdd(aAux,aClone(aVetFilO[ni]))
				EndIf
			Next
			aVetFilO := aClone(aAux)
			If len(aVetFilO) == 0
				aAdd( aVetFilO , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			EndIf
		EndIf
	Case cTipo == "VNDE" // Vendedores
		If len(aVetVenT) <= 1
			aAdd( aVetVenT , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			aAdd( aVetVenB , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			aAdd( aVetVenO , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		Else
			aAux := {}
			For ni := 1 to len(aVetVenB)
				If aVetVenB[ni,3] <> 0
					aAdd(aAux,aClone(aVetVenB[ni]))
				EndIf
			Next
			aVetVenB := aClone(aAux)
			If len(aVetVenB) == 0
				aAdd( aVetVenB , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			EndIf
			aAux := {}
			For ni := 1 to len(aVetVenO)
				If aVetVenO[ni,3] <> 0
					aAdd(aAux,aClone(aVetVenO[ni]))
				EndIf
			Next
			aVetVenO := aClone(aAux)
			If len(aVetVenO) == 0
				aAdd( aVetVenO , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			EndIf
		EndIf
	Case cTipo == "MARCA" // Marcas
		If len(aVetMarT) <= 1
			aAdd( aVetMarT , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			aAdd( aVetMarB , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			aAdd( aVetMarO , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		Else
			aAux := {}
			For ni := 1 to len(aVetMarB)
				If aVetMarB[ni,3] <> 0
					aAdd(aAux,aClone(aVetMarB[ni]))
				EndIf
			Next
			aVetMarB := aClone(aAux)
			If len(aVetMarB) == 0
				aAdd( aVetMarB , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			EndIf
			aAux := {}
			For ni := 1 to len(aVetMarO)
				If aVetMarO[ni,3] <> 0
					aAdd(aAux,aClone(aVetMarO[ni]))
				EndIf
			Next
			aVetMarO := aClone(aAux)
			If len(aVetMarO) == 0
				aAdd( aVetMarO , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			EndIf
		EndIf
	Case cTipo == "DIA" // Dias
		If len(aVetDiaT) <= 1
			aAdd( aVetDiaT , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			aAdd( aVetDiaB , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			aAdd( aVetDiaO , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		Else
			aAux := {}
			For ni := 1 to len(aVetDiaB)
				If aVetDiaB[ni,3] <> 0
					aAdd(aAux,aClone(aVetDiaB[ni]))
				EndIf
			Next
			aVetDiaB := aClone(aAux)
			If len(aVetDiaB) == 0
				aAdd( aVetDiaB , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			EndIf
			aAux := {}
			For ni := 1 to len(aVetDiaO)
				If aVetDiaO[ni,3] <> 0
					aAdd(aAux,aClone(aVetDiaO[ni]))
				EndIf
			Next
			aVetDiaO := aClone(aAux)
			If len(aVetDiaO) == 0
				aAdd( aVetDiaO , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			EndIf
		EndIf
	Case cTipo == "GRP" // Grupos
		If len(aVetGrpT) <= 1
			aAdd( aVetGrpT , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			aAdd( aVetGrpB , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			aAdd( aVetGrpO , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		Else
			aAux := {}
			For ni := 1 to len(aVetGrpB)
				If aVetGrpB[ni,3] <> 0
					aAdd(aAux,aClone(aVetGrpB[ni]))
				EndIf
			Next
			aVetGrpB := aClone(aAux)
			If len(aVetGrpB) == 0
				aAdd( aVetGrpB , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			EndIf
			aAux := {}
			For ni := 1 to len(aVetGrpO)
				If aVetGrpO[ni,3] <> 0
					aAdd(aAux,aClone(aVetGrpO[ni]))
				EndIf
			Next
			aVetGrpO := aClone(aAux)
			If len(aVetGrpO) == 0
				aAdd( aVetGrpO , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			EndIf
		EndIf
	Case cTipo == "ITE" // Itens
		If len(aVetIteT) <= 1
			aAdd( aVetIteT , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			aAdd( aVetIteB , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			aAdd( aVetIteO , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
		Else
			aAux := {}
			For ni := 1 to len(aVetIteB)
				If aVetIteB[ni,3] <> 0
					aAdd(aAux,aClone(aVetIteB[ni]))
				EndIf
			Next
			aVetIteB := aClone(aAux)
			If len(aVetIteB) == 0
				aAdd( aVetIteB , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			EndIf
			aAux := {}
			For ni := 1 to len(aVetIteO)
				If aVetIteO[ni,3] <> 0
					aAdd(aAux,aClone(aVetIteO[ni]))
				EndIf
			Next
			aVetIteO := aClone(aAux)
			If len(aVetIteO) == 0
				aAdd( aVetIteO , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 } )
			EndIf
		EndIf
	Case cTipo == "ANA" // Analitico
		If len(aVetAnaB) <= 1
			aAdd( aVetAnaB , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , "" , 0 } )
		EndIf
		If len(aVetAnaO) <= 1
			aAdd( aVetAnaO , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , "" , 0 } )
		EndIf
	Case cTipo == "TPTT" // Oficina - Tipo de Publico / Tipo de Tempo
		If len(aVetTPTT) <= 1
			aAdd( aVetTPTT , { "" , "" , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 0 , 03 } )
		EndIf
	Case cTipo == "VEND" // Ranking Vendedores
		If len(aVetVEND) <= 1
			aAdd( aVetVEND , { "" , "1" , 0 , "" } )
		EndIf
EndCase
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_DIA   บ Autor ณ Andre Luis Almeida บ Data ณ  28/06/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Lista Dia - Pecas (Balcao/Oficina)                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_DIA(cMar,cBalOfi,nLinha,cTitTotal)
Local aObjects  := {} , aInfo := {}, aPos := {}
Local aSizeHalf := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local nListBox  := 1
Default cBalOfi   := "T"
Default nLinha    := 1
Default cTitTotal := STR0035 // Total Geral
If nLinha == 1 // Total
	cMar := ""
EndIf
FS_GRVFILTR(aFiltro[14],cBalOfi,aFiltro[16],cMar,"","","","DIA") // Filial / TotalBalcaoOficina / Vendedor / Marca / Dia / Grupo / Item / TelaAtual
aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Total
If aFiltro[15] == "T" // Total ( mostra todos os Listbox )
	aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Balcao
	aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Oficina
EndIf
aPos := MsObjSize( aInfo, aObjects )
FS_MONTAVET("DIA",cTitTotal) // Monta Vetores dos Dias
DEFINE MSDIALOG oConPecDia FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE (cCadastro+" - "+STR0003) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS // Dias
////////////////////////////////
// TOTAL ( BALCAO + OFICINA ) //
////////////////////////////////
If aFiltro[15] == "T" // Total ( mostra todos os Listbox )
	@ aPos[1,1],aPos[1,2] LISTBOX oLbDiaT FIELDS HEADER STR0036,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Dias ( Balcao + Oficina )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[1,4]-2,aPos[1,3]-aPos[1,1]-3 OF oConPecDia PIXEL ON ;
	DBLCLICK FS_GRP(aVetDiaT[oLbDiaT:nAt,01],"T",oLbDiaT:nAt,Alltrim(cTitTotal)+IIf(Alltrim(cTitTotal)<>Alltrim(aVetDiaT[oLbDiaT:nAt,01])," - "+Alltrim(aVetDiaT[oLbDiaT:nAt,01])+IIf(!Empty(aVetDiaT[oLbDiaT:nAt,02])," - "+Alltrim(aVetDiaT[oLbDiaT:nAt,02]),""),""))
	oLbDiaT:SetArray(aVetDiaT)
	oLbDiaT:bLine := { || { IIf(oLbDiaT:nAt<>1,space(5),"")+Alltrim(aVetDiaT[oLbDiaT:nAt,01])+IIf(!Empty(aVetDiaT[oLbDiaT:nAt,02])," - "+aVetDiaT[oLbDiaT:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetDiaT[oLbDiaT:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetDiaT[oLbDiaT:nAt,03]/aVetDiaT[1,03])*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetDiaT[oLbDiaT:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaT[oLbDiaT:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaT[oLbDiaT:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaT[oLbDiaT:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaT[oLbDiaT:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaT[oLbDiaT:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaT[oLbDiaT:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaT[oLbDiaT:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaT[oLbDiaT:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetDiaT[oLbDiaT:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaT[oLbDiaT:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetDiaT[oLbDiaT:nAt]) - OC47DespCompra(aVetDiaT[oLbDiaT:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetDiaT[oLbDiaT:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetDiaT[oLbDiaT:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetDiaT[oLbDiaT:nAt],"FatLiq"), OC47DespCompra(aVetDiaT[oLbDiaT:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetDiaT[oLbDiaT:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( 'Todos', aVetDiaT, oLbDiaT:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetDiaT[oLbDiaT:nAt]), "@E 9999.99") + "%");
	}}
EndIf
////////////////////////////////
// BALCAO                     //
////////////////////////////////
If aFiltro[15] == "T" .or. aFiltro[15] == "B" // Total ( mostra todos os Listbox ) ou Balcao
	If aFiltro[15] == "T"
		nListBox := 2 // 2o.ListBox
	Else
		nListBox := 1 // Somente 1 ListBox
	EndIf
	@ aPos[nListBox,1],aPos[nListBox,2] LISTBOX oLbDiaB FIELDS HEADER STR0037,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Dias ( Balcao )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[nListBox,4]-2,aPos[nListBox,3]-aPos[nListBox,1]-3 OF oConPecDia PIXEL ON ;
	DBLCLICK FS_GRP(aVetDiaB[oLbDiaB:nAt,01],"B",oLbDiaB:nAt,Alltrim(cTitTotal)+IIf(Alltrim(cTitTotal)<>Alltrim(aVetDiaB[oLbDiaB:nAt,01])," - "+Alltrim(aVetDiaB[oLbDiaB:nAt,01])+IIf(!Empty(aVetDiaB[oLbDiaB:nAt,02])," - "+Alltrim(aVetDiaB[oLbDiaB:nAt,02]),""),""))
	oLbDiaB:SetArray(aVetDiaB)
	oLbDiaB:bLine := { || { IIf(oLbDiaB:nAt<>1,space(5),"")+Alltrim(aVetDiaB[oLbDiaB:nAt,01])+IIf(!Empty(aVetDiaB[oLbDiaB:nAt,02])," - "+aVetDiaB[oLbDiaB:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetDiaB[oLbDiaB:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetDiaB[oLbDiaB:nAt,03]/IIf(nListBox<>1.and.oLbDiaB:nAt==1,aVetDiaT[1,03],aVetDiaB[1,03]))*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetDiaB[oLbDiaB:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaB[oLbDiaB:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaB[oLbDiaB:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaB[oLbDiaB:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaB[oLbDiaB:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaB[oLbDiaB:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaB[oLbDiaB:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaB[oLbDiaB:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaB[oLbDiaB:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetDiaB[oLbDiaB:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaB[oLbDiaB:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetDiaB[oLbDiaB:nAt]) - OC47DespCompra(aVetDiaB[oLbDiaB:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetDiaB[oLbDiaB:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetDiaB[oLbDiaB:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetDiaB[oLbDiaB:nAt],"FatLiq"), OC47DespCompra(aVetDiaB[oLbDiaB:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetDiaB[oLbDiaB:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( cPrefBAL, aVetDiaB, oLbDiaB:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetDiaB[oLbDiaB:nAt]), "@E 9999.99") + "%");
	}}
EndIf
////////////////////////////////
// OFICINA                    //
////////////////////////////////
If aFiltro[15] == "T" .or. aFiltro[15] == "O" // Total ( mostra todos os Listbox ) ou Oficina
	If aFiltro[15] == "T"
		nListBox := 3 // 3o.ListBox
	Else
		nListBox := 1 // Somente 1 ListBox
	EndIf
	@ aPos[nListBox,1],aPos[nListBox,2] LISTBOX oLbDiaO FIELDS HEADER STR0038,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Dias ( Oficina )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[nListBox,4]-2,aPos[nListBox,3]-aPos[nListBox,1]-3 OF oConPecDia PIXEL ON ;
	DBLCLICK FS_GRP(aVetDiaO[oLbDiaO:nAt,01],"O",oLbDiaO:nAt,Alltrim(cTitTotal)+IIf(Alltrim(cTitTotal)<>Alltrim(aVetDiaO[oLbDiaO:nAt,01])," - "+Alltrim(aVetDiaO[oLbDiaO:nAt,01])+IIf(!Empty(aVetDiaO[oLbDiaO:nAt,02])," - "+Alltrim(aVetDiaO[oLbDiaO:nAt,02]),""),""))
	oLbDiaO:SetArray(aVetDiaO)
	oLbDiaO:bLine := { || { IIf(oLbDiaO:nAt<>1,space(5),"")+Alltrim(aVetDiaO[oLbDiaO:nAt,01])+IIf(!Empty(aVetDiaO[oLbDiaO:nAt,02])," - "+aVetDiaO[oLbDiaO:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetDiaO[oLbDiaO:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetDiaO[oLbDiaO:nAt,03]/IIf(nListBox<>1.and.oLbDiaO:nAt==1,aVetDiaT[1,03],aVetDiaO[1,03]))*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetDiaO[oLbDiaO:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaO[oLbDiaO:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaO[oLbDiaO:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaO[oLbDiaO:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaO[oLbDiaO:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaO[oLbDiaO:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaO[oLbDiaO:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaO[oLbDiaO:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaO[oLbDiaO:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetDiaO[oLbDiaO:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetDiaO[oLbDiaO:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetDiaO[oLbDiaO:nAt]) - OC47DespCompra(aVetDiaO[oLbDiaO:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetDiaO[oLbDiaO:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetDiaO[oLbDiaO:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetDiaO[oLbDiaO:nAt],"FatLiq"), OC47DespCompra(aVetDiaO[oLbDiaO:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetDiaO[oLbDiaO:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( cPrefOFI, aVetDiaO, oLbDiaO:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetDiaO[oLbDiaO:nAt]), "@E 9999.99") + "%");
	}}
EndIf
ACTIVATE MSDIALOG oConPecDia ON INIT EnchoiceBar(oConPecDia,{ || oConPecDia:End() }, { || oConPecDia:End() },,aNewBotV1)
FS_GRVFILTR(aFiltro[14],cBalOfi,aFiltro[16],"","","","","MARCA", .T.) // Filial / TotalBalcaoOficina / Vendedor / Marca / Dia / Grupo / Item / TelaAtual
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_GRP   บ Autor ณ Andre Luis Almeida บ Data ณ  29/06/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Lista Grupos - Pecas (Balcao/Oficina)                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GRP(cDia,cBalOfi,nLinha,cTitTotal)
Local aObjects    := {} , aInfo := {}, aPos := {}
Local aSizeHalf   := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local nListBox    := 1
Default cBalOfi   := "T"
Default nLinha    := 1
Default cTitTotal := STR0035 // Total Geral
If nLinha == 1 // Total
	cDia := ""
EndIf
FS_GRVFILTR(aFiltro[14],cBalOfi,aFiltro[16],aFiltro[17],cDia,"","","GRP") // Filial / TotalBalcaoOficina / Vendedor / Marca / Dia / Grupo / Item / TelaAtual
aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Total
If aFiltro[15] == "T" // Total ( mostra todos os Listbox )
	aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Balcao
	aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Oficina
EndIf
aPos := MsObjSize( aInfo, aObjects )
FS_MONTAVET("GRP",cTitTotal) // Monta Vetores dos Grupos
DEFINE MSDIALOG oConPecGrp FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE (cCadastro+" - "+STR0004) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS // Grupos
////////////////////////////////
// TOTAL ( BALCAO + OFICINA ) //
////////////////////////////////
If aFiltro[15] == "T" // Total ( mostra todos os Listbox )
	@ aPos[1,1],aPos[1,2] LISTBOX oLbGrpT FIELDS HEADER STR0039,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Grupos ( Balcao + Oficina )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[1,4]-2,aPos[1,3]-aPos[1,1]-3 OF oConPecGrp PIXEL ON ;
	DBLCLICK FS_ITE(aVetGrpT[oLbGrpT:nAt,01],"T",oLbGrpT:nAt,Alltrim(cTitTotal)+IIf(Alltrim(cTitTotal)<>Alltrim(aVetGrpT[oLbGrpT:nAt,01])," - "+Alltrim(aVetGrpT[oLbGrpT:nAt,01])+IIf(!Empty(aVetGrpT[oLbGrpT:nAt,02])," - "+Alltrim(aVetGrpT[oLbGrpT:nAt,02]),""),""))
	oLbGrpT:SetArray(aVetGrpT)
	oLbGrpT:bLine := { || { IIf(oLbGrpT:nAt<>1,space(5),"")+Alltrim(aVetGrpT[oLbGrpT:nAt,01])+IIf(!Empty(aVetGrpT[oLbGrpT:nAt,02])," - "+aVetGrpT[oLbGrpT:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetGrpT[oLbGrpT:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetGrpT[oLbGrpT:nAt,03]/aVetGrpT[1,03])*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetGrpT[oLbGrpT:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpT[oLbGrpT:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpT[oLbGrpT:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpT[oLbGrpT:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpT[oLbGrpT:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpT[oLbGrpT:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpT[oLbGrpT:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpT[oLbGrpT:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpT[oLbGrpT:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetGrpT[oLbGrpT:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpT[oLbGrpT:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetGrpT[oLbGrpT:nAt]) - OC47DespCompra(aVetGrpT[oLbGrpT:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetGrpT[oLbGrpT:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetGrpT[oLbGrpT:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetGrpT[oLbGrpT:nAt],"FatLiq"), OC47DespCompra(aVetGrpT[oLbGrpT:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetGrpT[oLbGrpT:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( 'Todos', aVetGrpT, oLbGrpT:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetGrpT[oLbGrpT:nAt]), "@E 9999.99") + "%");
	}}
EndIf
////////////////////////////////
// BALCAO                     //
////////////////////////////////
If aFiltro[15] == "T" .or. aFiltro[15] == "B" // Total ( mostra todos os Listbox ) ou Balcao
	If aFiltro[15] == "T"
		nListBox := 2 // 2o.ListBox
	Else
		nListBox := 1 // Somente 1 ListBox
	EndIf
	@ aPos[nListBox,1],aPos[nListBox,2] LISTBOX oLbGrpB FIELDS HEADER STR0040,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Grupos ( Balcao )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[nListBox,4]-2,aPos[nListBox,3]-aPos[nListBox,1]-3 OF oConPecGrp PIXEL ON ;
	DBLCLICK FS_ITE(aVetGrpB[oLbGrpB:nAt,01],"B",oLbGrpB:nAt,Alltrim(cTitTotal)+IIf(Alltrim(cTitTotal)<>Alltrim(aVetGrpB[oLbGrpB:nAt,01])," - "+Alltrim(aVetGrpB[oLbGrpB:nAt,01])+IIf(!Empty(aVetGrpB[oLbGrpB:nAt,08])," - "+Alltrim(aVetGrpB[oLbGrpB:nAt,08]),""),""))
	oLbGrpB:SetArray(aVetGrpB)
	oLbGrpB:bLine := { || { IIf(oLbGrpB:nAt<>1,space(5),"")+Alltrim(aVetGrpB[oLbGrpB:nAt,01])+IIf(!Empty(aVetGrpB[oLbGrpB:nAt,02])," - "+aVetGrpB[oLbGrpB:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetGrpB[oLbGrpB:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetGrpB[oLbGrpB:nAt,03]/IIf(nListBox<>1.and.oLbGrpB:nAt==1,aVetGrpT[1,03],aVetGrpB[1,03]))*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetGrpB[oLbGrpB:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpB[oLbGrpB:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpB[oLbGrpB:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpB[oLbGrpB:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpB[oLbGrpB:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpB[oLbGrpB:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpB[oLbGrpB:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpB[oLbGrpB:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpB[oLbGrpB:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetGrpB[oLbGrpB:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpB[oLbGrpB:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetGrpB[oLbGrpB:nAt]) - OC47DespCompra(aVetGrpB[oLbGrpB:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetGrpB[oLbGrpB:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetGrpB[oLbGrpB:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetGrpB[oLbGrpB:nAt],"FatLiq"), OC47DespCompra(aVetGrpB[oLbGrpB:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetGrpB[oLbGrpB:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( cPrefBAL, aVetGrpB, oLbGrpB:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetGrpB[oLbGrpB:nAt]), "@E 9999.99") + "%");
	}}
EndIf
////////////////////////////////
// OFICINA                    //
////////////////////////////////
If aFiltro[15] == "T" .or. aFiltro[15] == "O" // Total ( mostra todos os Listbox ) ou Oficina
	If aFiltro[15] == "T"
		nListBox := 3 // 3o.ListBox
	Else
		nListBox := 1 // Somente 1 ListBox
	EndIf
	@ aPos[nListBox,1],aPos[nListBox,2] LISTBOX oLbGrpO FIELDS HEADER STR0041,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Grupos ( Oficina )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[nListBox,4]-2,aPos[nListBox,3]-aPos[nListBox,1]-3 OF oConPecGrp PIXEL ON ;
	DBLCLICK FS_ITE(aVetGrpO[oLbGrpO:nAt,01],"O",oLbGrpO:nAt,Alltrim(cTitTotal)+IIf(Alltrim(cTitTotal)<>Alltrim(aVetGrpO[oLbGrpO:nAt,01])," - "+Alltrim(aVetGrpO[oLbGrpO:nAt,01])+IIf(!Empty(aVetGrpO[oLbGrpO:nAt,02])," - "+Alltrim(aVetGrpO[oLbGrpO:nAt,02]),""),""))
	oLbGrpO:SetArray(aVetGrpO)
	oLbGrpO:bLine := { || { IIf(oLbGrpO:nAt<>1,space(5),"")+Alltrim(aVetGrpO[oLbGrpO:nAt,01])+IIf(!Empty(aVetGrpO[oLbGrpO:nAt,02])," - "+aVetGrpO[oLbGrpO:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetGrpO[oLbGrpO:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetGrpO[oLbGrpO:nAt,03]/IIf(nListBox<>1.and.oLbGrpO:nAt==1,aVetGrpT[1,03],aVetGrpO[1,03]))*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetGrpO[oLbGrpO:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpO[oLbGrpO:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpO[oLbGrpO:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpO[oLbGrpO:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpO[oLbGrpO:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpO[oLbGrpO:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpO[oLbGrpO:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpO[oLbGrpO:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpO[oLbGrpO:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetGrpO[oLbGrpO:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetGrpO[oLbGrpO:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetGrpO[oLbGrpO:nAt]) - OC47DespCompra(aVetGrpO[oLbGrpO:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetGrpO[oLbGrpO:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetGrpO[oLbGrpO:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetGrpO[oLbGrpO:nAt],"FatLiq"), OC47DespCompra(aVetGrpO[oLbGrpO:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetGrpO[oLbGrpO:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( cPrefOFI, aVetGrpO, oLbGrpO:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetGrpO[oLbGrpO:nAt]), "@E 9999.99") + "%");
	}}
EndIf
ACTIVATE MSDIALOG oConPecGrp ON INIT EnchoiceBar(oConPecGrp,{ || oConPecGrp:End() }, { || oConPecGrp:End() },,aNewBotV1)
FS_GRVFILTR(aFiltro[14],cBalOfi,aFiltro[16],aFiltro[17],"","","","DIA", .T.) // Filial / TotalBalcaoOficina / Vendedor / Marca / Dia / Grupo / Item / TelaAtual
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_ITE   บ Autor ณ Andre Luis Almeida บ Data ณ  29/06/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Lista Itens - Pecas (Balcao/Oficina)                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_ITE(cGrp,cBalOfi,nLinha,cTitTotal)
Local aObjects    := {} , aInfo := {}, aPos := {}
Local aSizeHalf   := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local nListBox    := 1
Default cBalOfi   := "T"
Default nLinha    := 1
Default cTitTotal := STR0035 // Total Geral
If nLinha == 1 // Total
	cGrp := ""
EndIf
FS_GRVFILTR(aFiltro[14],cBalOfi,aFiltro[16],aFiltro[17],aFiltro[18],cGrp,"","ITE") // Filial / TotalBalcaoOficina / Vendedor / Marca / Dia / Grupo / Item / TelaAtual
aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Total
If aFiltro[15] == "T" // Total ( mostra todos os Listbox )
	aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Balcao
	aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Oficina
EndIf
aPos := MsObjSize( aInfo, aObjects )
FS_MONTAVET("ITE",cTitTotal) // Monta Vetores dos Itens
DEFINE MSDIALOG oConPecIte FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE (cCadastro+" - "+STR0005) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS // Itens
////////////////////////////////
// TOTAL ( BALCAO + OFICINA ) //
////////////////////////////////
If aFiltro[15] == "T" // Total ( mostra todos os Listbox )
	@ aPos[1,1],aPos[1,2] LISTBOX oLbIteT FIELDS HEADER STR0042,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Itens ( Balcao + Oficina )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[1,4]-2,aPos[1,3]-aPos[1,1]-3 OF oConPecIte PIXEL ON ;
	DBLCLICK FS_ANA(aVetIteT[oLbIteT:nAt,01],"T",oLbIteT:nAt,Alltrim(cTitTotal)+IIf(Alltrim(cTitTotal)<>Alltrim(aVetIteT[oLbIteT:nAt,01])," - "+Alltrim(aVetIteT[oLbIteT:nAt,01])+IIf(!Empty(aVetIteT[oLbIteT:nAt,02])," - "+Alltrim(aVetIteT[oLbIteT:nAt,02]),""),""))
	oLbIteT:SetArray(aVetIteT)
	oLbIteT:bLine := { || { IIf(oLbIteT:nAt<>1,space(5),"")+Alltrim(aVetIteT[oLbIteT:nAt,01])+IIf(!Empty(aVetIteT[oLbIteT:nAt,02])," - "+aVetIteT[oLbIteT:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetIteT[oLbIteT:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetIteT[oLbIteT:nAt,03]/aVetIteT[1,03])*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetIteT[oLbIteT:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteT[oLbIteT:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteT[oLbIteT:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteT[oLbIteT:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteT[oLbIteT:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteT[oLbIteT:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteT[oLbIteT:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteT[oLbIteT:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteT[oLbIteT:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetIteT[oLbIteT:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteT[oLbIteT:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetIteT[oLbIteT:nAt]) - OC47DespCompra(aVetIteT[oLbIteT:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetIteT[oLbIteT:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetIteT[oLbIteT:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetIteT[oLbIteT:nAt],"FatLiq"), OC47DespCompra(aVetIteT[oLbIteT:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetIteT[oLbIteT:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( 'Todos', aVetIteT, oLbIteT:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetIteT[oLbIteT:nAt]), "@E 9999.99") + "%");
	}}
EndIf
////////////////////////////////
// BALCAO                     //
////////////////////////////////
If aFiltro[15] == "T" .or. aFiltro[15] == "B" // Total ( mostra todos os Listbox ) ou Balcao
	If aFiltro[15] == "T"
		nListBox := 2 // 2o.ListBox
	Else
		nListBox := 1 // Somente 1 ListBox
	EndIf
	@ aPos[nListBox,1],aPos[nListBox,2] LISTBOX oLbIteB FIELDS HEADER STR0043,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Itens ( Balcao )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[nListBox,4]-2,aPos[nListBox,3]-aPos[nListBox,1]-3 OF oConPecIte PIXEL ON ;
	DBLCLICK FS_ANA(aVetIteB[oLbIteB:nAt,01],"B",oLbIteB:nAt,Alltrim(cTitTotal)+IIf(Alltrim(cTitTotal)<>Alltrim(aVetIteB[oLbIteB:nAt,01])," - "+Alltrim(aVetIteB[oLbIteB:nAt,01])+IIf(!Empty(aVetIteB[oLbIteB:nAt,08])," - "+Alltrim(aVetIteB[oLbIteB:nAt,08]),""),""))
	oLbIteB:SetArray(aVetIteB)
	oLbIteB:bLine := { || { IIf(oLbIteB:nAt<>1,space(5),"")+Alltrim(aVetIteB[oLbIteB:nAt,01])+IIf(!Empty(aVetIteB[oLbIteB:nAt,02])," - "+aVetIteB[oLbIteB:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetIteB[oLbIteB:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetIteB[oLbIteB:nAt,03]/IIf(nListBox<>1.and.oLbIteB:nAt==1,aVetIteT[1,03],aVetIteB[1,03]))*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetIteB[oLbIteB:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteB[oLbIteB:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteB[oLbIteB:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteB[oLbIteB:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteB[oLbIteB:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteB[oLbIteB:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteB[oLbIteB:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteB[oLbIteB:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteB[oLbIteB:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetIteB[oLbIteB:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteB[oLbIteB:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetIteB[oLbIteB:nAt]) - OC47DespCompra(aVetIteB[oLbIteB:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetIteB[oLbIteB:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetIteB[oLbIteB:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetIteB[oLbIteB:nAt],"FatLiq"), OC47DespCompra(aVetIteB[oLbIteB:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetIteB[oLbIteB:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( cPrefBAL, aVetIteB, oLbIteB:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetIteB[oLbIteB:nAt]), "@E 9999.99") + "%");
	}}
EndIf
////////////////////////////////
// OFICINA                    //
////////////////////////////////
If aFiltro[15] == "T" .or. aFiltro[15] == "O" // Total ( mostra todos os Listbox ) ou Oficina
	If aFiltro[15] == "T"
		nListBox := 3 // 3o.ListBox
	Else
		nListBox := 1 // Somente 1 ListBox
	EndIf
	@ aPos[nListBox,1],aPos[nListBox,2] LISTBOX oLbIteO FIELDS HEADER STR0044,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Itens ( Oficina )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[nListBox,4]-2,aPos[nListBox,3]-aPos[nListBox,1]-3 OF oConPecIte PIXEL ON ;
	DBLCLICK FS_ANA(aVetIteO[oLbIteO:nAt,01],"O",oLbIteO:nAt,Alltrim(cTitTotal)+IIf(Alltrim(cTitTotal)<>Alltrim(aVetIteO[oLbIteO:nAt,01])," - "+Alltrim(aVetIteO[oLbIteO:nAt,01])+IIf(!Empty(aVetIteO[oLbIteO:nAt,02])," - "+Alltrim(aVetIteO[oLbIteO:nAt,02]),""),""))
	oLbIteO:SetArray(aVetIteO)
	oLbIteO:bLine := { || { IIf(oLbIteO:nAt<>1,space(5),"")+Alltrim(aVetIteO[oLbIteO:nAt,01])+IIf(!Empty(aVetIteO[oLbIteO:nAt,02])," - "+aVetIteO[oLbIteO:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetIteO[oLbIteO:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetIteO[oLbIteO:nAt,03]/IIf(nListBox<>1.and.oLbIteO:nAt==1,aVetIteT[1,03],aVetIteO[1,03]))*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetIteO[oLbIteO:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteO[oLbIteO:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteO[oLbIteO:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteO[oLbIteO:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteO[oLbIteO:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteO[oLbIteO:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteO[oLbIteO:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteO[oLbIteO:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteO[oLbIteO:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetIteO[oLbIteO:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetIteO[oLbIteO:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetIteO[oLbIteO:nAt]) - OC47DespCompra(aVetIteO[oLbIteO:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetIteO[oLbIteO:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetIteO[oLbIteO:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetIteO[oLbIteO:nAt],"FatLiq"), OC47DespCompra(aVetIteO[oLbIteO:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetIteO[oLbIteO:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( cPrefOFI, aVetIteO, oLbIteO:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetIteO[oLbIteO:nAt]), "@E 9999.99") + "%");
	}}
EndIf
ACTIVATE MSDIALOG oConPecIte ON INIT EnchoiceBar(oConPecIte,{ || oConPecIte:End() }, { || oConPecIte:End() },,aNewBotV2)
FS_GRVFILTR(aFiltro[14],cBalOfi,aFiltro[16],aFiltro[17],aFiltro[18],"","","GRP", .T.) // Filial / TotalBalcaoOficina / Vendedor / Marca / Dia / Grupo / Item / TelaAtual
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_ANA   บ Autor ณ Andre Luis Almeida บ Data ณ  30/06/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Lista Analiticamente (Orcamento/OS)- Pecas (Balcao/Oficina)บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_ANA(cIte,cBalOfi,nLinha,cTitTotal)
Local   aObjects  := {} , aInfo := {}, aPos := {}
Local   aSizeHalf := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Default cBalOfi   := "T"
Default nLinha    := 1
Default cTitTotal := STR0035 // Total Geral
If nLinha == 1 // Total
	cIte := ""
EndIf
FS_GRVFILTR(aFiltro[14],cBalOfi,aFiltro[16],aFiltro[17],aFiltro[18],aFiltro[19],cIte,"ANA") // Filial / TotalBalcaoOficina / Vendedor / Marca / Dia / Grupo / Item / TelaAtual
aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
If aFiltro[15] == "T" // Total ( mostra todos os Listbox )
	aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Balcao     50%
	aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Oficina    50%
ElseIf aFiltro[15] == "B" // Total ( mostra o Listbox Balcao )
	aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Balcao    100%
	aAdd( aObjects, { 0 , 0 , .T. , .F. } ) // ListBox Oficina     0%
ElseIf aFiltro[15] == "O" // Total ( mostra o Listbox Oficina )
	aAdd( aObjects, { 0 , 0 , .T. , .F. } ) // ListBox Balcao      0%
	aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Oficina   100%
EndIf
aPos := MsObjSize( aInfo, aObjects )
FS_MONTAVET("ANA",cTitTotal) // Monta Vetores Analitico ( Orcamentos / OSs )
DEFINE MSDIALOG oConPecAna FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE (cCadastro+" - "+STR0006) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS // Analitico
////////////////////////////////
// BALCAO       // 1o.ListBox //
////////////////////////////////
@ aPos[1,1],aPos[1,2] LISTBOX oLbAnaB FIELDS HEADER STR0045,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Filial / Nota Fiscal / Orcamento ( Balcao )
COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[1,4]-2,aPos[1,3]-aPos[1,1]-3 OF oConPecAna PIXEL ON ;
DBLCLICK FS_VISUAL(aVetAnaB[oLbAnaB:nAt,01],"B",oLbAnaB:nAt,aVetAnaB[oLbAnaB:nAt,16])
oLbAnaB:SetArray(aVetAnaB)
oLbAnaB:bLine := { || { IIf(oLbAnaB:nAt<>1,space(3),aVetAnaB[oLbAnaB:nAt,01])+aVetAnaB[oLbAnaB:nAt,02] ,;
FG_AlinVlrs(Transform(aVetAnaB[oLbAnaB:nAt,03],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform((aVetAnaB[oLbAnaB:nAt,03]/aVetAnaB[1,03])*100,"@E 9999.99")+"%") ,;
FG_AlinVlrs(Transform(aVetAnaB[oLbAnaB:nAt,04],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaB[oLbAnaB:nAt,05],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaB[oLbAnaB:nAt,06],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaB[oLbAnaB:nAt,07],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaB[oLbAnaB:nAt,08],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaB[oLbAnaB:nAt,09],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaB[oLbAnaB:nAt,10],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaB[oLbAnaB:nAt,11],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaB[oLbAnaB:nAt,12],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetAnaB[oLbAnaB:nAt]),"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaB[oLbAnaB:nAt,14],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(OC47VlrLucro(aVetAnaB[oLbAnaB:nAt]) - OC47DespCompra(aVetAnaB[oLbAnaB:nAt]),"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(OC47MrgBrut(aVetAnaB[oLbAnaB:nAt]),"@E 9999.99")+'%'),;
FG_AlinVlrs(Transform(OC47MrgLiq(aVetAnaB[oLbAnaB:nAt]),"@E 9999.99")+'%'),;
FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetAnaB[oLbAnaB:nAt],"FatLiq"), OC47DespCompra(aVetAnaB[oLbAnaB:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetAnaB[oLbAnaB:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
OC47Pmv( cPrefBAL, aVetAnaB, oLbAnaB:nAt ),;
FG_AlinVlrs(Transform(OC47PercResult( aVetAnaB[oLbAnaB:nAt]), "@E 9999.99") + "%");
}}
////////////////////////////////
// OFICINA      // 2o.ListBox //
////////////////////////////////
@ aPos[2,1],aPos[2,2] LISTBOX oLbAnaO FIELDS HEADER STR0046,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Filial / Nota Fiscal / OS - Tipo de Tempo ( Oficina )
COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[2,4]-2,aPos[2,3]-aPos[2,1]-3 OF oConPecAna PIXEL ON ;
DBLCLICK FS_VISUAL(aVetAnaO[oLbAnaO:nAt,01],"O",oLbAnaO:nAt,aVetAnaO[oLbAnaO:nAt,16])
oLbAnaO:SetArray(aVetAnaO)
oLbAnaO:bLine := { || { IIf(oLbAnaO:nAt<>1,space(3),aVetAnaO[oLbAnaO:nAt,01])+aVetAnaO[oLbAnaO:nAt,02] ,;
FG_AlinVlrs(Transform(aVetAnaO[oLbAnaO:nAt,03],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform((aVetAnaO[oLbAnaO:nAt,03]/aVetAnaO[1,03])*100,"@E 9999.99")+"%") ,;
FG_AlinVlrs(Transform(aVetAnaO[oLbAnaO:nAt,04],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaO[oLbAnaO:nAt,05],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaO[oLbAnaO:nAt,06],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaO[oLbAnaO:nAt,07],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaO[oLbAnaO:nAt,08],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaO[oLbAnaO:nAt,09],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaO[oLbAnaO:nAt,10],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaO[oLbAnaO:nAt,11],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaO[oLbAnaO:nAt,12],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetAnaO[oLbAnaO:nAt]),"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(aVetAnaO[oLbAnaO:nAt,14],"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(OC47VlrLucro(aVetAnaO[oLbAnaO:nAt]) - OC47DespCompra(aVetAnaO[oLbAnaO:nAt]),"@E 999,999,999.99")) ,;
FG_AlinVlrs(Transform(OC47MrgBrut(aVetAnaO[oLbAnaO:nAt]),"@E 9999.99")+'%'),;
FG_AlinVlrs(Transform(OC47MrgLiq(aVetAnaO[oLbAnaO:nAt]),"@E 9999.99")+'%'),;
FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetAnaO[oLbAnaO:nAt],"FatLiq"), OC47DespCompra(aVetAnaO[oLbAnaO:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetAnaO[oLbAnaO:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
OC47Pmv( cPrefOFI, aVetAnaO, oLbAnaO:nAt ),;
FG_AlinVlrs(Transform(OC47PercResult( aVetAnaO[oLbAnaO:nAt]), "@E 9999.99") + "%");
}}
ACTIVATE MSDIALOG oConPecAna ON INIT EnchoiceBar(oConPecAna,{ || oConPecAna:End() }, { || oConPecAna:End() },,aNewBotV2)
FS_GRVFILTR(aFiltro[14],cBalOfi,aFiltro[16],aFiltro[17],aFiltro[18],aFiltro[19],"","ITE", .T.) // Filial / TotalBalcaoOficina / Vendedor / Marca / Dia / Grupo / Item / TelaAtual
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_VNDE  บ Autor ณ Renato Vinicius    บ Data ณ  16/06/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Lista Vendedores - Pecas (Balcao/Oficina)                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_VNDE(cFil,cBalOfi,nLinha,cTitTotal)
Local aObjects  := {} , aInfo := {}, aPos := {}
Local aSizeHalf := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local nListBox  := 1
Default cBalOfi   := "T"
Default nLinha    := 1
Default cTitTotal := STR0035 // Total Geral
If nLinha == 1 // Total
	cFil := ""
EndIf
FS_GRVFILTR(cFil,cBalOfi,"","","","","","VNDE") // Filial / TotalBalcaoOficina / Vendedor / Marca / Dia / Grupo / Item / TelaAtual
aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Total
If aFiltro[15] == "T" // Total ( mostra todos os Listbox )
	aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Balcao
	aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Oficina
EndIf
aPos := MsObjSize( aInfo, aObjects )
FS_MONTAVET("VNDE",cTitTotal) // Monta Vetores dos Vendedores
DEFINE MSDIALOG oConPecVen FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE (cCadastro+" - "+STR0003) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS // Vendedores
////////////////////////////////
// TOTAL ( BALCAO + OFICINA ) //
////////////////////////////////
If aFiltro[15] == "T" // Total ( mostra todos os Listbox )
	@ aPos[1,1],aPos[1,2] LISTBOX oLbVenT FIELDS HEADER STR0073,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Vendedores ( Balcao + Oficina )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[1,4]-2,aPos[1,3]-aPos[1,1]-3 OF oConPecVen PIXEL ON ;
	DBLCLICK FS_MARCA(aVetVenT[oLbVenT:nAt,01],"T",oLbVenT:nAt,Alltrim(cTitTotal)+IIf(Alltrim(cTitTotal)<>Alltrim(aVetVenT[oLbVenT:nAt,01])," - "+Alltrim(aVetVenT[oLbVenT:nAt,01])+IIf(!Empty(aVetVenT[oLbVenT:nAt,02])," - "+Alltrim(aVetVenT[oLbVenT:nAt,02]),""),""))
	oLbVenT:SetArray(aVetVenT)
	oLbVenT:bLine := { || { IIf(oLbVenT:nAt<>1,space(5),"")+Alltrim(aVetVenT[oLbVenT:nAt,01])+IIf(!Empty(aVetVenT[oLbVenT:nAt,02])," - "+aVetVenT[oLbVenT:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetVenT[oLbVenT:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetVenT[oLbVenT:nAt,03]/aVetVenT[1,03])*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetVenT[oLbVenT:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenT[oLbVenT:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenT[oLbVenT:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenT[oLbVenT:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenT[oLbVenT:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenT[oLbVenT:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenT[oLbVenT:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenT[oLbVenT:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenT[oLbVenT:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetVenT[oLbVenT:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenT[oLbVenT:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetVenT[oLbVenT:nAt]) - OC47DespCompra(aVetVenT[oLbVenT:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetVenT[oLbVenT:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetVenT[oLbVenT:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetVenT[oLbVenT:nAt],"FatLiq"), OC47DespCompra(aVetVenT[oLbVenT:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetVenT[oLbVenT:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( 'Todos', aVetVenT, oLbVenT:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetVenT[oLbVenT:nAt]), "@E 9999.99") + "%");
	}}
EndIf
////////////////////////////////
// BALCAO                     //
////////////////////////////////
If aFiltro[15] == "T" .or. aFiltro[15] == "B" // Total ( mostra todos os Listbox ) ou Balcao
	If aFiltro[15] == "T"
		nListBox := 2 // 2o.ListBox
	Else
		nListBox := 1 // Somente 1 ListBox
	EndIf
	@ aPos[nListBox,1],aPos[nListBox,2] LISTBOX oLbVenB FIELDS HEADER STR0074,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Vendedores ( Balcao )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[nListBox,4]-2,aPos[nListBox,3]-aPos[nListBox,1]-3 OF oConPecVen PIXEL ON ;
	DBLCLICK FS_MARCA(aVetVenB[oLbVenB:nAt,01],"B",oLbVenB:nAt,Alltrim(cTitTotal)+IIf(Alltrim(cTitTotal)<>Alltrim(aVetVenB[oLbVenB:nAt,01])," - "+Alltrim(aVetVenB[oLbVenB:nAt,01])+IIf(!Empty(aVetVenB[oLbVenB:nAt,02])," - "+Alltrim(aVetVenB[oLbVenB:nAt,02]),""),""))
	oLbVenB:SetArray(aVetVenB)
	oLbVenB:bLine := { || { IIf(oLbVenB:nAt<>1,space(5),"")+Alltrim(aVetVenB[oLbVenB:nAt,01])+IIf(!Empty(aVetVenB[oLbVenB:nAt,02])," - "+aVetVenB[oLbVenB:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetVenB[oLbVenB:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetVenB[oLbVenB:nAt,03]/IIf(nListBox<>1.and.oLbVenB:nAt==1,aVetVenT[1,03],aVetVenB[1,03]))*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetVenB[oLbVenB:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenB[oLbVenB:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenB[oLbVenB:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenB[oLbVenB:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenB[oLbVenB:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenB[oLbVenB:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenB[oLbVenB:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenB[oLbVenB:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenB[oLbVenB:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetVenB[oLbVenB:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenB[oLbVenB:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetVenB[oLbVenB:nAt]) - OC47DespCompra(aVetVenB[oLbVenB:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetVenB[oLbVenB:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetVenB[oLbVenB:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetVenB[oLbVenB:nAt],"FatLiq"), OC47DespCompra(aVetVenB[oLbVenB:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetVenB[oLbVenB:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( cPrefBAL, aVetVenB, oLbVenB:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetVenB[oLbVenB:nAt]), "@E 9999.99") + "%");
	}}
EndIf
////////////////////////////////
// OFICINA                    //
////////////////////////////////
If aFiltro[15] == "T" .or. aFiltro[15] == "O" // Total ( mostra todos os Listbox ) ou Oficina
	If aFiltro[15] == "T"
		nListBox := 3 // 3o.ListBox
	Else
		nListBox := 1 // Somente 1 ListBox
	EndIf
	@ aPos[nListBox,1],aPos[nListBox,2] LISTBOX oLbVenO FIELDS HEADER STR0075,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Vendedores ( Oficina )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[nListBox,4]-2,aPos[nListBox,3]-aPos[nListBox,1]-3 OF oConPecVen PIXEL ON ;
	DBLCLICK FS_MARCA(aVetVenO[oLbVenO:nAt,01],"O",oLbVenO:nAt,Alltrim(cTitTotal)+IIf(Alltrim(cTitTotal)<>Alltrim(aVetVenO[oLbVenO:nAt,01])," - "+Alltrim(aVetVenO[oLbVenO:nAt,01])+IIf(!Empty(aVetVenO[oLbVenO:nAt,02])," - "+Alltrim(aVetVenO[oLbVenO:nAt,02]),""),""))
	oLbVenO:SetArray(aVetVenO)
	oLbVenO:bLine := { || { IIf(oLbVenO:nAt<>1,space(5),"")+Alltrim(aVetVenO[oLbVenO:nAt,01])+IIf(!Empty(aVetVenO[oLbVenO:nAt,02])," - "+aVetVenO[oLbVenO:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetVenO[oLbVenO:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetVenO[oLbVenO:nAt,03]/IIf(nListBox<>1.and.oLbVenO:nAt==1,aVetVenT[1,03],aVetVenO[1,03]))*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetVenO[oLbVenO:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenO[oLbVenO:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenO[oLbVenO:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenO[oLbVenO:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenO[oLbVenO:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenO[oLbVenO:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenO[oLbVenO:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenO[oLbVenO:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenO[oLbVenO:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetVenO[oLbVenO:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetVenO[oLbVenO:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetVenO[oLbVenO:nAt]) - OC47DespCompra(aVetVenO[oLbVenO:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetVenO[oLbVenO:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetVenO[oLbVenO:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetVenO[oLbVenO:nAt],"FatLiq"), OC47DespCompra(aVetVenO[oLbVenO:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetVenO[oLbVenO:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( cPrefOFI, aVetVenO, oLbVenO:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetVenO[oLbVenO:nAt]), "@E 9999.99") + "%");
	}}
EndIf
ACTIVATE MSDIALOG oConPecVen ON INIT EnchoiceBar(oConPecVen,{ || oConPecVen:End() }, { || oConPecVen:End() },,aNewBotV1)
FS_GRVFILTR(cFil,"T","","","","","","FIL", .T.) // Filial / TotalBalcaoOficina / Vendedor / Marca / Dia / Grupo / Item / TelaAtual
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_MARCA บ Autor ณ Renato Vinicius    บ Data ณ  16/06/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Lista Marcas - Pecas (Balcao/Oficina)                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_MARCA(cVen,cBalOfi,nLinha,cTitTotal)
Local aObjects    := {} , aInfo := {}, aPos := {}
Local aSizeHalf   := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local nListBox    := 1
Default cBalOfi   := "T"
Default nLinha    := 1
Default cTitTotal := STR0035 // Total Geral
If nLinha == 1 // Total
	cVen := ""
EndIf
FS_GRVFILTR(aFiltro[14],cBalOfi,cVen,"","","","","MARCA") // Filial / TotalBalcaoOficina / Vendedor / Marca / Dia / Grupo / Item / TelaAtual
aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Total
If aFiltro[15] == "T" // Total ( mostra todos os Listbox )
	aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Balcao
	aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Oficina
EndIf
aPos := MsObjSize( aInfo, aObjects )
FS_MONTAVET("MARCA",cTitTotal) // Monta Vetores das Marcas
DEFINE MSDIALOG oConPecMar FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE (cCadastro+" - "+STR0004) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS // Grupos
////////////////////////////////
// TOTAL ( BALCAO + OFICINA ) //
////////////////////////////////
If aFiltro[15] == "T" // Total ( mostra todos os Listbox )
	@ aPos[1,1],aPos[1,2] LISTBOX oLbMarT FIELDS HEADER STR0076,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Filiais ( Balcao + Oficina )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[1,4]-2,aPos[1,3]-aPos[1,1]-3 OF oConPecMar PIXEL ON ;
	DBLCLICK FS_DIA(aVetMarT[oLbMarT:nAt,01],"T",oLbMarT:nAt,Alltrim(aVetMarT[oLbMarT:nAt,01])+IIf(!Empty(aVetMarT[oLbMarT:nAt,02])," - "+Alltrim(aVetMarT[oLbMarT:nAt,02]),""))
	oLbMarT:SetArray(aVetMarT)
	oLbMarT:bLine := { || { IIf(oLbMarT:nAt<>1,space(5),"")+Alltrim(aVetMarT[oLbMarT:nAt,01])+IIf(!Empty(aVetMarT[oLbMarT:nAt,02])," - "+aVetMarT[oLbMarT:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetMarT[oLbMarT:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetMarT[oLbMarT:nAt,03]/aVetMarT[1,03])*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetMarT[oLbMarT:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarT[oLbMarT:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarT[oLbMarT:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarT[oLbMarT:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarT[oLbMarT:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarT[oLbMarT:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarT[oLbMarT:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarT[oLbMarT:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarT[oLbMarT:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetMarT[oLbMarT:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarT[oLbMarT:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetMarT[oLbMarT:nAt]) - OC47DespCompra(aVetMarT[oLbMarT:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetMarT[oLbMarT:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetMarT[oLbMarT:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetMarT[oLbMarT:nAt],"FatLiq"), OC47DespCompra(aVetMarT[oLbMarT:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetMarT[oLbMarT:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( 'Todos', aVetMarT, oLbMarT:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetMarT[oLbMarT:nAt]), "@E 9999.99") + "%")	}}
EndIf
////////////////////////////////
// BALCAO                     //
////////////////////////////////
If aFiltro[15] == "T" .or. aFiltro[15] == "B" // Total ( mostra todos os Listbox ) ou Balcao
	If aFiltro[15] == "T"
		nListBox := 2 // 2o.ListBox
	Else
		nListBox := 1 // Somente 1 ListBox
	EndIf
	@ aPos[nListBox,1],aPos[nListBox,2] LISTBOX oLbMarB FIELDS HEADER STR0077,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Filiais ( Balcao )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[nListBox,4]-2,aPos[nListBox,3]-aPos[nListBox,1]-3 OF oConPecMar PIXEL ON ;
	DBLCLICK FS_DIA(aVetMarB[oLbMarB:nAt,01],"B",oLbMarB:nAt,Alltrim(aVetMarB[oLbMarB:nAt,01])+IIf(!Empty(aVetMarB[oLbMarB:nAt,02])," - "+Alltrim(aVetMarB[oLbMarB:nAt,02]),""))
	oLbMarB:SetArray(aVetMarB)
	oLbMarB:bLine := { || { IIf(oLbMarB:nAt<>1,space(5),"")+Alltrim(aVetMarB[oLbMarB:nAt,01])+IIf(!Empty(aVetMarB[oLbMarB:nAt,02])," - "+aVetMarB[oLbMarB:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetMarB[oLbMarB:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetMarB[oLbMarB:nAt,03]/IIf(oLbMarB:nAt==1,aVetMarT[1,03],aVetMarB[1,03]))*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetMarB[oLbMarB:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarB[oLbMarB:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarB[oLbMarB:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarB[oLbMarB:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarB[oLbMarB:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarB[oLbMarB:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarB[oLbMarB:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarB[oLbMarB:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarB[oLbMarB:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetMarB[oLbMarB:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarB[oLbMarB:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetMarB[oLbMarB:nAt]) - OC47DespCompra(aVetMarB[oLbMarB:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetMarB[oLbMarB:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetMarB[oLbMarB:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetMarB[oLbMarB:nAt],"FatLiq"), OC47DespCompra(aVetMarB[oLbMarB:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetMarB[oLbMarB:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( cPrefBAL, aVetMarB, oLbMarB:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetMarB[oLbMarB:nAt]), "@E 9999.99") + "%");
	}}
EndIf
////////////////////////////////
// OFICINA                    //
////////////////////////////////
If aFiltro[15] == "T" .or. aFiltro[15] == "O" // Total ( mostra todos os Listbox ) ou Oficina
	If aFiltro[15] == "T"
		nListBox := 3 // 3o.ListBox
	Else
		nListBox := 1 // Somente 1 ListBox
	EndIf
	@ aPos[nListBox,1],aPos[nListBox,2] LISTBOX oLbMarO FIELDS HEADER STR0078,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0067, STR0071 ; // Filiais ( Oficina )
	COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[nListBox,4]-2,aPos[nListBox,3]-aPos[nListBox,1]-3 OF oConPecMar PIXEL ON ;
	DBLCLICK FS_DIA(aVetMarO[oLbMarO:nAt,01],"O",oLbMarO:nAt,Alltrim(aVetMarO[oLbMarO:nAt,01])+IIf(!Empty(aVetMarO[oLbMarO:nAt,02])," - "+Alltrim(aVetMarO[oLbMarO:nAt,02]),""))
	oLbMarO:SetArray(aVetMarO)
	oLbMarO:bLine := { || { IIf(oLbMarO:nAt<>1,space(5),"")+Alltrim(aVetMarO[oLbMarO:nAt,01])+IIf(!Empty(aVetMarO[oLbMarO:nAt,02])," - "+aVetMarO[oLbMarO:nAt,02],"") ,;
	FG_AlinVlrs(Transform(aVetMarO[oLbMarO:nAt,03],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform((aVetMarO[oLbMarO:nAt,03]/IIf(oLbMarO:nAt==1,aVetMarT[1,03],aVetMarO[1,03]))*100,"@E 9999.99")+"%") ,;
	FG_AlinVlrs(Transform(aVetMarO[oLbMarO:nAt,04],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarO[oLbMarO:nAt,05],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarO[oLbMarO:nAt,06],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarO[oLbMarO:nAt,07],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarO[oLbMarO:nAt,08],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarO[oLbMarO:nAt,09],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarO[oLbMarO:nAt,10],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarO[oLbMarO:nAt,11],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarO[oLbMarO:nAt,12],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetMarO[oLbMarO:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(aVetMarO[oLbMarO:nAt,14],"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47VlrLucro(aVetMarO[oLbMarO:nAt]) - OC47DespCompra(aVetMarO[oLbMarO:nAt]),"@E 999,999,999.99")) ,;
	FG_AlinVlrs(Transform(OC47MrgBrut(aVetMarO[oLbMarO:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(OC47MrgLiq(aVetMarO[oLbMarO:nAt]),"@E 9999.99")+'%'),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetMarO[oLbMarO:nAt],"FatLiq") , OC47DespCompra(aVetMarO[oLbMarO:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
	FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetMarO[oLbMarO:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
	OC47Pmv( cPrefOFI, aVetMarO, oLbMarO:nAt ),;
	FG_AlinVlrs(Transform(OC47PercResult( aVetMarO[oLbMarO:nAt]), "@E 9999.99") + "%");
	}}
EndIf
ACTIVATE MSDIALOG oConPecMar ON INIT EnchoiceBar(oConPecMar,{ || oConPecMar:End() }, { || oConPecMar:End() },,aNewBotV1)
FS_GRVFILTR(aFiltro[14],cBalOfi,"","","","","","VNDE", .T.) // Filial / TotalBalcaoOficina / Vendedor / Marca / Dia / Grupo / Item / TelaAtual
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VISUAL บ Autor ณ Andre Luis Almeida บ Data ณ  30/06/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Visualiza Orcamento (Balcao) e OS (Oficina)                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_VISUAL(cSeek,cBalOfi,nLinha,cFilVisual)
Local   cFilSALVA := cFilAnt
Local   cCadSALVA := cCadastro
Private cCampo, nOpc := 2 , inclui := .f. // variaveis utilizadas na Consulta de OS
Default cSeek     := ""
Default cBalOfi   := ""
Default nLinha    := 0
If nLinha > 1 .and. !Empty(cSeek)
	cFilAnt := cFilVisual // Filial para visualizacao
	If cBalOfi == "B" // Balcao (Orcamento)
		cCadastro := STR0047 // Orcamento
		DbSelectArea("VS1")
		DbSetOrder(3)
		If DbSeek( xFilial("VS1") + substr(cSeek,TamSx3("D2_FILIAL")[1]+1) )
			OFIXX001(,,,2)
		EndIf
	ElseIf cBalOfi == "O" // Oficina (OS)
		aRotina := { { "" ,"axPesqui", 0 , 1},; // Pesquisar
		{ "" , "OC060" , 0 , 2 }} // Visualizar
		cCadastro := STR0048 // Consulta OS
		VOO->(dbSetOrder(4))
		VOO->(DbSeek( xFilial("VOO") + substr(cSeek,TamSx3("D2_FILIAL")[1]+1) ))
		DbSelectArea("VO1")
		DbSetOrder(1)
		If DbSeek( VOO->VOO_FILIAL + VOO->VOO_NUMOSV )
			OC060("VO1",VO1->(RECNO()),2)
		EndIf
	EndIf
EndIf
cCadastro := cCadSALVA
cFilAnt := cFilSALVA
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GRVFILTRบ Autor ณ Andre Luis Almeida บ Data ณ  29/06/11  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณGrava parametros do Filtro (Filial/Tipo/Dia/Grupo/Item/Tela)บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GRVFILTR(cFil,cTBO,cVen,cMar,cDia,cGrp,cIte,cTla, lFechaTela)
Default lFechaTela := .F.
aFiltro[14] := cFil // Filial
aFiltro[15] := cTBO // T-otal / B-alcao / O-ficina
aFiltro[16] := cVen // Vendedor
aFiltro[17] := cMar // Marca
aFiltro[18] := cDia // Dia
aFiltro[19] := cGrp // Grupo
aFiltro[20] := cIte // Item
aFiltro[21] := cTla // Tela Atual

If lFechaTela
	OC47RetPilha()
EndIf
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณOC47RetPilha Autor ณ Andre Luis Almeida บ Data ณ  29/06/11  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Controle de pilha de dados do PMV                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OC47RetPilha()
	nPilha := nPilha - 1
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_TPTT  บ Autor ณ Andre Luis Almeida บ Data ณ  06/07/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Lista Oficina Analiticamente por Tipo Publico / Tipo Tempo บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_TPTT()
Local aObjects  := {} , aInfo := {}, aPos := {}
Local aSizeHalf := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local cSlvTela  := aFiltro[21] // Tela Atual
Local cTitTela  := ""
Local lOk       := .f.
If aFiltro[21] <> "TPTT" // diferente de ( Oficina - Tipo de Publico / Tipo de Tempo )
	Do Case
		Case aFiltro[21] == "FIL" // Filiais - Oficina
			If len(aVetFilO) > 1
				lOk := .t.
				cTitTela := Alltrim(aVetFilO[1,01])+IIf(!Empty(aVetFilO[1,02])," - "+aVetFilO[1,02],"")
			EndIf
		Case aFiltro[21] == "VNDE" // Vendedores - Oficina
			If len(aVetVenO) > 1
				lOk := .t.
				cTitTela := Alltrim(aVetVenO[1,01])+IIf(!Empty(aVetVenO[1,02])," - "+aVetVenO[1,02],"")
			EndIf
		Case aFiltro[21] == "MARCA" // Marcas - Oficina
			If len(aVetMarO) > 1
				lOk := .t.
				cTitTela := Alltrim(aVetMarO[1,01])+IIf(!Empty(aVetMarO[1,02])," - "+aVetMarO[1,02],"")
			EndIf
		Case aFiltro[21] == "DIA" // Dias - Oficina
			If len(aVetDiaO) > 1
				lOk := .t.
				cTitTela := Alltrim(aVetDiaO[1,01])+IIf(!Empty(aVetDiaO[1,02])," - "+aVetDiaO[1,02],"")
			EndIf
		Case aFiltro[21] == "GRP" // Grupos - Oficina
			If len(aVetGrpO) > 1
				lOk := .t.
				cTitTela := Alltrim(aVetGrpO[1,01])+IIf(!Empty(aVetGrpO[1,02])," - "+aVetGrpO[1,02],"")
			EndIf
		Case aFiltro[21] == "ITE" // Itens - Oficina
			If len(aVetIteO) > 1
				lOk := .t.
				cTitTela := Alltrim(aVetIteO[1,01])+IIf(!Empty(aVetIteO[1,02])," - "+aVetIteO[1,02],"")
			EndIf
		Case aFiltro[21] == "ANA" // Analitico - Oficina (Ordem de Servico)
			If len(aVetAnaO) > 1
				lOk := .t.
				cTitTela := aVetAnaO[1,01]
			EndIf
	EndCase
	If lOk
		aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
		aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Oficina   100%
		aPos := MsObjSize( aInfo, aObjects )
		FS_MONTAVET("TPTT",cTitTela) // Monta Vetores Analitico ( Tipo de Publico / Tipo de Tempo )
		aFiltro[21] := "TPTT" // Tela Atual
		DEFINE MSDIALOG oConPecTPTT FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE STR0049 OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS // Oficina - Tipo de Publico / Tipo de Tempo
		@ aPos[1,1],aPos[1,2] LISTBOX oLbTPTT FIELDS HEADER STR0049,STR0024,STR0025,STR0056,STR0057,STR0058,STR0059,STR0060,STR0061,STR0062,STR0027,STR0026,STR0028,STR0029,STR0030,STR0031,STR0063,STR0064,STR0065,STR0071 ; // Oficina - Tipo de Publico / Tipo de Tempo
		COLSIZES 130,45,30,45,45,45,45,45,45,45,45,45,45,45,45,30,45,45,45 SIZE aPos[1,4]-2,aPos[1,3]-aPos[1,1]-3 OF oConPecTPTT PIXEL
		oLbTPTT:SetArray(aVetTPTT)
		oLbTPTT:bLine := { || { aVetTPTT[oLbTPTT:nAt,02] ,;
		FG_AlinVlrs(Transform(aVetTPTT[oLbTPTT:nAt,03],"@E 999,999,999.99")) ,;
		FG_AlinVlrs(Transform((aVetTPTT[oLbTPTT:nAt,03]/aVetTPTT[1,03])*100,"@E 9999.99")+"%") ,;
		FG_AlinVlrs(Transform(aVetTPTT[oLbTPTT:nAt,04],"@E 999,999,999.99")) ,;
		FG_AlinVlrs(Transform(aVetTPTT[oLbTPTT:nAt,05],"@E 999,999,999.99")) ,;
		FG_AlinVlrs(Transform(aVetTPTT[oLbTPTT:nAt,06],"@E 999,999,999.99")) ,;
		FG_AlinVlrs(Transform(aVetTPTT[oLbTPTT:nAt,07],"@E 999,999,999.99")) ,;
		FG_AlinVlrs(Transform(aVetTPTT[oLbTPTT:nAt,08],"@E 999,999,999.99")) ,;
		FG_AlinVlrs(Transform(aVetTPTT[oLbTPTT:nAt,09],"@E 999,999,999.99")) ,;
		FG_AlinVlrs(Transform(aVetTPTT[oLbTPTT:nAt,10],"@E 999,999,999.99")) ,;
		FG_AlinVlrs(Transform(aVetTPTT[oLbTPTT:nAt,11],"@E 999,999,999.99")) ,;
		FG_AlinVlrs(Transform(aVetTPTT[oLbTPTT:nAt,12],"@E 999,999,999.99")) ,;
		FG_AlinVlrs(Transform(OC47VlLiqVenda(aVetTPTT[oLbTPTT:nAt]),"@E 999,999,999.99")) ,;
		FG_AlinVlrs(Transform(aVetTPTT[oLbTPTT:nAt,14],"@E 999,999,999.99")) ,;
		FG_AlinVlrs(Transform(OC47VlrLucro(aVetTPTT[oLbTPTT:nAt]) - OC47DespCompra(aVetTPTT[oLbTPTT:nAt]),"@E 999,999,999.99")) ,;
		FG_AlinVlrs(Transform(OC47MrgBrut(aVetTPTT[oLbTPTT:nAt]),"@E 9999.99")+'%'),;
		FG_AlinVlrs(Transform(OC47MrgLiq(aVetTPTT[oLbTPTT:nAt]),"@E 9999.99")+'%'),;
		FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47PcDspVar( OC47VlrLucro(aVetTPTT[oLbTPTT:nAt],"FatLiq"), OC47DespCompra(aVetTPTT[oLbTPTT:nAt]), aFiltro[23]), 0),"@E 999,999,999.99")),;
		FG_AlinVlrs(Transform(IIf(!Empty(aFiltro[23]) .AND. aFiltro[23] > 0, OC47ResFinal( aVetTPTT[oLbTPTT:nAt], aFiltro[23]), 0),"@E 999,999,999.99")),;
		OC47Pmv( 'Todos', aVetTPTT, oLbTPTT:nAt ),;
		FG_AlinVlrs(Transform(OC47PercResult( aVetTPTT[oLbTPTT:nAt] ),"@E 9999.99") + "%");
		}}
		ACTIVATE MSDIALOG oConPecTPTT ON INIT EnchoiceBar(oConPecTPTT,{ || oConPecTPTT:End() }, { || oConPecTPTT:End() },,aNewBotV3)
		OC47RetPilha()
	EndIf
EndIf
aFiltro[21] := cSlvTela // Tela Atual
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_VENDEDบ Autor ณ Andre Luis Almeida บ Data ณ  17/02/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Lista Ranking dos Vendedores                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_VENDED()
Local aObjects  := {} , aInfo := {}, aPos := {}
Local aSizeHalf := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local cSlvTela  := aFiltro[21] // Tela Atual
Local cTitTela  := STR0035 // Total Geral
Local lOk       := .f.
If aFiltro[21] <> "VEND" // diferente de ( Ranking Vendedores )
	Do Case
		Case aFiltro[21] == "FIL" // Filiais - Oficina
			lOk := .t.
			If aFiltro[15] == "T" // Total
				cTitTela := Alltrim(aVetFilT[1,01])+IIf(!Empty(aVetFilT[1,02])," - "+aVetFilT[1,02],"")
			ElseIf aFiltro[15] == "B" // Balcao
				cTitTela := Alltrim(aVetFilB[1,01])+IIf(!Empty(aVetFilB[1,02])," - "+aVetFilB[1,02],"")
			ElseIf aFiltro[15] == "O" // Oficina
				cTitTela := Alltrim(aVetFilO[1,01])+IIf(!Empty(aVetFilO[1,02])," - "+aVetFilO[1,02],"")
			EndIf
		Case aFiltro[21] == "VNDE" // Vendedores - Oficina
			lOk := .t.
			If aFiltro[15] == "T" // Total
				cTitTela := Alltrim(aVetVenT[1,01])+IIf(!Empty(aVetVenT[1,02])," - "+aVetVenT[1,02],"")
			ElseIf aFiltro[15] == "B" // Balcao
				cTitTela := Alltrim(aVetVenB[1,01])+IIf(!Empty(aVetVenB[1,02])," - "+aVetVenB[1,02],"")
			ElseIf aFiltro[15] == "O" // Oficina
				cTitTela := Alltrim(aVetVenO[1,01])+IIf(!Empty(aVetVenO[1,02])," - "+aVetVenO[1,02],"")
			EndIf
		Case aFiltro[21] == "MARCA" // Marcas - Oficina
			lOk := .t.
			If aFiltro[15] == "T" // Total
				cTitTela := Alltrim(aVetMarT[1,01])+IIf(!Empty(aVetMarT[1,02])," - "+aVetMarT[1,02],"")
			ElseIf aFiltro[15] == "B" // Balcao
				cTitTela := Alltrim(aVetMarB[1,01])+IIf(!Empty(aVetMarB[1,02])," - "+aVetMarB[1,02],"")
			ElseIf aFiltro[15] == "O" // Oficina
				cTitTela := Alltrim(aVetMarO[1,01])+IIf(!Empty(aVetMarO[1,02])," - "+aVetMarO[1,02],"")
			EndIf
		Case aFiltro[21] == "DIA" // Dias - Oficina
			lOk := .t.
			If aFiltro[15] == "T" // Total
				cTitTela := Alltrim(aVetDiaT[1,01])+IIf(!Empty(aVetDiaT[1,02])," - "+aVetDiaT[1,02],"")
			ElseIf aFiltro[15] == "B" // Balcao
				cTitTela := Alltrim(aVetDiaB[1,01])+IIf(!Empty(aVetDiaB[1,02])," - "+aVetDiaB[1,02],"")
			ElseIf aFiltro[15] == "O" // Oficina
				cTitTela := Alltrim(aVetDiaO[1,01])+IIf(!Empty(aVetDiaO[1,02])," - "+aVetDiaO[1,02],"")
			EndIf
		Case aFiltro[21] == "GRP" // Grupos - Oficina
			lOk := .t.
			If aFiltro[15] == "T" // Total
				cTitTela := Alltrim(aVetGrpT[1,01])+IIf(!Empty(aVetGrpT[1,02])," - "+aVetGrpT[1,02],"")
			ElseIf aFiltro[15] == "B" // Balcao
				cTitTela := Alltrim(aVetGrpB[1,01])+IIf(!Empty(aVetGrpB[1,02])," - "+aVetGrpB[1,02],"")
			ElseIf aFiltro[15] == "O" // Oficina
				cTitTela := Alltrim(aVetGrpO[1,01])+IIf(!Empty(aVetGrpO[1,02])," - "+aVetGrpO[1,02],"")
			EndIf
		Case aFiltro[21] == "ITE" // Itens - Oficina
			lOk := .t.
			If aFiltro[15] == "T" // Total
				cTitTela := Alltrim(aVetIteT[1,01])+IIf(!Empty(aVetIteT[1,02])," - "+aVetIteT[1,02],"")
			ElseIf aFiltro[15] == "B" // Balcao
				cTitTela := Alltrim(aVetIteB[1,01])+IIf(!Empty(aVetIteB[1,02])," - "+aVetIteB[1,02],"")
			ElseIf aFiltro[15] == "O" // Oficina
				cTitTela := Alltrim(aVetIteO[1,01])+IIf(!Empty(aVetIteO[1,02])," - "+aVetIteO[1,02],"")
			EndIf
		Case aFiltro[21] == "ANA" // Analitico - Oficina (Ordem de Servico)
			lOk := .t.
	EndCase
	If lOk
		aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
		aAdd( aObjects, { 0 , 0 , .T. , .T. } ) // ListBox Oficina   100%
		aPos := MsObjSize( aInfo, aObjects )
		FS_MONTAVET("VEND",cTitTela) // Monta Vetores Analitico ( Ranking Vendedores )
		aFiltro[21] := "VEND" // Tela Atual
		Asort(aVetVEND,,,{|x,y| x[2]+str(x[3],10) > y[2]+str(y[3],10) })
		DEFINE MSDIALOG oConPecRV FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE STR0050 OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS // Ranking Vendedores
		@ aPos[1,1],aPos[1,2] LISTBOX oLbVEND FIELDS HEADER STR0050,STR0024,STR0025 ; // Ranking Vendedores / Vlr Venda / % Venda
		COLSIZES aPos[1,4]-200,53,35 SIZE aPos[1,4]-2,aPos[1,3]-aPos[1,1]-3 OF oConPecRV PIXEL
		oLbVEND:SetArray(aVetVEND)
		oLbVEND:bLine := { || { aVetVEND[oLbVEND:nAt,01]+aVetVEND[oLbVEND:nAt,04] ,;
		FG_AlinVlrs(Transform(aVetVEND[oLbVEND:nAt,03],"@E 999,999,999.99")) ,;
		FG_AlinVlrs(Transform((aVetVEND[oLbVEND:nAt,03]/aVetVEND[1,03])*100,"@E 9999.99")+"%") }}
		ACTIVATE MSDIALOG oConPecRV ON INIT EnchoiceBar(oConPecRV,{ || oConPecRV:End() }, { || oConPecRV:End() },,aNewBotV3)
		OC47RetPilha()
	EndIf
EndIf
aFiltro[21] := cSlvTela // Tela Atual
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_GRAFICบ Autor ณ Andre Luis Almeida บ Data ณ  17/02/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Graficos                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GRAFIC()
Local cTitGraf  := ""
Local nTam      := 20
Local nPos      := 1
Local ni        := 0
Local aGrafico  := {}
Local aTotal    := {}
Local aRet      := {}
Local aParamBox := {}
Local aCombo1   := {}
Local aCombo2   := {"0="+STR0024,"1="+STR0025} // Vlr Venda / % Venda
Do Case
	Case aFiltro[21] == "FIL" // Filiais
		nTam := 20 // Tamanho
		nPos := 2 // Filial
		If aFiltro[15] == "T" // Total
			aAdd(aCombo1,"0="+STR0032) // Filiais ( Balcao + Oficina )
			aAdd(aCombo1,"1="+STR0033) // Filiais ( Balcao )
			aAdd(aCombo1,"2="+STR0034) // Filiais ( Oficina )
		ElseIf aFiltro[15] == "B" // Balcao
			aAdd(aCombo1,"1="+STR0033) // Filiais ( Balcao )
		ElseIf aFiltro[15] == "O" // Oficina
			aAdd(aCombo1,"2="+STR0034) // Filiais ( Oficina )
		EndIf
		AADD(aParamBox,{2,STR0054,"",aCombo1,100,"len(aCombo1)>1",.t.}) // Grafico
		AADD(aParamBox,{2,STR0055,("0="+STR0024),aCombo2,100,".t.",.t.}) // Valor ou % / Vlr Venda
		If ParamBox(aParamBox,STR0051,@aRet,,,,,,,,.f.) // Graficos
			If aRet[1] == "0" // ( Balcao + Oficina )
				aTotal := aClone(aVetFilT)
				cTitGraf := STR0032 // Filiais ( Balcao + Oficina )
			ElseIf aRet[1] == "1" // ( Balcao )
				aTotal := aClone(aVetFilB)
				cTitGraf := STR0033 // Filiais ( Balcao )
			ElseIf aRet[1] == "2" // ( Oficina )
				aTotal := aClone(aVetFilO)
				cTitGraf := STR0034 // Filiais ( Oficina )
			EndIf
		Else
			Return()
		EndIf
	Case aFiltro[21] == "VNDE" // Vendedores
		nTam := 12 // Tamanho
		nPos := 1 // Data
		If aFiltro[15] == "T" // Total
			aAdd(aCombo1,"0="+STR0036) // Dias ( Balcao + Oficina )
			aAdd(aCombo1,"1="+STR0037) // Dias ( Balcao )
			aAdd(aCombo1,"2="+STR0038) // Dias ( Oficina )
		ElseIf aFiltro[15] == "B" // Balcao
			aAdd(aCombo1,"1="+STR0037) // Dias ( Balcao )
		ElseIf aFiltro[15] == "O" // Oficina
			aAdd(aCombo1,"2="+STR0038) // Dias ( Oficina )
		EndIf
		AADD(aParamBox,{2,STR0054,"",aCombo1,100,"len(aCombo1)>1",.t.}) // Grafico
		AADD(aParamBox,{2,STR0055,("0="+STR0024),aCombo2,100,".t.",.t.}) // Valor ou % / Vlr Venda
		If ParamBox(aParamBox,STR0051,@aRet,,,,,,,,.f.) // Graficos
			If aRet[1] == "0" // ( Balcao + Oficina )
				aTotal := aClone(aVetVenT)
				cTitGraf := STR0036 // Dias ( Balcao + Oficina )
			ElseIf aRet[1] == "1" // ( Balcao )
				aTotal := aClone(aVetVenB)
				cTitGraf := STR0037 // Dias ( Balcao )
			ElseIf aRet[1] == "2" // ( Oficina )
				aTotal := aClone(aVetVenO)
				cTitGraf := STR0038 // Dias ( Oficina )
			EndIf
		Else
			Return()
		EndIf
	Case aFiltro[21] == "MARCA" // Vendedores
		nTam := 12 // Tamanho
		nPos := 1 // Data
		If aFiltro[15] == "T" // Total
			aAdd(aCombo1,"0="+STR0036) // Dias ( Balcao + Oficina )
			aAdd(aCombo1,"1="+STR0037) // Dias ( Balcao )
			aAdd(aCombo1,"2="+STR0038) // Dias ( Oficina )
		ElseIf aFiltro[15] == "B" // Balcao
			aAdd(aCombo1,"1="+STR0037) // Dias ( Balcao )
		ElseIf aFiltro[15] == "O" // Oficina
			aAdd(aCombo1,"2="+STR0038) // Dias ( Oficina )
		EndIf
		AADD(aParamBox,{2,STR0054,"",aCombo1,100,"len(aCombo1)>1",.t.}) // Grafico
		AADD(aParamBox,{2,STR0055,("0="+STR0024),aCombo2,100,".t.",.t.}) // Valor ou % / Vlr Venda
		If ParamBox(aParamBox,STR0051,@aRet,,,,,,,,.f.) // Graficos
			If aRet[1] == "0" // ( Balcao + Oficina )
				aTotal := aClone(aVetMarT)
				cTitGraf := STR0036 // Dias ( Balcao + Oficina )
			ElseIf aRet[1] == "1" // ( Balcao )
				aTotal := aClone(aVetMarB)
				cTitGraf := STR0037 // Dias ( Balcao )
			ElseIf aRet[1] == "2" // ( Oficina )
				aTotal := aClone(aVetMarO)
				cTitGraf := STR0038 // Dias ( Oficina )
			EndIf
		Else
			Return()
		EndIf
	Case aFiltro[21] == "DIA" // Dias
		nTam := 12 // Tamanho
		nPos := 1 // Data
		If aFiltro[15] == "T" // Total
			aAdd(aCombo1,"0="+STR0036) // Dias ( Balcao + Oficina )
			aAdd(aCombo1,"1="+STR0037) // Dias ( Balcao )
			aAdd(aCombo1,"2="+STR0038) // Dias ( Oficina )
		ElseIf aFiltro[15] == "B" // Balcao
			aAdd(aCombo1,"1="+STR0037) // Dias ( Balcao )
		ElseIf aFiltro[15] == "O" // Oficina
			aAdd(aCombo1,"2="+STR0038) // Dias ( Oficina )
		EndIf
		AADD(aParamBox,{2,STR0054,"",aCombo1,100,"len(aCombo1)>1",.t.}) // Grafico
		AADD(aParamBox,{2,STR0055,("0="+STR0024),aCombo2,100,".t.",.t.}) // Valor ou % / Vlr Venda
		If ParamBox(aParamBox,STR0051,@aRet,,,,,,,,.f.) // Graficos
			If aRet[1] == "0" // ( Balcao + Oficina )
				aTotal := aClone(aVetDiaT)
				cTitGraf := STR0036 // Dias ( Balcao + Oficina )
			ElseIf aRet[1] == "1" // ( Balcao )
				aTotal := aClone(aVetDiaB)
				cTitGraf := STR0037 // Dias ( Balcao )
			ElseIf aRet[1] == "2" // ( Oficina )
				aTotal := aClone(aVetDiaO)
				cTitGraf := STR0038 // Dias ( Oficina )
			EndIf
		Else
			Return()
		EndIf
	Case aFiltro[21] == "GRP"      // Grupos
		nTam := 4                    // Tamanho
		nPos := 1                    // Grupo
		If aFiltro[15] == "T"        // Total
			aAdd(aCombo1, "0="+STR0039) // Grupos ( Balcao + Oficina )
			aAdd(aCombo1, "1="+STR0040) // Grupos ( Balcao )
			aAdd(aCombo1, "2="+STR0041) // Grupos ( Oficina )
		ElseIf aFiltro[15] == "B"    // Balcao
			aAdd(aCombo1, "1="+STR0040) // Grupos ( Balcao )
		ElseIf aFiltro[15] == "O"    // Oficina
			aAdd(aCombo1, "2="+STR0041) // Grupos ( Oficina )
		EndIf
		AADD(aParamBox,{2,STR0054,"",aCombo1,100,"len(aCombo1)>1",.t.})   // Grafico
		AADD(aParamBox,{2,STR0055,("0="+STR0024),aCombo2,100,".t.",.t.})  // Valor ou % / Vlr Venda
		If ParamBox(aParamBox,STR0051,@aRet,,,,,,,,.f.) // Graficos
			If aRet[1] == "0"             // ( Balcao + Oficina )
				aTotal := aClone(aVetGrpT)
				cTitGraf := STR0039         // Grupos ( Balcao + Oficina )
			ElseIf aRet[1] == "1"         // ( Balcao )
				aTotal := aClone(aVetGrpB)
				cTitGraf := STR0040         // Grupos ( Balcao )
			ElseIf aRet[1] == "2"         // ( Oficina )
				aTotal := aClone(aVetGrpO)
				cTitGraf := STR0041         // Grupos ( Oficina )
			EndIf
		Else
			Return()
		EndIf
EndCase
If len(aTotal) > 1
	For ni := 2 to len(aTotal)
		If aTotal[ni,3] > 0
			If aRet[02] == "0" // Valor
				Aadd(aGrafico,{aTotal[ni,3],Alltrim(left(aTotal[ni,nPos],nTam)),})
			Else // Percentual
				Aadd(aGrafico,{round((aTotal[ni,3]/aTotal[1,3])*100,2),Alltrim(left(aTotal[ni,nPos],nTam)),})
			EndIf
		EndIf
	Next
	If len(aGrafico) > 0
		FG_GRAFICO(,cTitGraf+" - "+substr(aCombo2[val(aRet[02])+1],3),,,,,aGrafico,4)
	Else
		MsgStop(STR0053,STR0052) // Nao existem dados para o Grafico! / Atencao
	EndIf
Else
	MsgStop(STR0053,STR0052)   // Nao existem dados para o Grafico! / Atencao
EndIf
Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบClasse    ณ TecData    Autor ณ Vinicius Gati      บ Data ณ  15/04/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Classe para manipular dados de usuario logado              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Class TecData
	Data cCodUsrLogado
	Data cNomUsrLogado
	Data blVenVerDados // pode ver dados de outros vendedores?
	Data blFilVerDados // pode ver dados da filial?
	Data cCodVendedor

	Method New() Constructor
	Method VeOutrosVendedores()
	Method VeOutrasFiliais()
EndClass

//Pega dados do usuario logado e os dados de tecnico(VAI) dele
Method New() Class TecData
	DbSelectArea("VAI")
	::cCodUsrLogado := RetCodUsr() // cUsuario ้ uma variavel padrao que sempre contem dados do usuario logado
	::cNomUsrLogado := UsrFullName(::cCodUsrLogado)

	DbSetOrder(4)
	If(DbSeek( xFilial("VAI")+::cCodUsrLogado ))
		::blVenVerDados := ( VAI->VAI_OUTVEN == '1' )
		::blFilVerDados := ( VAI->VAI_OUTFIL == '1' )
		::cCodVendedor  := VAI->VAI_CODVEN
	Else
		::blVenVerDados := .F.
		::blFilVerDados := .F.
	EndIf
Return SELF

// Se pode ver dados de outros vendedores
Method VeOutrosVendedores() Class TecData
Return SELF:blVenVerDados

// Se pode ver dados de outras filiais
Method VeOutrasFiliais() Class TecData
Return SELF:blFilVerDados

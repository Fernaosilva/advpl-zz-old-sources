// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 13     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "Protheus.ch"
#include "VEIXX040.CH" 

//#define  STR0012 "RE-APROVEITAR"

#define STR0014 "Dados adicionais para emissão da NF de Saida do Equipamento"
#define STR0015 "Dados adicionais para emissão da NF de Entrada do Equipamento"
#define STR0026 "Deseja selecionar a SERIE da NF de SAIDA do Equipamento?"
#define STR0027 "Deseja selecionar a SERIE da NF de ENTRADA do Equipamento?"
#define STR0060 "Deseja selecionar a SERIE da NF de SAIDA da(s) Peça(s)?"
#define STR0061 "Deseja selecionar a SERIE da NF de ENTRADA da(s) Peça(s)?"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VEIXX040 ³ Autor ³ Andre Luis Almeida                ³ Data ³ 19/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Tela/Gravacao para (1)Agregar/(2)Desagregar                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VEIXX040(nOperacao)
Local aObjects   := {} , aPos := {} , aInfo := {} 
Local aSizeHalf  := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local lOKTela    := .f.
Local ni         := 0
Local cTitulo    := IIf(nOperacao==1,STR0001,STR0002) // Agregar no Equipamento / Desagregar no Equipamento
Local cB1_COD    := ""
Local cGTr       := ""
Local cNCM       := ""
Local cLocAux    := ""
Local nRecVV1    := VV1->(Recno())
Local cChaInt    := VV1->VV1_CHAINT
Local cChassi    := VV1->VV1_CHASSI
Local cEstVei    := VV1->VV1_ESTVEI
Local cDesVei    := Alltrim(VV1->VV1_CODMAR)
Local cTESAux    := ""
Local nTamCol    := 0
Local xSAutoCab  := {}
Local xEAutoCab  := {}
Local xAutoIt    := {}
Local xSAutoItens:= {}
Local xEAutoItens:= {}
Local cFiltrVVFS := ""
//
Local cF1_SDOC   := ""
Local cF1_SDOCP  := ""
Local cF1_FORNECP:= ""
Local cF1_LOJAP  := ""
Local cF2_SDOC   := ""
Local cF2_SDOCP  := ""
//
Private cSerie   := ""
Private cNumero  := ""
Private aNumNFSF2:= {}
Private aNumNFSF1:= {}
Private aIteNFSF2:= {}
Private aIteNFSF1:= {}
Private aIncSB1  := {}
Private nCusAtu  := 0 // Custo Atual do Equipamento
Private nCusFut  := 0 // Custo Futuro do Equipamento (apos Agregar/Desagregar)
Private cGruVei  := left(GetMv("MV_GRUVEI")+space(10),len(SB1->B1_GRUPO))

//////////////////////////////////
// Dados NF Saida Equipamento   //
//////////////////////////////////
Private cSCdCli  := space(TamSX3("F2_CLIENTE")[1])
Private cSLjCli  := space(TamSX3("F2_LOJA")[1])
Private cSTpOpe  := space(TamSX3("C6_OPER")[1])
Private cSCdTES  := space(TamSX3("F4_CODIGO")[1])
Private cSCdVen  := space(TamSX3("A3_COD")[1])
Private cSConPg  := space(TamSX3("E4_CODIGO")[1])
Private cSNatur  := space(TamSX3("ED_CODIGO")[1])
Private cSCdBan  := space(TamSX3("A6_COD")[1])
Private cSMenPd  := space(TamSX3("VV0_MENPAD")[1])
Private cSMenNt  := space(TamSX3("VV0_MENNOT")[1])
Private cSObsNF  := ""
//
//////////////////////////////////
// Dados NF Saida Pecas         //
//////////////////////////////////
Private cPSTpOpe := space(TamSX3("C6_OPER")[1])
Private cPSCdTES := space(TamSX3("F4_CODIGO")[1])
Private cPSCdVen := space(TamSX3("A3_COD")[1])
Private cPSConPg := space(TamSX3("E4_CODIGO")[1])
Private cPSNatur := space(TamSX3("ED_CODIGO")[1])
Private cPSCdBan := space(TamSX3("A6_COD")[1])
Private cPSMenPd := space(TamSX3("C5_MENPAD")[1])
Private cPSMenNt := space(TamSX3("C5_MENNOTA")[1])
//
//////////////////////////////////
// Dados NF Entrada Equipamento //
//////////////////////////////////
Private cECdFor  := space(TamSX3("F1_FORNECE")[1])
Private cELjFor  := space(TamSX3("F1_LOJA")[1])
Private cETpOpe  := space(TamSX3("C6_OPER")[1])
Private cECdTES  := space(TamSX3("F4_CODIGO")[1])
Private cEConPg  := space(TamSX3("E4_CODIGO")[1])
Private cENatur  := space(TamSX3("ED_CODIGO")[1])
Private cEMenPd  := space(TamSX3("VVF_MENPAD")[1])
Private cEMenNt  := space(TamSX3("VVF_MENNOT")[1])
Private cEEspec  := space(TamSX3("VVF_ESPECI")[1])
Private cEObsNF  := ""
//
//////////////////////////////////
// Dados NF Entrada Pecas       //
//////////////////////////////////
Private cPETpOpe := space(TamSX3("C6_OPER")[1])
Private cPECdTES := space(TamSX3("F4_CODIGO")[1])
Private cPEConPg := space(TamSX3("E4_CODIGO")[1])
Private cPENatur := space(TamSX3("ED_CODIGO")[1])
Private cPEEspec := space(TamSX3("VVF_ESPECI")[1])
Private cPEMenPd := space(TamSX3("VVF_MENPAD")[1])
Private cPEMenNt := space(TamSX3("VVF_MENNOT")[1])
//
Private aAMS     := {}
Private aFiltAMS := {}
Private cFiltAMS := ""
//
Private aITE     := {{ .f. , space(TamSX3("B1_GRUPO")[1]) , space(TamSX3("B1_CODITE")[1]) , "" , 0 , 0 , 0 , space(TamSX3("F4_CODIGO")[1]) }}
//
Private oOkTik   := LoadBitmap( GetResources() , "LBTIK" )
Private oNoTik   := LoadBitmap( GetResources() , "LBNO" )
Private nTipOper := 0
//
If nOperacao == 1 // Agregar
	nTipOper := Aviso( "Agregar" , "Tipo a Agregar?" , { "AMS" , "Peça" } )
ElseIf nOperacao == 2 // Desagregar
	nTipOper := Aviso( "Desagregar" , "Tipo a Desagregar?" , { "AMS" , "Peça" } )
EndIf
If nTipOper == 0
	Return .f.
EndIf
//
cTitulo := IIf(nTipOper==1,"AMS","Peça")+" - "+cTitulo
//
aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
// Configura os tamanhos dos objetos
aObjects := {}
AAdd( aObjects, { 0 ,  24 , .T. , .F. } ) // Equipamento
AAdd( aObjects, { 0 ,   0 , .T. , .T. } ) // ListBox AMS/PECAS
AAdd( aObjects, { 0 , 110 , .T. , .F. } ) // Campos NFs de SAIDA/ENTRADA do EQUIPAMENTO
aPos := MsObjSize( aInfo, aObjects )
//
If FS_VALIDVEI(cChaInt)
	//
	cDesVei += " - "+Alltrim(FM_SQL("SELECT VV2_DESMOD FROM "+RetSqlName("VV2")+" WHERE VV2_FILIAL='"+xFilial("VV2")+"' AND VV2_CODMAR='"+VV1->VV1_CODMAR+"' AND VV2_MODVEI='"+VV1->VV1_MODVEI+"' AND D_E_L_E_T_=' ' "))
	cDesVei += " ( "+Alltrim(FM_SQL("SELECT VVC_DESCRI FROM "+RetSqlName("VVC")+" WHERE VVC_FILIAL='"+xFilial("VVC")+"' AND VVC_CODMAR='"+VV1->VV1_CODMAR+"' AND VVC_CORVEI='"+VV1->VV1_CORVEI+"' AND D_E_L_E_T_=' ' "))+" )"
    //
	cLocAux := VV1->VV1_LOCPAD
	If Empty(cLocAux)
		cLocAux := GETMV("MV_LOCVEIN") //Novo
		If VV1->VV1_ESTVEI == '1'
			cLocAux := GETMV("MV_LOCVEIU") //Usado
		EndIf
	EndIf
	SB1->(dbSetOrder(7))
	SB1->(dbSeek(xFilial("SB1")+cGruVei+VV1->VV1_CHAINT))
	SB1->(dbSetOrder(1))
	If Empty(cLocAux)
		cLocAux := SB1->B1_LOCPAD
	EndIf
	SB2->(dbSetOrder(1))
	If SB2->(dbSeek(xFilial("SB2")+SB1->B1_COD+cLocAux))
		nCusAtu := round(SB2->B2_CM1,2) // Custo Atual do Equipamento
		nCusFut := round(SB2->B2_CM1,2) // Custo Futuro do Equipamento (apos Agregar/Desagregar)
	EndIf
	cB1_COD := SB1->B1_COD
	//
	DEFINE MSDIALOG oTelaAGRDES TITLE cTitulo FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] OF oMainWnd PIXEL
		//
		oTelaAGRDES:lEscClose := .F.
		//
		@ aPos[1,1] + 000 , aPos[1,2] + 001 TO aPos[1,3],aPos[1,4]-150 LABEL STR0003 OF oTelaAGRDES PIXEL // Equipamento
		@ aPos[1,1] + 010 , aPos[1,2] + 006 SAY (STR0004+":") OF oTelaAGRDES PIXEL
		@ aPos[1,1] + 009 , aPos[1,2] + 026 MSGET oChassi VAR cChassi PICTURE "@!" SIZE 73,08 OF oTelaAGRDES WHEN .f. PIXEL HASBUTTON
		@ aPos[1,1] + 009 , aPos[1,2] + 100 MSGET oDesVei VAR cDesVei PICTURE "@!" SIZE (aPos[1,4]-257),08 OF oTelaAGRDES WHEN .f. PIXEL HASBUTTON
		@ aPos[1,1] + 000 , aPos[1,4] - 145 TO aPos[1,3],aPos[1,4] - 075 LABEL STR0009 OF oTelaAGRDES PIXEL // Custo atual
		@ aPos[1,1] + 009 , aPos[1,4] - 140 MSGET oCusAtu VAR nCusAtu PICTURE "@E 999,999,999.99" SIZE 61,08 OF oTelaAGRDES WHEN .f. PIXEL HASBUTTON
		@ aPos[1,1] + 000 , aPos[1,4] - 070 TO aPos[1,3],aPos[1,4] - 000 LABEL STR0010 OF oTelaAGRDES PIXEL // Custo futuro
		@ aPos[1,1] + 009 , aPos[1,4] - 065 MSGET oCusFut VAR nCusFut PICTURE "@E 999,999,999.99" SIZE 61,08 OF oTelaAGRDES WHEN .f. PIXEL HASBUTTON
		//
			nTamCol := ( aPos[3,4] / 2 )
		//
		If nTipOper == 1 // AMS
			FS_LEVAMS(.t.,nOperacao)
			@ aPos[2,1],aPos[2,2]+1 TO aPos[2,3],aPos[2,4] LABEL cTitulo OF oTelaAGRDES PIXEL
			If nOperacao == 1 // Agregar
				@ aPos[2,1]+010,aPos[2,2]+006 SAY (STR0008+":") OF oTelaAGRDES PIXEL
				@ aPos[2,1]+009,aPos[2,2]+026 MSCOMBOBOX oFiltAMS VAR cFiltAMS SIZE 200,08 COLOR CLR_BLACK ITEMS aFiltAMS OF oTelaAGRDES ON CHANGE FS_LEVAMS(.f.,nOperacao) PIXEL COLOR CLR_BLUE
			ElseIf nOperacao == 2 // Desagregar
				DEFINE SBUTTON FROM @ aPos[2,1]+009,aPos[2,2]+006 TYPE  4 ACTION FS_IAEAMS(nOperacao,oLboxAMS:nAt,"I") ENABLE ONSTOP STR0005 OF oTelaAGRDES // Incluir
				DEFINE SBUTTON FROM @ aPos[2,1]+009,aPos[2,2]+041 TYPE 11 ACTION FS_IAEAMS(nOperacao,oLboxAMS:nAt,"A") ENABLE ONSTOP STR0006 OF oTelaAGRDES // Editar
				DEFINE SBUTTON FROM @ aPos[2,1]+009,aPos[2,2]+076 TYPE  3 ACTION FS_IAEAMS(nOperacao,oLboxAMS:nAt,"E") ENABLE ONSTOP STR0007 OF oTelaAGRDES // Excluir
			EndIf
			@ aPos[2,1]+024,aPos[2,2]+005 LISTBOX oLboxAMS FIELDS HEADER "",STR0011,"AMS",STR0013 COLSIZES 10,50,(aPos[2,4]-150),50 SIZE aPos[2,4]-12,aPos[2,3]-aPos[2,1]-29 OF oTelaAGRDES PIXEL ON DBLCLICK FS_IAEAMS(nOperacao,oLboxAMS:nAt,"A")
			oLboxAMS:SetArray(aAMS)
			oLboxAMS:bLine := { || { IIf(aAMS[oLboxAMS:nAt,1],oOkTik,oNoTik) , aAMS[oLboxAMS:nAt,2] , aAMS[oLboxAMS:nAt,3] , FG_AlinVlrs(Transform(aAMS[oLboxAMS:nAt,04],"@E 9,999,999.99")) }}
		ElseIf nTipOper == 2 // PECA SB1
			DEFINE SBUTTON FROM @ aPos[2,1]+009,aPos[2,2]+006 TYPE  4 ACTION FS_IAEITE(nOperacao,oLboxITE:nAt,"I") ENABLE ONSTOP STR0005 OF oTelaAGRDES // Incluir
			DEFINE SBUTTON FROM @ aPos[2,1]+009,aPos[2,2]+041 TYPE 11 ACTION FS_IAEITE(nOperacao,oLboxITE:nAt,"A") ENABLE ONSTOP STR0006 OF oTelaAGRDES // Editar
			DEFINE SBUTTON FROM @ aPos[2,1]+009,aPos[2,2]+076 TYPE  3 ACTION FS_IAEITE(nOperacao,oLboxITE:nAt,"E") ENABLE ONSTOP STR0007 OF oTelaAGRDES // Excluir
			@ aPos[2,1],aPos[2,2]+1 TO aPos[2,3],aPos[2,4] LABEL cTitulo OF oTelaAGRDES PIXEL
			@ aPos[2,1]+024,aPos[2,2]+005 LISTBOX oLboxITE FIELDS HEADER "","Grupo","Codigo","Descrição","Qtde","Valor Total" COLSIZES 10,40,80,(aPos[2,4]-270),40,50 SIZE aPos[2,4]-12,aPos[2,3]-aPos[2,1]-29 OF oTelaAGRDES PIXEL ON DBLCLICK FS_IAEITE(nOperacao,oLboxITE:nAt,"A")
			oLboxITE:SetArray(aITE)
			oLboxITE:bLine := { || { IIf(aITE[oLboxITE:nAt,1],oOkTik,oNoTik) , aITE[oLboxITE:nAt,2] , aITE[oLboxITE:nAt,3] , aITE[oLboxITE:nAt,4] , FG_AlinVlrs(Transform(aITE[oLboxITE:nAt,5],"@E 9,999")) , FG_AlinVlrs(Transform(aITE[oLboxITE:nAt,6],"@E 9,999,999.99")) }}
		EndIf
		//
		nTamCol := ( aPos[3,4] / 2 )
		//        
		@ aPos[3,1],aPos[3,2]+1 TO aPos[3,3],(nTamCol-3) LABEL STR0014 OF oTelaAGRDES PIXEL // Dados adicionais para emissao da NF de Saida do Equipamento
		@ aPos[3,1] + 011 , aPos[3,2] + ( nTamCol * 0 ) + 005 SAY (STR0016+":") OF oTelaAGRDES PIXEL COLOR CLR_HBLUE // Cliente
		@ aPos[3,1] + 010 , aPos[3,2] + ( nTamCol * 0 ) + 050 MSGET oSCdCli VAR cSCdCli F3 "SA1" VALID ( vazio() .or. FS_CLIFOR(1) ) PICTURE "@!" SIZE 36,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 010 , aPos[3,2] + ( nTamCol * 0 ) + 087 MSGET oSLjCli VAR cSLjCli VALID ( vazio() .or. FS_CLIFOR(1) ) PICTURE "@!" SIZE 10,08 OF oTelaAGRDES PIXEL COLOR CLR_BLACK
		@ aPos[3,1] + 023 , aPos[3,2] + ( nTamCol * 0 ) + 005 SAY (STR0017+":") OF oTelaAGRDES PIXEL
		@ aPos[3,1] + 022 , aPos[3,2] + ( nTamCol * 0 ) + 050 MSGET oSTpOpe VAR cSTpOpe F3 "DJ" VALID ( vazio() .or. FG_Seek("SX5","'DJ'+cSTpOpe",1) ) PICTURE "@!" SIZE 30,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 035 , aPos[3,2] + ( nTamCol * 0 ) + 005 SAY (STR0018+":") OF oTelaAGRDES PIXEL COLOR CLR_BLACK
		@ aPos[3,1] + 034 , aPos[3,2] + ( nTamCol * 0 ) + 050 MSGET oSCdTES VAR cSCdTES F3 "SF4" VALID ( vazio() .or. ( FG_Seek("SF4","cSCdTES",1) .and. MaAvalTes("S",cSCdTES) ) ) PICTURE "@!" SIZE 30,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 047 , aPos[3,2] + ( nTamCol * 0 ) + 005 SAY (STR0019+":") OF oTelaAGRDES PIXEL COLOR CLR_HBLUE
		@ aPos[3,1] + 046 , aPos[3,2] + ( nTamCol * 0 ) + 050 MSGET oSCdVen VAR cSCdVen F3 "SA3" VALID ( vazio() .or. FG_Seek("SA3","cSCdVen",1) ) PICTURE "@!" SIZE 40,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 059 , aPos[3,2] + ( nTamCol * 0 ) + 005 SAY (STR0020+":") OF oTelaAGRDES PIXEL
		@ aPos[3,1] + 058 , aPos[3,2] + ( nTamCol * 0 ) + 050 MSGET oSConPg VAR cSConPg F3 "SE4" VALID ( vazio() .or. FG_Seek("SE4","cSConPg",1) ) PICTURE "@!" SIZE 30,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 071 , aPos[3,2] + ( nTamCol * 0 ) + 005 SAY (STR0021+":") OF oTelaAGRDES PIXEL
		@ aPos[3,1] + 070 , aPos[3,2] + ( nTamCol * 0 ) + 050 MSGET oSNatur VAR cSNatur F3 "SED" VALID ( vazio() .or. FG_Seek("SED","cSNatur",1) ) PICTURE "@!" SIZE 50,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 071 , aPos[3,2] + ( nTamCol * 0 ) + 115 SAY (STR0022+":") OF oTelaAGRDES PIXEL
		@ aPos[3,1] + 070 , aPos[3,2] + ( nTamCol * 0 ) + 150 MSGET oSCdBan VAR cSCdBan F3 "SA6" VALID ( vazio() .or. FG_Seek("SA6","cSCdBan",1) ) PICTURE "@!" SIZE 30,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 011 , aPos[3,2] + ( nTamCol * 0 ) + 115 SAY (STR0058+":") OF oTelaAGRDES PIXEL COLOR CLR_BLACK // Observacao da NF de Saida
		@ aPos[3,1] + 083 , aPos[3,2] + ( nTamCol * 0 ) + 005 SAY (RetTitle("VV0_MENPAD")+":") OF oTelaAGRDES PIXEL COLOR CLR_BLACK // Mensagem NF
		@ aPos[3,1] + 082 , aPos[3,2] + ( nTamCol * 0 ) + 050 MSGET oSMenPd VAR cSMenPd F3 "SM4" VALID (texto().Or.Vazio()) PICTURE "@!" SIZE 50,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 083 , aPos[3,2] + ( nTamCol * 0 ) + 115 SAY (RetTitle("VV0_MENNOT")+":") OF oTelaAGRDES PIXEL COLOR CLR_BLACK // Mensagem NF
		@ aPos[3,1] + 082 , aPos[3,2] + ( nTamCol * 0 ) + 150 MSGET oSMenNt VAR cSMenNt PICTURE "@!" SIZE (nTamCol-161),08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 022 , aPos[3,2] + ( nTamCol * 0 ) + 115 GET oSObsNF VAR cSObsNF OF oTelaAGRDES MEMO SIZE (nTamCol-127),045 PIXEL
		If nTipOper == 2 // PECA SB1
			If nOperacao == 1 // Agregar
				@ aPos[3,1] + 095 , aPos[3,2] + 1 TO aPos[3,3],(nTamCol-3) LABEL "" OF oTelaAGRDES PIXEL
				@ aPos[3,1] + 099 , aPos[3,2] + ( nTamCol * 0 ) + 005 SAY ("NF de Saida da(s) Peça(s)") OF oTelaAGRDES PIXEL COLOR CLR_HBLUE
				@ aPos[3,1] + 099 , aPos[3,2] + ( nTamCol * 0 ) + 095 SAY (STR0017+":") OF oTelaAGRDES PIXEL
				@ aPos[3,1] + 098 , aPos[3,2] + ( nTamCol * 0 ) + 140 MSGET oPSTpOpe VAR cPSTpOpe F3 "DJ" VALID ( vazio() .or. FG_Seek("SX5","'DJ'+cPSTpOpe",1) ) PICTURE "@!" SIZE 30,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
				@ aPos[3,1] + 099 , aPos[3,2] + ( nTamCol * 0 ) + 195 SAY (STR0018+":") OF oTelaAGRDES PIXEL COLOR CLR_BLACK
				@ aPos[3,1] + 098 , aPos[3,2] + ( nTamCol * 0 ) + 220 MSGET oPSCdTES VAR cPSCdTES F3 "SF4" VALID ( vazio() .or. ( FG_Seek("SF4","cPSCdTES",1) .and. MaAvalTes("S",cPSCdTES) ) ) PICTURE "@!" SIZE 30,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
			EndIf
		EndIf
		//
		@ aPos[3,1],nTamCol+1 TO aPos[3,3],aPos[3,4] LABEL STR0015 OF oTelaAGRDES PIXEL // Dados adicionais para emissao da NF de Entrada do Equipamento
		@ aPos[3,1] + 011 , aPos[3,2] + ( nTamCol * 1 ) + 005 SAY (STR0023+":") OF oTelaAGRDES PIXEL COLOR CLR_HBLUE // Fornecedor
		@ aPos[3,1] + 010 , aPos[3,2] + ( nTamCol * 1 ) + 050 MSGET oECdFor VAR cECdFor F3 "SAA2" VALID ( vazio() .or. FS_CLIFOR(2) ) PICTURE "@!" SIZE 36,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 010 , aPos[3,2] + ( nTamCol * 1 ) + 087 MSGET oELjFor VAR cELjFor VALID ( vazio() .or. FS_CLIFOR(2) ) PICTURE "@!" SIZE 10,08 OF oTelaAGRDES PIXEL COLOR CLR_BLACK
		@ aPos[3,1] + 023 , aPos[3,2] + ( nTamCol * 1 ) + 005 SAY (STR0017+":") OF oTelaAGRDES PIXEL
		@ aPos[3,1] + 022 , aPos[3,2] + ( nTamCol * 1 ) + 050 MSGET oETpOpe VAR cETpOpe F3 "DJ" VALID ( vazio() .or. FG_Seek("SX5","'DJ'+cETpOpe",1) ) PICTURE "@!" SIZE 30,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 035 , aPos[3,2] + ( nTamCol * 1 ) + 005 SAY (STR0018+":") OF oTelaAGRDES PIXEL COLOR CLR_BLACK
		@ aPos[3,1] + 034 , aPos[3,2] + ( nTamCol * 1 ) + 050 MSGET oECdTES VAR cECdTES F3 "SF4" VALID ( vazio() .or. ( FG_Seek("SF4","cECdTES",1) .and. MaAvalTes("E",cECdTES) ) ) PICTURE "@!" SIZE 30,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 047 , aPos[3,2] + ( nTamCol * 1 ) + 005 SAY (STR0024+":") OF oTelaAGRDES PIXEL
		@ aPos[3,1] + 046 , aPos[3,2] + ( nTamCol * 1 ) + 050 MSGET oEEspec VAR cEEspec F3 "42" VALID ( vazio() .or. FG_Seek("SX5","'42'+cEEspec",1) ) PICTURE "@!" SIZE 40,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 059 , aPos[3,2] + ( nTamCol * 1 ) + 005 SAY (STR0020+":") OF oTelaAGRDES PIXEL
		@ aPos[3,1] + 058 , aPos[3,2] + ( nTamCol * 1 ) + 050 MSGET oEConPg VAR cEConPg F3 "SE4" VALID ( vazio() .or. FG_Seek("SE4","cEConPg",1) ) PICTURE "@!" SIZE 30,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 071 , aPos[3,2] + ( nTamCol * 1 ) + 005 SAY (STR0021+":") OF oTelaAGRDES PIXEL
		@ aPos[3,1] + 070 , aPos[3,2] + ( nTamCol * 1 ) + 050 MSGET oENatur VAR cENatur F3 "SED" VALID ( vazio() .or. FG_Seek("SED","cENatur",1) ) PICTURE "@!" SIZE 50,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 083 , aPos[3,2] + ( nTamCol * 1 ) + 005 SAY (RetTitle("VVF_MENPAD")+":") OF oTelaAGRDES PIXEL COLOR CLR_BLACK // Mensagem NF
		@ aPos[3,1] + 082 , aPos[3,2] + ( nTamCol * 1 ) + 050 MSGET oEMenPd VAR cEMenPd F3 "SM4" VALID (texto().Or.Vazio()) PICTURE "@!" SIZE 50,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 083 , aPos[3,2] + ( nTamCol * 1 ) + 115 SAY (RetTitle("VVF_MENNOT")+":") OF oTelaAGRDES PIXEL COLOR CLR_BLACK // Mensagem NF
		@ aPos[3,1] + 082 , aPos[3,2] + ( nTamCol * 1 ) + 150 MSGET oEMenNt VAR cEMenNt PICTURE "@!" SIZE (nTamCol-158),08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
		@ aPos[3,1] + 011 , aPos[3,2] + ( nTamCol * 1 ) + 115 SAY (STR0059+":") OF oTelaAGRDES PIXEL COLOR CLR_BLACK // Observacao da NF de Entrada
		@ aPos[3,1] + 022 , aPos[3,2] + ( nTamCol * 1 ) + 115 GET oEObsNF VAR cEObsNF OF oTelaAGRDES MEMO SIZE (nTamCol-124),045 PIXEL
		If nTipOper == 2 // PECA SB1
			If nOperacao == 2 // Desagregar
				@ aPos[3,1] + 095 , nTamCol+1 TO aPos[3,3],aPos[3,4] LABEL "" OF oTelaAGRDES PIXEL
				@ aPos[3,1] + 099 , aPos[3,2] + ( nTamCol * 1 ) + 005 SAY ("NF de Entrada da(s) Peça(s)") OF oTelaAGRDES PIXEL COLOR CLR_HBLUE
				@ aPos[3,1] + 099 , aPos[3,2] + ( nTamCol * 1 ) + 095 SAY (STR0017+":") OF oTelaAGRDES PIXEL
				@ aPos[3,1] + 098 , aPos[3,2] + ( nTamCol * 1 ) + 140 MSGET oPETpOpe VAR cPETpOpe F3 "DJ" VALID ( vazio() .or. FG_Seek("SX5","'DJ'+cPETpOpe",1) ) PICTURE "@!" SIZE 30,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
				@ aPos[3,1] + 099 , aPos[3,2] + ( nTamCol * 1 ) + 195 SAY (STR0018+":") OF oTelaAGRDES PIXEL COLOR CLR_BLACK
				@ aPos[3,1] + 098 , aPos[3,2] + ( nTamCol * 1 ) + 220 MSGET oPECdTES VAR cPECdTES F3 "SF4" VALID ( vazio() .or. ( FG_Seek("SF4","cPECdTES",1) .and. MaAvalTes("E",cPECdTES) ) ) PICTURE "@!" SIZE 30,08 OF oTelaAGRDES PIXEL HASBUTTON COLOR CLR_BLACK
			EndIf
		EndIf
		//
	ACTIVATE MSDIALOG oTelaAGRDES ON INIT (EnchoiceBar(oTelaAGRDES,{|| IIf( FS_VALIDVEI(cChaInt) .and. FS_VALIDOK(nOperacao) , ( lOKTela:=.t. , oTelaAGRDES:End() ) , .t. ) },{ || oTelaAGRDES:End()},,))
	//
	If lOKTela // OK Tela

		BEGIN TRANSACTION

		INLCUI := .t.
		nOpc   := 3

		If Empty(cSConPg)
			cSConPg := RetCondVei()
		EndIf
		If Empty(cEConPg)
			cEConPg := RetCondVei()
		EndIf

		If nOperacao == 2 .and. nTipOper == 1 // DESAGREGAR AMS ( Necessario criar a COR, GRUPO DO MODELO e SB1 para os AMS's )
			
			DbSelectArea("VVQ")
			DbSetOrder(2)
			If !DbSeek(xFilial("VVQ")+"AM")
				DbSelectArea("VVQ")
				RecLock("VVQ",.t.)
					VVQ->VVQ_FILIAL := xFilial("VVQ")
					VVQ->VVQ_GRUCOR := "AM"
					VVQ->VVQ_DESCRI	:= "AMS"
				MsUnLock()
			EndIf
			For ni := 1 to len(aAMS)
				If aAMS[ni,01]
					DbSelectArea("VVC")
					DbSetOrder(1)
					If !DbSeek(xFilial("VVC")+aAMS[ni,08]+"AMS")
						DbSelectArea("VVC")
						RecLock("VVC",.t.)
							VVC->VVC_FILIAL := xFilial("VVC")
							VVC->VVC_CODMAR := aAMS[ni,08]
							VVC->VVC_CORVEI := "AMS"
							VVC->VVC_DESCRI := "AMS"
							VVC->VVC_GRUCOR := "AM"
							VVC->VVC_TIPCOR := "0"
						MsUnLock()
					EndIf
					cGTr := ""
					cNCM := ""
					VV2->(DbSetOrder(1))
					If VV2->(DbSeek(xFilial("VV2")+aAMS[ni,08]+aAMS[ni,09]))
						SB1->(DbSetOrder(1))
						If SB1->(DbSeek(xFilial("SB1")+VV2->VV2_PRODUT))
							cGTr := SB1->B1_GRTRIB
							cNCM := SB1->B1_POSIPI
						EndIf
					EndIf
					DbSelectArea("VV1")
					RecLock("VV1",.t.)
						VV1->VV1_FILIAL := xFilial("VV1")
						VV1->VV1_CHAINT := GetSXENum("VV1","VV1_CHAINT")
						ConfirmSX8()
						VV1->VV1_CHASSI := "AMS_"+VV1->VV1_CHAINT
						VV1->VV1_CODMAR := aAMS[ni,08]
						VV1->VV1_MODVEI := aAMS[ni,09]
						VV1->VV1_CORVEI := "AMS"
						VV1->VV1_SITVEI := "0" // Pedido
						VV1->VV1_ESTVEI := "0" // Novo
						VV1->VV1_LOCPAD := "AM"
						VV1->VV1_SUGVDA := aAMS[ni,10]
						VV1->VV1_GRASEV := "6" // SEM CHASSI ( AMS )
						VV1->VV1_DTHEMI := dToc( Date() ) + " " + Time()
						VV1->VV1_FABMOD := StrZero(Year(dDataBase),4)+StrZero(Year(dDataBase),4)
						VV1->VV1_COMVEI := "9"
						VV1->VV1_CODORI := "2"
						VV1->VV1_PROVEI := "1"
						VV1->VV1_INDCAL := "0"
						VV1->VV1_VEIACO := "0"
						VV1->VV1_TIPVEI := "1"
						VV1->VV1_PROMOC := "0"
						VV1->VV1_BLQPRO := "0"
						VV1->VV1_FOTOS  := "0"
						VV1->VV1_GRTRIB := cGTr
						VV1->VV1_POSIPI := cNCM
					MsUnlock()
					//
					aIncSB1 := {}
					aAdd(aIncSB1,{"B1_FILIAL"  ,xFilial("SB1")			,Nil})
					aAdd(aIncSB1,{"B1_COD"     ,cGruVei+"_"+VV1->VV1_CHAINT,Nil})
					aAdd(aIncSB1,{"B1_CODITE"  ,VV1->VV1_CHAINT   		,Nil})
					aAdd(aIncSB1,{"B1_DESC"    ,VV1->VV1_CHASSI   		,Nil})
					aAdd(aIncSB1,{"B1_TIPO"    ,GetMv("MV_TIPVEI")		,Nil})
					aAdd(aIncSB1,{"B1_UM"      ,"UN"              		,Nil})
					aAdd(aIncSB1,{"B1_LOCPAD"  ,VV1->VV1_LOCPAD			,Nil})
					aAdd(aIncSB1,{"B1_PICM"    ,0	                	,Nil})
					aAdd(aIncSB1,{"B1_IPI"     ,0                 		,Nil})
					aAdd(aIncSB1,{"B1_TE"      ,""                		,Nil})
					aAdd(aIncSB1,{"B1_PRV1"    ,VV1->VV1_SUGVDA   		,Nil})
					aAdd(aIncSB1,{"B1_CONTA"   ,""                		,Nil})
					aAdd(aIncSB1,{"B1_CC"      ,""                		,Nil})
					aAdd(aIncSB1,{"B1_PESO"    ,1                 		,Nil})
					aAdd(aIncSB1,{"B1_TIPOCQ"  ,"M"               		,Nil})
					aAdd(aIncSB1,{"B1_FABRIC"  ,""                		,Nil})
					aAdd(aIncSB1,{"B1_CONTRAT" ,"N"               		,Nil})
					aAdd(aIncSB1,{"B1_LOCALIZ" ,"N"               		,Nil})
					aAdd(aIncSB1,{"B1_CODBAR"  ,VV1->VV1_CHAINT   		,Nil})
					aAdd(aIncSB1,{"B1_IRRF"    ,"N"               		,Nil})
					aAdd(aIncSB1,{"B1_CONTSOC" ,"N"               		,Nil})
					aAdd(aIncSB1,{"B1_MRP"     ,"N"               		,Nil})
					aAdd(aIncSB1,{"B1_GRUPO"   ,cGruVei					,Nil})
					aAdd(aIncSB1,{"B1_GRTRIB"  ,VV1->VV1_GRTRIB			,Nil})
					aAdd(aIncSB1,{"B1_POSIPI"  ,VV1->VV1_POSIPI			,Nil})
					//
					//Ponto de Entrada p/ Atualizar o Cadastro de Produto
					If ExistBlock("VXX040B1")
						aIncSB1 := ExecBlock("VXX040B1",.f.,.f.,{aIncSB1})
					EndIf
					//					
					DbSelectArea("SB1")
					DbSetOrder(1)
					lMsErroAuto := .f.
					MSExecAuto({|x,y| mata010(x,y)},aIncSB1,3)
					If lMsErroAuto
						DisarmTransaction()
						MostraErro()
						Return
					EndIf
					aAMS[ni,02] := VV1->VV1_CHASSI
					aAMS[ni,05] := VV1->(RecNo())
					aAMS[ni,06] := SB1->B1_LOCPAD
					aAMS[ni,07] := SB1->B1_COD
					aAMS[ni,12] := VV1->VV1_CHAINT   
					
					// Neste ponto de entrada poderá ser chamada uma tela para digitação de quaisquer campos que se deseja e
					// logo depois gravá-los, pois a tabela Vv1 e SB1 estão posicionadas neste momento.
					If ExistBlock("VXX040DG")
						ExecBlock("VXX040DG",.f.,.f.)
					EndIf

				EndIf
			Next
		EndIf

		//////////////////////////////////////////
		// NF SAIDA   ( 1 Equipamento )         //
		//////////////////////////////////////////
		aAdd(xSAutoCab,{"VV0_FILIAL"  ,xFilial("VV0")		,Nil})
		aAdd(xSAutoCab,{"VV0_FORPRO"  ,"1"   		 		,Nil})
		aAdd(xSAutoCab,{"VV0_CLIFOR"  ,"C"					,Nil})
		aAdd(xSAutoCab,{"VV0_CODCLI"  ,cSCdCli 				,Nil})
		aAdd(xSAutoCab,{"VV0_LOJA"    ,cSLjCli	 			,Nil})
		If !Empty(cSCdBan)
			aAdd(xSAutoCab,{"VV0_CODBCO"  ,cSCdBan			,Nil})
		EndIf
		aAdd(xSAutoCab,{"VV0_FORPAG"  ,cSConPg		  		,Nil})
		If !Empty(cSNatur)
			aAdd(xSAutoCab,{"VV0_NATFIN"  ,cSNatur			,Nil})
		EndIf
		aAdd(xSAutoCab,{"VV0_CODVEN"  ,cSCdVen				,Nil})
		if VV0->(FieldPos("VV0_MENPAD")) > 0
			aAdd(xSAutoCab,{"VV0_MENPAD" ,cSMenPd   		,Nil})
		Endif	
		if VV0->(FieldPos("VV0_MENNOT")) > 0
			aAdd(xSAutoCab,{"VV0_MENNOT" ,cSMenNt   		,Nil})
		Endif	
		//
		xAutoIt := {}
		aAdd(xAutoIt,{"VVA_FILIAL"  ,xFilial("VVA")			,Nil})
		aAdd(xAutoIt,{"VVA_CHASSI"  ,cChassi  				,Nil})
		cTESAux := cSCdTES
		If Empty(cTESAux)
			cTESAux := MaTesInt(2,cSTpOpe,cSCdCli,cSLjCli,"C",cB1_COD) // TES inteligente
		EndIf
		aAdd(xAutoIt,{"VVA_CODTES"  ,cTESAux				,Nil})
		DbSelectArea("VV1")
		DbGoTo(nRecVV1)
		VVG->(DbSetOrder(1)) // VVG_FILIAL+VVG_TRACPA+VVG_CHAINT
		VVG->(DbSeek( VV1->VV1_FILENT + VV1->VV1_TRACPA + VV1->VV1_CHAINT ))
		aAdd(xAutoIt,{"VVA_VALVDA"  ,VVG->VVG_VALUNI		,Nil})
		aAdd(xAutoIt,{"VVA_VALMOV"  ,nCusAtu				,Nil})
		aAdd(xSAutoItens,aClone(xAutoIt))
		//
		If nOperacao == 1 .and. nTipOper == 1 //  AGREGAR AMS
			//////////////////////////////////////////
			// NF SAIDA   ( + n AMS )               //
			//////////////////////////////////////////
			For ni := 1 to len(aAMS)
				If aAMS[ni,01]
					xAutoIt := {}
					aAdd(xAutoIt,{"VVA_FILIAL"  ,xFilial("VVA")	,Nil})
					aAdd(xAutoIt,{"VVA_CHASSI"  ,aAMS[ni,02] 	,Nil})
		            cTESAux := cSCdTES
		            If Empty(cTESAux)
						cTESAux := MaTesInt(2,cSTpOpe,cSCdCli,cSLjCli,"C",aAMS[ni,07]) // TES inteligente
					EndIf
					aAdd(xAutoIt,{"VVA_CODTES"  ,cTESAux		,Nil})
					DbSelectArea("VV1")
					DbGoTo(aAMS[ni,05])
					VVG->(DbSetOrder(1)) // VVG_FILIAL+VVG_TRACPA+VVG_CHAINT
					VVG->(DbSeek( VV1->VV1_FILENT + VV1->VV1_TRACPA + VV1->VV1_CHAINT ))
					aAdd(xAutoIt,{"VVA_VALVDA"  ,VVG->VVG_VALUNI		,Nil})
					aAdd(xAutoIt,{"VVA_VALMOV"  ,aAMS[ni,04]	,Nil})
					aAdd(xSAutoItens,aClone(xAutoIt))
				EndIf
			Next
        EndIf

		//////////////////////////////////////////
		// NF ENTRADA ( 1 Equipamento )         //
		//////////////////////////////////////////
		aAdd(xEAutoCab,{"VVF_FILIAL"  ,xFilial("VVF")  		,Nil})
		aAdd(xEAutoCab,{"VVF_FORPRO"  ,"1"   		  		,Nil})
		aAdd(xEAutoCab,{"VVF_CLIFOR"  ,"F"   		  		,Nil})
		aAdd(xEAutoCab,{"VVF_CODFOR"  ,cECdFor		  		,Nil})
		aAdd(xEAutoCab,{"VVF_LOJA "   ,cELjFor		 		,Nil})
		aAdd(xEAutoCab,{"VVF_FORPAG"  ,cEConPg				,Nil})
		If !Empty(cENatur)
			aAdd(xEAutoCab,{"VVF_NATURE"  ,cENatur			,Nil})
		EndIf
		aAdd(xEAutoCab,{"VVF_DATEMI"  ,dDataBase			,Nil})
		If !Empty(cEEspec)
			aAdd(xEAutoCab,{"VVF_ESPECI"  ,cEEspec			,Nil})
		EndIf
		if VVF->(FieldPos("VVF_MENPAD")) > 0
			aAdd(xEAutoCab,{"VVF_MENPAD" ,cEMenPd   		,Nil})
		Endif	
		if VVF->(FieldPos("VVF_MENNOT")) > 0
			aAdd(xEAutoCab,{"VVF_MENNOT" ,cEMenNt   		,Nil})
		Endif	

		//
		xAutoIt := {}
		aAdd(xAutoIt,{"VVG_FILIAL"  ,xFilial("VVG")			,Nil})
		aAdd(xAutoIt,{"VVG_CHASSI"  ,cChassi				,Nil})
		aAdd(xAutoIt,{"VVG_CHAINT"  ,cChaInt				,Nil})
		cTESAux := cECdTES
		If Empty(cTESAux)
			cTESAux := MaTesInt(1,cETpOpe,cECdFor,cELjFor,"F",cB1_COD) // TES inteligente
		EndIf
		aAdd(xAutoIt,{"VVG_CODTES"  ,cTESAux				,Nil})
		aAdd(xAutoIt,{"VVG_LOCPAD"  ,cLocAux				,Nil})
		aAdd(xAutoIt,{"VVG_VALUNI"  ,nCusFut				,Nil})
		aAdd(xAutoIt,{"VVG_ESTVEI"  ,cEstVei				,Nil})
		aAdd(xAutoIt,{"VVG_CODORI"  ,"2"					,Nil})
		aAdd(xAutoIt,{"VVG_SITTRI"  ,"0"					,Nil})
		aAdd(xEAutoItens,aClone(xAutoIt))
		//
		If nOperacao == 2 .and. nTipOper == 1    //   DESAGREGAR AMS
			//////////////////////////////////////////
			// NF ENTRADA ( + n AMS )               //
			//////////////////////////////////////////
			For ni := 1 to len(aAMS)
				If aAMS[ni,01]
					xAutoIt := {}
					aAdd(xAutoIt,{"VVG_FILIAL"  ,xFilial("VVG")	,Nil})
					aAdd(xAutoIt,{"VVG_CHASSI"  ,aAMS[ni,02]	,Nil})
					aAdd(xAutoIt,{"VVG_CHAINT"  ,aAMS[ni,12]	,Nil})
		            cTESAux := cECdTES
		            If Empty(cTESAux)
						cTESAux := MaTesInt(1,cETpOpe,cECdFor,cELjFor,"F",aAMS[ni,07]) // TES inteligente
					EndIf
					aAdd(xAutoIt,{"VVG_CODTES"  ,cTESAux		,Nil})
					aAdd(xAutoIt,{"VVG_LOCPAD"  ,aAMS[ni,06]	,Nil})
					aAdd(xAutoIt,{"VVG_VALUNI"  ,aAMS[ni,04]	,Nil})
					aAdd(xAutoIt,{"VVG_ESTVEI"  ,aAMS[ni,11]	,Nil})
					aAdd(xAutoIt,{"VVG_CODORI"  ,"2"			,Nil})
					aAdd(xAutoIt,{"VVG_SITTRI"  ,"0"			,Nil})
					aAdd(xEAutoItens,aClone(xAutoIt))
				EndIf
			Next
		EndIf
		//
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+cB1_COD)
		//		
		DbSelectArea("VV1")
		DbGoTo(nRecVV1)
		//
		lMsErroAuto := .f.
		//
		MSExecAuto({|x,y,w,z,k,l,m,n| VEIXX001(x,y,w,z,k,l,m,n)},xSAutoCab,xSAutoItens,{},3,"0",NIL,,aNumNFSF2) // SAIDA POR VENDA
		//
		If lMsErroAuto
			DisarmTransaction()
			MostraErro()
			Return
		EndIf
		ConfirmSx8() // Confirm do Nro NF

		If SF2->(FieldPos("F2_SDOC")) > 0
			cF2_SDOC := SF2->F2_SDOC
		EndIf
        //
		DbSelectArea("VV0")
		RecLock("VV0",.f.)
		VV0->VV0_TIPMOV := strzero(nOperacao,1) // Agregacao/Desagregacao
		MsUnLock()
		If !Empty(cSObsNF)
			MSMM(VV0->VV0_OBSMNF,TamSx3("VV0_OBSENF")[1],,cSObsNF,1,,,"VV0","VV0_OBSMNF")
		EndIf
		//
		If nOperacao == 1 .and. nTipOper == 2 // AGREGAR PECA 
			//
			xSAutoCab   := {}
			xSAutoItens := {}
			xAutoIt     := {}
            //
			aAdd(xSAutoCab,{"C5_TIPO"   ,"N"		,Nil})
			aAdd(xSAutoCab,{"C5_CLIENTE",cSCdCli	,Nil})
			aAdd(xSAutoCab,{"C5_LOJACLI",cSLjCli	,Nil})
			aAdd(xSAutoCab,{"C5_VEND1"  ,cPSCdVen	,Nil})
			aAdd(xSAutoCab,{"C5_CONDPAG",cPSConPg	,Nil})
			aAdd(xSAutoCab,{"C5_COMIS1" ,0			,Nil})
			aAdd(xSAutoCab,{"C5_EMISSAO",ddatabase	,Nil})
			aAdd(xSAutoCab,{"C5_MENPAD" , cPSMenPd	,Nil})
			aAdd(xSAutoCab,{"C5_MENNOTA", cPSMenNt	,Nil})
			If !Empty(cPSCdBan)
				aAdd(xSAutoCab,{"C5_BANCO",cPSCdBan	,Nil})
			EndIf
			If !Empty(cPSNatur) .and. SC5->(FieldPos("C5_NATUREZ")) > 0
				aAdd(xSAutoCab,{"C5_NATUREZ",cPSNatur,Nil})
			EndIf
			aAdd(xSAutoCab,{"C5_TIPOCLI",FM_SQL("SELECT A1_TIPO FROM "+RetSQLName("SA1")+" WHERE A1_FILIAL='"+xFilial("SA1")+"' AND A1_COD='"+cSCdCli+"' AND A1_LOJA='"+cSLjCli+"' AND D_E_L_E_T_=' '"),Nil})
			//
			DBSelectArea("SB1")
			DBSetOrder(1)
			cNumIte := strzero(0,TamSX3("C6_ITEM")[1])
			For ni := 1 to len(aITE) // TES INTELIGENTE
				SB1->(DbGoTo(aITE[ni,7]))
				xAutoIt := {}
				cNumIte := SOMA1(cNumIte)
				aAdd(xAutoIt,{"C6_ITEM"   ,cNumIte						,nil})
				aAdd(xAutoIt,{"C6_PRODUTO",SB1->B1_COD  				,nil})
				aAdd(xAutoIt,{"C6_QTDVEN" ,aITE[ni,5]					,nil})
				aAdd(xAutoIt,{"C6_ENTREG" ,dDataBase  					,nil})
				aAdd(xAutoIt,{"C6_UM"     ,SB1->B1_UM      				,nil})
				aAdd(xAutoIt,{"C6_TES"    ,aITE[ni,8]  					,nil})
				aAdd(xAutoIt,{"C6_LOCAL"  ,FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD"),nil})
				aAdd(xAutoIt,{"C6_PRUNIT" ,Round(aITE[ni,6]/aITE[ni,5],2),nil})
				aAdd(xAutoIt,{"C6_PRCVEN" ,Round(aITE[ni,6]/aITE[ni,5],2),nil})
				aAdd(xAutoIt,{"C6_VALOR"  ,Round(aITE[ni,6],2)			,nil})
				aAdd(xAutoIt,{"C6_VALDESC",0							,nil})
				aAdd(xAutoIt,{"C6_COMIS1" ,0           				   	,nil})
				aAdd(xAutoIt,{"C6_CLI"    ,cSCdCli						,nil})
				aAdd(xAutoIt,{"C6_LOJA"   ,cSLjCli						,nil})
				aAdd(xSAutoItens,aClone(xAutoIt))
			Next
			lMsErroAuto := .f.
			MSExecAuto({|x,y,z|Mata410(x,y,z)},xSAutoCab,xSAutoItens,3)
			//
			If lMsErroAuto
				DisarmTransaction()
				MostraErro()
				Return
			EndIf
			//
			cNumPed := SC5->C5_NUM
			//
			// Geração da NF
			//
			lCredito := .t.
			lEstoque := .t.
			lLiber   := .t.
			lTransf  := .f.
			//
			SC9->(dbSetOrder(1))
			SC6->(dbSetOrder(1))
			SC6->(dbSeek(xFilial("SC6") + cNumPed + "01"))
			While !SC6->(Eof()) .and. SC6->C6_FILIAL == xFilial("SC6") .and. SC6->C6_NUM == cNumPed
				//
				If !SC9->(dbSeek(xFilial("SC9")+cNumPed+SC6->C6_ITEM))
					nQtdLib := SC6->C6_QTDVEN
					nQtdLib := MaLibDoFat(SC6->(RecNo()),nQtdLib,@lCredito,@lEstoque,.F.,.t.,lLiber,lTransf)
				EndIf
				//
				SC6->(dbSkip())
			Enddo
			//
			aPvlNfs := {}
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Selecionando Itens para Faturamento ... ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMsgSC9 := ""
			SB1->(dbSetOrder(1))
			SC5->(dbSetOrder(1))
			SC6->(dbSetOrder(1))
			SB5->(dbSetOrder(1))
			SB2->(dbSetOrder(1))
			SF4->(dbSetOrder(1))
			SE4->(dbSetOrder(1))
			SC9->(dbSeek(xFilial("SC9") + cNumPed + "01"))
			While !SC9->(Eof()) .and. xFilial("SC9") == SC9->C9_FILIAL .and. SC9->C9_PEDIDO == cNumPed
				If Empty(SC9->C9_BLCRED) .and. Empty(SC9->C9_BLEST)
					SC5->(dbSeek( xFilial("SC5") + SC9->C9_PEDIDO ))
					SC6->(dbSeek( xFilial("SC6") + SC9->C9_PEDIDO + SC9->C9_ITEM ))
					SB1->(dbSeek( xFilial("SB1") + SC9->C9_PRODUTO ))
					SB2->(dbSeek( xFilial("SB2") + SB1->B1_COD ))
					SB5->(dbSeek( xFilial("SB5") + SB1->B1_COD ))
					SF4->(MsSeek( xFilial("SF4") + SC6->C6_TES ))
					SE4->(MsSeek( xFilial("SE4") + SC5->C5_CONDPAG ))
					aAdd(aPvlNfs,{SC9->C9_PEDIDO,;
									SC9->C9_ITEM,;
									SC9->C9_SEQUEN,;
									SC9->C9_QTDLIB,;
									SC9->C9_PRCVEN,;
									SC9->C9_PRODUTO,;
									SF4->F4_ISS=="S",;
									SC9->(RecNo()),;
									SC5->(RecNo()),;
									SC6->(RecNo()),;
									SE4->(RecNo()),;
									SB1->(RecNo()),;
									SB2->(RecNo()),;
									SF4->(RecNo())})
				Else
					If !Empty(SC9->C9_BLCRED)
						cMsgSC9 += AllTrim(RetTitle("C9_PRODUTO"))+": "+Alltrim(SC9->C9_PRODUTO)+" - "+AllTrim(RetTitle("C9_BLCRED"))+": "+SC9->C9_BLCRED+CHR(13)+CHR(10)
					EndIf
					If !Empty(SC9->C9_BLEST)
						cMsgSC9 += AllTrim(RetTitle("C9_PRODUTO"))+": "+Alltrim(SC9->C9_PRODUTO)+" - "+AllTrim(RetTitle("C9_BLEST"))+": "+SC9->C9_BLEST+CHR(13)+CHR(10)
					EndIf
				EndIf
				SC9->(dbSkip())
			Enddo
			If !Empty(cMsgSC9)
				MsgStop("Pedido sem itens liberados!"+CHR(13)+CHR(10)+CHR(13)+CHR(10)+cMsgSC9,"Atenção") // Pedido sem itens liberados! / Atencao
				DisarmTransaction()
				Return
			EndIf
			If len(aPvlNfs) == 0 .and. !FGX_SC5BLQ(cNumPed,.t.) // Verifica SC5 bloqueado
				DisarmTransaction()
				Return
			EndIf
			//
			ConfirmSx8()
			//
			cNumero := aIteNFSF2[2]
			cSerie  := aIteNFSF2[3]
			If Len(aPvlNfs) > 0
				PERGUNTE("MT460A",.f.)
				cNota := MaPvlNfs(aPvlNfs,cSerie,(mv_par01 == 1), (mv_par02 == 1), (mv_par03 == 1), (mv_par04 == 1), .F., 0, 0, .T., .F.)
				If lMsErroauto
					DisarmTransaction()
					MostraErro()
					Return
				EndIf
			EndIf
			//
			if lMsErroAuto
				DisarmTransaction()
				MostraErro()
				Return
			Endif
			//
			ConfirmSx8() // Confirm do Nro NF
			//
			cNumero := aIteNFSF2[2] := SF2->F2_DOC
			//
			If SF2->(FieldPos("F2_SDOC")) > 0
				cF2_SDOCP := SF2->F2_SDOC
			EndIf
			If Empty(SF2->F2_PREFORI) .or. Empty(SF2->F2_DUPL)
				DbSelectArea("SF2")
				RecLock("SF2",.f.)
					If Empty(SF2->F2_PREFORI)
						SF2->F2_PREFORI  := GetNewPar("MV_PREFBAL","BAL")
					EndIf
					If Empty(SF2->F2_DUPL)
						SF2->F2_DUPL := SF2->F2_DOC
					EndIf
				MsUnLock()
			EndIf
			//
			DbSelectArea("SE1")
			DbSetOrder(1)
			DbSeek(xFilial("SE1")+SF2->F2_PREFIXO+SF2->F2_DUPL)
			While !Eof() .and. SE1->E1_FILIAL == xFilial("SE1") .and. SE1->E1_PREFIXO==SF2->F2_PREFIXO .and. SE1->E1_NUM==SF2->F2_DUPL
				If !( SE1->E1_TIPO $ MVABATIM+"|"+MVIRABT+"|"+MVINABT+"|"+MVCFABT+"|"+MVCSABT+"|"+MVPIABT )
					RecLock("SE1",.f.)
					If Empty(SE1->E1_PORTADO) .and. !Empty(cPSCdBan)
						SE1->E1_PORTADO := cPSCdBan
					EndIf
					If Empty(SE1->E1_PREFORI) .and. !Empty(SF2->F2_PREFORI)
						SE1->E1_PREFORI := SF2->F2_PREFORI
					EndIf
					MsUnLock()
				EndIf
				DbSkip()
			EndDo
			FMX_TELAINF( "1" , { { Alltrim(SF2->F2_SERIE) , Alltrim(SF2->F2_DOC) , "EMITIDO" } } )
			//
		EndIf							
		//
		cSerie  := aNumNFSF1[3]
		cNumero := NxtSX5Nota(cSerie, NIL, GetNewPar("MV_TPNRNFS","1"))
		aNumNFSF1[2] := cNumero

		//
		DbSelectArea("VV1")
		DbGoTo(nRecVV1)
		RecLock("VV1",.f.)
			VV1->VV1_ULTMOV := "S" // Gravar S = SAIDA para nao bloquear ENTRADA
		MsUnLock()
		//
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+cB1_COD)
		//
		MSExecAuto({|x,y,w,z,k,l,m,n| VEIXX000(x,y,w,z,k,l,m,n)},xEAutoCab,xEAutoItens,{},3,"0",NIL,,aNumNFSF1) // ENTRADA POR COMPRA
		//
		If lMsErroAuto
			DisarmTransaction()
			MostraErro()
			Return
		EndIf
		//
		ConfirmSx8() // Confirm do Nro NF
		//
		If SF1->(FieldPos("F1_SDOC")) > 0
			cF1_SDOC    := SF1->F1_SDOC
		EndIf
		cF1_FORNECE := SF1->F1_FORNECE // Codigo do  Fornecedor
		cF1_LOJA    := SF1->F1_LOJA    // Loja do Fornecedor
		//
		If nOperacao == 2 .and. nTipOper == 2 // DESAGREGAR PECA
			//
			xEAutoCab   := {}
			xEAutoItens := {}
			xAutoIt     := {}
			//
			DBSelectArea("SA2")
			DBSetOrder(1)
			DBSeek(xFilial("SA2")+cECdFor+cELjFor)
			//
			cSerie  := aIteNFSF1[3]
			cNumero := NxtSX5Nota(cSerie, NIL, GetNewPar("MV_TPNRNFS","1"))
			aIteNFSF1[2] := cNumero
			
            //
			aAdd(xEAutoCab,{"F1_TIPO"	,"N"		,Nil})
			aAdd(xEAutoCab,{"F1_FORMUL"	,"S"    	,Nil})
			aAdd(xEAutoCab,{"F1_DOC"	,cNumero    ,Nil})
			aAdd(xEAutoCab,{"F1_SERIE"	,cSerie    	,Nil})
			aAdd(xEAutoCab,{"F1_EMISSAO",ddatabase	,Nil})
			aAdd(xEAutoCab,{"F1_FORNECE",cECdFor	,Nil})
			aAdd(xEAutoCab,{"F1_LOJA"	,cELjFor	,Nil})
			aadd(xEAutoCab,{"F1_ESPECIE",cPEEspec   ,Nil})
			aadd(xEAutoCab,{"F1_COND"	,cPEConPg	,Nil})
			aadd(xEAutoCab,{"F1_EST"	,SA2->A2_EST,Nil})
			aAdd(xEAutoCab,{"F1_MENPAD" ,cPEMenPd	,Nil})
			aAdd(xEAutoCab,{"F1_MENNOTA",cPEMenNt	,Nil})
			DBSelectArea("SB1")
			DBSetOrder(1)
			cNumIte := strzero(0,TamSX3("D1_ITEM")[1])
			For ni := 1 to len(aITE) // TES INTELIGENTE
				SB1->(DbGoTo(aITE[ni,7]))
				xAutoIt := {}
				cNumIte := SOMA1(cNumIte)
				aadd(xAutoIt,{"D1_ITEM"	,cNumIte	 					,Nil})
				aadd(xAutoIt,{"D1_COD"	,SB1->B1_COD 					,Nil})
				aAdd(xAutoIt,{"D1_UM"   ,SB1->B1_UM						,Nil})
				aadd(xAutoIt,{"D1_QUANT",aITE[ni,5]  					,Nil})
				aadd(xAutoIt,{"D1_VUNIT",Round(aITE[ni,6]/aITE[ni,5],2)	,Nil})
				aadd(xAutoIt,{"D1_TOTAL",Round(aITE[ni,6],2)			,Nil})
				aAdd(xAutoIt,{"D1_EMISSAO",dDataBase					,Nil})
				aadd(xAutoIt,{"D1_LOCAL",FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD"),Nil})
				aadd(xAutoIt,{"D1_TES"	,aITE[ni,8]	  					,Nil})
				aadd(xEAutoItens,aClone(xAutoIt))
			Next
			//
			lMSHelpAuto := .t.
			lMsErroAuto := .f.
			MSExecAuto({|x,y,z| MATA103(x,y,z)},xEAutoCab,xEAutoItens,3)
			//
			If lMsErroAuto
				lMostraErro	:=.T.
				RollBAckSx8()
				DisarmTransaction()
			EndIf
	
			ConfirmSx8() // Confirm do Nro NF

			FMX_TELAINF( "1" , { { Alltrim(SF1->F1_SERIE) , Alltrim(SF1->F1_DOC) , "EMITIDO" } } )
			aIteNFSF1[2] := SF1->F1_DOC
			aIteNFSF1[3] := SF1->F1_SERIE
			If SF1->(FieldPos("F1_SDOC")) > 0
				cF1_SDOCP := SF1->F1_SDOC
			EndIf
			cF1_FORNECP  := SF1->F1_FORNECE // Codigo do  Fornecedor
			cF1_LOJAP    := SF1->F1_LOJA    // Loja do Fornecedor
		EndIf
		//
		DbSelectArea("VV1")
		DbGoTo(nRecVV1)
		RecLock("VV1",.f.)
			VV1->VV1_ULTMOV := "E" // Gravar E = ENTRADA
		MsUnLock()
		//
		DbSelectArea("VVF")
		RecLock("VVF",.f.)
		VVF->VVF_DTHEMI := left(Dtoc(dDataBase),6) + right(Dtoc(dDataBase),2) + "/" + Time() // Dia/Mes/Ano(2 posicoes)/Hora:Minuto:Segundo
		VVF->VVF_TIPMOV := strzero(nOperacao,1) // Agregacao/Desagregacao
		MsUnLock()
		If !Empty(cEObsNF)
			MSMM(VVF->VVF_OBSMNF,TamSx3("VVF_OBSENF")[1],,cEObsNF,1,,,"VVF","VVF_OBSMNF")
		EndIf
		//
		VV1->(DbGoTo(nRecVV1))

		DbSelectArea("VDV")
		RecLock("VDV",.t.)
		VDV->VDV_FILIAL := xFilial("VDV")   // Filial
		VDV->VDV_CODIGO := GetSXENum("VDV","VDV_CODIGO") // Codigo
		ConfirmSX8()
		VDV->VDV_STATUS := "1"		        // 1=Ativo / 0=Cancelado
		VDV->VDV_AGRDES := strzero(nOperacao,1)  // 1=Agrega / 2=Desagrega
		VDV->VDV_DATMOV := dDataBase        // Data do Movimento
		VDV->VDV_HORMOV := val(substr(time(),1,2)+substr(time(),4,2)) // Hora Movimento
		VDV->VDV_CODUSR := __cUserID        // Codigo do Usuário
		VDV->VDV_CHAINT := cChaInt          // Chassi Interno
		VDV->VDV_SFILNF := xFilial("VV0")   // Filial da NF Saida
		VDV->VDV_SNUMNF := aNumNFSF2[2]     // Nro da NF Saida
		VDV->VDV_SSERNF := aNumNFSF2[3]     // Serie da NF Saida
		If VDV->(FieldPos("VDV_SDOCS")) > 0
			VDV->VDV_SDOCS := cF2_SDOC
		EndIf
		If VDV->(FieldPos("VDV_SNUMNP")) > 0 .and. len(aIteNFSF2) > 0 // Agregar PECAS
			VDV->VDV_SNUMNP := aIteNFSF2[2] // Nro da NF Saida de Pecas
			VDV->VDV_SSERNP := aIteNFSF2[3] // Serie da NF Saida de Pecas
		EndIf
		If VDV->(FieldPos("VDV_SDOCSP")) > 0
			VDV->VDV_SDOCSP := cF2_SDOCP
		EndIf
		VDV->VDV_EFILNF := xFilial("VVF")   // Filial da NF Entrada
		VDV->VDV_ENUMNF := aNumNFSF1[2]     // Nro da NF Entrada
		VDV->VDV_ESERNF := aNumNFSF1[3]     // Serie da NF Entrada
		If FieldPos("VDV_SDOCE") > 0
			VDV->VDV_SDOCE := cF1_SDOC
		Endif
		VDV->VDV_ECDFOR := cF1_FORNECE      // Codigo do  Fornecedor
		VDV->VDV_ELJFOR := cF1_LOJA         // Loja do Fornecedor
		If VDV->(FieldPos("VDV_ENUMNP")) > 0 .and. len(aIteNFSF1) > 0 // Desagregar PECAS
			VDV->VDV_ENUMNP := aIteNFSF1[2] // Nro da NF Saida de Pecas
			VDV->VDV_ESERNP := aIteNFSF1[3] // Serie da NF Saida de Pecas
			VDV->VDV_ECDFOP := cF1_FORNECP
			VDV->VDV_ELJFOP := cF1_LOJAP
		EndIf
		If FieldPos("VDV_SDOCEP") > 0
			VDV->VDV_SDOCEP := cF1_SDOCP
		EndIf
		MsUnLock()
		//
		FGX_AMOVVEI(xFilial("VV1"),cChassi)
		//
		END TRANSACTION

	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_CLIFOR   ³ Autor ³ Andre Luis Almeida             ³ Data ³ 23/09/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Posicionamento no Cliente/Fornecedor das NFs a serem geradas           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_CLIFOR(nTp)
Local lRet := .f.
If nTp == 1 // Cliente
	SA1->(DbSetOrder(1))
	If !Empty(cSCdCli) .and. !Empty(cSLjCli)
		If SA1->(DbSeek(xFilial("SA1")+cSCdCli+cSLjCli))
			lRet := .t.
		EndIf
	ElseIf !Empty(cSCdCli)
		If SA1->(DbSeek(xFilial("SA1")+cSCdCli))
			lRet := .t.
			cSLjCli := SA1->A1_LOJA
			oSLjCli:Refresh()
		EndIf
	Else
		cSLjCli := space(TamSX3("F2_LOJA")[1])
		lRet := .t.
	EndIf
	If lRet
		SA2->(DbSetOrder(3))
		If SA2->(DbSeek(xFilial("SA2")+SA1->A1_CGC))
			If Empty(cECdFor+cELjFor)
				cECdFor := SA2->A2_COD
				cELjFor := SA2->A2_LOJA
				oECdFor:Refresh()
				oELjFor:Refresh()
			ElseIf ( cECdFor+cELjFor ) <> ( SA2->A2_COD+SA2->A2_LOJA )
				If MsgYesNo("O Cliente selecionado é diferente do Fornecedor já informado. Deseja Continuar?","Atenção")
					lRet := .t.
					SA2->(DbSetOrder(1))
					SA2->(DbSeek(xFilial("SA2")+cECdFor+cELjFor))
					oSTpOpe:SetFocus()
				Else
					lRet := .f.
				EndIf
			EndIf
		Else
			MsgAlert("O Cliente não encontrado como Fornecedor.","Atenção")
			oSTpOpe:SetFocus()
		EndIf
		SA2->(DbSetOrder(1))
	EndIf
ElseIf nTp == 2 // Fornecedor
	SA2->(DbSetOrder(1))
	If !Empty(cECdFor) .and. !Empty(cELjFor)
		If SA2->(DbSeek(xFilial("SA2")+cECdFor+cELjFor))
			lRet := .t.
		EndIf
	ElseIf !Empty(cECdFor)
		If SA2->(DbSeek(xFilial("SA2")+cECdFor))
			lRet := .t.
			cELjFor := SA2->A2_LOJA
			oELjFor:Refresh()
		EndIf
	Else
		cELjFor := space(TamSX3("F1_LOJA")[1])
		lRet := .t.
	EndIf
	If lRet
		SA1->(DbSetOrder(3))
		If SA1->(DbSeek(xFilial("SA1")+SA2->A2_CGC))
			If Empty(cSCdCli+cSLjCli)
				cSCdCli := SA1->A1_COD
				cSLjCli := SA1->A1_LOJA
				oSCdCli:Refresh()
				oSLjCli:Refresh()
			ElseIf ( cSCdCli+cSLjCli ) <> ( SA1->A1_COD+SA1->A1_LOJA )
				If MsgYesNo("O Fornecedor selecionado é diferente do Cliente já informado. Deseja Continuar?","Atenção")
					lRet := .t.
					SA1->(DbSetOrder(1))
					SA1->(DbSeek(xFilial("SA1")+cSCdCli+cSLjCli))
					oETpOpe:SetFocus()
				Else
					lRet := .f.
				EndIf
			EndIf
		Else
			MsgAlert("O Fornecedor não encontrado como Cliente.","Atenção")
			oETpOpe:SetFocus()
		EndIf
		SA1->(DbSetOrder(1))
	EndIf
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_LEVAMS   ³ Autor ³ Andre Luis Almeida             ³ Data ³ 20/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ LEVANTA AMS                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_LEVAMS(lIni,nOperacao)
Local cQuery    := ""
Local cSQLAlias := "SQLAMS"
Local cLinhaAMS := ""
Local cLocPad   := ""
Local nTCodMar  := TamSX3("VV1_CODMAR")[1]
Local nTModVei  := TamSX3("VV1_MODVEI")[1]
//
aAMS := {}
If lIni // Inicial - Carrega Filtro
	aFiltAMS := {""}
EndIf
nCusFut := nCusAtu // Custo Atual do Equipamento
//
If nOperacao == 1 // Agregar
	cQuery := "SELECT VV1.R_E_C_N_O_ RECVV1 , VV1.VV1_CODMAR , VV2.VV2_DESMOD , VV1.VV1_CHASSI , VV1.VV1_CHAINT , VV1.VV1_LOCPAD , VV1.VV1_ESTVEI "
	cQuery += "FROM "+RetSQLName("VV1")+" VV1 "
	cQuery += "LEFT JOIN "+RetSQLName("VV2")+" VV2 ON ( VV2.VV2_FILIAL='"+xFilial("VV2")+"' AND VV2.VV2_CODMAR=VV1.VV1_CODMAR AND VV2.VV2_MODVEI=VV1.VV1_MODVEI AND VV2.D_E_L_E_T_=' ' ) "
	cQuery += "WHERE VV1.VV1_FILIAL='"+xFilial("VV1")+"' AND VV1.VV1_SITVEI='0' AND VV1.VV1_GRASEV='6' AND VV1.VV1_FILENT='"+xFilial("VVF")+"' AND VV1.D_E_L_E_T_=' '"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlias , .F. , .T. )
	While !(cSQLAlias)->(Eof())
		//
		cLocPad := (cSQLAlias)->( VV1_LOCPAD )
		If Empty(cLocPad)
			cLocPad := GETMV("MV_LOCVEIN") //Novo
			If (cSQLAlias)->( VV1_ESTVEI ) == '1'
				cLocPad := GETMV("MV_LOCVEIU") //Usado
			EndIf
		EndIf
		SB1->(dbSetOrder(7))
		SB1->(dbSeek(xFilial("SB1")+cGruVei+(cSQLAlias)->( VV1_CHAINT )))
		If Empty(cLocPad)
			cLocPad := SB1->B1_LOCPAD
		EndIf
		SB2->(dbSetOrder(1))
		SB2->(dbSeek(xFilial("SB2")+SB1->B1_COD+cLocPad))
		//
		cLinhaAMS := Alltrim((cSQLAlias)->( VV1_CODMAR ))+" - "+Alltrim((cSQLAlias)->( VV2_DESMOD ))
		If lIni // Inicial - Carrega Filtro
			If aScan(aFiltAMS,cLinhaAMS) == 0
				aAdd(aFiltAMS,cLinhaAMS)
			EndIf
		EndIf
		If Empty(cFiltAMS) .or. ( cFiltAMS == cLinhaAMS )
			aadd(aAMS,{ .f. , (cSQLAlias)->( VV1_CHASSI ) , cLinhaAMS , round(SB2->B2_CM1,2) , (cSQLAlias)->( RECVV1 ) , cLocPad , SB1->B1_COD , space(nTCodMar) , space(nTModVei) , 0 , IIf(!Empty((cSQLAlias)->( VV1_ESTVEI )),(cSQLAlias)->( VV1_ESTVEI ),"0") , "" })
		EndIf
		//
		(cSQLAlias)->(dbSkip())
	EndDo
	(cSQLAlias)->(dbCloseArea())
	SB1->(dbSetOrder(1))
EndIf
If len(aAMS) <= 0
	aadd(aAMS,{ .f. , "" , "" , 0 , 0 , "" , "" , space(nTCodMar) , space(nTModVei) , 0 , "0" , "" })
EndIf
If !lIni // Atualizar ListBox
	oLboxAMS:nAt := 1
	oLboxAMS:SetArray(aAMS)
	oLboxAMS:bLine := { || { IIf(aAMS[oLboxAMS:nAt,1],oOkTik,oNoTik) , aAMS[oLboxAMS:nAt,2] , aAMS[oLboxAMS:nAt,3] , FG_AlinVlrs(Transform(aAMS[oLboxAMS:nAt,04],"@E 9,999,999.99")) }}
	oLboxAMS:Refresh()
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_IAEAMS   ³ Autor ³ Andre Luis Almeida             ³ Data ³ 20/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Vetor de AMS - TIK no ListBox e Botoes I-nclusao/A-lteracao/E-xclusao  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_IAEAMS(nOperacao,nLinha,cTp)
Local ni        := 0
Local aRet      := {}
Local aParamBox := {}
Local clMod     := ".t."
Local clQtd     := ".t."
Local cMar      := space(TamSX3("VV1_CODMAR")[1])
Local cMod      := space(TamSX3("VV1_MODVEI")[1])
Local nQtd      := 1
Local nCus      := 0
Local nVda      := 0
If nOperacao == 1 // Agregar ( Tik no ListBox )
	If aAMS[nLinha,05] > 0
		aAMS[nLinha,01] := !aAMS[nLinha,01]
	EndIf
Else // Desagrega
	If cTp == "E" // Excluir
		If !aAMS[nLinha,01]
			Return
		EndIf
	EndIf
	If cTp <> "I"
		cMar := aAMS[nLinha,08]
		cMod := aAMS[nLinha,09]
		nCus := aAMS[nLinha,04]
		nVda := aAMS[nLinha,10]
		If cTp == "E" // Excluir
			clMod := ".f."
		EndIf
		If !aAMS[nLinha,01]
			cTp := "I"
		Else
			clQtd := ".f."
		EndIf
	EndIf
	AADD(aParamBox,{1,STR0028,cMar,"@!",'vazio().or.(FG_Seek("VE1","MV_PAR01",1,.f.).and.(M->VV1_CODMAR:=MV_PAR01))',"VE1",clMod,30,.t.})
	AADD(aParamBox,{1,STR0029,cMod,"@!",'vazio().or.(FG_Seek("VV2","MV_PAR01+MV_PAR02",1,.f.).and.(M->VV1_MODVEI:=MV_PAR02))',"MCV",clMod,100,.t.})
	AADD(aParamBox,{1,STR0032,nQtd,"@E 9999","MV_PAR03>0","",clQtd,50,.t.})
	AADD(aParamBox,{1,STR0030,nCus,"@E 9,999,999.99","MV_PAR04>=0","",clMod,80,.t.})
	AADD(aParamBox,{1,STR0031,nVda,"@E 9,999,999.99","MV_PAR05>=0","",clMod,80,.f.})
	If ParamBox(aParamBox,"AMS",@aRet,,,,,,,,.f.) // AMS
		If cTp == "E" // Excluir
			aDel(aAMS,nLinha)
			aSize(aAMS,Len(aAMS)-1)
		Else
			For ni := 1 to aRet[3]
				If cTp == "I" // Incluir
					If len(aAMS) == 1 .and. !aAMS[01,01]
						nLinha := 1
					Else
						aadd(aAMS,{ .t. , "" , "" , 0 , 0 , "" , "" , space(TamSX3("VV1_CODMAR")[1]) , space(TamSX3("VV1_MODVEI")[1]) , 0 , "0" , "" })
						nLinha := len(aAMS)
					EndIf
				EndIf
				VV2->(DbSetOrder(1))
				VV2->(DbSeek(xFilial("VV2")+aRet[1]+aRet[2]))
				aAMS[nLinha,01] := .t.
				aAMS[nLinha,02] := ""
				aAMS[nLinha,03] := Alltrim(aRet[1])+" - "+Alltrim(VV2->VV2_DESMOD)
				aAMS[nLinha,04] := aRet[4]
				aAMS[nLinha,05] := 0
				aAMS[nLinha,06] := ""
				aAMS[nLinha,07] := ""
				aAMS[nLinha,08] := aRet[1]
				aAMS[nLinha,09] := aRet[2]
				aAMS[nLinha,10] := aRet[5]
			Next
		EndIf
	EndIf
EndIf
If len(aAMS) <= 0
	aadd(aAMS,{ .f. , "" , "" , 0 , 0 , "" , "" , space(TamSX3("VV1_CODMAR")[1]) , space(TamSX3("VV1_MODVEI")[1]) , 0 , "0" , "" })
EndIf
nCusFut := nCusAtu // Custo Futuro do Equipamento (apos Agregar/Desagregar AMS)
For ni := 1 to len(aAMS)
	If aAMS[ni,01]
		If nOperacao == 1 // Agregar
			nCusFut += aAMS[ni,04]
		ElseIf nOperacao == 2 // Desagregar
			nCusFut -= aAMS[ni,04]
		EndIf
	EndIf
Next
oCusFut:Refresh()
If nOperacao == 2 // Desagrega
	oLboxAMS:nAt := nLinha
	If cTp == "E"
		oLboxAMS:nAt -= IIf(nLinha>1,1,0)
	EndIf
	oLboxAMS:SetArray(aAMS)
	oLboxAMS:bLine := { || { IIf(aAMS[oLboxAMS:nAt,1],oOkTik,oNoTik) , aAMS[oLboxAMS:nAt,2] , aAMS[oLboxAMS:nAt,3] , FG_AlinVlrs(Transform(aAMS[oLboxAMS:nAt,04],"@E 9,999,999.99")) }}
	oLboxAMS:Refresh()
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_IAEITE   ³ Autor ³ Andre Luis Almeida             ³ Data ³ 06/09/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Vetor de ITEM - TIK no ListBox e Botoes I-nclusao/A-lteracao/E-xclusao ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_IAEITE(nOperacao,nLinha,cTp)
Local ni        := 0
Local aRet      := {}
Local aParamBox := {}
Local clMod     := ".t."
Local nQtd      := 1
Local nCus      := 0
Private cGruIte := space(TamSX3("B1_GRUPO")[1])
Private cCodIte := space(TamSX3("B1_CODITE")[1])
If cTp == "E" // Excluir
	clMod := ".f."
	If !aITE[nLinha,01]
		Return
	EndIf
EndIf
If cTp <> "I"
	cGruIte := aITE[nLinha,02]
	cCodIte := aITE[nLinha,03]
	nQtd    := aITE[nLinha,05]
	nCus    := Round(aITE[nLinha,06]/nQtd,2)
	If !aITE[nLinha,01]
		cTp := "I"
	EndIf
EndIf
AADD(aParamBox,{1,"Grupo",cGruIte,"@!",'vazio().or.(FG_Seek("SBM","MV_PAR01",1,.f.).and.(cGruIte:=MV_PAR01))',"BM5",clMod,30,.t.})
AADD(aParamBox,{1,"Codigo",cCodIte,"@!",'vazio().or.(FG_POSSB1("MV_PAR02","SB1->B1_CODITE","MV_PAR01").and.(cCodIte:=MV_PAR02))',"B16",clMod,100,.t.})
AADD(aParamBox,{1,STR0032,nQtd,"@E 9999","MV_PAR03>0","",clMod,50,.t.})
If nOperacao == 2 // Desagregar
	AADD(aParamBox,{1,"Valor",nCus,"@E 9,999,999.99","MV_PAR04>=0","",clMod,80,.t.})
EndIf
If ParamBox(aParamBox,"Peça",@aRet,,,,,,,,.f.) // Peca
	If cTp == "E" // Excluir
		aDel(aITE,nLinha)
		aSize(aITE,Len(aITE)-1)
	Else
		SB1->(DbSetOrder(7))
		SB1->(DbSeek(xFilial("SB1")+aRet[1]+aRet[2]))
		SB1->(DbSetOrder(1))
		If nOperacao == 1 // Agregar
			SB2->(DbSetOrder(1))
			SB2->(DbSeek(xFilial("SB2")+SB1->B1_COD+FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD")))
			If SALDOSB2() < aRet[3]
				MsgStop("Saldo insuficiente!"+CHR(10)+CHR(13)+CHR(10)+CHR(13)+Alltrim(SB1->B1_GRUPO)+" "+Alltrim(SB1->B1_CODITE)+" - "+SB1->B1_DESC,STR0025) // Saldo insuficiente! / Atencao
				Return
			EndIf
			nCus := round(SB2->B2_CM1,2)
		ElseIf nOperacao == 2 // Desagregar
			nCus := aRet[4]
		EndIf
		If cTp == "I" // Incluir
			If len(aITE) == 1 .and. !aITE[01,01]
				nLinha := 1
			Else
				aAdd(aITE,{ .f. , space(TamSX3("B1_GRUPO")[1]) , space(TamSX3("B1_CODITE")[1]) , "" , 0 , 0 , 0 , space(TamSX3("F4_CODIGO")[1]) })
				nLinha := len(aITE)
			EndIf
		EndIf
		aITE[nLinha,01] := .t.
		aITE[nLinha,02] := aRet[1]
		aITE[nLinha,03] := aRet[2]
		aITE[nLinha,04] := SB1->B1_DESC
		aITE[nLinha,05] := aRet[3]
		aITE[nLinha,06] := round(aRet[3]*nCus,2)
		aITE[nLinha,07] := SB1->(RecNo())
	EndIf
EndIf
If len(aITE) <= 0
	aAdd(aITE,{ .f. , space(TamSX3("B1_GRUPO")[1]) , space(TamSX3("B1_CODITE")[1]) , "" , 0 , 0 , 0 , space(TamSX3("F4_CODIGO")[1]) })
EndIf
nCusFut := nCusAtu // Custo Futuro do Equipamento (apos Agregar/Desagregar Peca)
For ni := 1 to len(aITE)
	If aITE[ni,01]
		If nOperacao == 1 // Agregar
			nCusFut += aITE[ni,06]
		ElseIf nOperacao == 2 // Desagregar
			nCusFut -= aITE[ni,06]
		EndIf
	EndIf
Next
oCusFut:Refresh()
If nOperacao == 2 // Desagrega
	oLboxITE:nAt := nLinha
	If cTp == "E"
		oLboxITE:nAt -= IIf(nLinha>1,1,0)
	EndIf
	oLboxITE:SetArray(aITE)
	oLboxITE:bLine := { || { IIf(aITE[oLboxITE:nAt,1],oOkTik,oNoTik) , aITE[oLboxITE:nAt,2] , aITE[oLboxITE:nAt,3] , aITE[oLboxITE:nAt,4] , FG_AlinVlrs(Transform(aITE[oLboxITE:nAt,5],"@E 9,999")) , FG_AlinVlrs(Transform(aITE[oLboxITE:nAt,6],"@E 9,999,999.99")) }}
	oLboxITE:Refresh()
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_VALIDVEI ³ Autor ³ Andre Luis Almeida             ³ Data ³ 20/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao do Veiculo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_VALIDVEI(cChaInt)
Local lRet := .t.
DbSelectArea("VV1")
DbSetOrder(1)
If MsSeek( xFilial("VV1") + cChaInt )
	If VV1->VV1_SITVEI <> '0' .or. VV1->VV1_GRASEV == '6'
		MsgStop(STR0033+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0004+": "+VV1->VV1_CHASSI,STR0025) // Equipamento nao esta no Estoque! / Chassi / Atencao
		lRet := .f.
	EndIf
Else
	MsgStop(STR0034,STR0025) // Equipamento nao encontrado! / Atencao
	lRet := .f.
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_VALIDOK  ³ Autor ³ Andre Luis Almeida             ³ Data ³ 20/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao do OK na Tela                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_VALIDOK(nOperacao)
Local lRet       := .t.
Local ni         := 0
Local cAux       := ""
Local nRecVV1    := VV1->(RecNo())
Local cTitTela   := ""
Local aObjects   := {} , aPos := {} , aInfo := {} 
Local aSizeHalf  := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
/////////////
// CUSTO   //
/////////////
If nCusFut <= 0
	MsgStop(STR0057,STR0025) // Impossivel continuar. Custo futuro menor ou igual a zero! / Atencao
	lRet := .f.
EndIf
/////////////
// SAIDA   //
/////////////
If lRet
	SA1->(DbSetOrder(1))
	If Empty(cSCdCli+cSLjCli) .or. !SA1->(DbSeek(xFilial("SA1")+cSCdCli+cSLjCli))
		MsgStop(STR0035,STR0025) // Impossivel continuar. Cliente nao encontrado! / Atencao
		lRet := .f.
	EndIf
EndIf
If lRet
	SF4->(DbSetOrder(1))
	If !Empty(cSCdTES) .and. !SF4->(DbSeek(xFilial("SF4")+cSCdTES))
		MsgStop(STR0036,STR0025) // Impossivel continuar. TES de saida nao encontrado! / Atencao
		lRet := .f.
	EndIf
EndIf
If lRet
	SA3->(DbSetOrder(1))
	If Empty(cSCdVen) .or. !SA3->(DbSeek(xFilial("SA3")+cSCdVen))
		MsgStop(STR0037,STR0025) // Impossivel continuar. Vendedor nao encontrado! / Atencao
		lRet := .f.
	EndIf
EndIf
/////////////
// ENTRADA //
/////////////
If lRet
	SA2->(DbSetOrder(1))
	If Empty(cECdFor+cELjFor) .or. !SA2->(DbSeek(xFilial("SA2")+cECdFor+cELjFor))
		MsgStop(STR0038,STR0025) // Impossivel continuar. Fornecedor nao encontrado! / Atencao
		lRet := .f.
	EndIf
EndIf
If lRet
	SF4->(DbSetOrder(1))
	If !Empty(cECdTES) .and. !SF4->(DbSeek(xFilial("SF4")+cECdTES))
		MsgStop(STR0039,STR0025) // Impossivel continuar. TES de entrada nao encontrado! / Atencao
		lRet := .f.
	EndIf
EndIf
If lRet
	If nTipOper == 1 // AMS
		/////////////
		// AMS     //
		/////////////
		lRet := .f.
		For ni := 1 to len(aAMS)
			If aAMS[ni,01] .and. aAMS[ni,04] > 0
				lRet := .t.
				Exit
			EndIf
		Next
		If !lRet
			MsgStop(STR0040,STR0025) // Impossivel continuar. Necessario selecionar um ou mais itens com valor de custo! / Atencao
		Else
			If nOperacao == 1 // Agregar
				For ni := 1 to len(aAMS)
					If aAMS[ni,01]
						VV1->(dbGoTo(aAMS[ni,05]))
						If VV1->VV1_SITVEI <> '0'
							MsgStop(STR0041+CHR(13)+CHR(10)+CHR(13)+CHR(10)+aAMS[ni,02]+CHR(13)+CHR(10)+aAMS[ni,03],STR0025) // Impossivel continuar. Item nao esta no estoque! / Atencao
							lRet := .f.
							Exit
						EndIf
					EndIf
				Next
				VV1->(dbGoTo(nRecVV1))
			EndIf
		EndIf
	ElseIf nTipOper == 2 // PECA SB1
		If len(aITE) == 1 .and. aITE[1,07] == 0 // Linha em branco
			MsgStop(STR0040,STR0025) // Impossivel continuar. Necessario selecionar um ou mais itens com valor de custo! / Atencao
			lRet := .f.
		EndIf
		If lRet
			cTitTela := ""
			If nOperacao == 1 // Agregar
				SA1->(DbSetOrder(1))
				If Empty(cSCdCli+cSLjCli) .or. !SA1->(DbSeek(xFilial("SA1")+cSCdCli+cSLjCli))
					MsgStop(STR0035,STR0025) // Impossivel continuar. Cliente nao encontrado! / Atencao
					lRet := .f.
				EndIf
				If lRet
					cTitTela := "Dados adicionais para emissão da NF de Saida da(s) Peça(s)"
					cPSCdVen := cSCdVen
					cPSConPg := cSConPg
					cPSNatur := cSNatur
					cPSCdBan := cSCdBan
					cPSMenPd := cSMenPd
					cPSMenNt := cSMenNt
					For ni := 1 to len(aITE) // TES INTELIGENTE
						SB1->(DbGoTo(aITE[ni,7]))
						cAux := MaTesInt(2,cPSTpOpe,SA1->A1_COD,SA1->A1_LOJA,"C",SB1->B1_COD,,SA1->A1_TIPO)
						If Empty(cAux)
							cAux := cPSCdTES
						EndIf
						aITE[ni,8] := cAux
						SB2->(DbSetOrder(1))
						SB2->(DbSeek(xFilial("SB2")+SB1->B1_COD+FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD")))
						If SALDOSB2() < aIte[ni,5]
							MsgStop("Saldo insuficiente!"+CHR(10)+CHR(13)+CHR(10)+CHR(13)+Alltrim(SB1->B1_GRUPO)+" "+Alltrim(SB1->B1_CODITE)+" - "+SB1->B1_DESC,STR0025) // Saldo insuficiente! / Atencao
							lRet := .f.
							Exit
						EndIf
					Next
				EndIf
			ElseIf nOperacao == 2 // Desagregar
				SA2->(DbSetOrder(1))
				If Empty(cECdFor+cELjFor) .or. !SA2->(DbSeek(xFilial("SA2")+cECdFor+cELjFor))
					MsgStop(STR0038,STR0025) // Impossivel continuar. Fornecedor nao encontrado! / Atencao
					lRet := .f.
				EndIf
				If lRet
					cTitTela := "Dados adicionais para emissão da NF de Entrada da(s) Peça(s)"
					cPEEspec := cEEspec
					cPEConPg := cEConPg
					cPENatur := cENatur
					cPEMenPd := cEMenPd
					cPEMenNt := cEMenNt
					For ni := 1 to len(aITE) // TES INTELIGENTE
						SB1->(DbGoTo(aITE[ni,7]))
						cAux := MaTesInt(1,cPETpOpe,SA2->A2_COD,SA2->A2_LOJA,"F",SB1->B1_COD,,SA2->A2_TIPO)
						If Empty(cAux)
							cAux := cPECdTES
						EndIf
						aITE[ni,8] := cAux
					Next
				EndIf
			EndIf
			If lRet
				lRet := .f.
				// Configura os tamanhos dos objetos
				aObjects := {}
				AAdd( aObjects, { 0, 67, .T. , .F. } ) // Campos NFs de SAIDA/ENTRADA de PECAS
				AAdd( aObjects, { 0,  0, .T. , .T. } ) // ListBox PECAS			
				// Fator de reducao de 0.8
				For ni := 1 to Len(aSizeHalf)
					aSizeHalf[ni] := INT(aSizeHalf[ni] * 0.8)
				Next
				aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
				aPos := MsObjSize( aInfo, aObjects )
				DEFINE MSDIALOG oTelaTES TITLE cTitTela FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] OF oMainWnd PIXEL
					If nOperacao == 1 // Agregar
						@ aPos[1,1] + 006 , aPos[1,2] + 005 SAY (STR0019+":") OF oTelaTES PIXEL COLOR CLR_HBLUE
						@ aPos[1,1] + 005 , aPos[1,2] + 050 MSGET oPSCdVen VAR cPSCdVen F3 "SA3" VALID ( vazio() .or. FG_Seek("SA3","cPSCdVen",1) ) PICTURE "@!" SIZE 40,08 OF oTelaTES PIXEL HASBUTTON COLOR CLR_BLACK
						@ aPos[1,1] + 018 , aPos[1,2] + 005 SAY (STR0020+":") OF oTelaTES PIXEL
						@ aPos[1,1] + 017 , aPos[1,2] + 050 MSGET oPSConPg VAR cPSConPg F3 "SE4" VALID ( vazio() .or. FG_Seek("SE4","cPSConPg",1) ) PICTURE "@!" SIZE 30,08 OF oTelaTES PIXEL HASBUTTON COLOR CLR_BLACK
						@ aPos[1,1] + 030 , aPos[1,2] + 005 SAY (STR0021+":") OF oTelaTES PIXEL
						@ aPos[1,1] + 029 , aPos[1,2] + 050 MSGET oPSNatur VAR cPSNatur F3 "SED" VALID ( vazio() .or. FG_Seek("SED","cPSNatur",1) ) PICTURE "@!" SIZE 50,08 OF oTelaTES PIXEL HASBUTTON COLOR CLR_BLACK
						@ aPos[1,1] + 042 , aPos[1,2] + 005 SAY (STR0022+":") OF oTelaTES PIXEL
						@ aPos[1,1] + 041 , aPos[1,2] + 050 MSGET oPSCdBan VAR cPSCdBan F3 "SA6" VALID ( vazio() .or. FG_Seek("SA6","cPSCdBan",1) ) PICTURE "@!" SIZE 30,08 OF oTelaTES PIXEL HASBUTTON COLOR CLR_BLACK
						@ aPos[1,1] + 042 , aPos[1,2] + 105 SAY (RetTitle("C5_MENPAD")+":") OF oTelaTES PIXEL COLOR CLR_BLACK // Mensagem NF
						@ aPos[1,1] + 041 , aPos[1,2] + 150 MSGET oPSMenPd VAR cPSMenPd F3 "SM4" VALID (texto().Or.Vazio()) PICTURE "@!" SIZE 50,08 OF oTelaTES PIXEL HASBUTTON COLOR CLR_BLACK
						@ aPos[1,1] + 054 , aPos[1,2] + 005 SAY (RetTitle("C5_MENNOTA")+":") OF oTelaTES PIXEL COLOR CLR_BLACK // Mensagem NF
						@ aPos[1,1] + 053 , aPos[1,2] + 050 MSGET oPSMenNt VAR cPSMenNt PICTURE "@!" SIZE 200,08 OF oTelaTES PIXEL HASBUTTON COLOR CLR_BLACK
					ElseIf nOperacao == 2 // Desagregar
						@ aPos[1,1] + 006 , aPos[1,2] + 005 SAY (STR0024+":") OF oTelaTES PIXEL
						@ aPos[1,1] + 005 , aPos[1,2] + 050 MSGET oPEEspec VAR cPEEspec F3 "42" VALID ( vazio() .or. FG_Seek("SX5","'42'+cPEEspec",1) ) PICTURE "@!" SIZE 40,08 OF oTelaTES PIXEL HASBUTTON COLOR CLR_BLACK
						@ aPos[1,1] + 018 , aPos[1,2] + 005 SAY (STR0020+":") OF oTelaTES PIXEL
						@ aPos[1,1] + 017 , aPos[1,2] + 050 MSGET oPEConPg VAR cPEConPg F3 "SE4" VALID ( vazio() .or. FG_Seek("SE4","cPEConPg",1) ) PICTURE "@!" SIZE 30,08 OF oTelaTES PIXEL HASBUTTON COLOR CLR_BLACK
						@ aPos[1,1] + 030 , aPos[1,2] + 005 SAY (STR0021+":") OF oTelaTES PIXEL
						@ aPos[1,1] + 029 , aPos[1,2] + 050 MSGET oPENatur VAR cPENatur F3 "SED" VALID ( vazio() .or. FG_Seek("SED","cPENatur",1) ) PICTURE "@!" SIZE 50,08 OF oTelaTES PIXEL HASBUTTON COLOR CLR_BLACK
						@ aPos[1,1] + 042 , aPos[1,2] + 005 SAY (RetTitle("VVF_MENPAD")+":") OF oTelaTES PIXEL COLOR CLR_BLACK // Mensagem NF
						@ aPos[1,1] + 041 , aPos[1,2] + 050 MSGET oPEMenPd VAR cPEMenPd F3 "SM4" VALID (texto().Or.Vazio()) PICTURE "@!" SIZE 50,08 OF oTelaTES PIXEL HASBUTTON COLOR CLR_BLACK
						@ aPos[1,1] + 054 , aPos[1,2] + 005 SAY (RetTitle("VVF_MENNOT")+":") OF oTelaTES PIXEL COLOR CLR_BLACK // Mensagem NF
						@ aPos[1,1] + 053 , aPos[1,2] + 050 MSGET oPEMenNt VAR cPEMenNt PICTURE "@!" SIZE 200,08 OF oTelaTES PIXEL HASBUTTON COLOR CLR_BLACK
					EndIf
					@ aPos[2,1]+000,aPos[2,2]+002 LISTBOX oLboxPITE FIELDS HEADER "Grupo","Codigo","Descrição","TES","Qtde","Valor Total" COLSIZES 40,80,aPos[2,4]-300,40,40,50 SIZE aPos[2,4]-4,aPos[2,3]-aPos[2,1]-4 OF oTelaTES PIXEL ON DBLCLICK FS_TES(oLboxPITE:nAt,nOperacao)
					oLboxPITE:SetArray(aITE)
					oLboxPITE:bLine := { || { aITE[oLboxPITE:nAt,2] , aITE[oLboxPITE:nAt,3] , aITE[oLboxPITE:nAt,4] , aITE[oLboxPITE:nAt,8] , FG_AlinVlrs(Transform(aITE[oLboxPITE:nAt,5],"@E 9,999")) , FG_AlinVlrs(Transform(aITE[oLboxPITE:nAt,6],"@E 9,999,999.99")) }}
				ACTIVATE MSDIALOG oTelaTES ON INIT (EnchoiceBar(oTelaTES,{|| ( lRet := .t. , oTelaTES:End() ) },{ || oTelaTES:End()},,))
				If lRet
					If nOperacao == 1 // Agregar
						SA3->(DbSetOrder(1))
						If Empty(cPSCdVen) .or. !SA3->(DbSeek(xFilial("SA3")+cPSCdVen))
							MsgStop(STR0037,STR0025) // Impossivel continuar. Vendedor nao encontrado! / Atencao
							lRet := .f.
						EndIf
					EndIf
					If lRet
						For ni := 1 to len(aITE) // Verificar se informou o TES
							If Empty(aITE[ni,8])
								lRet := .f.
								MsgStop("TES não informado. Impossivel continuar.","Atenção")
								Exit
							EndIf
						Next
					EndIf				
				EndIf
			EndIf
		EndIf
	EndIf
EndIf
If lRet
	lRet := .f.
	If MsgYesNo(STR0026,STR0025) // Deseja selecionar a SERIE da NF de SAIDA do Equipamento? / Atencao
		lRet := SX5NumNota(@cSerie, GetNewPar("MV_TPNRNFS","1")) // Formulario Proprio SAIDA
		If GetNewPar("MV_TPNRNFS","1") == "3" // SD9
			cNumero := ""
		Endif
		aNumNFSF2 := {.f.,cNumero,cSerie}
	EndIf
EndIf
If lRet
	If nTipOper == 2 .and. nOperacao == 1 // AGREGAR PECA
		lRet := .f.
		If MsgYesNo(STR0060,STR0025) // Deseja selecionar a SERIE da NF de SAIDA da(s) Peca(s)? / Atencao
			lRet := SX5NumNota(@cSerie, GetNewPar("MV_TPNRNFS","1")) // Formulario Proprio SAIDA
			If GetNewPar("MV_TPNRNFS","1") == "3" // SD9
				cNumero := ""
			Endif
			aIteNFSF2 := {.f.,cNumero,cSerie}
			cNumero := aNumNFSF2[2]
			cSerie  := aNumNFSF2[3]
		EndIf
	EndIf
EndIf
If lRet
	lRet := .f.
	If MsgYesNo(STR0027,STR0025) // Deseja selecionar a SERIE da NF de ENTRADA do Equipamento? / Atencao
		lRet := SX5NumNota(@cSerie, GetNewPar("MV_TPNRNFS","1")) // Formulario Proprio ENTRADA
		If GetNewPar("MV_TPNRNFS","1") == "3" // SD9
			cNumero := ""
		Endif
		aNumNFSF1 := {.f.,cNumero,cSerie}
	EndIf
EndIf
If lRet
	If nTipOper == 2 .and. nOperacao == 2 // DESAGREGAR PECA
		lRet := .f.
		If MsgYesNo(STR0061,STR0025) // Deseja selecionar a SERIE da NF de ENTRADA da(s) Peca(s)? / Atencao
			lRet := SX5NumNota(@cSerie, GetNewPar("MV_TPNRNFS","1")) // Formulario Proprio ENTRADA
			If GetNewPar("MV_TPNRNFS","1") == "3" // SD9
				cNumero := ""
			Endif
			aIteNFSF1 := {.f.,cNumero,cSerie}
			cNumero := aNumNFSF1[2]
			cSerie  := aNumNFSF1[3]
		EndIf
	EndIf
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_TES   ³ Autor ³ Andre Luis Almeida                ³ Data ³ 16/09/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Alterar o TES dos Itens                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_TES(nLinha,nOperacao)
Local aRet      := {}
Local aParamBox := {}
AADD(aParamBox,{1,"Grupo",aITE[nLinha,2],"@!",'',"",".F.",30,.f.})
AADD(aParamBox,{1,"Codigo",aITE[nLinha,3],"@!",'',"",".F.",60,.f.})
AADD(aParamBox,{1,"Descrição",aITE[nLinha,4],"@!",'',"",".F.",100,.f.})
AADD(aParamBox,{1,"Qtd",aITE[nLinha,5],"@E 9999",'',"",".F.",60,.f.})
If nOperacao == 1 // Agregar
	AADD(aParamBox,{1,"TES",aITE[nLinha,8],"@!",'vazio() .or. ( FG_Seek("SF4","MV_PAR05",1) .and. MaAvalTes("S",MV_PAR05) )',"SF4",".T.",30,.t.})
Else
	AADD(aParamBox,{1,"TES",aITE[nLinha,8],"@!",'vazio() .or. ( FG_Seek("SF4","MV_PAR05",1) .and. MaAvalTes("E",MV_PAR05) )',"SF4",".T.",30,.t.})
EndIf
If ParamBox(aParamBox,"TES",@aRet,,,,,,,,.f.) // TES
	aITE[nLinha,8] := aRet[5]
	oLboxPITE:Refresh()
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VX040CANC ³ Autor ³ Andre Luis Almeida                ³ Data ³ 06/06/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cancelar NFs de Agregacao/Desagregacao                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VX040CANC()
Local aObjects   := {} , aPos := {} , aInfo := {} 
Local aSizeHalf  := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local lOkTela    := .f.
Local nCntFor    := 0
Local nLin       := 0
Local aTipAD     := X3CBOXAVET("VDV_AGRDES","1") 
Local aTemp      := {}
Local aCabNFE    := {}
Local aIteNFE    := {}
Local lNFeCancel := SuperGetMV('MV_CANCNFE',.F.,.F.) .AND. SF2->(FieldPos("F2_STATUS")) > 0
Local cNumPed    := ""
Private cTipAD   := ""
Private aVDV     := {}
Private dDtIni   := ctod("")
Private dDtFin   := dDataBase
Private cChaInt  := VV1->VV1_CHAINT
Private cChassi  := VV1->VV1_CHASSI
// Fator de reducao 80%
For nCntFor := 1 to Len(aSizeHalf)
	aSizeHalf[nCntFor] := INT(aSizeHalf[nCntFor] * 0.8)
Next   
aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
// Configura os tamanhos dos objetos
aObjects := {}
AAdd( aObjects, { 0, 20, .T. , .F. } ) // Filtro
AAdd( aObjects, { 0,  0, .T. , .T. } ) // ListBox VDV
aPos := MsObjSize( aInfo, aObjects )
//
FS_LEVVDV(0)
//
DEFINE MSDIALOG oTelaVDV TITLE (STR0042) FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] OF oMainWnd PIXEL // Cancelar NF's
//
oTelaVDV:lEscClose := .F.
//
@ aPos[1,1] + 000 , aPos[1,2] + 001 TO aPos[1,3],aPos[1,4] LABEL "" OF oTelaVDV PIXEL
@ aPos[1,1] + 006 , aPos[1,2] + 006 SAY (STR0004+":") OF oTelaVDV PIXEL // Chassi
@ aPos[1,1] + 005 , aPos[1,2] + 026 MSGET oChassi VAR cChassi PICTURE "@!" VALID FG_POSVEI("cChassi",) F3 "VV1" SIZE 73,08 OF oTelaVDV PIXEL HASBUTTON
@ aPos[1,1] + 006 , aPos[1,2] + 107 SAY (STR0044+":") OF oTelaVDV PIXEL // Periodo
@ aPos[1,1] + 005 , aPos[1,2] + 129 MSGET oDtIni VAR dDtIni PICTURE "@D" SIZE 43,08 OF oTelaVDV PIXEL HASBUTTON
@ aPos[1,1] + 006 , aPos[1,2] + 174 SAY (STR0045) OF oTelaVDV PIXEL // a
@ aPos[1,1] + 005 , aPos[1,2] + 180 MSGET oDtFin VAR dDtFin PICTURE "@D" SIZE 43,08 OF oTelaVDV PIXEL HASBUTTON
@ aPos[1,1] + 006 , aPos[1,2] + 230 SAY (STR0043+":") OF oTelaVDV PIXEL // Tipo
@ aPos[1,1] + 005 , aPos[1,2] + 245 MSCOMBOBOX oTipAD VAR cTipAD SIZE 45,08 COLOR CLR_BLACK ITEMS aTipAD OF oTelaVDV PIXEL
@ aPos[1,1] + 005 , aPos[1,2] + 300 BUTTON oBFiltr PROMPT STR0052 OF oTelaVDV SIZE 40,10 PIXEL ACTION FS_LEVVDV(1) // Filtrar
//
@ aPos[2,1]+001,aPos[2,2]+001 LISTBOX oLboxVDV FIELDS HEADER STR0043,STR0046,STR0047,STR0048,STR0004,STR0049,STR0050,STR0049,STR0051 COLSIZES 45,40,25,55,70,60,50,60,50 SIZE aPos[2,4]-004,aPos[2,3]-aPos[2,1] OF oTelaVDV PIXEL ON DBLCLICK IIf(FS_CONFCAN(),( nLin := oLboxVDV:nAt , lOkTela := .t. , oTelaVDV:End() ) , .t. )
oLboxVDV:SetArray(aVDV)
oLboxVDV:bLine := { || { IIf(!Empty(aVDV[oLboxVDV:nAt,2]),X3CBOXDESC("VDV_AGRDES",aVDV[oLboxVDV:nAt,2]),"") , Transform(aVDV[oLboxVDV:nAt,3],"@D") , Transform(aVDV[oLboxVDV:nAt,04],"@R 99:99") , aVDV[oLboxVDV:nAt,5] , aVDV[oLboxVDV:nAt,6] , aVDV[oLboxVDV:nAt,7] , aVDV[oLboxVDV:nAt,8] , aVDV[oLboxVDV:nAt,9] , aVDV[oLboxVDV:nAt,10] }}
//
ACTIVATE MSDIALOG oTelaVDV CENTER ON INIT (EnchoiceBar(oTelaVDV,{|| IIf( FS_CONFCAN() , ( nLin := oLboxVDV:nAt , lOkTela := .t. , oTelaVDV:End() ) , .t. ) },{ || oTelaVDV:End()},,))
//
If lOkTela
	DbSelectArea("VDV")
	DbGoTo(aVDV[nLin,1])
	//
	If VDV->(Fieldpos("VDV_SNUMNP")) > 0 .and. !Empty(VDV->VDV_SNUMNP) // Possui NF de Saida de Pecas
		DBSelectArea("SF2")
		DBSetOrder(1)
		dbSeek( VDV->VDV_SFILNF + VDV->VDV_SNUMNP + VDV->VDV_SSERNP )
		dbSelectArea("SD2")
		dbSetOrder(3)
		dbSeek( VDV->VDV_SFILNF + VDV->VDV_SNUMNP + VDV->VDV_SSERNP )
		If lNFeCancel
			cNumPed := SD2->D2_PEDIDO
			aRegSD2 := {}
			aRegSE1 := {}
			aRegSE2 := {}
			If !FGX_STATF2("D",VDV->VDV_SSERNP,VDV->VDV_SNUMNP,SF2->F2_CLIENTE,SF2->F2_LOJA,"S") // verifica se NF foi Deletada
				If MaCanDelF2("SF2",SF2->(RecNo()),@aRegSD2,@aRegSE1,@aRegSE2)
					PERGUNTE("MTA521",.f.)
					If !SF2->(MaDelNFS(aRegSD2,aRegSE1,aRegSE2,(mv_par01 == 1), (mv_par02 == 1), (mv_par03 == 1), (mv_par04 == 1)))
						Return
					Endif
				Else
					Return
				EndIf
				If !FGX_STATF2("V",VDV->VDV_SSERNP,VDV->VDV_SNUMNP,SF2->F2_CLIENTE,SF2->F2_LOJA,"S") /// Verifica STATUS da NF no SEFAZ
					Return
				EndIf
			Endif
		Endif
	EndIf	
	//
	BEGIN TRANSACTION
	//
	RecLock("VDV",.f.)
		VDV->VDV_STATUS := "2" // Cancelar
	MsUnLock()
	//
	//////////////////
	// NF ENTRADA   //
	//////////////////
	lMsErroAuto := .t.
	DbSelectArea("VVF")
	DbSetOrder(6) // VVF_FILIAL+VVF_NUMNFI+VVF_SERNFI+VVF_CODFOR+VVF_LOJA
	If DbSeek( VDV->VDV_EFILNF + VDV->VDV_ENUMNF + VDV->VDV_ESERNF + VDV->VDV_ECDFOR + VDV->VDV_ELJFOR )
		VVF->(DbSetOrder(1))
        //
		DbSelectArea("VVG")
		DbSetOrder(1) // VVG_FILIAL+VVG_TRACPA
		DbSeek( VVF->VVF_FILIAL + VVF->VVF_TRACPA )
		//
		lMsErroAuto := .f.
		//
		If !VEIXX000(NIL,NIL,NIL,5,"0")
			DisarmTransaction()
			Return
		EndIf
		//
	EndIf
	If lMsErroAuto
		DisarmTransaction()
		MostraErro()
		Return
	EndIf
	//
	If VDV->(Fieldpos("VDV_ENUMNP")) > 0 .and. !Empty(VDV->VDV_ENUMNP) // Possui NF de Entrada de Pecas
		DBSelectArea("SF1")
		DBSetOrder(1)
		dbSeek( VDV->VDV_EFILNF + VDV->VDV_ENUMNP + VDV->VDV_ESERNP + VDV->VDV_ECDFOP + VDV->VDV_ELJFOP )
		dbSelectArea("SD1")
		dbSetOrder(1)
		dbSeek( VDV->VDV_EFILNF + VDV->VDV_ENUMNP + VDV->VDV_ESERNP + VDV->VDV_ECDFOP + VDV->VDV_ELJFOP )
		While !Eof() .and. SD1->D1_FILIAL + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA == VDV->VDV_EFILNF + VDV->VDV_ENUMNP + VDV->VDV_ESERNP + VDV->VDV_ECDFOP + VDV->VDV_ELJFOP
			aTemp := {}
			aAdd(aTemp,{"D1_DOC"   	,SD1->D1_DOC	,Nil})
			aAdd(aTemp,{"D1_SERIE" 	,SD1->D1_SERIE	,Nil})
			aAdd(aTemp,{"D1_FORNECE",SD1->D1_FORNECE,Nil})
			aAdd(aTemp,{"D1_LOJA"	,SD1->D1_LOJA	,Nil})
			aAdd(aTemp,{"D1_COD"    ,SD1->D1_COD	,Nil})
			aAdd(aTemp,{"D1_ITEM"   ,SD1->D1_ITEM	,Nil})
			aAdd(aIteNFE,aClone(aTemp))
			DBSelectArea("SD1")
			DbSkip()
		EndDo
		//#############################################################################
		//# Montagem do cabecalho para integracao MATA103                             #
		//#############################################################################
		aCabNFE := {}
		aAdd(aCabNFE,{"F1_DOC"	  ,SF1->F1_DOC    ,Nil})
		aAdd(aCabNFE,{"F1_SERIE"  ,SF1->F1_SERIE  ,Nil})
		aAdd(aCabNFE,{"F1_FORNECE",SF1->F1_FORNECE,Nil})
		aAdd(aCabNFE,{"F1_LOJA"   ,SF1->F1_LOJA   ,Nil})
		aAdd(aCabNFE,{"F1_TIPO"	  ,SF1->F1_TIPO   ,Nil})
		aAdd(aCabNFE,{"F1_FORMUL" ,SF1->F1_FORMUL ,Nil})
		aAdd(aCabNFE,{"F1_EMISSAO",SF1->F1_EMISSAO,Nil})
		aAdd(aCabNFE,{"F1_ESPECIE",SF1->F1_ESPECIE,Nil})
		aAdd(aCabNFE,{"F1_COND"	  ,SF1->F1_COND   ,Nil})
		aAdd(aCabNFE,{"F1_EST"	  ,SF1->F1_EST    ,Nil})
		If !Empty(SF1->F1_TRANSP)
			aAdd(aCabNFE,{"F1_TRANSP"  ,SF1->F1_TRANSP  ,Nil})
			aAdd(aCabNFE,{"F1_ESPECIE1",SF1->F1_ESPECIE1,Nil})
			aAdd(aCabNFE,{"F1_VOLUME1" ,SF1->F1_VOLUME1 ,Nil})
			aAdd(aCabNFE,{"F1_ESPECIE2",SF1->F1_ESPECIE2,Nil})
			aAdd(aCabNFE,{"F1_VOLUME2" ,SF1->F1_VOLUME2 ,Nil})
			aAdd(aCabNFE,{"F1_ESPECIE3",SF1->F1_ESPECIE3,Nil})
			aAdd(aCabNFE,{"F1_VOLUME3" ,SF1->F1_VOLUME3 ,Nil})
			aAdd(aCabNFE,{"F1_ESPECIE4",SF1->ESPECIE4   ,Nil})
			aAdd(aCabNFE,{"F1_VOLUME4" ,SF1->VOLUME4    ,Nil})
		EndIf
		lMsErroAuto := .f.
		MSExecAuto({|x,y,z|Mata103(x,y,z)},aCabNFE,aIteNFE,5)
		If lMsErroAuto
			DisarmTransaction()
			Return
		EndIf
		FMX_TELAINF( "1" , { { Alltrim(VDV->VDV_ESERNP) , Alltrim(VDV->VDV_ENUMNP) , "CANCELADO" } } ) // "CANCELADO"
	EndIf
	//
	//////////////////
	// NF SAIDA	    //
	//////////////////
	lMsErroAuto := .t.
	DbSelectArea("VV0")
	DbSetOrder(4) // VV0_FILIAL+VV0_NUMNFI+VV0_SERNFI
	If DbSeek( VDV->VDV_SFILNF + VDV->VDV_SNUMNF + VDV->VDV_SSERNF )
		VV0->(DbSetOrder(1))
		//
		DbSelectArea("VVA")
		DbSetOrder(1) // VVA_FILIAL+VVA_NUMTRA
		DbSeek( VV0->VV0_FILIAL + VV0->VV0_NUMTRA )
		//
		lMsErroAuto := .f.
		//
		If !VEIXX001(NIL,NIL,NIL,5,"0")
			DisarmTransaction()
			Return
		EndIf
		//
	EndIf
	If lMsErroAuto
		DisarmTransaction()
		MostraErro()
		Return
	EndIf
	//
	If VDV->(Fieldpos("VDV_SNUMNP")) > 0 .and. !Empty(VDV->VDV_SNUMNP) // Possui NF de Saida de Pecas
		DBSelectArea("SF2")
		DBSetOrder(1)
		dbSeek( VDV->VDV_SFILNF + VDV->VDV_SNUMNP + VDV->VDV_SSERNP )
		dbSelectArea("SD2")
		dbSetOrder(3)
		dbSeek( VDV->VDV_SFILNF + VDV->VDV_SNUMNP + VDV->VDV_SSERNP )
		If !lNFeCancel
			cNumPed := SD2->D2_PEDIDO
			aRegSD2 := {}
			aRegSE1 := {}
			aRegSE2 := {}
			If MaCanDelF2("SF2",SF2->(RecNo()),@aRegSD2,@aRegSE1,@aRegSE2)
				PERGUNTE("MTA521",.f.)
				SF2->(MaDelNFS(aRegSD2,aRegSE1,aRegSE2,(mv_par01 == 1), (mv_par02 == 1), (mv_par03 == 1), (mv_par04 == 1)))
			Else
				DisarmTransaction()
				MostraErro()
				Return
			EndIf
		Endif
		If lMsErroAuto
			DisarmTransaction()
			MostraErro()
			Return
		EndIf
		dbSelectArea("SC5")
		dbSetOrder(1)
		if dbSeek(xFilial("SC5")+cNumPed)
			aMata410Cab   := {{"C5_NUM",cNumPed,Nil}} // Numero do Pedido SC5
			aMata410Itens := {{"C6_NUM",cNumPed,Nil}} // Numero do Pedido SC6
			//Exclui Pedido
			SC9->(dbSetOrder(1))
			SC9->(dbSeek(xFilial("SC9")+cNumPed))
			While !SC9->(Eof()) .And. xFilial('SC9') == SC9->C9_FILIAL .and. cNumPed == SC9->C9_PEDIDO
				SC9->(a460Estorna())
				SC9->(dbSkip())
			EndDo
			MSExecAuto({|x,y,z|Mata410(x,y,z)},aMata410Cab,{aMata410Itens},5)
		Endif
		If lMsErroAuto
			DisarmTransaction()
			MostraErro()
			Return
		EndIf
		FMX_TELAINF( "1" , { { Alltrim(VDV->VDV_SSERNP) , Alltrim(VDV->VDV_SNUMNP) , "CANCELADO" } } ) // "CANCELADO"
	EndIf
	//
	END TRANSACTION
	//
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_LEVVDV   ³ Autor ³ Andre Luis Almeida             ³ Data ³ 09/06/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Levanta registros VDV para cancelar                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_LEVVDV(nTp)
Local cQuery    := ""
Local cSQLAlias := "SQLVDV"
If nTp > 0
	cChaInt := ""
	If !Empty(cChassi)
		cChaInt := FM_SQL("SELECT VV1_CHAINT FROM "+RetSQLName("VV1")+" WHERE VV1_FILIAL='"+xFilial("VV1")+"' AND VV1_CHASSI='"+cChassi+"' AND D_E_L_E_T_=' '")
	EndIf
EndIf
aVDV   := {}
cQuery := "SELECT VDV.R_E_C_N_O_ RECVDV , VDV.VDV_AGRDES , VDV.VDV_DATMOV , VDV.VDV_HORMOV , VDV.VDV_CODUSR , VV1.VV1_CHASSI , VDV.VDV_SFILNF , VDV.VDV_SNUMNF , VDV.VDV_SSERNF , VDV.VDV_EFILNF , VDV.VDV_ENUMNF , VDV.VDV_ESERNF "
cQuery += "FROM "+RetSQLName("VDV")+" VDV "
cQuery += "JOIN "+RetSQLName("VV1")+" VV1 ON ( VV1.VV1_FILIAL='"+xFilial("VV1")+"' AND VV1.VV1_CHAINT=VDV.VDV_CHAINT AND VV1.D_E_L_E_T_=' ' ) "
cQuery += "WHERE VDV.VDV_FILIAL='"+xFilial("VDV")+"' AND "
If !Empty(cChaInt)
	cQuery += "VDV.VDV_CHAINT='"+cChaInt+"' AND "
EndIf
If !Empty(cTipAD)
	cQuery += "VDV.VDV_AGRDES='"+cTipAD+"' AND "
EndIf
cQuery += "VDV.VDV_DATMOV >= '"+dtos(dDtIni)+"' AND VDV.VDV_DATMOV <= '"+dtos(dDtFin)+"' AND "
cQuery += "VDV.VDV_STATUS IN (' ','1') AND VDV.D_E_L_E_T_=' '"
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlias , .F. , .T. )
While !(cSQLAlias)->(Eof())
	aAdd(aVDV,{(cSQLAlias)->( RECVDV ),(cSQLAlias)->( VDV_AGRDES ),stod((cSQLAlias)->( VDV_DATMOV )),(cSQLAlias)->( VDV_HORMOV ),left(Alltrim(UsrRetName((cSQLAlias)->( VDV_CODUSR ))),15),(cSQLAlias)->( VV1_CHASSI ),(cSQLAlias)->( VDV_SFILNF ),(cSQLAlias)->( VDV_SNUMNF )+"-"+(cSQLAlias)->( VDV_SSERNF ),(cSQLAlias)->( VDV_EFILNF ),(cSQLAlias)->( VDV_ENUMNF )+"-"+(cSQLAlias)->( VDV_ESERNF )})
	(cSQLAlias)->(dbSkip())
EndDo
(cSQLAlias)->(dbCloseArea())
If len(aVDV) <= 0
	aAdd(aVDV,{0,"",stod(""),0,"","","","","",""})
EndIf
If nTp > 0
	oLboxVDV:nAt := 1
	oLboxVDV:SetArray(aVDV)
	oLboxVDV:bLine := { || { IIf(!Empty(aVDV[oLboxVDV:nAt,2]),X3CBOXDESC("VDV_AGRDES",aVDV[oLboxVDV:nAt,2]),"") , Transform(aVDV[oLboxVDV:nAt,3],"@D") , Transform(aVDV[oLboxVDV:nAt,04],"@R 99:99") , aVDV[oLboxVDV:nAt,5] , aVDV[oLboxVDV:nAt,6] , aVDV[oLboxVDV:nAt,7] , aVDV[oLboxVDV:nAt,8] , aVDV[oLboxVDV:nAt,9] , aVDV[oLboxVDV:nAt,10] }}
	oLboxVDV:Refresh()
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_CONFCAN  ³ Autor ³ Andre Luis Almeida             ³ Data ³ 09/06/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Confirma cancelamento dos registros VDV ( NF de Saida / NF de Entrada )³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_CONFCAN()
Local lRet    := .f.
Local lOk     := .t.
Local lOkVVF  := .t.
Local lOkVV0  := .t.
Local aUltMov := {}
Local ni      := 0
Local cMsg    := ""
If aVDV[oLboxVDV:nAt,1] > 0
	For ni := 1 to len(aVDV)
		If aVDV[oLboxVDV:nAt,6] == aVDV[ni,6]
			If ni > oLboxVDV:nAt
				MsgStop(STR0053+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0004+": "+aVDV[oLboxVDV:nAt,6],STR0025) // Para cancelar este movimento, sera necessario cancelar todas as NFs posteriores! / Chassi / Atencao
				lOk := .f.
				Exit
			EndIf
		EndIf
	Next
	If lOk
		lOkVVF := .t.
		DbSelectArea("VDV")
		DbGoTo(aVDV[oLboxVDV:nAt,1])
		DbSelectArea("VVF")
		DbSetOrder(6) // VVF_FILIAL+VVF_NUMNFI+VVF_SERNFI+VVF_CODFOR+VVF_LOJA
		If DbSeek( VDV->VDV_EFILNF + VDV->VDV_ENUMNF + VDV->VDV_ESERNF + VDV->VDV_ECDFOR + VDV->VDV_ELJFOR )
			DbSelectArea("VVG")
			DbSetOrder(1) // VVG_FILIAL+VVG_TRACPA
			If DbSeek( VVF->VVF_FILIAL + VVF->VVF_TRACPA )
   				While !Eof() .and. VVG->VVG_FILIAL + VVG->VVG_TRACPA == VVF->VVF_FILIAL + VVF->VVF_TRACPA
					DbSelectArea("VV1")
					DbSetOrder(1) // VV1_FILIAL+VV1_CHAINT
					DbSeek( xFilial("VV1") + VVG->VVG_CHAINT )
               		If VV1->VV1_SITVEI<>"0"
						MsgStop(STR0033+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0004+": "+VV1->VV1_CHASSI,STR0025) // Equipamento nao esta no Estoque! / Atencao
              			lOkVVF := .f.
               			Exit
        	   		EndIf
					aUltMov := FM_VEIUMOV( VV1->VV1_CHASSI , "E" , )
					If len(aUltMov) > 0
						If aUltMov[3] > VVF->VVF_TRACPA
							MsgStop(STR0054+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0004+": "+VV1->VV1_CHASSI,STR0025) // Impossivel cancelar movimentacao anterior a ultima entrada! / Atencao
        	      			lOkVVF := .f.
            				Exit
						EndIf
					EndIf
					DbSelectArea("VVG")
					DbSkip()
				EndDo
			EndIf
   		EndIf
		lOkVV0 := .t.
		DbSelectArea("VV0")
		DbSetOrder(4) // VV0_FILIAL+VV0_NUMNFI+VV0_SERNFI
		If DbSeek( VDV->VDV_SFILNF + VDV->VDV_SNUMNF + VDV->VDV_SSERNF )
			DbSelectArea("VVA")
			DbSetOrder(1) // VVA_FILIAL+VVA_NUMTRA
			If DbSeek( VV0->VV0_FILIAL + VV0->VV0_NUMTRA )
				While !Eof() .and. VVA->VVA_FILIAL + VVA->VVA_NUMTRA == VV0->VV0_FILIAL + VV0->VV0_NUMTRA
					DbSelectArea("VV1")
					DbSetOrder(1) // VV1_FILIAL+VV1_CHAINT
					DbSeek( xFilial("VV1") + VVA->VVA_CHAINT )
					aUltMov := FM_VEIUMOV( VV1->VV1_CHASSI , "S" , )
					If len(aUltMov) > 0
						If aUltMov[3] > VV0->VV0_NUMTRA
							MsgStop(STR0055+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0004+": "+VV1->VV1_CHASSI,STR0025) // Impossivel cancelar movimentacao anterior a ultima saida! / Atencao
    	           			lOkVV0 := .f.
        	       			Exit
						EndIf
					EndIf
					DbSelectArea("VVA")
					DbSkip()
				EndDo
			EndIf
		EndIf
		If lOkVVF .and. lOkVV0
			cMsg := X3CBOXDESC("VDV_AGRDES",aVDV[oLboxVDV:nAt,2])+CHR(13)+CHR(10)
			cMsg += "  - "+STR0050+": "+aVDV[oLboxVDV:nAt,08]+" ( Equipamento )"+CHR(13)+CHR(10) // NF Saida 
			If !Empty(VDV->VDV_SNUMNP)
				cMsg += "  - "+STR0050+": "+VDV->VDV_SNUMNP+"-"+VDV->VDV_SSERNP+" ( Peças )"+CHR(13)+CHR(10) // NF Saida 
			EndIf
			cMsg += "  - "+STR0051+": "+aVDV[oLboxVDV:nAt,10]+" ( Equipamento )"+CHR(13)+CHR(10) // NF Entrada
			If !Empty(VDV->VDV_ENUMNP)
				cMsg += "  - "+STR0051+": "+VDV->VDV_ENUMNP+"-"+VDV->VDV_ESERNP+" ( Peças )"+CHR(13)+CHR(10) // NF Entrada
			EndIf
			If MsgYesNo(STR0056+CHR(13)+CHR(10)+CHR(13)+CHR(10)+cMsg,STR0025) // Confirma o CANCELAMENTO das NF's ? / Atencao
				lRet := .t.
			EndIf
		EndIf
	EndIf
EndIf
Return lRet
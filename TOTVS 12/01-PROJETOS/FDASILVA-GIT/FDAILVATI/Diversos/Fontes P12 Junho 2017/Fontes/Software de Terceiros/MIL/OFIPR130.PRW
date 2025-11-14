// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 18     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "Ofipr130.ch"
#include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIPR130 ³ Autor ³ Thiago                ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Demonstrativo de Itens Bloqueados/Reservados               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIPR130
Private cCampo  := ""
Private nValFor := "0"
Private cAliasSB2 := "SQLSB2"

OFPR130R3() // Executa versão anterior do fonte

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFPR130R3³ Autor ³  Thiago        ³ Data ³ 21/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Demonstrativo de Metas de Vendas                    |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFPR130R3()

Local cAlias :="SB2"
Local cDesc3 := ""

Private nLin := 1
Private aPag := 1
Private cDesc1     := ""
Private cCabec1    := ""
Private cDesc2     := ""
Private cCabec2    := ""
Private aReturn    := { STR0001, 1,STR0002, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"{"Zebrado", 1,"Administracao", 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cTamanho   := "M"           // P/M/G
Private Limite     := 132          // 80/132/220
Private cTitulo    := STR0018  //"Demonstrativo de Itens Bloqueados"
Private cNomProg   := "OFIPR130"
Private cNomeRel   := "OFIPR130"
Private nLastKey   := 0
Private nCaracter  := 15
Private cPerg      := "OPR130"
Private aVetCampos := {}
Private nTotValF   := 0
Private nTotGValF  := 0
Private cArqTra,cArqInd1
Private cArqTra1,cArqInd2
Private cGruite
Private cCodUsu
Private cCenCus
Private cMotivo
Private dData
Private cCampo
Private cKeyAce
/*
Parametros:
mv_par01 = Data Inicial
mv_par02 = Datas Final
mv_par03 = Formula p/ preco pecas
mv_par04 = Agrupar por:    1- Grupo da Peca   2- Usuario    3- Centro de Custo   4- Motivo   5- Data
mv_par05 = bloqueado/reservado
*/

ValidPerg()

cNomeRel := SetPrint(cAlias,cNomeRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,.t.,cTamanho)

if nlastkey == 27
	return
Endif

PERGUNTE(cPerg,.f.)

if mv_par02 == 1
	cTitulo := STR0003 //"Demonstrativo de Itens Bloqueados"
Else
	cTitulo := STR0004 //"Demonstrativo de Itens Reservados"
Endif

cTitulo += " - "+Iif(mv_par03 == 1,STR0037,STR0038)  //Valor Custo","Valor Venda

set printer to &cNomeRel
set printer on
set device to printer

SetDefault(aReturn,cAlias)

RptStatus({|lEnd| ImpOSInt(@lEnd,cNomeRel,cAlias)},cTitulo)

TRB->(DBCLOSEAREA())
TR1->(DBCLOSEAREA())
#IFNDEF TOP
	If File(cArqTra+OrdBagExt())
		fErase(cArqTra+OrdBagExt())
	Endif
#ENDIF

#IFNDEF TOP
	If File(cArqTra1+OrdBagExt())
		fErase(cArqTra1+OrdBagExt())
	Endif
#ENDIF
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ImpOSInt ³ Autor ³  Thiago        ³ Data ³ 21/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Demonstrativo de Metas de Vendas                    |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpOSInt(lEnd,wNRel,cAlias)

Local cQAlVE6 	:= "SQLVE6"	//sql filtrar VE6
Local cQuery1	:= ""		//sql filtrar VE6
Local cIndReg 	:= Iif(mv_par02 == 1,"2","3")//reserva ou bloqueio do item
Local lImpOs 	:= .t. // imprime cabecalho ordem de servico
Local lImpOrc 	:= .t. // imprime cabecalho orcamento
Local nTotVE6	:= 0
Local nSubTot := 0
Local nTolGrl := 0
Local nQtdVE6 := 0
Local nTotalVE6:= 0


&& Cria Arquivo de Trabalho
aadd(aVetCampos,{ "TRB_GRUPO"  , "C" , 4 , 0 })  && Grupo
aadd(aVetCampos,{ "TRB_CODITE" , "C" ,27 , 0 })  && Codigo da Peca
aadd(aVetCampos,{ "TRB_DESCRI" , "C" ,30 , 0 })  && Descricao
aadd(aVetCampos,{ "TRB_CODUSU" , "C" , 6 , 0 })  && Codigo do Usuario
aadd(aVetCampos,{ "TRB_NOMUSU" , "C" ,15 , 0 })  && Nome do Usuario
aadd(aVetCampos,{ "TRB_CENCUS" , "C" , 9 , 0 })  && Centro de Custo
aadd(aVetCampos,{ "TRB_DESCUS" , "C" ,25 , 0 })  && Descricao do Centro de Custo
aadd(aVetCampos,{ "TRB_CODMOT" , "C" , 3 , 0 })  && Motivo
aadd(aVetCampos,{ "TRB_DESMOT" , "C" ,30 , 0 })  && Descricao do Motivo
aadd(aVetCampos,{ "TRB_DATA"   , "D" , 8 , 0 })  && Data
aadd(aVetCampos,{ "TRB_VALFOR" , "N" ,14 , 2 })  && Valor da Formula
aadd(aVetCampos,{ "TRB_DESGRU" , "C" ,35 , 0 })  && Descricao do Grupo
aadd(aVetCampos,{ "TRB_OBSMEM" , "C" ,80, 0 })   && Observacao do Memo
aadd(aVetCampos,{ "TRB_NOMCLI" , "C" ,30 , 0 })  && Nome do Cliente
aadd(aVetCampos,{ "TRB_FONCLI" , "C" ,15, 0 })   && Telefone do CLiente
aadd(aVetCampos,{ "TRB_QTDITE" , "N" , 6, 0 })   && Quantidade do Item
aadd(aVetCampos,{ "TRB_LOCAL"  , "C" , 2, 0 })   && Almoxarifado
aadd(aVetCampos,{ "TRB_SALDO"  , "N" , 6, 0 })   && Almoxarifado
aadd(aVetCampos,{ "TRB_VALITE" , "N" ,14, 4 })   && vALOR cUSTO

cArqTra := CriaTrab(aVetCampos, .T.)
DbUseArea( .T.,, cArqTra, "TRB", Nil, .F. )

DbSelectArea("TRB")

cArqInd1 := CriaTrab(NIL, .F.)
cArqInd2 := CriaTrab(NIL, .F.)
cChave := "TRB->TRB_GRUPO+TRB->TRB_CODITE"

IndRegua("TRB",cArqInd1,cChave,,,OemToAnsi(STR0005) ) 					//"Criando Arquivo de Trabalho"

DBSetOrder(1)

aVetCampos := {}
aadd(aVetCampos,{ "TR1_CHAVE" , "C" ,10 , 0 })  && Chave
aadd(aVetCampos,{ "TR1_TOTAL" , "N" ,12 , 2 })  && Total

cArqTra1 := CriaTrab(aVetCampos, .T.)
DbUseArea( .T.,, cArqTra1, "TR1", Nil, .F. )

DbSelectArea("TR1")
cArqInd2 := CriaTrab(NIL, .F.)
cChave := "TR1->TR1_CHAVE"
IndRegua("TR1",cArqInd2,cChave,,,OemToAnsi(STR0005) ) //"Criando Arquivo de Trabalho"

M_PAG    := 1
nLin     := 80
aPag     := 1
clin     := 1

nLin := Cabec(cTitulo,cCabec1,cCabec2,cNomProg,cTamanho,nCaracter)+1

cQuery := "SELECT SB2.B2_COD,SB2.B2_QATU,SB2.B2_LOCAL,SB2.B2_CM1 "
cQuery += "FROM "
cQuery += RetSqlName( "SB2" ) + " SB2 "
cQuery += "WHERE "
cQuery += "SB2.B2_FILIAL='"+ xFilial("SB2")+ "' AND "
if MV_PAR02 == 1
	cQuery += "SB2.B2_LOCAL = '"+GETMV("MV_BLQITE")+"' AND "
Else
	cQuery += "SB2.B2_LOCAL = '"+GETMV("MV_RESITE")+"' AND "
Endif
cQuery += "SB2.B2_QATU > 0 AND "
cQuery += "SB2.D_E_L_E_T_=' '"

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSB2, .T., .T. )

SetRegua(RecCount())

if Empty(mv_par01)
	MsgInfo(STR0039)
	( cAliasSB2 )->( dbCloseArea() )
	Return(.f.)
Endif
nTotGValF := 0
Do While !( cAliasSB2 )->( Eof() )
	
	IncRegua()
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+( cAliasSB2 )->B2_COD)
	
	DbSelectArea("SB5")
	DbSetOrder(1)
	DbSeek(xFilial("SB5")+SB1->B1_COD)
	
	DbSelectArea("VEG") 		// FORMULAS
	DbSetOrder(2)
	DbSeek(xFilial("VEG")+"04"+strzero(val(Mv_Par01),6))
	wVar := VEG->VEG_FORMUL
	nValFor   := &wVar
	
	DbSelectArea("SBM")
	DbSetOrder(1)
	DbSeek(xFilial("SBM")+SB1->B1_GRUPO)
	
	DbSelectArea("TRB")
	RecLock("TRB",.t.)
	TRB->TRB_GRUPO   := SB1->B1_GRUPO
	TRB->TRB_DESGRU  := SBM->BM_DESC
	TRB->TRB_CODITE  := SB1->B1_CODITE
	TRB->TRB_DESCRI  := SB1->B1_DESC
	TRB->TRB_VALFOR  := nValFor
	TRB->TRB_QTDITE  := ( cAliasSB2 )->B2_QATU
	TRB->TRB_LOCAL   := ( cAliasSB2 )->B2_LOCAL
	TRB->TRB_VALITE  := ( cAliasSB2 )->B2_CM1
	MsUnlock()
	nTotGValF	+= nValFor * ( cAliasSB2 )->B2_QATU
	DbSelectArea(cAliasSB2)
	( cAliasSB2 )->(DbSkip())
Enddo
( cAliasSB2 )->( dbCloseArea() )


dbSelectArea("TRB")
DBSetOrder(1)
dbgotop()
cGruIte  := TRB->TRB_GRUPO
while !EOF()
	if TRB->TRB_GRUPO == cGruIte
		dbSelectArea("TR1")
		lAchou := DbSeek(TRB->TRB_GRUPO)
		RecLock("TR1",!lAchou)
		TR1->TR1_CHAVE := TRB->TRB_GRUPO
		TR1->TR1_TOTAL := TR1->TR1_TOTAL + TRB->TRB_QTDITE*TRB->TRB_VALFOR
		MsUnlock()
	Endif
	DbSelectArea("TRB")
	DbSkip()
	cGruIte  := TRB->TRB_GRUPO
	cCodUsu  := TRB->TRB_CODUSU
	cCenCus  := TRB->TRB_CENCUS
	cMotivo  := TRB->TRB_CODMOT
	dData    := TRB->TRB_DATA
Enddo

cGruIte := " "
cCodUsu := " "
cCenCus := "$$$"
cMotivo := "$$$"
dData   := ctod("  /  /  ")

dbSelectArea("TRB")
dbgotop()
While !Eof()
	if TRB->TRB_GRUPO <> cGruIte
		if cGruIte # " "
			@nlin++,0 PSAY STR0012+" "+transform(nSubTot, "@E 99,999,999.99")//subtotal
			nSubTot:=0
			nlin++
		endif
		TR1->(DbSeek(TRB->TRB_GRUPO))
		@ nLin++, 001 pSay TRB->TRB_GRUPO+" "+TRB->TRB_DESGRU
		@ nLin++, 001 psay STR0011
	Endif
	If TRB->TRB_QTDITE > 0
		nQtdVE6 := 0
		nTotalVE6 := 0
		
		//SELECT VE6 PARA LEVANTAR OS ORCAMENTOS/OS  - Rafael
		cQuery1 := "SELECT VE6.VE6_NUMOSV, VE6.VE6_NUMORC, VE6.VE6_QTDITE, VE6.VE6_QTDBLQ, VE6.VE6_QTDATE,  VE6.VE6_VALPEC, VE6.VE6_QTDEST, "
		cQuery1 += "		 VE6.VE6_ORIREQ, VE6.VE6_CODIGO, SA3.A3_NOME "
		cQuery1 += " FROM "+RetSQLName("VE6")+" VE6 "
		cQuery1 += " LEFT JOIN " + RetSQLName("SA3") + " SA3 ON "
		cQuery1 += " 		SA3.A3_FILIAL = '" + xFilial("SA3") + "' AND SA3.A3_COD = VE6.VE6_CODIGO AND SA3.D_E_L_E_T_ = ' ' "
		cQuery1 += " WHERE VE6.VE6_FILIAL = '"+xFilial("VE6")+"'"
		cQuery1 +=   " AND VE6.VE6_GRUITE = '" + TRB->TRB_GRUPO + "'"
		cQuery1 +=   " AND VE6.VE6_CODITE = '" + TRB->TRB_CODITE + "'"
		cQuery1 +=   " AND VE6.VE6_INDREG = '" +  cIndReg + "'"	// Reserva ou bloqueio de item.
		cQuery1 +=   " AND VE6.VE6_ORIREQ IN ('1','2')" 		// 1-Balcao / 2-Oficina
		If mv_par02 == 1 //Bloqueados
			cQuery1 +=   " AND VE6.VE6_QTDBLQ > 0 "
		ElseIf mv_par02 == 2 //Reservados
			cQuery1 +=	 " AND VE6.VE6_DATATE = '" + Space(8) + "' "
		EndIf
		cQuery1 +=	 " AND VE6.D_E_L_E_T_ = ' ' ORDER BY VE6.VE6_ORIREQ"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery1 ), cQAlVE6, .F., .T. )
		//
		While !( cQAlVE6 )->( eof() )
			If cIndReg == "2"
				nQtdVE6 := nQtdVE6+( cQAlVE6 )->( VE6_QTDBLQ )
				nTotalVE6 := nTotalVE6+( cQAlVE6 )->( VE6_VALPEC ) * ( cQAlVE6 )->( VE6_QTDBLQ)
			ElseIf cIndReg == "3"
				nQtdVE6 := nQtdVE6+( cQAlVE6 )->( VE6_QTDITE )
				nTotalVE6 := nTotalVE6+( cQAlVE6 )->( VE6_VALPEC ) * ( cQAlVE6 )->( VE6_QTDITE)
			EndIf
			( cQAlVE6 )->( DbSkip() )
		Enddo
		( cQAlVE6 )->( dbgotop() )
		
		lImpOs 	:= .t. // imprime cabecalho ordem de servico
		lImpOrc := .t. // imprime cabecalho orcamento
		nTotVE6 := 0 	//qtd de itens
		
		If mv_par03 == 1 
			@ nLin++, 001 pSay TRB->TRB_GRUPO+" "+substr(TRB->TRB_CODITE,1,23)+" "+substr(TRB->TRB_DESCRI,1,20)+" "+transform(TRB->TRB_QTDITE, "@E 99,999")+"   " +transform(nQtdVE6*TRB->TRB_VALITE, "@E 999,999.99")
			nSubTot := nSubTot+(nQtdVE6*TRB->TRB_VALITE)
			nTolGrl := nTolGrl+(nQtdVE6*TRB->TRB_VALITE)
		Else
			@ nLin++, 001 pSay TRB->TRB_GRUPO+" "+substr(TRB->TRB_CODITE,1,23)+" "+substr(TRB->TRB_DESCRI,1,20)+" "+transform(TRB->TRB_QTDITE, "@E 99,999")+"   " +transform(nTotalVE6, "@E 999,999.99")
			nSubTot := nTolGrl+nTotalVE6
			nTolGrl := nTolGrl+nTotalVE6
		EndIF

		While !( cQAlVE6 )->( eof() )
			If ( ( cQAlVE6 )->( VE6_ORIREQ )== "1" ) .and. lImpOs
				@ nLin++, 001 pSay STR0040
				lImpOs := .f.
			ElseIf ( ( cQAlVE6 )->( VE6_ORIREQ )== "2" ) .and. lImpOrc
				@ nLin++, 001 pSay STR0041
				lImpOrc := .f.
			EndIf
			
			If ( cQAlVE6 )->( VE6_ORIREQ ) == "2" .and. mv_par02 == 1
				if ( cQAlVE6 )->( VE6_QTDATE ) + ( cQAlVE6 )->( VE6_QTDEST ) >  ( cQAlVE6 )->( VE6_QTDBLQ)
					( cQAlVE6 )->( DbSkip() )
					Loop
				EndIf
			EndIf
			If nlin > 60
				nlin := 1
				nLin := Cabec(cTitulo,cCabec1,cCabec2,cNomProg,cTamanho,nCaracter)+1
			Endif
			If cIndReg == "2"
				nTotVE6 += ( cQAlVE6 )->( VE6_QTDBLQ )//qtd de itens
				If(mv_par03 == 2)
					cValIte := transform(( cQAlVE6 )->( VE6_QTDBLQ )*( cQAlVE6 )->( VE6_VALPEC ), "@E 999,999.99")
				Else
					//valor CM1
					cValIte := transform(( cQAlVE6 )->( VE6_QTDBLQ )*TRB->TRB_VALITE, "@E 999,999.99")
				EnDIf
				
			ElseIf cIndReg == "3"
				nReserv := ( cQAlVE6 )->( VE6_QTDITE ) - ( cQAlVE6 )->( VE6_QTDATE )
				nTotVE6 += nReserv//qtd de itens
				
				If(mv_par03 == 2)
					cValIte := transform(nReserv*( cQAlVE6 )->( VE6_VALPEC ), "@E 999,999.99")
				Else
					//valor CM1
					cValIte := transform(nReserv*TRB->TRB_VALITE, "@E 999,999.99")
				EnDIf
				
			EndIf
			
			@ nLin++, 001 pSay "  " + Iif(( cQAlVE6 )->( VE6_ORIREQ ) == "1" , ( cQAlVE6 )->( VE6_NUMORC ) , ( cQAlVE6 )->( VE6_NUMOSV )) + STR0050 + ( cQAlVE6 )->( VE6_CODIGO ) + " - " + Left(( cQAlVE6 )->( A3_NOME ),15) + "  "+ transform( Iif( cIndReg == "2",( cQAlVE6 )->( VE6_QTDBLQ ),nReserv), "@E 99,999")+"   "+ cValIte
			//TRB->TRB_GRUPO+" "+substr(TRB->TRB_CODITE,1,23)+" "+substr(TRB->TRB_DESCRI,1,20)+" "+transform(TRB->TRB_QTDITE, "@E 99,999")+"   " +transform(TRB->TRB_QTDITE*TRB->TRB_VALFOR, "@E 999,999.99")//+"  "+TRB->TRB_NOMCLI+"  "+substr(TRB->TRB_FONCLI,1,10)+space(05)+TRB->TRB_OBSMEM
			
			( cQAlVE6 )->( DbSkip() )
		Enddo
		(cQAlVE6)->(dbCloseArea())
		
		//imprime diferenca do SB2 com o VE6
		if nTotVE6 < TRB->TRB_QTDITE
			@ nLin++, 001 pSay  space(6)+ STR0047 + space(37)+ " " + transform(TRB->TRB_QTDITE - nTotVE6, "@E 99,999")//+" "+Iif(mv_par03 == 2,transform(((TRB->TRB_QTDITE - nTotVE6)*( cQAlVE6 )->( VE6_VALPEC )), "@E 999,999.99"),"")
		EndIF
		
		If !lImpOs .or. !lImpOrc //pula uma linha
			@ nLin++
		EndIF
	EndIF
	if nlin > 55
		nlin := 1
		nLin := Cabec(cTitulo,cCabec1,cCabec2,cNomProg,cTamanho,nCaracter)+1
	Endif
	cGruIte  := TRB->TRB_GRUPO
	cCodUsu  := TRB->TRB_CODUSU
	cCenCus  := TRB->TRB_CENCUS
	cMotivo  := TRB->TRB_CODMOT
	dData    := TRB->TRB_DATA
	DbSelectArea("TRB")
	DbSkip()
Enddo

//@nlin++,00 PSAY STR0012+transform(TR1->TR1_TOTAL, "@E 999,999,999.99")//Sub Total
@nlin++,00 PSAY STR0012+transform(nSubTot, "@E 999,999,999.99")//Sub Total
nlin++
@ nLin++, 000 pSay STR0017+transform(nTolGrl, "@E 999,999,999.99")// Total Geral

Eject
Set Printer to
Set device to Screen
MS_FLUSH()
If aReturn[5] == 1
	OurSpool(cNomeRel)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³VALIDPERG º Autor ³ Valdir F. Silva    º Data ³  03/07/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Verifica a existencia das perguntas criando-as caso seja   º±±
±±º          ³ necessario (caso nao existam).                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ValidPerg

Local _sAlias := ""
Local aRegs := {}
Local i,j
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg, Len(SX1->X1_GRUPO) )
aAdd(aRegs,{cPerg,"01",STR0042,"","","mv_ch1","C",06,0,0,"G",'FG_SEEK("VEG","MV_PAR01",1,.f.).AND.(VEG->VEG_GRUFOR=="04")',"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","VEG",""})
Aadd(aRegs,{cPerg,"02",STR0043,"","","mv_ch2","N",01,0,0,"C","","mv_par02",STR0045,"","","","",STR0046,"","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"03",STR0044,"","","mv_ch3","N",01,0,0,"C","","mv_par03",STR0037,"","","","",STR0038,"","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

if Empty(_sAlias)
	_sAlias := alias()
Endif
dbSelectArea(_sAlias)

Return


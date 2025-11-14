// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º  8     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼
#include "protheus.ch"
#include "OFIOR430.ch"     

/*/{Protheus.doc} mil_ver()
    Versao do fonte modelo novo

    @author Andre Luis Almeida
    @since  26/09/2017
/*/
Static Function mil_ver()
	If .F.
		mil_ver()
	EndIf
Return "007162_1"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIOR430 ³ Autor ³ Thiago                ³ Data ³ 25/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relacao de Itens p/ Contagem Fisica                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOR430
Local cAlias :="SB1"
Local cDesc3 := ""
Private cPerg := "OFR430"
Private nLin := 1
Private aPag := 1
//Variaveis padrao de relatorio
Private cDesc1     := (STR0001) // "Relacao de Itens p/ Contagem Fisica"
Private cCabec1    := (STR0002) // "Locacao    Descricao do Item             Grp Codigo do Item     Disp Res.  Qtd"
Private cDesc2     := ""
Private cCabec2    := ""
Private aReturn   := { "", 1,"", 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cTamanho   := "P"           // P/M/G
Private Limite     := 80          // 80/132/220
Private cTitulo    := (STR0003)
Private cNomProg   := "OFIOR430"
Private cNomeRel   := "OFIOR430"
Private nLastKey   := 0
Private nCaracter  := 15
Private aVetCampos := {} 
/*
mv_par01 = Locacao Inicial
mv_par02 = Locacao Final
*/
set printer to &cNomeRel
set printer on
set device to printer
cNomeRel := SetPrint(cAlias,cNomeRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,.t.,cTamanho)
if nlastkey == 27 
	return
Endif
PERGUNTE(cPerg,.f.) 
SetDefault(aReturn,cAlias)
RptStatus({|lEnd| OFIR430IMP(@lEnd,cNomeRel,cAlias)},cTitulo)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OFIR430IMP³ Autor ³ Andre Luis Almeida    ³ Data ³ 13/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Levantamento e Impressao                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Altera‡ao ³ Alterado o PRW inteiro para SQL utilizando SB5 e/ou SBZ    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIR430IMP(lEnd,wNRel,cAlias)
Local cGruVei   := left(GetNewPar("MV_GRUVEI","VEI")+space(10),len(SB1->B1_GRUPO))
Local cGruSrv   := left(GetNewPar("MV_GRUSRV","SRVC")+space(10),len(SB1->B1_GRUPO))
Local lSBZ      := ( SuperGetMV("MV_ARQPROD",.F.,"SB1") == "SBZ" )
Local cArmRes   := left(GetMV("MV_RESITE")+space(10),len(SB2->B2_LOCAL))
Local cQuery    := ""
Local cQuerySB2 := ""
Local cFimQuery := ""
Local cQAlSB1   := "SQLSB1" 
Local cQAlSB2   := "SQLSB2"
//
cQuerySB2 := "SELECT SB2.B2_LOCAL , SUM(SB2.B2_QATU) AS QTDE "
cQuerySB2 += 	"FROM "+RetSqlName("SB2")+" SB2 "
cQuerySB2 += 	"WHERE SB2.B2_FILIAL = '"+xFilial("SB2")+"' AND "
//
cFimQuery := 	"AND SB2.B2_QATU > 0 AND "
cFimQuery += 	"( "
cFimQuery += 		"( SB2.B2_LOCAL >= '01' AND SB2.B2_LOCAL <= '50' ) "
cFimQuery += 		" OR "
cFimQuery += 		"( SB2.B2_LOCAL = '"+cArmRes+"' ) "
cFimQuery +=	 ") "
cFimQuery += 	"AND SB2.D_E_L_E_T_=' ' "
cFimQuery += "GROUP BY SB2.B2_LOCAL "
cFimQuery += "ORDER BY SB2.B2_LOCAL "
//
M_PAG   := 1     
nLin    := 80
aPag    := 1
cTitulo := (STR0004)+alltrim(mv_par01)+(STR0005)+alltrim(mv_par02)
nLin    := Cabec(cTitulo,cCabec1,cCabec2,cNomProg,cTamanho,nCaracter)+1
If lSBZ .and. SBZ->(FieldPos("BZ_LOCALI2")) > 0
	cQuery := "SELECT * FROM ( SELECT SB1.B1_COD , SB1.B1_GRUPO , SB1.B1_CODITE , SB1.B1_DESC , "
	If GetNewPar("MV_MIL0096","S") == "N" // A locação da peça também deve ser considerada na tabela SB5 quando o parâmetro MV_ARQPROD estiver configurado com SBZ? ( S=Considera / N=Não Considera )
		cQuery += "SBZ.BZ_LOCALI2 LOCALI2 FROM "+RetSqlName("SB1")+" SB1 "
	Else
		cQuery += "CASE WHEN SBZ.BZ_LOCALI2 IS NULL THEN SB5.B5_LOCALI2 ELSE SBZ.BZ_LOCALI2 END LOCALI2 FROM "+RetSqlName("SB1")+" SB1 "
	EndIf
	cQuery += "LEFT JOIN "+RetSqlName("SB5")+" SB5 ON (SB5.B5_FILIAL='"+xFilial("SB5")+"' AND SB1.B1_COD=SB5.B5_COD AND SB5.D_E_L_E_T_=' ') "
	cQuery += "LEFT JOIN "+RetSqlName("SBZ")+" SBZ ON (SBZ.BZ_FILIAL='"+xFilial("SBZ")+"' AND SB1.B1_COD=SBZ.BZ_COD AND SBZ.D_E_L_E_T_=' ') "
	cQuery += "WHERE SB1.B1_FILIAL='"+xFilial("SB1")+"' AND SB1.B1_GRUPO<>'"+cGruVei+"' AND SB1.B1_GRUPO<>'"+cGruSrv+"' AND SB1.D_E_L_E_T_=' ' ) TEMP WHERE TEMP.LOCALI2>='"+MV_PAR01+"' AND TEMP.LOCALI2<='"+MV_PAR02+"' "
	cQuery += "ORDER BY TEMP.LOCALI2"
Else
	cQuery := "SELECT SB1.B1_COD , SB1.B1_GRUPO , SB1.B1_CODITE , SB1.B1_DESC , SB5.B5_LOCALI2 AS LOCALI2 FROM "+RetSqlName("SB1")+" SB1 , "+RetSqlName("SB5")+" SB5 "
	cQuery += "WHERE SB1.B1_FILIAL='"+xFilial("SB1")+"' AND SB5.B5_FILIAL='"+xFilial("SB5")+"' AND "
	cQuery += "SB1.B1_GRUPO<>'"+cGruVei+"' AND SB1.B1_GRUPO<>'"+cGruSrv+"' AND SB1.B1_COD=SB5.B5_COD AND SB5.B5_LOCALI2>='"+MV_PAR01+"' AND SB5.B5_LOCALI2<='"+MV_PAR02+"' AND "
	cQuery += "SB1.D_E_L_E_T_=' ' AND SB5.D_E_L_E_T_=' ' ORDER BY SB5.B5_LOCALI2 , SB1.B1_GRUPO , SB1.B1_CODITE "
EndIf
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSB1, .F., .T. )
SetRegua(( cQAlSB1 )->( RecCount() ))
While !( cQAlSB1 )->( Eof() )
	IncRegua()
	nQtdDis := 0
	nQtdRes := 0   
	//
	cQuery := cQuerySB2
	cQuery += " SB2.B2_COD = '"+( cQAlSB1 )->( B1_COD )+"' "
	cQuery += cFimQuery
	//
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSB2, .F., .T. )
	While !( cQAlSB2 )->( Eof() )
		If ( cQAlSB2 )->( B2_LOCAL ) == cArmRes // Armazem Reservado
			nQtdRes += ( cQAlSB2 )->( QTDE )
		Else // Armazens Disponiveis
			nQtdDis += ( cQAlSB2 )->( QTDE )
		EndIf		
		( cQAlSB2 )->( DbSkip() )
	EndDo
	( cQAlSB2 )->( dbCloseArea() )
	If nLin >= 60
		nLin := 1
		nLin := Cabec(cTitulo,cCabec1,cCabec2,cNomProg, cTamanho,nCaracter)+1
	EndIf
	@ nLin++, 001 pSay left(( cQAlSB1 )->( LOCALI2 )+SPACE(15),15)+" "+Left(( cQAlSB1 )->( B1_DESC )+SPACE(23),23)+" "+( cQAlSB1 )->( B1_GRUPO )+" "+substr(( cQAlSB1 )->( B1_CODITE ),1,17)+transform(nQtdDis, "@E 99999")+transform(nQtdRes, "@E 99999")+" _____ "
	( cQAlSB1 )->( DbSkip() )
Enddo
( cQAlSB1 )->( DbCloseArea() )
Set Printer to
Set device to Screen
MS_FLUSH()
If aReturn[5] == 1
   OurSpool(cNomeRel)
EndIf
Return
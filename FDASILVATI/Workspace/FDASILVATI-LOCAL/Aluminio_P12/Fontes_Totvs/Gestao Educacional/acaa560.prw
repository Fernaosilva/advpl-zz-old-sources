#INCLUDE "acaa560.ch" 
#INCLUDE "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAA560  บAutor  ณ Edney S. Souza     บ Data ณ  29/08/2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera็ใo de Lan็amentos no SRO                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Integracao RH                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออหออออออัออออออออออออนฑฑ
ฑฑบRevisao   ณ Gustavo Henrique - Inclusao da funcao  บ Data ณ 29/08/2003 บฑฑ
ฑฑบ          ณ Processa() para vizualiar o andamento  บ      ณ            บฑฑ
ฑฑบ          ณ da rotina.                             บ      ณ            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออสออออออฯออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                     
Function ACAA560()
Local aSays		:= {}
Local aButtons	:= {}
Local lPerg		:= .F.
Local nOpc		:= 0
Local cPath		:= GetMv('MV_RELT')
Local cArquivo	:= 'Ac150log'
Local cExt		:= '.##R'
Private lLog   := .F.

aAdd(aSays, " Este programa tem como objetivo realizar a gera็ใo dos valores " )
aAdd(aSays, " das tarefas dos professores na folha de pagamento. " )

Pergunte("ACA560",.F.)

aAdd(aButtons, { 5, .T., { || lPerg := Pergunte("ACA560",.T.) }})
aAdd(aButtons, { 1, .T., { || nOpc := if( lPerg .or. Pergunte("ACA560",.T.), 1, 2 ), if( nOpc == 1, FechaBatch(), nil ) }})
aAdd(aButtons, { 2, .T., { || FechaBatch() }})

FormBatch( "Integra็ใo GE x Folha", aSays, aButtons )

if nOpc <> 1
	Return nil
endif

Processa( { || AC560Proc( mv_par01, mv_par02, cPath + cArquivo + cExt ) }, STR0010, STR0011 )	// Aguarde ## Processando informa็๕es dos professores...

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMostra o arquivo de LOG se necessario ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lLog
	If MsgYesNo("Visualiza arquivo de Log ?")
		OurSpool(cArquivo)
	Endif
Else
	// Integra็ใo concluํda!
	MsgInfo(STR0009)
EndIf

TRB->(dbCloseArea())

// Apaga os arquivos de trabalho
Ferase(cArqTmp + GetDbExtension())
Ferase(cArqTmp + OrdBagExt())

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC560Proc บAutor  ณRafael Rodrigues    บ Data ณ  18/Set/03  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera็ใo de Lan็amentos no SRO                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Integracao RH                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC560Proc( dDataI, dDataF, cArq, cAliasSRC, cAliasSRO )

Local cQuery1
Local cQuery2
Local nTotal	:= 0
Local aTarefas  := ACTabelaSRX("59")
Local cAdicNot  := GetMV("MV_ADICNOT") // C๓digo do adicional noturno
Local nPos
Local cMatPrf
Local cCCusto
Local cVerba
Local cMes
Local nTotHoras
Local nTotValor
Local nTotNot
Local cDiaSem
Local dData
Local lSeek
Local cTrbNot
Local cTrbNotI	:= CriaTrab( nil, .F. )
Local aStru		:= {}
Local cTipoVerba
Local nQtdNot

Default cArq		:= ""
Default cAliasSRC	:= "SRC"
Default cAliasSRO	:= "SRO"

aAdd( aStru, {"RC_MAT"		, "C", TamSX3("RC_MAT")[1], 0} )
aAdd( aStru, {"RC_CC"		, "C", TamSX3("RC_CC")[1], 0} )
aAdd( aStru, {"RC_HORAS"	, "N", TamSX3("RC_HORAS")[1], TamSX3("RC_HORAS")[2]} )

cTrbNot := CriaTrab( aStru, .T. )
dbUseArea( .T., "DBFCDX", cTrbNot,"TRBNOT", .F., .F.)
IndRegua("TRBNOT",cTrbNotI,"RC_MAT+RC_CC")
TRBNOT->( dbClearIndex() )
TRBNOT->( dbSetIndex( cTrbNotI + OrdBagExt() ) )

//
// Totaliza aulas e faltas dos professores
//
cQuery1 := "Select "
cQuery1 +=     "JDN_MATPRF, "
cQuery1 +=     "JDN_CCUSTO, "
cQuery1 +=     "Sum(JDN_QTDREG) JDN_QTDREG, "
cQuery1 +=     "Sum(JDN_QTDNOT) JDN_QTDNOT, "
cQuery1 +=     "Sum(JDN_QTDFAL) JDN_QTDFAL  "
cQuery1 += "From "
cQuery1 += RetSQLName( "JDN" ) + " JDN " 
cQuery1 += "Where "
cQuery1 += "    JDN_FILIAL = '"+xFilial("JDN")+"' "
cQuery1 += "and JDN.D_E_L_E_T_ <> '*' "
cQuery1 += "and JDN_DATA Between '"+dtos(dDataI)+"' and '"+dtos(dDataF)+"' "
cQuery1 += "and JDN_STATUS <> '3' "
cQuery1 += "Group By JDN_MATPRF, JDN_CCUSTO "

cQuery1 := ChangeQuery( cQuery1 )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery1),"TRBJDN", .F., .T.)
TcSetField("TRBJDN","JDN_QTDREG","N",TamSx3("JDN_QTDREG")[1],TamSx3("JDN_QTDREG")[2])
TcSetField("TRBJDN","JDN_QTDNOT","N",TamSx3("JDN_QTDNOT")[1],TamSx3("JDN_QTDNOT")[2])
TcSetField("TRBJDN","JDN_QTDFAL","N",TamSx3("JDN_QTDFAL")[1],TamSx3("JDN_QTDFAL")[2])

//
// Totaliza eventos dos professores
//
cQuery2 := "Select "
cQuery2 +=     "JCJ_MATPRF, "
cQuery2 +=     "JCJ_CCUSTO, "
cQuery2 +=     "JCI_VERBA , "
cQuery2 +=     "JCJ_TIPO  , "
cQuery2 +=     "JCJ_DATAI , "
cQuery2 +=     "JCJ_DATAF , "
cQuery2 +=     "RV_TIPO   , "
cQuery2 +=     "JCJ_REG   , "
cQuery2 +=     "Sum(JCJ_HORAS) JCJ_HORAS, "
cQuery2 +=     "Sum(JCJ_VALOR) JCJ_VALOR  "
cQuery2 += "From "
cQuery2 += RetSQLName( "JCI" ) + " JCI, " 
cQuery2 += RetSQLName( "JCJ" ) + " JCJ, " 
cQuery2 += RetSQLName( "SRV" ) + " SRV  " 
cQuery2 += "Where "
cQuery2 += "    JCI_FILIAL    = '"+xFilial("JCI")+"' "
cQuery2 += "and JCJ_FILIAL    = '"+xFilial("JCJ")+"' "
cQuery2 += "and RV_FILIAL     = '"+xFilial("SRV")+"' "
cQuery2 += "and JCI.D_E_L_E_T_ <> '*' "
cQuery2 += "and JCJ.D_E_L_E_T_ <> '*' "
cQuery2 += "and SRV.D_E_L_E_T_ <> '*' "
cQuery2 += "and JCI_COD   = JCJ_COD "
cQuery2 += "and JCI_VERBA = RV_COD "
cQuery2 += "and not ( '"+dTos(dDataI)+"' > JCJ_DATAF or '"+dTos(dDataF)+"' < JCJ_DATAI ) "
cQuery2 += "Group By JCJ_MATPRF, JCJ_CCUSTO, JCI_VERBA, JCJ_TIPO, JCJ_DATAI, JCJ_DATAF, RV_TIPO, JCJ_REG "
cQuery2 += "Order By JCJ_MATPRF, JCJ_CCUSTO, JCI_VERBA, JCJ_TIPO, JCJ_DATAI, JCJ_DATAF "

cQuery2 := ChangeQuery( cQuery2 )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery2),"TRBJCJ", .F., .T.)
TcSetField("TRBJCJ","JCJ_HORAS" ,"N",TamSx3("JCJ_HORAS")[1],TamSx3("JCJ_HORAS")[2])
TcSetField("TRBJCJ","JCJ_VALOR" ,"N",TamSx3("JCJ_VALOR")[1],TamSx3("JCJ_VALOR")[2])
TcSetField("TRBJCJ","JCJ_DATAI" ,"D")
TcSetField("TRBJCJ","JCJ_DATAF" ,"D")

TRBJDN->( dbEval( {|| nTotal++ } ) )
TRBJCJ->( dbEval( {|| nTotal++ } ) )

ProcRegua( nTotal )

JDN->( dbSetOrder(1) )

TRBJCJ->( dbGoTop() )
TRBJDN->( dbGoTop() )

//
// Grava na folha a horas e faltas dos professores
//
while TRBJDN->( !eof() )
	IncProc("Totalizando aulas e faltas dos professores...")

	nPos := Ascan( aTarefas,{ |x| x[5] == ACNomeProf( TRBJDN->JDN_MATPRF, "RA_CODTIT" ) })

	if Empty( nPos )
		if !Empty( cArq )
			AcaLog( cArq, "Professor: "+Alltrim(TRBJDN->JDN_MATPRF)+", titula็ใo " + Alltrim(SRA->RA_CODTIT) + " nใo encontrada na folha!" )
		endif
		TRBJDN->( dbSkip() )
		Loop
	EndIf

	If !Empty( TRBJDN->JDN_QTDREG )
		RecLock( cAliasSRO ,.T.)
		( cAliasSRO )->RO_FILIAL	:= xFilial("SRO")
		( cAliasSRO )->RO_MAT		:= TRBJDN->JDN_MATPRF
		( cAliasSRO )->RO_CC		:= TRBJDN->JDN_CCUSTO
		( cAliasSRO )->RO_DATA		:= dDataI
		( cAliasSRO )->RO_DATAATE	:= dDataF
		( cAliasSRO )->RO_CODTAR	:= aTarefas[nPos][1]
		( cAliasSRO )->RO_VALOR		:= aTarefas[nPos][3]
		( cAliasSRO )->RO_QUANT		:= TRBJDN->JDN_QTDREG
		( cAliasSRO )->RO_VALTOT	:= ( TRBJDN->JDN_QTDREG * aTarefas[nPos][3] )
		( cAliasSRO )->RO_VERBA		:= aTarefas[nPos][4]
		( cAliasSRO )->( MsUnlock() )
	EndIf

	If !Empty( TRBJDN->JDN_QTDFAL )
		RecLock( cAliasSRO,.T.)
		( cAliasSRO )->RO_FILIAL	:= xFilial("SRO")
		( cAliasSRO )->RO_MAT		:= TRBJDN->JDN_MATPRF
		( cAliasSRO )->RO_CC		:= TRBJDN->JDN_CCUSTO
		( cAliasSRO )->RO_DATA		:= dDataI
		( cAliasSRO )->RO_DATAATE	:= dDataF
		( cAliasSRO )->RO_CODTAR	:= aTarefas[nPos][1]
		( cAliasSRO )->RO_VALOR		:= aTarefas[nPos][3]
		( cAliasSRO )->RO_QUANT		:= TRBJDN->JDN_QTDFAL
		( cAliasSRO )->RO_VALTOT	:= ( TRBJDN->JDN_QTDFAL * aTarefas[nPos][3] )
		( cAliasSRO )->RO_VERBA		:= aTarefas[nPos][6]
		( cAliasSRO )->( MsUnlock() )
	EndIf

	If !Empty( TRBJDN->JDN_QTDNOT )
	    RecLock("TRBNOT", .T.)
	    TRBNOT->RC_MAT		:= TRBJDN->JDN_MATPRF
	    TRBNOT->RC_CC		:= TRBJDN->JDN_CCUSTO
	    TRBNOT->RC_HORAS	:= TRBJDN->JDN_QTDNOT
	    TRBNOT->( msUnlock() )
	endif

	if cAliasSRO == "SRO"
		JDN->( dbSeek( xFilial("JDN")+TRBJDN->( JDN_MATPRF+JDN_CCUSTO+dtos( dDataI ) ), .T. ) )
		while JDN->( !eof() ) .and. JDN->( JDN_FILIAL+JDN_MATPRF+JDN_CCUSTO+dtos( JDN_DATA ) ) <= xFilial("JDN")+TRBJDN->( JDN_MATPRF+JDN_CCUSTO+dtos( dDataF ) )
			RecLock("JDN",.F.)
			JDN->JDN_STATUS := "2"	// Pr้via da Folha
			JDN->( msUnlock() )
			JDN->( dbSkip() )
		end
	endif
	
	TRBJDN->( dbSkip() )
end

TRBJDN->( dbCloseArea() )

JDJ->( dbSetOrder(1) )
TRBNOT->( dbSetOrder(1) )

//
// Grava na folha os eventos dos professores
//
while TRBJCJ->( !eof() )

	cMatPrf		:= TRBJCJ->JCJ_MATPRF
	cCCusto		:= TRBJCJ->JCJ_CCUSTO
	cVerba		:= TRBJCJ->JCI_VERBA
	cMes		:= TRBJCJ->JCJ_TIPO
	cTipoVerba	:= TRBJCJ->RV_TIPO
	nTotHoras	:= 0
	nTotValor	:= 0
	nQtdNot		:= 0
	
	// JCJ_MATPRF, JCJ_CCUSTO, JCI_VERBA, JCJ_TIPO, JCJ_DATAI, JCJ_DATAF
	while TRBJCJ->( !eof() ) .and. TRBJCJ->( JCJ_MATPRF+JCJ_CCUSTO+JCI_VERBA ) == cMatPrf+cCCusto+cVerba
		IncProc("Totalizando eventos dos professores...")

		if cMes == "2"
			nQtdTot := 0
			JDJ->( dbSeek( xFilial("JDJ")+TRBJCJ->JCJ_REG ) )
			while JDJ->( !eof() ) .and. JDJ->( JDJ_FILIAL+JDJ_REG ) == xFilial("JDJ")+TRBJCJ->JCJ_REG
				cDiaSem := JDJ->JDJ_DIASEM
				while JDJ->( !eof() ) .and. JDJ->( JDJ_FILIAL+JDJ_REG+JDJ_DIASEM ) == xFilial("JDJ")+TRBJCJ->JCJ_REG+cDiaSem
					dData := max( dDataI, TRBJCJ->JCJ_DATAI )
					while dData <= min( dDataF, TRBJCJ->JCJ_DATAF )
						if dow( dData ) == val( cDiaSem )
							nQtdTot += JDJ->( JDJ_PRE + JDJ_AULA1 + JDJ_AULA2 + JDJ_POS )
							if JDJ->JDJ_PERIOD == "3"
								nQtdNot += JDJ->( ( JDJ_AULA2 / 2 ) + JDJ_POS )
							endif
						endif
						dData++
					end
					JDJ->( dbSkip() )
				end
			end
		else
			if cTipoVerba == "H"
				nQtdTot := TRBJCJ->JCJ_HORAS
			else
				nQtdTot := TRBJCJ->JCJ_VALOR
			endif
		endif
		
		if cTipoVerba == "H"
			nTotHoras += nQtdTot
		else
			nTotValor += nQtdTot
		endif
		
		TRBJCJ->( dbSkip() )
	end

	if nTotValor+nTotHoras > 0
		RecLock( cAliasSRC, .T.)
		( cAliasSRC )->RC_FILIAL	:= xFilial("SRC")
		( cAliasSRC )->RC_MAT		:= cMatPrf
		( cAliasSRC )->RC_PD		:= cVerba
		( cAliasSRC )->RC_CC		:= cCCusto
		( cAliasSRC )->RC_SEMANA	:= "01"
		( cAliasSRC )->RC_SEQ		:= "1"
		( cAliasSRC )->RC_TIPO1		:= cTipoVerba
		( cAliasSRC )->RC_HORAS		:= nTotHoras
		( cAliasSRC )->RC_VALOR		:= nTotValor
		( cAliasSRC )->( msUnLock() )
	endif

	lSeek := TRBNOT->( dbSeek( cMatPrf+cCCusto ) )
	if nQtdNot > 0 .or. lSeek
		RecLock( cAliasSRC,.T.)
		( cAliasSRC )->RC_FILIAL	:= xFilial("SRC")
		( cAliasSRC )->RC_MAT		:= cMatPrf
		( cAliasSRC )->RC_PD		:= cAdicNot
		( cAliasSRC )->RC_CC		:= cCCusto
		( cAliasSRC )->RC_SEMANA	:= "01"
		( cAliasSRC )->RC_SEQ		:= "1"
		( cAliasSRC )->RC_TIPO1		:= "H"
		( cAliasSRC )->RC_HORAS		:= nTotNot + if( lSeek, TRBNOT->RC_HORAS, 0 )
		( cAliasSRC )->( MsUnLock() )
	endif
end

TRBJCJ->( dbCloseArea() )
TRBNOT->( dbCloseArea() )
FErase( cTrbNot + GetDBExtension() )
FErase( cTrbNotI + OrdBagExt() )

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AC560SXB บAutor  ณRafael Rodrigues    บ Data ณ  04/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Pesquisa SXB customizada para exibir o cadastro de funcio- บฑฑ
ฑฑบ          ณ narios sem as informacoes confidenciais                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC560SXB()
Local lRet		 := .F.
Local cNivelAnt	 := cNivel
Local lTabJH3	 := TCCanOpen(RetSqlName('JH3'))			// Valida Existencia da Tabela JH3 - Cad. de Professores
Local cParVisib	 := GetNewPar( "MV_ACVISIB", "222222" )  //Parametro que controla a regra da visibilidade
Local lVisib	 := if(Subs(cParVisib,1,1)=="1",.T.,.F.)	//Indica se a regra de visibilidade estah ligada (MV_ACVISIB)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe existir a tabela JH3 ou o Parametro de Visibilidade estiver ligado, utiliza a consulta padrao  normal, ณ
//ณsenao utilizara a customizada para exibir os funcionarios sem as informacoes confidenciais                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lTabJH3 .or. lVisib
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerificar pq na ConPad1 o tratamento de nํvel nใo estแ sendo obedecidoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lRet   := ConPad1(,,,"J09",,,.F.)
cNivel := cNivelAnt
	cNivel 	:= cNivelAnt
else
	lRet := AC560SXBC()
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA560Fil บAutor  ณRafael Rodrigues    บ Data ณ  12/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a string de filtro arroba para a consulta SXB dos     บฑฑ
ฑฑบ          ณprofessores.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณConsultas J09 e J2B                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC560Fil()
Local cRet		:= ""
Local cCampo	:= ""
Local cChave	:= ""
Local aMatPrf	:= {}
Local nInd		:= 0

cRet := "RA_SITFOLH IN ("+ACParseIn(" "+GetMV("MV_ACSITPR"),1)+")"

if !FunName()$"ACAA260/ACAA410" .and. !"JAJ_CODCOO"$ReadVar()
	cRet += " AND RA_CATFUNC IN ("+ACParseIn(GetMV("MV_ACCATPR"),1)+")"
endif
	
if FunName()$"ACAA590/ACAA760" .and. ( JCG->( FieldPos( "JCG_MATPRF" ) <> 0 ) .Or. JDB->( FieldPos( "JDB_MATPRF" ) <> 0 ) )
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Busca os professores que estao alocados para aula na disciplina ณ
	//ณ do curso, periodo letivo e turma do cabecalho do apontamento    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JBL->( dbSetOrder( 1 ) )
	
	if FunName() == "ACAA590"
		cChave := xFilial("JBL") + M->( JCG_CODCUR + JCG_PERLET + JCG_HABILI + JCG_TURMA + JCG_DISCIP )
		JBL->( dbSeek( cChave ) )
	elseif FunName() == "ACAA760"
		cChave := xFilial("JBL") + M->( JDB_CODCUR + JDB_PERLET + JDB_HABILI + JDB_TURMA + JDB_CODDIS )
		JBL->( dbSeek( cChave ) )
	endif	
	                                                                 
	while JBL->( !eof() .and. JBL_FILIAL + JBL_CODCUR + JBL_PERLET + JBL_HABILI + JBL_TURMA + JBL_CODDIS == cChave )
		for nInd := 1 to 8
			if nInd == 1
				cCampo := "JBL->JBL_MATPRF"
			else
				cCampo := "JBL->JBL_MATPR" + StrZero( nInd, 1 )
			endif
			
			if ! empty( &cCampo ) .And. aScan( aMatPrf, &cCampo ) == 0
				AAdd( aMatPrf, &cCampo )
		 	endif
		next nInd
		JBL->( dbSkip() )
	end
	     
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Filtra somente os professores da disciplina na tabela de funcionarios ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cRet += " AND RA_MAT IN ("

	for nInd := 1 to Len( aMatPrf )
		if nInd == 1
			cRet += "'"+aMatPrf[nInd]+"'"
		else
			cRet += ",'"+aMatPrf[nInd]+"'"
		endif
	next nInd
	cRet += ")"
endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ AC560VldPr บAutor  ณRafael Rodrigues    บ Data ณ  04/09/03 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Valida os professores e funcionarios.                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC560VldPr( cMatPrf )
Local aAreaSRA	:= SRA->( GetArea() )
Local lRet		:= .F.
Local lFunc		:= FunName()$"ACAA260/ACAA410"
Local cNome		:= if( lFunc, STR0020, STR0021 )	//"funcionแrio"###"professor"

Default cMatPrf := &( ReadVar() )

SRA->( dbSetOrder(1) )
if SRA->( !dbSeek( xFilial("SRA")+cMatPrf ) )
	Aviso( STR0022, Capital(cNome)+STR0023, { "Ok" } )	//"Problema"###" nใo encontrado!"
elseif ! SRA->RA_SITFOLH$" "+GetMV("MV_ACSITPR")
	Aviso( STR0022, STR0024+cNome+STR0025+lower(Tabela( "31", SRA->RA_SITFOLH ))+STR0026, { "Ok" } )	////"Problema"###"Este "###" encontra-se "###" e por isso nใo pode ser selecionado!"
elseif ! SRA->RA_CATFUNC$GetMV("MV_ACCATPR") .and. !lFunc
	Aviso( STR0022, STR0024+cNome+STR0027+lower(Tabela( "28", SRA->RA_CATFUNC ))+STR0026, { "Ok" } )	//"Problema"###"Este "###" ้ "###" e por isso nใo pode ser selecionado!"
else
	lRet := .T.
endif

SRA->( RestArea( aAreaSRA ) )
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AC560SXBCบAutor  ณRafael Rodrigues    บ Data ณ  04/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Pesquisa SXB customizada para exibir o cadastro de funcio- บฑฑ
ฑฑบ          ณ narios sem as informacoes confidenciais                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC560SXBC()
Local oDlg, oBtOk, oBtCancel, oOrder, oChave, oSelect
Local nOpc		 := 0
Local cOrder	 := STR0013	//"Matrํcula"
Local cChave	 := PadR( &( ReadVar() ), TamSX3("RA_NOME")[1] )
Local aOrders	 := {STR0013, STR0014, STR0015}	//"Matrํcula"###"Centro de Custo"###"Nome"
Local aCpoBrw	 := {}
Local cFilter	 := ""
Local cTitle	 := STR0016	//"Sele็ใo de Funcionแrio"
Local cCampo     := ""
Local cChavePesq := ""
Local aMatPrf    := {}
Local nInd       := 0
Local lUsaProf   := JCG->( FieldPos( "JCG_MATPRF" ) # 0 ) .or. JDB->( FieldPos( "JDB_MATPRF" ) # 0 )

cFilter := "RA_SITFOLH $ ' "+GetMV("MV_ACSITPR")+"'"

if ! FunName()$"ACAA260/ACAA410" .and. ! "JAJ_CODCOO"$ReadVar()
	cTitle  := STR0017	//"Sele็ใo de Professor"
	cFilter += " .and. RA_CATFUNC $ '"+GetMV("MV_ACCATPR")+"'"
endif

if FunName() $ "ACAA590/ACAA760" .And. lUsaProf
             
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Busca os professores que estao alocados para aula na disciplina ณ
	//ณ do curso, periodo letivo e turma do cabecalho do apontamento    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JBL->( dbSetOrder( 1 ) )
	
	if FunName() == "ACAA590"
	
		cChavePesq := xFilial("JBL") + M->( JCG_CODCUR + JCG_PERLET + JCG_HABILI + JCG_TURMA + JCG_DISCIP )
	
		JBL->( dbSeek( cChavePesq ) )
		
	elseif FunName() == "ACAA760"
	
		cChavePesq := xFilial("JBL") + M->( JDB_CODCUR + JDB_PERLET + JDB_HABILI + JDB_TURMA + JDB_CODDIS )
	
		JBL->( dbSeek( cChavePesq ) )
	
	endif	
	                                                                 
	do while JBL->( ! EoF() .And. JBL_FILIAL + JBL_CODCUR + JBL_PERLET + JBL_HABILI + JBL_TURMA + JBL_CODDIS == cChavePesq ) 
		    
		for nInd := 1 To 8
		             
			if nInd == 1
				cCampo := "JBL->JBL_MATPRF"
			else
				cCampo := "JBL->JBL_MATPR" + StrZero( nInd, 1 )
			endif	
			
			if ! empty( &cCampo ) .And. aScan( aMatPrf, &cCampo ) == 0
				AAdd( aMatPrf, &cCampo )
		 	endif
		 	
		next nInd
		                                                                                                
		JBL->( dbSkip() )
		
	enddo        
	     
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Filtra somente os professores da disciplina na tabela de funcionarios ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cFilter += " .and. RA_MAT $ '"      

	for nInd := 1 to Len( aMatPrf )
		if nInd == 1
			cFilter += aMatPrf[nInd]
		else
			cFilter += "/" + aMatPrf[nInd]
		endif
	next nInd

	cFilter += "'"

endif

SRA->( dbSetOrder(1) )
SRA->( msFilter( cFilter ) )
if Empty( Alltrim( cChave ) )
	SRA->( dbGoTop() )
else
	SRA->( dbSeek( xFilial("SRA")+cChave ) )
endif

SX3->( dbSetOrder(2) )
SX3->( dbSeek( "RA_MAT" ) )
aAdd( aCpoBrw, { RTrim( SX3->X3_CAMPO ),, X3Titulo(), Rtrim( SX3->X3_PICTURE ) } )
SX3->( dbSeek( "RA_CC" ) )
aAdd( aCpoBrw, { RTrim( SX3->X3_CAMPO ),, X3Titulo(), Rtrim( SX3->X3_PICTURE ) } )
SX3->( dbSeek( "RA_NOME" ) )
aAdd( aCpoBrw, { RTrim( SX3->X3_CAMPO ),, X3Titulo(), Rtrim( SX3->X3_PICTURE ) } )

define msDialog oDlg title cTitle from 000,000 to 300,400 pixel

oSelect := MsSelect():New("SRA",,,aCpoBrw,,,{ 003, 003, 117, 166 },,,oDlg)
oSelect:bAval := {|| nOpc := 1, oDlg:End() }
oSelect:oBrowse:Refresh()

@ 125,004 say STR0018 size 40,08 of oDlg pixel	//"Ordenar por:"
@ 125,042 combobox oOrder var cOrder items aOrders size 125,08 of oDlg pixel valid ( SRA->( dbSetOrder( oOrder:nAt ) ), oSelect:oBrowse:Refresh(), .T. )
@ 137,004 say STR0019 size 40,08 of oDlg pixel	//"Localizar:"
@ 137,042 get oChave var cChave size 125,08 of oDlg pixel valid ( SRA->( dbSeek( xFilial("SRA")+RTrim( cChave ), .T. ) ), oSelect:oBrowse:Refresh(), .T. )
define sbutton oBtOk     from 003,170 type 1 enable action ( nOpc := 1, oDlg:End() ) of oDlg pixel
define sbutton oBtCancel from 017,170 type 2 enable action ( nOpc := 0, oDlg:End() ) of oDlg pixel

activate msDialog oDlg centered

if nOpc == 1
	cChave := SRA->RA_MAT
endif

SRA->( msFilter( "" ) )
SRA->( dbSetOrder(1) )
SRA->( dbSeek( xFilial("SRA")+cChave ) )

Return nOpc == 1

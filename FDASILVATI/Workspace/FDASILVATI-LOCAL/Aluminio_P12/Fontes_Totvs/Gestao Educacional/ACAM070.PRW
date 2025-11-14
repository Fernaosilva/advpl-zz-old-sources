#include "TbiConn.ch" 
#include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAM070   บAutor  ณRodrigo Fazan       บ Data ณ 15/Set/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera cursos de pool a partir de grades de aulas com         บฑฑ
ฑฑบ          ณrepeticoes                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAM070()
Local cFileName := "ACAM070"
Local lPerg		:= .F.
Local cQuery 	:= ""
Local aSays		:= {}
Local aButtons	:= {}
Local nOpc		:= 0

Private cArqLog

cArqLog := __RelDir+cFileName+".##r"

AjustaSX()// ajusta o SX1
CriaJHL()// cria a tabela JHL campos e indices

aAdd(aSays, " Este programa irแ gerar ou atualizar cursos de pool agrupando " )
aAdd(aSays, " aulas oferecidas para diferentes cursos regulares. " )

aAdd(aButtons, { 5, .T., { || lPerg := Pergunte("ACM070",.T.) }})
aAdd(aButtons, { 1, .T., { || nOpc := if( lPerg .or. Pergunte("ACM070",.T.), 1, 2 ), if( nOpc == 1, FechaBatch(), nil ) }})
aAdd(aButtons, { 2, .T., { || FechaBatch() }})

FormBatch("Cria็ใo de pool de disciplinas", aSays, aButtons)

if nOpc == 1
	Processa( {|| ACM070Run() } )
endif

if File( cArqLog )
	if Aviso( "Processo concluido!", "Deseja visualizar o arquivo de log?", {"Sim","Nao"} ) == 1
		OurSpool( cFileName )
	endif
endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACM070Run บAutor  ณRodrigo Fazan       บ Data ณ  09/15/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACM070Run()
Local nCont		:= 0
Local lMSSQL	:= "MSSQL"$Upper(TCGetDB())
Local lMySQL	:= "MYSQL"$Upper(TCGetDB())
Local cChave	:= ""
Local cChaveTur	:= ""
Local cDescCur  := ""
Local aTmpTur	:= {}
Local aTurmas	:= {}
Local aAulas	:= {}
Local aDadosJAS := {}
Local nCampo    := 0
Local nRecJAH	:= 0
Local nCargaHor := 0

if File( cArqLog )
	FErase( cArqLog )
endif

AcaLog( cArqLog,dtoc(Date())+" "+Time()+" - Iniciado a anแlise" )

cQuery	:= "select JAF_AREA  , JAH_TURNO , JAH_UNIDAD, JBL_CODDIS, JBL_DIASEM, JBL_DATA1, JBL_DATA2, "
cQuery	+= "       JBL_HORA1 , JBL_HORA2 , JBL_MATPRF, JBL_MATPR2, JBL_MATPR3, JBL_MATPR4, "
cQuery	+= "       JBL_MATPR5, JBL_MATPR6, JBL_MATPR7, JBL_MATPR8, JBL_CODLOC, JBL_CODPRE, JBL_ANDAR, JBL_CODSAL, "
cQuery	+= "       Min(JAR_DATA1) JAR_DATA1, Max(JAR_DATA2) JAR_DATA2, Min(JBL_CODHOR) JBL_CODHOR, Min(JBL_REMUNE) JBL_REMUNE, Min( JAR_CALACA ) JAR_CALACA "
cQuery	+= " from "+RetSQLName("JAF")+" JAF,"+RetSQLName("JAH")+" JAH,"+RetSqlName("JAR")+" JAR,"+RetSqlName("JBL")+" JBL "
cQuery	+= " where JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery	+= "   and JAF_FILIAL = '"+xFilial("JAF")+"' "
cQuery	+= "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery	+= "   and JBL_FILIAL = '"+xFilial("JBL")+"' "
cQuery	+= "   and JAF.D_E_L_E_T_=' ' "
cQuery	+= "   and JAH.D_E_L_E_T_=' ' "
cQuery	+= "   and JAR.D_E_L_E_T_=' ' "
cQuery	+= "   and JBL.D_E_L_E_T_=' ' "
cQuery	+= "   and JAF_COD    = JAH_CURSO "
cQuery	+= "   and JAF_VERSAO = JAH_VERSAO "
cQuery	+= "   and JAH_CODIGO = JAR_CODCUR "
cQuery	+= "   and JAR_CODCUR = JBL_CODCUR "
cQuery	+= "   and JAR_PERLET = JBL_PERLET "
cQuery	+= "   and JAR_HABILI = JBL_HABILI "
cQuery	+= "   and JAH_TIPO   <> '006' "
cQuery	+= "   and JAR_ANOLET = '"+mv_par01+"' "
cQuery	+= "   and JAR_PERIOD = '"+mv_par02+"' "
cQuery	+= "   and JAF_AREA   between '"+mv_par03+"' and '"+mv_par04+"' "
cQuery	+= "   and JAH_CURSO  between '"+mv_par05+"' and '"+mv_par06+"' "
cQuery	+= "group by JAF_AREA  , JAH_TURNO , JAH_UNIDAD, JBL_CODDIS, JBL_DIASEM, JBL_DATA1, JBL_DATA2, "
cQuery	+= "         JBL_HORA1 , JBL_HORA2 , JBL_MATPRF, JBL_MATPR2, JBL_MATPR3, JBL_MATPR4, "
cQuery	+= "         JBL_MATPR5, JBL_MATPR6, JBL_MATPR7, JBL_MATPR8, JBL_CODLOC, JBL_CODPRE, JBL_ANDAR, JBL_CODSAL "
if lMSSQL
	cQuery	+= "having Count( distinct JBL_CODCUR + JBL_PERLET + JBL_HABILI + JBL_TURMA ) >= "+Str(Max(mv_par07,2))+" "
elseif lMySQL
	cQuery	+= "having Count( distinct Concat( JBL_CODCUR, JBL_PERLET, JBL_HABILI, JBL_TURMA ) ) >= "+Str(Max(mv_par07,2))+" "
else
	cQuery	+= "having Count( distinct JBL_CODCUR || JBL_PERLET || JBL_HABILI || JBL_TURMA ) >= "+Str(Max(mv_par07,2))+" "
endif
cQuery	+= "order by JAF_AREA, JAH_TURNO, JAH_UNIDAD, JBL_CODDIS, JBL_DIASEM, JBL_DATA1, JBL_DATA2, JBL_HORA1, JBL_HORA2 "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)

TCSetField("QRY","JBL_DATA1","D")
TCSetField("QRY","JBL_DATA2","D")
TCSetField("QRY","JAR_DATA1","D")
TCSetField("QRY","JAR_DATA2","D")

QRY->( dbEval( {|| nCont++ } ) )
QRY->( dbGoTop() )

ProcRegua( nCont )

//	CriaJHL() // Cria a tabela (JHL)

while QRY->( !eof() )
	cCurso := ""
	
	cQuery := "select JAF_COD from "+RetSQLName("JAF")+" JAF "
	cQuery += " where JAF_FILIAL = '"+xFilial("JAF")+"' "
	cQuery += "   and JAF_DESC   like 'Pool%' "
	cQuery += "   and JAF_AREA   = '"+QRY->JAF_AREA+"' "
	cQuery += "   and D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYJAF", .F., .T.)
	
	if QRYJAF->( !eof() )
		cCurso := QRYJAF->JAF_COD
	endif
	QRYJAF->( dbCloseArea() )
	dbSelectArea("JA2")
	
	if Empty( cCurso )
		
		cCurso   := GetSXENum("JAF","JAF_COD")
		
		RecLock("JAF",.T.)
		JAF->JAF_FILIAL := xFilial("JAF")
		JAF->JAF_COD    := cCurso
		JAF->JAF_VERSAO := "001"
		JAF->JAF_DESC   := "Pool "+Capital(Alltrim(Posicione("JAG",1,xFilial("JAG")+QRY->JAF_AREA,"JAG_DESC")))
		JAF->JAF_AREA   := QRY->JAF_AREA
		JAF->JAF_DESMEC := JAF->JAF_DESC
		JAF->JAF_ATIVO  := "1"
		JAF->JAF_TIPHOR := "1"
		JAF->JAF_PROVAO := "2"
		JAF->JAF_REGIME := "002"
		JAF->JAF_CRIAVA := "1"
		JAF->( MsUnlock() )
		
		ConfirmSX8()

		RecLock("JAW",.T.)
		JAW->JAW_FILIAL	:= xFilial("JAW")
		JAW->JAW_CURSO	:= JAF->JAF_COD
		JAW->JAW_VERSAO	:= JAF->JAF_VERSAO
		JAW->JAW_ITEM	:= StrZero( 1, TamSX3("JAW_ITEM")[1] )
		JAW->JAW_PERLET	:= StrZero( 1, TamSX3("JAW_ITEM")[1] )
		JAW->JAW_DPERLE	:= "Perํodo ฺnico"
		JAW->JAW_DESCRI	:= "Perํodo ฺnico"
		JAW->( msUnlock() )
		
		AcaLog( cArqLog,dtoc(Date())+" "+Time()+" Incluido o curso " + JAF->JAF_COD + " - " + JAF->JAF_DESC)
	else
		JAF->( dbSetOrder(1) )
		JAF->( dbSeek( xFilial("JAF")+cCurso ) )
	endif
	
	cChave := QRY->( JAF_AREA+JAH_TURNO+JAH_UNIDAD )
	while QRY->( !eof() .and. QRY->( JAF_AREA+JAH_TURNO+JAH_UNIDAD ) == cChave )
	
		IncProc( )
		
	    cCodCur := ""
			
		cQuery := "select JAH_CODIGO from "
		cQuery += RetSQLName("JAH")+" JAH, "
		cQuery += RetSQLName("JAR")+" JAR "
		cQuery += " where JAH_FILIAL = '"+xFilial("JAH")+"' "
		cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "   and JAH_CURSO  = '"+JAF->JAF_COD+"' "
		cQuery += "   and JAH_VERSAO = '"+JAF->JAF_VERSAO+"' "
		cQuery += "   and JAH_UNIDAD = '"+QRY->JAH_UNIDAD+"' "
		cQuery += "   and JAH_TURNO  = '"+QRY->JAH_TURNO+"' "
		cQuery += "   and JAR_ANOLET = '"+mv_par01+"' "
		cQuery += "   and JAR_PERIOD = '"+mv_par02+"' "
		cQuery += "   and JAH_CODIGO = JAR_CODCUR "
		cQuery += "   and JAH.D_E_L_E_T_ = ' ' "
		cQuery += "   and JAR.D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYJAH", .F., .T.)

		if QRYJAH->( !eof() )
			cCodCur := QRYJAH->JAH_CODIGO
		endif
		QRYJAH->( dbCloseArea() )
		dbSelectArea("JA2")
		
		if Empty( cCodCur )
			
			cCodCur := GetSXENum( "JAH", "JAH_CODIGO" )
			
			RecLock("JAH",.T.)
			JAH->JAH_FILIAL := xFilial("JAH")
			JAH->JAH_CURSO  := JAF->JAF_COD
			JAH->JAH_VERSAO := JAF->JAF_VERSAO
			JAH->JAH_CODIGO := cCodCur
			JAH->JAH_DESC   := Alltrim( JAF->JAF_DESC ) + " " + Capital( Alltrim( Posicione("JA3",1,xFilial("JA3")+QRY->JAH_UNIDAD,"JA3_DESLOC") ) ) + " " + Capital( Alltrim( Tabela("F5", QRY->JAH_TURNO, .F.) ) ) + " " + mv_par01 + "/" + mv_par02
			JAH->JAH_CARGA  := 0
			JAH->JAH_TURNO  := QRY->JAH_TURNO
			JAH->JAH_AMG_   := "2"
			JAH->JAH_TIPO   := "006" // curso Pool
			JAH->JAH_STATUS := "1"
			JAH->JAH_GRUPO  := "001"
			JAH->JAH_UNIDAD := QRY->JAH_UNIDAD
			JAH->JAH_VALOR  := "2"
			JAH->JAH_PRCSEL := "2"
			JAH->JAH_MATSEQ := "2"
			JAH->JAH_CCOMIT := "1"
			JAH->JAH_HABOBR := "2"
			JAH->( MsUnlock() )
			
			ConfirmSX8()
			
			RecLock("JAR",.T.)
			JAR->JAR_FILIAL := xFilial("JAR")
			JAR->JAR_CODCUR := JAH->JAH_CODIGO
			JAR->JAR_PERLET := "01"
			JAR->JAR_DPERLE := "Perํodo ฺnico"
			JAR->JAR_DATA1  := QRY->JAR_DATA1
			JAR->JAR_DATA2  := QRY->JAR_DATA2
			JAR->JAR_ANOLET := mv_par01
			JAR->JAR_PERIOD := mv_par02
			JAR->JAR_ALTGRA := "1"
			JAR->JAR_DTMAT1 := QRY->JAR_DATA1 - 30
			JAR->JAR_DTMAT2 := QRY->JAR_DATA2
			JAR->JAR_MEDAPR := 7
			JAR->JAR_EXAME  := "1"
			JAR->JAR_MEDEXA := 5
			JAR->JAR_DEPREP := "1"
			JAR->JAR_AULA1  := "1"
			JAR->JAR_AULA2  := "1"
			JAR->JAR_AULA3  := "1"
			JAR->JAR_AULA4  := "1"
			JAR->JAR_AULA5  := "1"
			JAR->JAR_AULA6  := "1"
			JAR->JAR_AULA7  := "1"
			JAR->JAR_QTDVAG := Val( Repl( "9", TamSX3("JAR_QTDVAG")[1] ) )
			JAR->JAR_QTDLIV := JAR->JAR_QTDVAG
			JAR->JAR_CALACA := QRY->JAR_CALACA
			JAR->JAR_PERPRE := "1"
			JAR->JAR_APFALT := "1"
			JAR->JAR_FALTAS := "1"
			JAR->JAR_CRIAVA := "1"
			JAR->JAR_COBMAT := "1"
			JAR->( msUnlock() )
            
			AjustaJAS( JAH->JAH_CODIGO, JAH->JAH_CURSO, JAH->JAH_VERSAO )
			
			AcaLog( cArqLog,dtoc(Date())+" "+Time()+" Incluido o curso vigente " + JAH->JAH_CODIGO+" - "+Alltrim( JAH->JAH_DESC ))
		else
			JAH->( dbSetOrder(1) )
			JAH->( dbSeek( xFilial("JAH")+cCodCur ) )
		endif
		
		aTmpTur := GetTurmas()
		cChaveTur := ""
		aEval( aTmpTur, {|x| cChaveTur += x[1]+x[2]+x[3]+x[4] })
		
		nPos := aScan( aTurmas, {|x| x[1] == cChaveTur } )
		if nPos == 0
			aAdd( aTurmas, { cChaveTur, aClone( aTmpTur ) } )
			nPos := Len( aTurmas )
		endif
		QRY->( aAdd( aAulas, { 0, nPos, JBL_CODDIS, JBL_DIASEM, JBL_CODHOR, JBL_HORA1, JBL_HORA2, JBL_MATPRF, JBL_MATPR2, JBL_MATPR3, JBL_MATPR4, JBL_MATPR5, JBL_MATPR6, JBL_MATPR7, JBL_MATPR8, JBL_CODLOC, JBL_CODPRE, JBL_ANDAR, JBL_CODSAL, JBL_REMUNE, JBL_DATA1, JBL_DATA2 } ) )
		QRY->( dbSkip() )
	end
	
	// aqui o curso vigente ja esta criado... vamos criar as turmas
	if !Empty( aAulas )
		aAulas	:= aSort( aAulas,,,{|x,y| x[3]+Str(x[2]) < y[3]+Str(y[2]) } )
		nInd	:= 1
		while nInd <= len( aAulas )
			cDiscip	:= aAulas[nInd,3]
			nTurma	:= 1
			while nInd <= len( aAulas ) .and. aAulas[nInd,3] == cDiscip
				cChave	:= aAulas[nInd,2]
				while nInd <= len( aAulas ) .and. aAulas[nInd,3] == cDiscip .and. aAulas[nInd,2] == cChave
					aAulas[nInd,1] := nTurma
					nInd++
				end
				nTurma++
			end
		end
		
		JBO->( dbSetOrder(1) )
		
		aAulas	:= aSort( aAulas,,, {|x,y| str(x[1])+x[4]+x[6] < str(y[1])+y[4]+y[6] } )
		nInd := 1
		while nInd <= len( aAulas )
			cPerLet	:= StrZero( 1, TamSX3("JBO_PERLET")[1] )
			cHabili	:= Space( TamSX3("JBO_HABILI")[1] )
			cTurma	:= StrZero( aAulas[nInd,1], TamSX3("JBO_TURMA")[1] )
			
			if JBO->( !dbSeek( xFilial("JBO")+JAH->JAH_CODIGO+cPerLet+cHabili+cTurma ) )
				RecLock("JBO",.T.)
				JBO->JBO_FILIAL := xFilial("JBO")
				JBO->JBO_CODCUR := JAH->JAH_CODIGO
				JBO->JBO_PERLET := cPerlet
				JBO->JBO_HABILI := cHabili
				JBO->JBO_TURMA  := cTurma
				JBO->JBO_CODLOC := aAulas[nInd,5]
				JBO->JBO_CODPRE := aAulas[nInd,17]
				JBO->JBO_ANDAR  := aAulas[nInd,18]
				JBO->JBO_CODSAL := aAulas[nInd,19]
				JBO->JBO_LUGAR  := Posicione("JA5",1,xFilial("JA5")+aAulas[nInd,5]+aAulas[nInd,17]+aAulas[nInd,18]+aAulas[nInd,19], "JA5_LUGAR")
				JBO->( msUnlock() )
				
				AcaLog( cArqLog,dtoc(Date())+" "+Time()+" Turma "+JBO->JBO_TURMA+" incluida para o curso vigente "+JAH->JAH_CODIGO)
			endif
			
			// Adicionar a disciplina no curso padrao caso nao exista
			JAY->( dbSetOrder(3))
			if JAY->( !dbSeek(xFilial("JAY")+aAulas[nInd,3]+JAH->JAH_CURSO+JAH->JAH_VERSAO) )
				RecLock("JAY",.T.)
				JAY->JAY_FILIAL := xFilial("JAY")
				JAY->JAY_CURSO  := JAH->JAH_CURSO
				JAY->JAY_VERSAO := JAH->JAH_VERSAO
				JAY->JAY_ITEM   := GetJAYItem( JAH->JAH_CURSO, JAH->JAH_VERSAO, cPerLet )
				JAY->JAY_PERLET := cPerLet
				JAY->JAY_HABILI := cHabili
				JAY->JAY_CODDIS := aAulas[nInd,3]
				JAY->JAY_CARGA  := Posicione("JAE",1,xFilial("JAE")+aAulas[nInd,3], "JAE_CARGA")
				JAY->JAY_TIPO	:= "2" // OPTATIVA
				JAY->JAY_FRQMIN := 75
				JAY->JAY_CONSDP := "1"
				JAY->JAY_STATUS := "2"
				JAY->JAY_ITEJAW := JAW->JAW_ITEM
				JAY->( msUnlock() )       //JAY->JAY_TIPGRD	:= "2" // OPTATIVA
				
				AcaLog( cArqLog,dtoc(Date())+" "+Time()+" Discilina "+JAY->JAY_CODDIS+" incluida no curriculo do curso "+JAF->JAF_COD )
			endif
			
			nTurma := aAulas[nInd,2]
			aDadosJAS := GetJASDado( aAulas[nInd,3], aTurmas[nTurma,2,1,1], aTurmas[nTurma,2,1,2], aTurmas[nTurma,2,1,3] )
			
			JAS->( dbSetOrder(2) )

			nRecJAH := JAH->( Recno() )
			
			JAH->( dbSetOrder(4) )
			JAH->( dbSeek(xFilial("JAH")+JAY->JAY_CURSO+JAY->JAY_VERSAO) )
			while JAH->( JAH_CURSO+JAH_VERSAO = JAY->JAY_CURSO+JAY->JAY_VERSAO )
				// adiciona a disciplina em todos os cursos vigentes do curso padrao
				
				if JAS->( !dbSeek( xFilial("JAS")+JAH->JAH_CODIGO+cPerLet+cHabili+aAulas[nInd,3] ) )
					RecLock("JAS", .T.)
					for nCampo := 1 to len( aDadosJAS )
						JAS->( FieldPut( nCampo, aDadosJAS[nCampo] ) )
					next nCampo
					JAS->JAS_CODCUR := JAH->JAH_CODIGO
					JAS->JAS_PERLET := cPerLet
					JAS->JAS_HABILI := cHabili
					JAS->JAS_ITEM	:= GetJASItem( JAH->JAH_CODIGO, cPerLet, cHabili )
					JAS->( msUnlock() )

					AcaLog( cArqLog,dtoc(Date())+" "+Time()+" Discilina "+JAS->JAS_CODDIS+" incluida no curso vigente "+JAH->JAH_CODIGO )
				endif
				
				JAH->( dbSkip() )
			end
			
			JAH->( dbGoTo( nRecJAH ) )
			
			// com certeza a JBO esta posicionada
			if JBK->( !dbSeek( xFilial("JBK")+JAH->JAH_CODIGO+cPerLet+cHabili+cTurma ) )
				RecLock( "JBK", .T. )
				JBK->JBK_FILIAL := xFilial("JBK")
				JBK->JBK_CODCUR := JAH->JAH_CODIGO
				JBK->JBK_PERLET := cPerlet
				JBK->JBK_HABILI := cHabili
				JBK->JBK_TURMA  := cTurma
				JBK->JBK_ATIVO  := "1"
				JBK->( msUnlock() )

				AcaLog( cArqLog,dtoc(Date())+" "+Time()+" Grade de aulas incluida para o curso vigente "+JAH->JAH_CODIGO+" turma "+cTurma )
			endif
			
			JBL->( dbSetOrder(7) )	// JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+JBL_DIASEM+JBL_CODHOR+JBL_HORA1+JBL_HORA2
			if JBL->( !dbSeek( xFilial("JBL")+JAH->JAH_CODIGO+cPerLet+cHabili+cTurma+aAulas[nInd,3]+aAulas[nInd,16]+aAulas[nInd,17]+aAulas[nInd,18]+aAulas[nInd,19]+aAulas[nInd,4]+aAulas[nInd,5]+aAulas[nInd,6]+aAulas[nInd,7] ) )
				RecLock("JBL",.T.)
				JBL->JBL_FILIAL := xFilial("JBL")
				JBL->JBL_CODCUR := JAH->JAH_CODIGO
				JBL->JBL_PERLET := cPerLet
				JBL->JBL_HABILI := cHabili
				JBL->JBL_TURMA  := cTurma
				JBL->JBL_CODDIS := aAulas[nInd,3]
				JBL->JBL_DIASEM := aAulas[nInd,4]
				JBL->JBL_ITEM   := GetJBLItem( JAH->JAH_CODIGO, cPerLet, cHabili, cTurma, aAulas[nInd,4] )
				JBL->JBL_CODHOR := aAulas[nInd,5]
				JBL->JBL_HORA1  := aAulas[nInd,6]
				JBL->JBL_HORA2  := aAulas[nInd,7]
				JBL->JBL_DATA1  := aAulas[nInd,21]
				JBL->JBL_DATA2  := aAulas[nInd,22]
				JBL->JBL_CODLOC := aAulas[nInd,16]
				JBL->JBL_CODPRE := aAulas[nInd,17]
				JBL->JBL_ANDAR  := aAulas[nInd,18]
				JBL->JBL_CODSAL := aAulas[nInd,19]
				JBL->JBL_MATPRF := aAulas[nInd,8]
				JBL->JBL_MATPR2 := aAulas[nInd,9]
				JBL->JBL_MATPR3 := aAulas[nInd,10]
				JBL->JBL_MATPR4 := aAulas[nInd,11]
				JBL->JBL_MATPR5 := aAulas[nInd,12]
				JBL->JBL_MATPR6 := aAulas[nInd,13]
				JBL->JBL_MATPR7 := aAulas[nInd,14]
				JBL->JBL_MATPR8 := aAulas[nInd,15]
				JBL->( msUnlock() )

				AcaLog( cArqLog,dtoc(Date())+" "+Time()+" Aula incluida para o curso vigente "+JAH->JAH_CODIGO+" turma "+cTurma+" dia da semana "+JBL->JBL_DIASEM+" disciplina "+JBL->JBL_CODDIS )
			endif
			
			for nCont := 1 to len( aTurmas[nTurma,2] )
				JHL->( dbSetOrder(1) )
				if JHL->( !dbSeek(xFilial("JHL")+aTurmas[nTurma,2,nCont,1]+aTurmas[nTurma,2,nCont,2]+aTurmas[nTurma,2,nCont,3]+aTurmas[nTurma,2,nCont,4]+JAH->JAH_CODIGO+cPerLet+cHabili+cTurma ) )
					Reclock("JHL",.T.)
					JHL->JHL_FILIAL := xFilial("JHL")
					JHL->JHL_CODCUR	:= aTurmas[nTurma,2,nCont,1] // Curso vigente original
					JHL->JHL_PERLET	:= aTurmas[nTurma,2,nCont,2] // Periodo letivo original
					JHL->JHL_HABILI	:= aTurmas[nTurma,2,nCont,3] // Habilitacao original
					JHL->JHL_TURMA	:= aTurmas[nTurma,2,nCont,4] // Turma original
					JHL->JHL_OUTCUR	:= JAH->JAH_CODIGO   // Curso vigente do pool
					JHL->JHL_OUTPER	:= cPerlet			 // Periodo letivo do pool
					JHL->JHL_OUTHAB	:= cHabili   		 // Habilitacao do pool
					JHL->JHL_OUTTUR	:= cTurma    		 // Turma do pool
					JHL->( msUnlock() )
 
					AcaLog( cArqLog,dtoc(Date())+" "+Time()+" Relacionamento turma x pool registrado com sucesso para o curso vigente "+JHL->JHL_CODCUR+" periodo letivo "+JHL->JHL_PERLET+" habilitacao "+JHL->JHL_HABILI+" turma "+JHL->JHL_TURMA )
				endif
				
				// atualiza็ใo da JC7
				cQuery := " select r_e_c_n_o_ rec from "+RetSQLName("JC7")
				cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
				cQuery += "   and JC7_CODCUR = '"+aTurmas[nTurma,2,nCont,1]+"' "
				cQuery += "   and JC7_PERLET = '"+aTurmas[nTurma,2,nCont,2]+"' "
				cQuery += "   and JC7_HABILI = '"+aTurmas[nTurma,2,nCont,3]+"' "
				cQuery += "   and JC7_TURMA  = '"+aTurmas[nTurma,2,nCont,4]+"' "
				cQuery += "   and JC7_DISCIP = '"+JBL->JBL_CODDIS+"' "
				cQuery += "   and JC7_DIASEM = '"+JBL->JBL_DIASEM+"' "
				cQuery += "   and JC7_CODHOR = '"+JBL->JBL_CODHOR+"' "
				cQuery += "   and JC7_HORA1  = '"+JBL->JBL_HORA1+"' "
				cQuery += "   and JC7_HORA2  = '"+JBL->JBL_HORA2+"' "
				cQuery += "   and JC7_CODLOC = '"+JBL->JBL_CODLOC+"' "
				cQuery += "   and JC7_CODPRE = '"+JBL->JBL_CODPRE+"' "
				cQuery += "   and JC7_ANDAR  = '"+JBL->JBL_ANDAR+"' "
				cQuery += "   and JC7_CODSAL = '"+JBL->JBL_CODSAL+"' "
				cQuery += "   and JC7_CODPRF = '"+JBL->JBL_MATPRF+"' "
				cQuery += "   and JC7_CODPR2 = '"+JBL->JBL_MATPR2+"' "
				cQuery += "   and JC7_CODPR3 = '"+JBL->JBL_MATPR3+"' "
				cQuery += "   and JC7_CODPR4 = '"+JBL->JBL_MATPR4+"' "
				cQuery += "   and JC7_CODPR5 = '"+JBL->JBL_MATPR5+"' "
				cQuery += "   and JC7_CODPR6 = '"+JBL->JBL_MATPR6+"' "
				cQuery += "   and JC7_CODPR7 = '"+JBL->JBL_MATPR7+"' "
				cQuery += "   and JC7_CODPR8 = '"+JBL->JBL_MATPR8+"' "
				cQuery += "   and JC7_OUTCUR = ' ' "
				cQuery += "   and D_E_L_E_T_ = ' ' "
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYJC7", .F., .T.)
				
				while QRYJC7->( !eof() )
					JC7->( dbGoTo( QRYJC7->REC ) )
					RecLock("JC7",.F.)
					JC7->JC7_OUTCUR	:= JBL->JBL_CODCUR
					JC7->JC7_OUTPER	:= JBL->JBL_PERLET
					JC7->JC7_OUTHAB	:= JBL->JBL_HABILI
					JC7->JC7_OUTTUR	:= JBL->JBL_TURMA
					JC7->( msUnlock() )
					
					QRYJC7->( dbSkip() )
				end
				QRYJC7->( dbCloseArea() )
				
				AcaLog( cArqLog,dtoc(Date())+" "+Time()+" Matriculas dos alunos redirecionadas para o pool com sucesso")
				
				cQuery:= " select r_e_c_n_o_ rec from "+RetSQLName("JBL")
				cQuery+= "  where JBL_FILIAL = '"+xFilial("JBL")+"' and D_E_L_E_T_ = ' ' "
				cQuery+= "    and JBL_CODCUR = '"+ aTurmas[nTurma,2,nCont,1]+"' "
				cQuery+= "    and JBL_PERLET = '"+ aTurmas[nTurma,2,nCont,2]+"' "
				cQuery+= "    and JBL_HABILI = '"+ aTurmas[nTurma,2,nCont,3]+"' "
				cQuery+= "    and JBL_TURMA  = '"+ aTurmas[nTurma,2,nCont,4]+"' "
				cQuery+= "    and JBL_CODDIS = '"+ aAulas[nInd,3]+"' "
				cQuery+= "    and JBL_DIASEM = '"+ aAulas[nInd,4]+"' "
				cQuery+= "    and JBL_CODHOR = '"+ aAulas[nInd,5]+"' "
				cQuery+= "    and JBL_HORA1  = '"+ aAulas[nInd,6]+"' "
				cQuery+= "    and JBL_HORA2  = '"+ aAulas[nInd,7]+"' "
				cQuery+= "    and JBL_DATA1  = '"+ dtos(aAulas[nInd,21])+"' "
				cQuery+= "    and JBL_DATA2  = '"+ dtos(aAulas[nInd,22])+"' "
				cQuery+= "    and JBL_CODLOC = '"+ aAulas[nInd,16]+"' "
				cQuery+= "    and JBL_CODPRE = '"+ aAulas[nInd,17]+"' "
				cQuery+= "    and JBL_ANDAR  = '"+ aAulas[nInd,18]+"' "
				cQuery+= "    and JBL_CODSAL = '"+ aAulas[nInd,19]+"' "
				cQuery+= "    and JBL_MATPRF = '"+ aAulas[nInd,8]+"' "
				cQuery+= "    and JBL_MATPR2 = '"+ aAulas[nInd,9]+"' "
				cQuery+= "    and JBL_MATPR3 = '"+ aAulas[nInd,10]+"' "
				cQuery+= "    and JBL_MATPR4 = '"+ aAulas[nInd,11]+"' "
				cQuery+= "    and JBL_MATPR5 = '"+ aAulas[nInd,12]+"' "
				cQuery+= "    and JBL_MATPR6 = '"+ aAulas[nInd,13]+"' "
				cQuery+= "    and JBL_MATPR7 = '"+ aAulas[nInd,14]+"' "
				cQuery+= "    and JBL_MATPR8 = '"+ aAulas[nInd,15]+"' "
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYJBL", .F., .T.)
				
				while QRYJBL->( !eof() )
					JBL->( dbGoTo( QRYJBL->REC ) )
					RecLock( "JBL", .F. )
					JBL->( dbDelete() )
					JBL->( msUnlock() )
					
					QRYJBL->( dbSkip() )
				end
				QRYJBL->( dbCloseArea() )
				dbSelectArea("JA2")
				
				AcaLog( cArqLog,dtoc(Date())+" "+Time()+" Grade de aulas anterior atualizada com sucesso")
				
			next nCont
			
			nInd++
		end
	endif
end

AcaLog( cArqLog,dtoc(Date())+" "+Time()+" - Processamento finalizado" )

QRY->( dbCloseArea() )
dbSelectArea("JA2")

CargaCurso() //atualiza a carga horaria dos cursos

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAM070   บAutor  ณMicrosiga           บ Data ณ  09/15/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetTurmas()
Local aDados := {}

cQuery	:= "select JBL_CODCUR, JBL_PERLET, JBL_HABILI, JBL_TURMA "
cQuery	+= "  from "+RetSQLName("JAF")+" JAF, "+RetSQLName("JAH")+" JAH,"+RetSQLName("JAR")+" JAR, "+RetSQLName("JBL")+" JBL "
cQuery	+= " where JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery	+= "   and JAF_FILIAL = '"+xFilial("JAF")+"' "
cQuery	+= "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery	+= "   and JBL_FILIAL = '"+xFilial("JBL")+"' "
cQuery	+= "   and JAF.D_E_L_E_T_=' ' "
cQuery	+= "   and JAH.D_E_L_E_T_=' ' "
cQuery	+= "   and JAR.D_E_L_E_T_=' ' "
cQuery	+= "   and JBL.D_E_L_E_T_=' ' "
cQuery	+= "   and JAF_COD    = JAH_CURSO "
cQuery	+= "   and JAF_VERSAO = JAH_VERSAO "
cQuery	+= "   and JAH_CODIGO = JAR_CODCUR "
cQuery	+= "   and JAR_CODCUR = JBL_CODCUR "
cQuery	+= "   and JAR_PERLET = JBL_PERLET "
cQuery	+= "   and JAR_HABILI = JBL_HABILI "
cQuery	+= "   and JAR_ANOLET = '"+mv_par01+"' "
cQuery	+= "   and JAR_PERIOD = '"+mv_par02+"' "
cQuery	+= "   and JAF_AREA   between '"+mv_par03+"' and '"+mv_par04+"' "
cQuery	+= "   and JAH_CURSO  between '"+mv_par05+"' and '"+mv_par06+"' "
cQuery	+= "   and JAH_TURNO  = '"+QRY->JAH_TURNO +"' "
cQuery	+= "   and JAH_UNIDAD = '"+QRY->JAH_UNIDAD+"' "
cQuery	+= "   and JBL_DIASEM = '"+QRY->JBL_DIASEM+"' "
cQuery	+= "   and JBL_HORA1  = '"+QRY->JBL_HORA1 +"' "
cQuery	+= "   and JBL_HORA2  = '"+QRY->JBL_HORA2 +"' "
cQuery	+= "   and JBL_CODDIS = '"+QRY->JBL_CODDIS+"' "
cQuery	+= "   and JBL_CODLOC = '"+QRY->JBL_CODLOC+"' "
cQuery	+= "   and JBL_CODPRE = '"+QRY->JBL_CODPRE+"' "
cQuery	+= "   and JBL_ANDAR  = '"+QRY->JBL_ANDAR +"' "
cQuery	+= "   and JBL_CODSAL = '"+QRY->JBL_CODSAL+"' "
cQuery	+= "   and JBL_MATPRF = '"+QRY->JBL_MATPRF+"' "
cQuery	+= "   and JBL_MATPR2 = '"+QRY->JBL_MATPR2+"' "
cQuery	+= "   and JBL_MATPR3 = '"+QRY->JBL_MATPR3+"' "
cQuery	+= "   and JBL_MATPR4 = '"+QRY->JBL_MATPR4+"' "
cQuery	+= "   and JBL_MATPR5 = '"+QRY->JBL_MATPR5+"' "
cQuery	+= "   and JBL_MATPR6 = '"+QRY->JBL_MATPR6+"' "
cQuery	+= "   and JBL_MATPR7 = '"+QRY->JBL_MATPR7+"' "
cQuery	+= "   and JBL_MATPR8 = '"+QRY->JBL_MATPR8+"' "
cQuery	+= "order by JBL_CODCUR, JBL_PERLET, JBL_HABILI, JBL_TURMA "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYJBL", .F., .T.)

while QRYJBL->( !eof() )
	QRYJBL->( aAdd( aDados, { JBL_CODCUR, JBL_PERLET, JBL_HABILI, JBL_TURMA } ) )
	QRYJBL->( dbSkip() )
end

QRYJBL->( dbCloseArea() )
dbSelectArea("JA2")

Return aDados

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAM070   บAutor  ณMicrosiga           บ Data ณ  09/15/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetJASDado( cCodDis, cCodCur, cPerLet, cHabili )
Local aDados := {}
Local nCampo

JAS->( dbSetOrder(2) )
JAS->( dbSeek( xFilial("JAS")+cCodCur+cPerLet+cHabili+cCodDis ) )
for nCampo := 1 to JAS->( FCount() )
	aAdd( aDados, JAS->( FieldGet( nCampo ) ) )
next nCampo

Return aDados

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAM070   บAutor  ณMicrosiga           บ Data ณ  09/15/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetJBLItem( cCodCur, cPerLet, cHabili, cTurma, cDiaSem )
Local cQuery:= ""
Local nItemJBL

cQuery := "Select Max( JBL_ITEM ) JBL_ITEM "
cQuery += "  From "+RetSQLName("JBL")+" JBL "
cQuery += " Where JBL_FILIAL = '"+xFilial("JBL")+"' "
cQuery += "   and JBL_CODCUR = '"+cCodCur+"' "
cQuery += "   and JBL_PERLET = '"+cPerLet+"' "
cQuery += "   and JBL_HABILI = '"+cHabili+"' "
cQuery += "   and JBL_TURMA  = '"+cTurma +"' "
cQuery += "   and JBL_DIASEM = '"+cDiaSem+"' "
cQuery += "   and D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJBL", .T., .T. )
if QRYJBL->( !eof() )
	nItemJBL := Val( QRYJBL->JBL_ITEM )+1
else
	nItemJBL := 1
endif
QRYJBL->( dbCloseArea() )
dbSelectArea("JA2")

Return StrZero( nItemJBL, TamSX3("JBL_ITEM")[1] )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAM070   บAutor  ณMicrosiga           บ Data ณ  09/15/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetJAYItem( cCurso, cVersao, cPerLet )
Local cQuery:= ""
Local nItemJAY

cQuery := "Select Max( JAY_ITEM ) JAY_ITEM "
cQuery += "  From "+RetSQLName("JAY")+" JAY "
cQuery += " Where JAY_FILIAL = '"+xFilial("JAY")+"' "
cQuery += "   and JAY_CURSO  = '"+cCurso+"' "
cQuery += "   and JAY_VERSAO = '"+cVersao+"' "
cQuery += "   and JAY_PERLET = '"+cPerLet+"' "
cQuery += "   and D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJAY", .T., .T. )
if QRYJAY->( !eof() )
	nItemJAY := Val( QRYJAY->JAY_ITEM )+1
else
	nItemJAY := 1
endif
QRYJAY->( dbCloseArea() )
dbSelectArea("JA2")

Return StrZero( nItemJAY, TamSX3("JAY_ITEM")[1] )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAM070   บAutor  ณMicrosiga           บ Data ณ  09/15/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetJASItem( cCodCur, cPerLet, cHabili)
Local cQuery:= ""
Local nItemJAS

cQuery := "Select Max( JAS_ITEM ) JAS_ITEM "
cQuery += "  From "+RetSQLName("JAS")+" JAS "
cQuery += " Where JAS_FILIAL = '"+xFilial("JAS")+"' "
cQuery += "   and JAS_CODCUR = '"+cCodCur+"' "
cQuery += "   and JAS_PERLET = '"+cPerLet+"' "
cQuery += "   and JAS_HABILI = '"+cHabili+"' "
cQuery += "   and D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJAS", .T., .T. )
if QRYJAS->( !eof() )
	nItemJAS := Val( QRYJAS->JAS_ITEM )+1
else
	nItemJAS := 1
endif
QRYJAS->( dbCloseArea() )
dbSelectArea("JA2")

Return StrZero( nItemJAS, TamSX3("JAS_ITEM")[1] )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSx  บAutor  ณMicrosiga           บ Data ณ  09/15/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSx()
Local cPerg  := "ACM070" // nome do grupo de perguntas
Local nCount := 0
Local aPerg  := {} 
Local nTam   := 0

//array com o conteudo dos campos para criar o SX1
aAdd(aPerg,{"01","Ano Letivo  ?","C",TamSX3("JAR_ANOLET")[1],0,"G","",0,"","","","","","","",""})
aAdd(aPerg,{"02","Perํodo Ano ?","C",TamSX3("JAR_PERIOD")[1],0,"G","",0,"","","","","","","",""})
aAdd(aPerg,{"03","Area de     ?","C",TamSX3("JAF_AREA")[1]  ,0,"G","",0,"","","","","","","JAG",""})
aAdd(aPerg,{"04","Area at้    ?","C",TamSX3("JAF_AREA")[1]  ,0,"G","",0,"","","","","","","JAG",""})
aAdd(aPerg,{"05","Curso de    ?","C",TamSX3("JAF_COD")[1]   ,0,"G","",0,"","","","","","","JAF",""})
aAdd(aPerg,{"06","Curso at้   ?","C",TamSX3("JAF_COD")[1]   ,0,"G","",0,"","","","","","","JAF",""})
aAdd(aPerg,{"07","Repet.Minima?","N",3                      ,0,"G","",0,"","","","","","","",""})

SX1-> ( DbSetOrder(1) )
nTam:=Len(SX1->X1_GRUPO)

nLen := Len( aPerg )

for nCount := 1 To nLen
	if SX1->( !dbSeek(padr(cPerg,nTam)+aPerg[nCount,1]) )
		RecLock("SX1",.T.)
		SX1->X1_GRUPO	:= cPerg
		SX1->X1_ORDEM	:= aPerg[nCount,1]
		SX1->X1_PERGUNT	:= aPerg[nCount,2]
		SX1->X1_PERSPA	:= aPerg[nCount,2]
		SX1->X1_PERENG	:= aPerg[nCount,2]
		SX1->X1_VARIAVL	:= "mv_ch" + if( Val(aPerg[nCount,1]) < 10, Str(Val(aPerg[nCount,1]),1), Lower(chr(55+Val(aPerg[nCount,1]))) )
		SX1->X1_TIPO	:= aPerg[nCount,3]
		SX1->X1_TAMANHO	:= aPerg[nCount,4]
		SX1->X1_DECIMAL	:= aPerg[nCount,5]
		SX1->X1_GSC		:= aPerg[nCount,6]
		SX1->X1_VALID	:= aPerg[nCount,7]
		SX1->X1_VAR01	:= "mv_par" + aPerg[nCount,1]
		SX1->X1_PRESEL  := aPerg[nCount,8]
		SX1->X1_CNT01	:= aPerg[nCount,9]
		SX1->X1_DEF01	:= aPerg[nCount,10]
		SX1->X1_DEF02	:= aPerg[nCount,11]
		SX1->X1_DEF03	:= aPerg[nCount,12]
		SX1->X1_DEF04	:= aPerg[nCount,13]
		SX1->X1_DEF05	:= aPerg[nCount,14]
		SX1->X1_F3		:= aPerg[nCount,15]
		SX1->X1_GRPSXG	:= aPerg[nCount,16]
		SX1->( msUnlock() )
	endif
next nCount

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaJHL   บAutor  ณMicrosiga           บ Data ณ  09/15/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaJHL()
Local cSufix  := ""
Local i 	  := 0
Local nCount  := 0
Local aCpoJHL := {}

cSufix := RetSQLName("JBK")

SX2->( dbSetOrder(1) )
if SX2->( !dbSeek("JHL") )
	RecLock("SX2",.T.)
	SX2->X2_CHAVE   := "JHL"
	SX2->X2_PATH    := ""
	SX2->X2_ARQUIVO := StrTran( cSufix, "JBK", "JHL" )
	SX2->X2_NOME    := "CURSOS POOL X CURSOS REGULARES "
	SX2->X2_NOMESPA := "CURSOS POOL X CURSOS REGULARES "
	SX2->X2_NOMEENG := "CURSOS POOL X CURSOS REGULARES "
	SX2->X2_ROTINA  := ""
	SX2->X2_MODO    := "C"
	SX2->X2_DELET   := 0
	SX2->X2_TTS     := ""
	SX2->X2_UNICO   := "JHL_FILIAL+JHL_CODCUR+JHL_PERLET+JHL_HABILI+JHL_TURMA+JHL_OUTCUR+JHL_OUTPER+JHL_OUTHAB+JHL_OUTTUR"
	SX2->X2_PYME    := "S"
	SX2->( msUnlock() )
endif

aAdd(aCpoJHL,{"JHL","01","JHL_FILIAL","C",TamSX3("JC7_FILIAL")[1],0,"Filial"      ,"Filial"      ,"Filial"      ,"Filial"                 ,"Filial"                 ,"Filial"                 ,"","","ววววววววววววววว","","",0,"วว","","","S"})
aAdd(aCpoJHL,{"JHL","02","JHL_CODCUR","C",TamSX3("JC7_CODCUR")[1],0,"Cur.Vig Pool","CursoVig Ori","CursoVig Ori","Curso Vigente Original ","Curso Vigente Original ","Curso Vigente Original ","","","ววววววüวววววววว","","",0,"วว","","","S"})
aAdd(aCpoJHL,{"JHL","03","JHL_PERLET","C",TamSX3("JC7_PERLET")[1],0,"Per.Let. Ori","Per.Let. Ori","Per.Let. Ori","Periodo Letivo Original","Periodo Letivo Original","Periodo Letivo Original","","","ววววววüวววววววว","","",0,"วว","","","S"})
aAdd(aCpoJHL,{"JHL","04","JHL_HABILI","C",TamSX3("JC7_HABILI")[1],0,"Habili Ori"  ,"Habili Ori"  ,"Habili Ori"  ,"Habilita็cao Original"  ,"Habilita็cao   Original","Habilita็cao   Original","","","ววววววüวววววววว","","",0,"วว","","","S"})
aAdd(aCpoJHL,{"JHL","05","JHL_TURMA" ,"C",TamSX3("JC7_TURMA")[1] ,0,"Turma Ori"   ,"Turma  Ori"  ,"Turma  Ori"  ,"Turma Original"         ,"Turma Original"         ,"Turma Original"         ,"","","ววววววüวววววววว","","",0,"วว","","","S"})
aAdd(aCpoJHL,{"JHL","06","JHL_OUTCUR","C",TamSX3("JC7_OUTCUR")[1],0,"Cur.Vig.Pool","Cur.Vig.Pool","Cur.Vig.Pool","Curso Vigente Pool"     ,"Curso Vigente Pool"     ,"Curso Vigente Pool"     ,"","","ววววววüวววววววว","","",0,"วว","","","S"})
aAdd(aCpoJHL,{"JHL","07","JHL_OUTPER","C",TamSX3("JC7_OUTPER")[1],0,"Per.Let.Pool","Per.Let.Pool","Per.Let.Pool","Periodo Letivo Pool"    ,"Periodo Letivo Pool"    ,"Periodo Letivo Pool"    ,"","","ววววววüวววววววว","","",0,"วว","","","S"})
aAdd(aCpoJHL,{"JHL","08","JHL_OUTHAB","C",TamSX3("JC7_OUTHAB")[1],0,"Habili Pool" ,"Habili Pool" ,"Habili Pool" ,"Habilitacao Pool"       ,"Habilitacao Pool"	   ,"Habilitacao Pool"        ,"","","ววววววüวววววววว","","",0,"วว","","","S"})
aAdd(aCpoJHL,{"JHL","09","JHL_OUTTUR","C",TamSX3("JC7_OUTTUR")[1],0,"Turma Pool"  ,"Turma Pool"  ,"Turma Pool"  ,"Turma Pool"             ,"Turma Pool"             ,"Turma Pool"             ,"","","ววววววüวววววววว","","",0,"วว","","","S"})

AcaLog( cArqLog,dtoc(Date())+" "+Time()+"A tabela JHL foi criada com sucesso.")

SX3->( dbSetOrder(2) )
nRegs := SX3->( FCount())
for nCount := 1 to Len(aCpoJHL)
	if SX3->(!dbSeek(aCpoJHL[nCount,3]))
		RecLock("SX3",.T.)
		for i := 1 to SX3->( FCount() )
			if len( aCpoJHL[nCount] ) >= i
				SX3->( FieldPut(i,aCpoJHL[nCount,i]))
			endif
		next i
		SX3->( msUnlock() )
	endif
next nCount

SIX->(dbSetOrder(1))
if SIX->( !dbSeek("JHL1") )
	RecLock("SIX",.T.)
	SIX->INDICE    := "JHL"
	SIX->ORDEM     := "1"
	SIX->CHAVE     := "JHL_FILIAL+JHL_CODCUR+JHL_PERLET+JHL_HABILI+JHL_TURMA+JHL_OUTCUR+JHL_OUTPER+JHL_OUTHAB+JHL_OUTTUR"
	SIX->DESCRICAO := "Codigo Curso+Perlet+Habili+Turma+OutCur+OutPer+OutHab+OutTur"
	SIX->DESCSPA   := "Codigo Curso+Perlet+Habili+Turma+OutCur+OutPer+OutHab+OutTur"
	SIX->DESCENG   := "Codigo Curso+Perlet+Habili+Turma+OutCur+OutPer+OutHab+OutTur"
	SIX->PROPRI    := "S"
	SIX->F3        := ""
	SIX->NICKNAME  := ""
	SIX->SHOWPESQ  := "S"
	SIX->( msUnlock() )
endif

SIX->(dbSetOrder(1))
if SIX->( !dbSeek("JHL2") )
	RecLock("SIX",.T.)
	SIX->INDICE    := "JHL"
	SIX->ORDEM     := "2"
	SIX->CHAVE     := "JHL_FILIAL+JHL_OUTCUR+JHL_OUTPER+JHL_OUTHAB+JHL_OUTTUR+JHL_CODCUR+JHL_PERLET+JHL_HABILI+JHL_TURMA"
	SIX->DESCRICAO := "OutCur+OutPer+OutHab+OutTur+Codigo Curso+Perlet+Habili+Turma"
	SIX->DESCSPA   := "OutCur+OutPer+OutHab+OutTur+Codigo Curso+Perlet+Habili+Turma"
	SIX->DESCENG   := "OutCur+OutPer+OutHab+OutTur+Codigo Curso+Perlet+Habili+Turma"
	SIX->PROPRI    := "S"
	SIX->F3        := ""
	SIX->NICKNAME  := ""
	SIX->SHOWPESQ  := "S"
	SIX->( msUnlock() )
endif

AcaLog( cArqLog,dtoc(Date())+" "+Time()+"Os indices da JHL foram criados com sucesso.")

ChkFile("JHL",.F.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAM070   บAutor  ณMicrosiga           บ Data ณ  09/16/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaJAS( cCodCur, cCurso, cVersao )
Local cQuery := ""
Local nCampo := 0
Local aDados := {}

cQuery := "select JAS_CODDIS, Min( JAS.R_E_C_N_O_ ) REC "
cQuery += "  from "
cQuery += RetSQLName("JAS")+" JAS, "
cQuery += RetSQLName("JAH")+" JAH "
cQuery += " where JAS_FILIAL = '"+xFilial("JAS")+"' and JAS.D_E_L_E_T_ = ' ' "
cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' ' "
cQuery += "   and JAS_CODCUR = JAH_CODIGO "
cQuery += "   and JAH_CURSO  = '"+cCurso+"' "
cQuery += "   and JAH_VERSAO = '"+cVersao+"' "
cQuery += "   and JAH_CODIGO <> '"+cCodCur+"' "
cQuery += "   and JAS_CODDIS not in ( select JAS_CODDIS
cQuery += "                             from "
cQuery +=                                    RetSQLName("JAS")+" JAS2, "
cQuery +=                                    RetSQLName("JAH")+" JAH2 "
cQuery += "                            where JAS2.JAS_FILIAL = '"+xFilial("JAS")+"' and JAS2.D_E_L_E_T_ = ' ' "
cQuery += "                              and JAH2.JAH_FILIAL = '"+xFilial("JAH")+"' and JAH2.D_E_L_E_T_ = ' ' "
cQuery += "                              and JAS2.JAS_CODCUR = JAH2.JAH_CODIGO "
cQuery += "                              and JAS2.JAS_CODDIS = JAS.JAS_CODDIS "
cQuery += "                              and JAH2.JAH_CODIGO = '"+cCodCur+"' "
cQuery += "                              and JAH2.JAH_CURSO  = '"+cCurso+"' "
cQuery += "                              and JAH2.JAH_VERSAO = '"+cVersao+"' ) "
cQuery += "group by JAS_CODDIS "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYJAS", .F., .T.)

while QRYJAS->( !eof() )
	aDados := {}

	JAS->( dbGoTo( QRYJAS->REC ) )
	for nCampo := 1 to JAS->( FCount() )
		aAdd( aDados, JAS->( FieldGet( nCampo ) ) )
	next nCampo

	RecLock("JAS", .T.)
	for nCampo := 1 to len( aDados )
		JAS->( FieldPut( nCampo, aDados[nCampo] ) )
	next nCampo
	JAS->JAS_CODCUR := cCodCur
	JAS->( msUnlock() )
	
	QRYJAS->( dbSkip() )
end

QRYJAS->( dbCloseArea() )
dbSelectArea("JAS")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAM070   บAutor  ณMicrosiga           บ Data ณ  09/16/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CargaCurso()

cQuery := "Select Sum( JAS_CARGA ) as CARGA, JAH.R_E_C_N_O_ RECJAH, JAF.R_E_C_N_O_ RECJAF, JAR.R_E_C_N_O_ RECJAR, JAW.R_E_C_N_O_ RECJAW
cQuery += "  From "
cQuery += RetSQLName("JAH")+" JAH, "
cQuery += RetSQLName("JAF")+" JAF, "
cQuery += RetSQLName("JAS")+" JAS, "
cQuery += RetSQLName("JAR")+" JAR, "
cQuery += RetSQLName("JAW")+" JAW "
cQuery += " where JAF_FILIAL='  ' and JAF.D_E_L_E_T_<>'*' "
cQuery += "   and JAH_FILIAL='  ' and JAH.D_E_L_E_T_<>'*' "
cQuery += "   and JAS_FILIAL='  ' and JAS.D_E_L_E_T_<>'*' "
cQuery += "   and JAR_FILIAL='  ' and JAR.D_E_L_E_T_<>'*' "
cQuery += "   and JAW_FILIAL='  ' and JAW.D_E_L_E_T_<>'*' "
cQuery += "   and JAH_DESC   like 'Pool%' "
cQuery += "   and JAH_TIPO   = '006' "
cQuery += "   and JAW_PERLET = '01' "
cQuery += "   and JAF_VERSAO = '001' "
cQuery += "   and JAH_CURSO  = JAF_COD "
cQuery += "   and JAH_VERSAO = JAF_VERSAO "
cQuery += "   and JAS_CODCUR = JAH_CODIGO "
cQuery += "   and JAW_CURSO  = JAF_COD "
cQuery += "   and JAW_VERSAO = JAF_VERSAO "
cQuery += "   and JAR_CODCUR = JAH_CODIGO "
cQuery += "   and JAR_PERLET = JAW_PERLET "
cQuery += "   and JAR_HABILI = JAW_HABILI "
cQuery += " group by JAH.R_E_C_N_O_, JAF.R_E_C_N_O_, JAR.R_E_C_N_O_, JAW.R_E_C_N_O_ "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRAB", .F., .T.)


while TRAB->( !eof() )
       
       JAH->( dbGoTo( TRAB->RECJAH ) )
       Reclock("JAH",.F.)
       JAH->JAH_CARGA = TRAB->CARGA // grava carga horaria curso vigente
       JAH->( msUnlock() )

       JAR->( dbGoTo( TRAB->RECJAR ) )
       Reclock("JAR",.F.)
       JAR->JAR_CARGA = TRAB->CARGA // grava carga horaria no periodo do curso vigente
       JAR->( msUnlock() )

       JAF->( dbGoTo( TRAB->RECJAF ) )
       Reclock("JAF",.F.)
       JAF->JAF_CARGA = TRAB->CARGA // grava carga horaria curso vigente
       JAF->( msUnlock() )

       JAW->( dbGoTo( TRAB->RECJAW ) )
       Reclock("JAW",.F.)
       JAW->JAW_CARGA = TRAB->CARGA // grava carga horaria no periodo do curso padra
       JAW->( msUnlock() )

	   TRAB->( dbSkip() )
end

TRAB->( dbCloseArea() )

Return

// erro
// function ACM070Er(bObjError)
// if Aviso( bObjError:DESCRIPTION, bObjError:ERRORSTACK, {"Parar","Continuar" }, 3 ) == 1
// Final()
// endif
#INCLUDE "ACAR910.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE TIT_ALN		35		// Total de coluna para alinhamento dos totais na parte final do relatorio (Resumo)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAR910  บ Autor ณ Gustavo Henrique   บ Data ณ  06/03/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio de Atividades Docentes                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAR910()

Local aOrd       := {}
Local cString    := "JBL"
Local cTamanho    := "G"
Local titulo     := STR0001 // "Atividades Docentes"
Local cDesc1     := STR0002 // "Emite Relatorio de Atividades docentes, detalhando"
Local cDesc2     := STR0003 // "as aulas e eventos, e totalizando por professor"
           
Private lTabJH3  := TCCanOpen(RetSqlName('JH3'))	// Valida Existencia da Tabela JH3 - Cad. de Professores
Private cArqTmp  := ""
Private cPerg    := "ACR910"
Private wnrel    := "ACAR910"
Private nomeprog := "ACAR910"
Private aReturn  := { STR0004, 1,STR0005, 2, 2, 1, "",1 }	// "Zebrado"###"Administracao"
Private nLastKey := 0

m_pag := 1

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ mv_par01	 // Unidade De                                   ณ
//ณ mv_par02	 // Unidade Ate                                  ณ
//ณ mv_par03	 // Area De                                      ณ
//ณ mv_par04	 // Area Ate                                     ณ
//ณ mv_par05	 // Curso De                                     ณ
//ณ mv_par06	 // Curso Ate                                    ณ
//ณ mv_par07	 // Professor De                                 ณ
//ณ mv_par08	 // Professor Ate                                ณ
//ณ mv_par09	 // Data Inicial                                 ณ
//ณ mv_par10	 // Data Final                                   ณ
//ณ mv_par11	 // Grupo De                                     ณ
//ณ mv_par12	 // Grupo Ate                                    ณ
//ณ mv_par13	 // Evento De                                    ณ
//ณ mv_par14	 // Evento Ate                                   ณ
//ณ mv_par15	 // Semanas Mes                                  ณ
//ณ mv_par16	 // DSR                                          ณ
//ณ mv_par17	 // Tipo                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Pergunte( cPerg, .F. )

wnrel := SetPrint( cString,wnrel,cPerg,@titulo,cDesc1,cDesc2," ",.F.,aOrd,,cTamanho )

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
Processa({||ACATRB910() })

// Chamada da rotina de impressao do relatขrio...
RptStatus({|lEnd|PROCREL910(@lEnd,titulo,wnRel,cTamanho)})

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ ACATRB910 บ Autor ณ Gustavo Henrique   บ Data ณ  07/03/03  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Gera arquivo de trabalho para impressao do relatorio       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACATRB910() 

Local aCampos  := {}
Local cArqTmp  := ""

#IFDEF TOP
	Local cQuery   := ""
	Local nCont    := 0
	Local lExiste  := .T.
	Local lOracle  := "ORACLE" $ TcGetDb()
#ENDIF

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Arquivo de Trabalho			       					 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                

If lTabJH3
   AAdd( aCampos, { "MATPRF", "C", TamSX3( "JH3_IDTPRO" )[1], 0 } )
Else
   AAdd( aCampos, { "MATPRF", "C", TamSX3( "RA_MAT"     )[1], 0 } )
EndIf                                                      

AAdd( aCampos, { "AREA"     , "C", TamSX3( "JAF_AREA"   )[1], 0 } )
AAdd( aCampos, { "GRUPO"    , "C", TamSX3( "JAH_GRPDOC" )[1], 0 } )
AAdd( aCampos, { "UNIDAD"	, "C", TamSX3( "JAH_UNIDAD" )[1], 0 } )
AAdd( aCampos, { "CURSO"	, "C", TamSX3( "JAH_CURSO"  )[1], 0 } )
AAdd( aCampos, { "CODCUR"	, "C", TamSX3( "JAH_CODIGO" )[1], 0 } )
AAdd( aCampos, { "DESC"		, "C",                        40, 0 } )
AAdd( aCampos, { "TURNO"	, "C", TamSX3( "JAH_TURNO"  )[1], 0 } )
AAdd( aCampos, { "DIASEM"	, "C", TamSX3( "JBL_DIASEM" )[1], 0 } )
AAdd( aCampos, { "CODDIS"	, "C", TamSX3( "JBL_CODDIS" )[1], 0 } )
AAdd( aCampos, { "CHDIS"    , "N", TamSX3( "JAE_CARGA"  )[1], 0 } )
AAdd( aCampos, { "CHPRF"    , "N",                         2, 0 } )
AAdd( aCampos, { "HORA1"    , "C", TamSX3( "JBL_HORA1"  )[1], 0 } )
AAdd( aCampos, { "HORA2"    , "C", TamSX3( "JBL_HORA2"  )[1], 0 } )
AAdd( aCampos, { "REMUNE"   , "C", TamSX3( "JBL_REMUNE" )[1], 0 } )
AAdd( aCampos, { "TIPO"     , "C",                         1, 0 } )
AAdd( aCampos, { "EVENTO"   , "C", TamSX3( "JCJ_COD"    )[1], 0 } )
AAdd( aCampos, { "DATAI"    , "D", TamSX3( "JCJ_DATAI"  )[1], 0 } )
AAdd( aCampos, { "DATAF"    , "D", TamSX3( "JCJ_DATAF"  )[1], 0 } )
AAdd( aCampos, { "HORAS"	, "N", TamSX3( "JCJ_HORAS"  )[1], 0 } )
AAdd( aCampos, { "VALOR"    , "N", TamSX3( "JCJ_VALOR"  )[1], 0 } )
AAdd( aCampos, { "OBSERV"   , "C", TamSX3( "JCJ_OBSERV" )[1], 0 } )

cArqTmp := CriaTrab(aCampos,.T.)

dbUseArea( .T.,,cArqTmp, "TRB", .F., .F. )                               

IndRegua ("TRB",cArqTmp,"MATPRF + TIPO + UNIDAD + CODCUR + CODDIS + DIASEM")

#IFNDEF TOP                  
                     
	JAH->( dbSetOrder( 4 ) )
	JAF->( dbSetOrder( 1 ) )
	JBL->( dbSetOrder( 1 ) )
	JCJ->( dbSetOrder( 1 ) )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Curso Vigente ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JAH")

	cInd1   := Criatrab(Nil,.F.)
	
	cKey1   := IndexKey()
	cFiltro := "JAH_UNIDAD >= '" + mv_par01 + "' .And. JAH_UNIDAD <= '" + mv_par02 + "' .And. "
	cFiltro += "JAH_CURSO  >= '" + mv_par05 + "' .And. JAH_CURSO  <= '" + mv_par06 + "' .And. "
	cFiltro += "JAH_GRUPO  >= '" + mv_par11 + "' .And. JAH_GRUPO  <= '" + mv_par12 + "' "

	IndRegua( "JAH", cInd1, cKey1,, cFiltro, STR0006 ) //"Selecionando registros..."
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Curso Padrao ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JAF")

	cInd2   := Criatrab(Nil,.F.)
	
	cKey2   := IndexKey()
	cFiltro := "JAF_AREA >= '" + mv_par03 + "' .And. JAF_AREA <= '" + mv_par04 + "' .And. "
	cFiltro += "JAF_COD  >= '" + mv_par05 + "' .And. JAF_COD  <= '" + mv_par06 + "' "

  	IndRegua( "JAF", cInd2, cKey2,, cFiltro, STR0006 ) //"Selecionando registros..."

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grade de aulas por local e professor ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JBL")

	cInd3   := Criatrab(Nil,.F.)
	
	cKey3   := IndexKey()
	cFiltro := "JBL_MATPRF >= '" + mv_par07 + "' .And. JBL_MATPRF  <= '" + mv_par08 + "' .And. "
	cFiltro += "! Empty( JBL_MATPRF )"

  	IndRegua( "JBL", cInd3, cKey3,, cFiltro, STR0006 ) //"Selecionando registros..."
               
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Apontamento x Projetos ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JCJ")

	cInd4   := Criatrab(Nil,.F.)

	cKey4   := IndexKey()
	cFiltro := "DtoS( JCJ_DATAI ) >= '" + DtoS( mv_par09 ) + "' .And. DtoS( JCJ_DATAF ) <= '" + DtoS( mv_par10 ) + "' .And. "
	cFiltro += "JCJ_COD    >= '" + mv_par13 + "' .And. JCJ_COD    <= '" + mv_par14 + "' .And. "
	cFiltro += "JCJ_MATPRF >= '" + mv_par07 + "' .And. JCJ_MATPRF <= '" + mv_par08 + "' .And. "
	cFiltro += "JCJ_CURSO  >= '" + mv_par05 + "' .And. JCJ_CURSO  <= '" + mv_par06 + "' .And. "
	cFiltro += "JCJ_UNIDAD >= '" + mv_par01 + "' .And. JCJ_UNIDAD <= '" + mv_par02 + "' .And. "
	cFiltro += "JCJ_FILIAL = '" + xFilial( "JCJ" ) + "'"

  	IndRegua( "JCJ", cInd4, cKey4,, cFiltro, STR0006 ) //"Selecionando registros..."
    
	If mv_par17 == 1 .Or. mv_par17 == 2		// Ambos ou Aulas

		JAF->( dbGoTop() )
	
		ProcRegua( JAF->( LastRec() ) )
	 
		Do While JAF->( ! Eof() )      
		
			IncProc()
	
			If JAH->( dbSeek( xFilial( "JAH" ) + JAF->( JAF_COD + JAF_VERSAO ) ) )
	                                              
				Do While JAH->( ! EoF() .And. JAH_FILIAL + JAH_CURSO + JAH_VERSAO == xFilial( "JAH" ) + JAF->( JAF_COD + JAF_VERSAO ) )
	                         
					JBL->( dbSeek( xFilial( "JBL" ) + JAH->JAH_CODIGO ) )
					
					Do While JBL->( ! EoF() .And. JBL_FILIAL + JBL_CODCUR == xFilial( "JBL" ) + JAH->JAH_CODIGO )
		                         
						If ! TRB->( dbSeek( JBL->JBL_MATPRF + "A" + JAH->JAH_UNIDAD + JBL->( JBL_CODCUR + JBL_CODDIS + JBL_DIASEM ) ) )
		
							RecLock( "TRB", .T. )
					           
							TRB->AREA		:= JAF->JAF_AREA
							TRB->GRUPO      := JAH->JAH_GRUPO 
							TRB->CURSO      := JAH->JAH_CURSO
							TRB->MATPRF		:= JBL->JBL_MATPRF
							TRB->UNIDAD		:= JAH->JAH_UNIDAD
							TRB->CODCUR		:= JAH->JAH_CODIGO
							TRB->DESC		:= JAH->JAH_DESC
							TRB->TURNO		:= JAH->JAH_TURNO
							TRB->DIASEM		:= JBL->JBL_DIASEM
							TRB->CODDIS		:= JBL->JBL_CODDIS
							TRB->CHDIS		:= Posicione( "JAE", 1, xFilial( "JAE" ) + JBL->JBL_CODDIS, "JAE_CARGA" )
							TRB->CHPRF		:= 1
							TRB->HORA1		:= JBL->JBL_HORA1
							TRB->HORA2		:= JBL->JBL_HORA2
							TRB->REMUNE		:= JBL->JBL_REMUNE
							TRB->TIPO		:= "A"	//	Aulas
					
							MsUnlock()           
						
						Else
						     
							RecLock( "TRB", .F. )
							          
							TRB->CHPRF ++						
							
							MsUnlock()
						
						EndIf	
	
						JBL->( dbSkip() )
	
					EndDo
	                 
					JAH->( dbSkip() )
	
				EndDo
		
			EndIf
	
			JAF->( dbSkip() )
	
		EndDo
	
    EndIf
    
    If mv_par17 == 1 .Or. mv_par17 == 3		// Ambos ou Eventos

		JCJ->( dbSeek( xFilial( "JCJ" ) ) )
									                         
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Percorre tabela de projetos (eventos) para os professores ณ
		//ณ do curso vigente atual                                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Do While JCJ->( ! EoF() .And. JCJ_FILIAL == xFilial( "JCJ" ) )
	
			IncProc()
		                   
			RecLock( "TRB", .T. )

			TRB->UNIDAD := JCJ->JCJ_UNIDAD
			TRB->AREA	:= Posicione( "JAF", 1, xFilial( "JAF" ) + JCJ->( JCJ_CURSO + JCJ_VERSAO ), "JAF_AREA" )
			TRB->CURSO  := JCJ->JCJ_CURSO
			TRB->MATPRF := JCJ->JCJ_MATPRF
			TRB->TIPO	:= "E"
			TRB->EVENTO	:= JCJ->JCJ_COD
			TRB->DATAI	:= JCJ->JCJ_DATAI
			TRB->DATAF	:= JCJ->JCJ_DATAF
			TRB->HORAS	:= JCJ->JCJ_HORAS
			TRB->VALOR	:= JCJ->JCJ_VALOR
			TRB->OBSERV	:= JCJ->JCJ_OBSERV
			
			MsUnlock()
	
			JCJ->( dbSkip() )
	
		EndDo
	
	EndIf
	
	dbSelectArea( "JAH" )
	RetIndex( "JAH" )

	dbSelectArea( "JAF" )
	RetIndex( "JAF" )

	dbSelectArea( "JBL" )
	RetIndex( "JBL" )

	dbSelectArea( "JCJ" )
	RetIndex( "JCJ" )

#ELSE
       
	If mv_par17 == 1 .Or. mv_par17 == 2		// Ambos ou Aulas

		cQuery := "SELECT JBL.JBL_MATPRF MATPRF, JAH.JAH_UNIDAD UNIDAD, JAH.JAH_CODIGO CODCUR, JBL.JBL_CODDIS CODDIS, JAE.JAE_CARGA CHDIS, "
		cQuery += "JBL.JBL_DIASEM DIASEM, JAF.JAF_AREA AREA, JAH.JAH_GRUPO GRUPO, JAH.JAH_CURSO CURSO, JAH.JAH_DESC DESCRI, "
		cQuery += "JAH.JAH_TURNO TURNO, JBL.JBL_HORA1 HORA1, JBL.JBL_HORA2 HORA2, JBL.JBL_REMUNE REMUNE "
	
		cQuery += "FROM " + RetSQLName( "JBL" ) + " JBL, " 
		cQuery += RetSQLName( "JAH" ) + " JAH, "
		cQuery += RetSQLName( "JAF" ) + " JAF, "
		cQuery += RetSQLName( "JAE" ) + " JAE "
		
		cQuery += "WHERE "
		cQuery += "JBL.JBL_FILIAL = '" + xFilial( "JBL" ) + "' AND "
		cQuery += "JAH.JAH_FILIAL = '" + xFilial( "JAH" ) + "' AND "
		cQuery += "JAF.JAF_FILIAL = '" + xFilial( "JAF" ) + "' AND "
		cQuery += "JAE.JAE_FILIAL = '" + xFilial( "JAE" ) + "' AND "
		cQuery += "JAH.JAH_UNIDAD BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' AND "
		cQuery += "JAH.JAH_CURSO  BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' AND "
		cQuery += "JAH.JAH_GRUPO  BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' AND "
		cQuery += "JAF.JAF_AREA   BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
		cQuery += "JAF.JAF_COD    BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' AND "
		cQuery += "JBL.JBL_MATPRF BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' AND "
		If lOracle                               
			cQuery += "JBL.JBL_MATPRF <> '" + Space( TamSX3( "JBL_MATPRF" )[1] ) + "' AND "
		Else
			cQuery += "JBL.JBL_MATPRF <> '' AND "
		EndIf	
		cQuery += "JAH.JAH_CURSO  = JAF.JAF_COD    AND "
		cQuery += "JAH.JAH_VERSAO = JAF.JAF_VERSAO AND "
		cQuery += "JBL.JBL_CODCUR = JAH.JAH_CODIGO AND "            
		cQuery += "JAE.JAE_CODIGO = JBL.JBL_CODDIS AND "
		cQuery += "JBL.D_E_L_E_T_ <> '*' AND "
		cQuery += "JAH.D_E_L_E_T_ <> '*' AND "          
		cQuery += "JAF.D_E_L_E_T_ <> '*' AND "
		cQuery += "JAE.D_E_L_E_T_ <> '*' "
		
		cQuery += "ORDER BY MATPRF, UNIDAD, CODCUR, CODDIS, DIASEM"
	
		cQuery := ChangeQuery( cQuery )
	
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
		TcSetField( "SQL", "CHDIS", "N", 4, 0 )

		dbSelectArea ("SQL")
		dbGoTop()
	
		count to nCont
		dbGoTop()
	
		ProcRegua( nCont )
	
		Do While SQL->( ! Eof() )
		    
		    IncProc()
		           
		    lExiste := TRB->( dbSeek( SQL->( MATPRF + "A" + UNIDAD + CODCUR + CODDIS + DIASEM ) ) )
	
			RecLock( "TRB", ! lExiste )
	
			If ! lExiste
		           
				TRB->AREA	:= SQL->AREA
				TRB->GRUPO	:= SQL->GRUPO 
				TRB->CURSO	:= SQL->CURSO
				TRB->MATPRF	:= SQL->MATPRF
				TRB->UNIDAD	:= SQL->UNIDAD
				TRB->CODCUR	:= SQL->CODCUR 
				TRB->DESC	:= SQL->DESCRI
				TRB->TURNO	:= SQL->TURNO
				TRB->DIASEM	:= SQL->DIASEM
				TRB->CODDIS	:= SQL->CODDIS
				TRB->CHDIS	:= SQL->CHDIS  
				TRB->CHPRF	:= 1
				TRB->HORA1	:= SQL->HORA1
				TRB->HORA2	:= SQL->HORA2
				TRB->REMUNE	:= SQL->REMUNE
				TRB->TIPO	:= "A"	//	Aulas
		
			Else
			     
				TRB->CHPRF ++
			
			EndIf	
			
			MsUnlock()
		
			SQL->( dbSkip() )
			
		Enddo
	
	EndIf
	
	If mv_par17 == 1 .Or. mv_par17 == 3 	// Ambos ou Eventos
	                      
	 	cQuery := "SELECT JCJ.JCJ_MATPRF MATPRF, JCJ.JCJ_UNIDAD UNIDAD, JCJ.JCJ_CURSO CURSO, JAF.JAF_AREA AREA, JCJ.JCJ_COD EVENTO, "
		cQuery += "JCJ.JCJ_DATAI DATAI, JCJ.JCJ_DATAF DATAF, JCJ.JCJ_HORAS HORAS, JCJ.JCJ_VALOR VALOR, JCJ.JCJ_OBSERV OBSERV "
		
		cQuery += "FROM " + RetSQLName( "JCJ" ) + " JCJ LEFT JOIN "
		cQuery += RetSQLName( "JAF" ) + " JAF ON "
		cQuery += "JAF.JAF_FILIAL = '" + xFilial( "JAF" ) + "' AND "		
		cQuery += "JCJ.JCJ_CURSO = JAF.JAF_COD AND "
		cQuery += "JCJ.JCJ_VERSAO = JAF.JAF_VERSAO AND "
		cQuery += "JAF.D_E_L_E_T_ <> '*' "		
		
		cQuery += "WHERE "
		cQuery += "JCJ.JCJ_FILIAL = '" + xFilial( "JCJ" ) + "' AND "
	
		cQuery += "JCJ.JCJ_COD    BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "' AND "
		cQuery += "JCJ.JCJ_MATPRF BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' AND "
		cQuery += "JCJ.JCJ_CURSO  BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' AND "
		cQuery += "JCJ.JCJ_UNIDAD BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' AND "
		cQuery += "( ( JCJ.JCJ_DATAI  <= '" + DtoS( mv_par09 ) + "' AND JCJ.JCJ_DATAF >= '" + DtoS( mv_par10 ) + "' ) OR "
		cQuery += "( '" + DtoS( mv_par09 ) + "' BETWEEN JCJ.JCJ_DATAI AND JCJ.JCJ_DATAF AND '" + DtoS( mv_par10 ) + "' >= JCJ.JCJ_DATAF ) OR "
		cQuery += "( '" + DtoS( mv_par09 ) + "' <= JCJ.JCJ_DATAI AND '" + DtoS( mv_par10 ) + "' BETWEEN JCJ.JCJ_DATAI AND JCJ.JCJ_DATAF ) ) AND "
	
		cQuery += "JCJ.D_E_L_E_T_ <> '*'"

		cQuery := ChangeQuery( cQuery )
	
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL2", .F., .T.)
		TcSetField( "SQL2", "DATAI", "D", 8, 0 )
		TcSetField( "SQL2", "DATAF", "D", 8, 0 )

		dbSelectArea( "SQL2" )
		dbGoTop()
	
		count to nCont
		dbGoTop()
	
		ProcRegua( nCont )
	
		Do While SQL2->( ! Eof() )
	
			RecLock( "TRB", .T. )
	
			TRB->UNIDAD := SQL2->UNIDAD
			TRB->AREA	:= SQL2->AREA
			TRB->CURSO  := SQL2->CURSO
			TRB->MATPRF := SQL2->MATPRF
			TRB->TIPO	:= "E"
			TRB->EVENTO	:= SQL2->EVENTO
			TRB->DATAI	:= SQL2->DATAI
			TRB->DATAF	:= SQL2->DATAF
			TRB->HORAS	:= SQL2->HORAS
			TRB->VALOR	:= SQL2->VALOR
			TRB->OBSERV	:= SQL2->OBSERV
			
			MsUnlock()
		     
			SQL2->( dbSkip() )
			
		EndDo

	EndIf
		
#ENDIF

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณProcRel910ณ Autor ณ Gustavo Henrique      ณ Data ณ 10/03/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Rotina para impressao do relatorio                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ProcRel910()                                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ EXPL1 - Indica cancelamento pelo usuario                   ณฑฑ
ฑฑณ          ณ EXPC2 - Titulo do relatorio                                ณฑฑ
ฑฑณ          ณ EXPC3 - Objeto do relatorio                                ณฑฑ
ฑฑณ          ณ EXPC4 - Tamanho do relatorio                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Gestao Academica                                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcRel910(lEnd,titulo,wnRel,cTamanho)

Local cQuebra		:= ""	
Local cNoturno		:= "0"	// Adicional Noturno
Local cTipo			:= ""   // Identifica se o cabecalho do tipo "A" foi impresso
Local cCodTit		:= ""	// Codigo da titulacao do professor
Local cHrAula		:= ""
Local cHrAd			:= ""
Local chrEvento		:= ""
Local lAcaLogo		:= ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entr4ada para o Logo.
Local li			:= 80					// Contadores de linha e pagina
Local nPos			:= 0
Local nHorasMes		:= 0
Local nValHora		:= 0
Local nSubTotal		:= 0
Local nTotalBrt		:= 0
Local nTotGeral		:= 0
Local nDSR          := 0
Local aTarefas      := {}
Local aDiaSemana	:=  {	{ "2", STR0014 },;  // Segunda
							{ "3", STR0015 },;  // Terca
							{ "4", STR0016 },;  // Quarta
							{ "5", STR0017 },;  // Quinta
							{ "6", STR0018 },;  // Sexta
							{ "7", STR0019 },;  // Sabado
							{ "1", STR0020 } }  // Domingo

Local aTotais		:= {}	// aTotais[ 1 ] = Total de horas do professor
							// aTotais[ 2 ] = Total de horas adicionais do professor
							// aTotais[ 3 ] = Total de horas dos eventos
							// aTotais[ 4 ] = Valor total dos eventos do professor          

Local aTotArea		:= {}	// aTotArea[ 1 ] = Codigo da area
							// aTotArea[ 2 ] = Valor total da area
							
Local aTotUnidad	:= {}	// Total por unidade
Local aTotCurso		:= {}	// Total por curso
Local aTotCurAC		:= {}	// Total por curso a classificar
Local aTotGrupo		:= {}   // Total por grupo
Local aTotEvento	:= {}	// Total por evento

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa os codigos de caracter Comprimido/Normal da impressora ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nTipo := IIF(aReturn[4]==1,15,18)
			
/*
0  	      1		    2 		  3		    4	      5		    6		  7		    8		  9		    0         1         2         3         4         5         6         7         8         9         0         1         2
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Professor: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX (XXXXXX)          Titulacao: XXXXXXXXXXXX

AULAS

Unidade                        Curso                                               Dia        Disciplina                                          CH Dis.  CH Prof.  Ad.Not.  Remunerado
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX (XXXXXXXXXX) XXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX    9999        99        9         XXX

EVENTOS            

Evento                                   Inicio    Termino   Tipo   Horas         Valor  Observacoes
XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XX/XX/XX   XX/XX/XX   XXXXX  99:99  9,999,999.99  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

TOTAIS DO PROFESSOR

Horas/Aula  Horas Ad.  Horas/Eventos  Semanas/Mes  Horas Mes  Valor/Hora      Sub-Total      $ Eventos     Total Bruto            DSR     Total Geral
    999:99     999:99         999:99         99,9     999:99      999,99  99,999,999.99  99,999,999.99  999,999,999.99  99,999,999.99  999,999,999.99

*/

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa variaveis para controlar cursor de progressao     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("TRB")
dbGoTop()

SetRegua( LastRec() )

Do While ! Eof()
    
  	If li > 55 .Or. cQuebra # TRB->MATPRF

		If cQuebra # TRB->MATPRF

			cTipo    := TRB->TIPO
	  		aTotais  := { 0, 0, 0, 0 }
			cQuebra  := TRB->MATPRF

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Busca o valor da hora do professor ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cCodTit := ACNomeProf( TRB->MATPRF, IIF( lTabJH3, "JH3_CODTIT", "RA_CODTIT" ) )

			// Estrutura de cada linha do Array aTarefas
			// 01 - Codigo
			// 02 - Descricao
			// 03 - Valor
			// 04 - Verba Provento
			// 05 - Titularidade
			// 06 - Verba Desconto
			aTarefas  := ACTabelaSRX( "59" )
	        
			If Len( aTarefas ) > 0
				If Len( aTarefas[1] ) < 5
					nPos := 0
				Else
					nPos := aScan( aTarefas, { |x| x[5] == cCodTit } )
				EndIf
			Else
				nPos := 0	
			EndIf
				
			nValHora := Iif( nPos # 0, aTarefas[nPos,3], 0 )
	
	  	EndIf
	  		
		A910Cabec( @li, lAcaLogo, titulo, cTamanho, TRB->TIPO )

  	EndIf

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Emite as aulas que o professor ministra em todos os cursos ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  	Do While TRB->( ! EoF() .And. TRB->MATPRF == cQuebra .And. TRB->TIPO == "A" )
          
	  	If lEnd
			li++                 
			// Cancelado pelo operador
			@ PROW()+1,001 PSAY STR0007
			Exit
		EndIf                        
  
   		IncRegua()
   		
   		If li > 55
			A910Cabec( @li, lAcaLogo, titulo, cTamanho, TRB->TIPO )
   		EndIf

		nPos := aScan( aDiaSemana, { |x| x[1] == TRB->DIASEM } )

  	    @ li, 000 PSAY Posicione( "JA3", 1, xFilial( "JA3" ) + TRB->UNIDAD, "JA3_DESLOC" )
  	    @ li, 031 PSAY TRB->CODCUR + " " + AllTrim( TRB->DESC ) + " (" + AllTrim( Tabela( "F5", TRB->TURNO ) ) + ")"
		@ li, 102 PSAY aDiaSemana[ nPos, 2 ]
		@ li, 113 PSAY Left( Posicione( "JAE", 1, xFilial( "JAE" ) + TRB->CODDIS, "JAE_DESC" ), 40 )
  	    @ li, 158 PSAY TRB->CHDIS Picture "9999"
  	    @ li, 170 PSAY TRB->CHPRF Picture "99"  

		If TRB->HORA1 >= "21:10"
			If TRB->HORA2 <=  "23:00"
				cNoturno := "1"
			Else
				If TRB->HORA2 <=  "24:00"
					cNoturno := "2"
				Endif
			Endif
		Endif
	
		@ li, 180 PSAY cNoturno
		@ li, 190 PSAY Iif( TRB->REMUNE == "1", STR0012, STR0013 )
		
		li ++

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Acumula totais do professor ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aTotais[ 1 ] += TRB->CHPRF
		aTotais[ 2 ] += Val( cNoturno )

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Calcula valor para os totais do resumo geral ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nHorasMes := ( TRB->CHPRF + Val( cNoturno ) ) * mv_par15
		nSubTotal := nHorasMes * nValHora
               
		aTotUnidad	:= A910AtuRes( aTotUnidad, TRB->UNIDAD, nSubTotal )		// Acumula total por Unidade
		aTotArea	:= A910AtuRes( aTotArea  , TRB->AREA  , nSubTotal )		// Acumula total por Area
		aTotCurso	:= A910AtuRes( aTotCurso , TRB->CURSO , nSubTotal )		// Acumula total por Curso
		aTotGrupo   := A910AtuRes( aTotGrupo , TRB->GRUPO , nSubTotal )		// Acumula total por Grupo
			
		cNoturno := "0"
	
		TRB->( dbSkip() )
		
	EndDo

	If cTipo == "A" .And. TRB->MATPRF == cQuebra .And. TRB->TIPO == "E" .And. li <= 55
	                                      
		li ++
		@ li, 000 PSAY STR0021	// EVENTOS
		li += 2               
		@ li, 000 PSAY STR0022	// Evento                                   Inicio   Termino  Tipo   Horas         Valor  Observacoes
		li++
		@ li, 000 PSAY __PrtThinLine()
		li++         
		
	EndIf	

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Emite os eventos (projetos) em que o professor esta cadastrado ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Do While TRB->( ! EoF() .And. TRB->MATPRF == cQuebra .And. TRB->TIPO == "E" )

	  	If lEnd
			li++                 
			// Cancelado pelo operador
			@ PROW()+1,001 PSAY STR0007
			Exit
		EndIf                        

        IncRegua()
               
		If li > 55
			A910Cabec( @li, lAcaLogo, titulo, cTamanho, TRB->TIPO )
		EndIf
	
        @ li, 000 PSAY TRB->EVENTO + " " + Posicione( "JCI", 1, xFilial( "JCI" ) + TRB->EVENTO, "JCI_DESC" )
        @ li, 039 PSAY TRB->DATAI
        @ li, 050 PSAY TRB->DATAF
		// Valor || Hora
		@ li, 061 PSAY Iif( Empty( TRB->HORAS ), STR0024, STR0023 )
                                      
		If ! Empty( TRB->HORAS )
	        @ li, 068 PSAY TRB->HORAS
	        nSubTotal := TRB->HORAS * nValHora
		Else			
	        @ li, 075 PSAY TRB->VALOR PICTURE "@E 9,999,999.99"
	  		nSubTotal := TRB->VALOR
		EndIf

		@ li, 089 PSAY TRB->OBSERV
		
		li ++	

		aTotais[ 3 ] += TRB->HORAS
		aTotais[ 4 ] += TRB->VALOR
                         
		aTotUnidad	:= A910AtuRes( aTotUnidad, TRB->UNIDAD, nSubTotal )			// Acumula total por unidade
		aTotArea	:= A910AtuRes( aTotArea  , TRB->AREA  , nSubTotal )			// Acumula total por area

		If Empty( TRB->CURSO )
			aTotCurAC := A910AtuRes( aTotCurAC, TRB->CURSO, nSubTotal, .T. )	// Acumula total por curso a classificar
		Else	
			aTotCurso := A910AtuRes( aTotCurso, TRB->CURSO, nSubTotal )			// Acumula total por curso
		EndIf      
		
		aTotEvento := A910AtuRes( aTotEvento, TRB->EVENTO, nSubTotal )			// Acumula total por evento
		
		TRB->( dbSkip() )
		
	EndDo           

	If cQuebra # TRB->MATPRF
	                   
		If li > 55
			A910Cabec( @li, lAcaLogo, titulo, cTamanho, "T" )
		EndIf
	                      
		li ++
		@ li, 000 PSAY STR0025		// TOTAIS DO PROFESSOR
		li += 2

		// Horas/Aula  Horas Ad.  Horas/Eventos  Semanas/Mes  Horas Mes  Valor/Hora      Sub-Total      $ Eventos     Total Bruto            DSR     Total Geral
		@ li, 000 PSAY STR0026
		li++
		@ li, 000 PSAY __PrtThinLine()
		li++
		
		// Estrutura do vetor aTotais
		// aTotais[ 1 ] = Total de horas do professor
		// aTotais[ 2 ] = Total de horas adicionais do professor
		// aTotais[ 3 ] = Total de horas dos eventos
		// aTotais[ 4 ] = Valor total dos eventos do professor          
		
		nHorasMes := ( aTotais[1] + aTotais[2] ) * mv_par15 
		nHorasMes += aTotais[ 3 ]
		nSubTotal := nHorasMes * nValHora
		nTotalBrt := nSubTotal + aTotais[4]
		nDSR      := nTotalBrt * ( mv_par16 / 100 )
		nTotGeral := nTotalBrt + nDSR

		cHrAula   := StrZero( aTotais[1], 3 ) + ":00"
		cHrAd     := StrZero( aTotais[2], 3 ) + ":00"

		cHrEvento := StrZero( Int( aTotais[3] ), 3 )
		cHrEvento += ":" + StrZero( Round( ( aTotais[3] - Int( aTotais[3] ) ) * 0.6, 0 ), 2 )

		cHrMes    := StrZero( Int( nHorasMes ), 3 )
		cHrMes    += ":" + StrZero( Round( ( nHorasMes - Int( nHorasMes ) ) * 0.6, 0 ), 2 )

		@ li, 004 PSAY cHrAula                       			// Horas/Aulas
		@ li, 015 PSAY cHrAd                         			// Horas Ad.
		@ li, 030 PSAY cHrEvento                     			// Horas/Eventos
		@ li, 045 PSAY mv_par15   	PICTURE "@E 99.9"			// Semanas/Mes
		@ li, 054 PSAY cHrMes    	                  			// Horas/Mes
		@ li, 066 PSAY nValHora 	PICTURE "@E 999,99"			// Valor/Hora
		@ li, 074 PSAY nSubTotal	PICTURE "@E 99,999,999.99"	// Sub-Total
		@ li, 089 PSAY aTotais[4] 	PICTURE "@E 99,999,999.99"	// $ Eventos
		@ li, 104 PSAY nTotalBrt	PICTURE "@E 999,999,999.99"	// Total Bruto
		@ li, 120 PSAY nDSR         PICTURE "@E 99,999,999.99"	// DSR
		@ li, 135 PSAY nTotGeral    PICTURE "@E 999,999,999.99"	// Total Geral

		li++
		@ li, 000 PSAY __PrtThinLine()
	        
	EndIf
	
	If lEnd
		Exit                                                                
	EndIf	
		
Enddo

@ li, 000 PSAY __PrtThinLine()
li +=2

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Imprime total geral por Area, Unidade, Grupo, Curso e Evento ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aTotUnidad := aSort( aTotUnidad,,, { |x, y| x[1] < y[1] } )
aTotArea   := aSort( aTotArea  ,,, { |x, y| x[1] < y[1] } )
aTotCurso  := aSort( aTotCurso ,,, { |x, y| x[1] < y[1] } )
aTotGrupo  := aSort( aTotGrupo ,,, { |x, y| x[1] < y[1] } )
aTotEvento := aSort( aTotEvento,,, { |x, y| x[1] < y[1] } )

A910Resumo( @li, lAcaLogo, titulo, cTamanho, STR0027, aTotUnidad, "JA3", "JA3_DESLOC" )		// TOTAL POR UNIDADE:

A910Resumo( @li, lAcaLogo, titulo, cTamanho, STR0028, aTotArea  , "JAG", "JAG_DESC"   )		// TOTAL POR AREA:

A910Resumo( @li, lAcaLogo, titulo, cTamanho, STR0029, aTotCurso , "JAF", "JAF_DESC"   )		// TOTAL POR CURSO:

If Len( aTotCurAC ) # 0
	A910Resumo( @li, lAcaLogo, titulo, cTamanho, STR0030, aTotCurAC , ""   , ""       )		// TOTAL POR CURSO A CLASSIFICAR:
EndIf

If Len( aTotGrupo ) # 0
	A910Resumo( @li, lAcaLogo, titulo, cTamanho, STR0031, aTotGrupo , "JAK", "JAK_DESC"   )		// TOTAL POR GRUPO:
EndIf

If Len( aTotEvento ) # 0
	A910Resumo( @li, lAcaLogo, titulo, cTamanho, STR0032, aTotEvento, "JCI", "JCI_DESC"   )		// TOTAL POR EVENTO:
EndIf	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5]==1
	dbCommitAll()
	
	SET PRINTER TO
	
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Apaga arquivos tempor rios							         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Select("SQL") > 0
	SQL->(dbCloseArea())
Endif
If Select("SQL2") > 0
	SQL2->(dbCloseArea())
Endif
If Select("TRB") > 0
	TRB->(dbCloseArea())
Endif

Ferase( cArqTmp + GetDbExtension() )
Ferase( cArqTmp + OrdBagExt() )

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ A910Cabec บ Autor ณ Gustavo Henrique   บ Data ณ  11/03/03  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Imprime os dois tipos de cabecalho do relatorio: AULAS e   บฑฑ
ฑฑบ          ณ EVENTOS                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPN1 - Numero de linha atual                              บฑฑ
ฑฑบ          ณ EXPL2 - Imprime Logo ?                                     บฑฑ
ฑฑบ          ณ EXPC3 - Titulo do relatorio                                บฑฑ
ฑฑบ          ณ EXPC4 - Tamanho do relatorio                               บฑฑ
ฑฑบ          ณ EXPC5 - Tipo do cabecalho:                                 บฑฑ
ฑฑบ          ณ         A - Cabecalho de aulas                             บฑฑ
ฑฑบ          ณ         E - Cabecalho de eventos                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A910Cabec( li, lAcaLogo, titulo, cTamanho, cTipo )

Local cTitulacao := Tabela("FF", IIF( lTabJH3, JH3->JH3_CODTIT, SRA->RA_CODTIT ), .F.)

If lAcaLogo
	Cabec(titulo,"","",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo())
Else
  	Cabec(titulo,"","",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
EndIf
           
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se nao for total geral no final do relatorio, imprime os cabecalhos ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cTipo # "TG"

	li := 7
	// Professor: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
	@ li, 000 PSAY STR0008 + AllTrim( ACNomeProf( TRB->MATPRF ) ) + " (" + AllTrim( TRB->MATPRF ) + ")"
	// Titulacao: XXXXXXXX
	@ li, 061 PSAY STR0009 + cTitulacao
	li += 2
	
	If cTipo == "A"
	
		@ li, 000 PSAY STR0010		// AULAS
		li += 2                                             
		@ li, 000 PSAY STR0011		// Unidade                        Curso                                                         Dia        Disciplina                                CH Dis.  CH Prof.  Ad.Not.  Remunerado
		li++
	
	ElseIf cTipo == "E"
	
		@ li, 000 PSAY STR0021	// EVENTOS
		li += 2               
		@ li, 000 PSAY STR0022	// Evento                                   Inicio   Termino  Tipo   Horas         Valor  Observacoes
		li++
		
	EndIf
		
	@ li, 000 PSAY __PrtThinLine()

Else

	li := 7

EndIf

li++         

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ A910Resumo บ Autor ณ Gustavo Henrique   บ Data ณ 12/03/03  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Imprime total geral (resumo) do relatorio por unidade,     บฑฑ
ฑฑบ          ณ unidade, area, grupo e eventos.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPN1 - Linha atual do relatorio                           บฑฑ
ฑฑบ          ณ EXPL2 - Imprime logo                                       บฑฑ
ฑฑบ          ณ EXPC3 - Titulo do relatorio                                บฑฑ
ฑฑบ          ณ EXPC4 - Tamanho do relatorio                               บฑฑ
ฑฑบ          ณ EXPC5 - Titulo do totalizador                              บฑฑ
ฑฑบ          ณ EXPC6 - Array de totalizacao de um titulo                  บฑฑ
ฑฑบ          ณ EXPC7 - Arquivo para buscar a descricao do totalizador     บฑฑ
ฑฑบ          ณ EXPC8 - Campo de descricao do titulo                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A910Resumo( li, lAcaLogo, titulo, cTamanho, cTitulo, aTotGeral, cArq, cCampo )
                    
Local nTam		:= 0
Local nInd		:= 0
Local nTotGeral	:= 0
Local cDesc		:= ""

If li > 50 
	A910Cabec( @li, lAcaLogo, titulo, cTamanho, "TG" )
EndIf

nTam := Len( aTotGeral )

If Len( aTotGeral ) > 1

	@ li, 000 PSAY cTitulo		
	li += 2                  

	For nInd := 1 To nTam      
		cDesc := Left( Posicione( cArq, 1, xFilial( cArq ) + aTotGeral[ nInd, 1 ], cCampo ), 25 )
		@ li, 000 PSAY	aTotGeral[ nInd, 1 ] + " " + cDesc +;
					 	Space( TIT_ALN - Len( aTotGeral[ nInd, 1 ] + " " + cDesc ) ) + ": " +;
					 	Transform( aTotGeral[ nInd, 2 ], "@E 999,999,999.99" )
		nTotGeral += aTotGeral[ nInd, 2 ]
		li++
		If li > 50 
			A910Cabec( @li, lAcaLogo, titulo, cTamanho, "TG" )
			@ li, 000 PSAY cTitulo		
			li += 2
		EndIf            
	Next nInd

	@ li, 000 PSAY __PrtThinLine()
	li++
	@ li, TIT_ALN + 2 PSAY nTotGeral PICTURE "@E 999,999,999.99"
	li++

ElseIf Len( aTotGeral ) > 0
               
	If ! Empty( aTotGeral[ 1, 1 ] )
		cDesc   := Posicione( cArq, 1, xFilial( cArq ) + aTotGeral[ 1, 1 ], cCampo )
		cDesc   := Left( cDesc, TIT_ALN - ( Len( cTitulo ) + 3 )  )
		cTitulo += " (" + AllTrim( cDesc ) + ")"
	EndIf	
                                 
	@ li, 000 PSAY cTitulo + Space( TIT_ALN - Len( cTitulo ) ) + ": " + Transform( aTotGeral[ 1, 2 ], "@E 999,999,999.99" )
	li++

EndIf

@ li, 000 PSAY __PrtThinLine()
li +=2

Return( NIL )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ A910AtuRes บ Autor ณ Gustavo Henrique   บ Data ณ 12/03/03  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Atualiza vetores de totais utilizados no total geral       บฑฑ
ฑฑบ          ณ (resumo) do relatorio.                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPA1 - Vetor de totalizacao para atualizacao              บฑฑ
ฑฑบ          ณ EXPC2 - Campo referente ao titulo de total geral           บฑฑ
ฑฑบ          ณ EXPN3 - Valor para atualizar o vetor de total              บฑฑ
ฑฑบ          ณ EXPL4 - Considera EXPC2 com valor em branco                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A910AtuRes( aTotGeral, cCampo, nValor, lBranco )

Local nPos := 0    
                   
lBranco := Iif( lBranco == NIL, .F., lBranco )

If ! Empty( cCampo ) .Or. lBranco

	nPos := aScan( aTotGeral, { |aTotal| aTotal[1] == cCampo } ) 
	
	If nPos == 0
		AAdd( aTotGeral, { cCampo, nValor } )
	Else                                   
		aTotGeral[ nPos, 2 ] += nValor
	EndIf	

EndIf

Return( aTotGeral )

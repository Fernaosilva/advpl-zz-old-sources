#INCLUDE "acar820.ch" 
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR820  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 15/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite o relatório com a distribuição do número de vagas por³±±
±±³          ³ curso, por tipo de processo seletivo, turno e período do   ³±±
±±³          ³ ano.                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAR820()              					                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 							          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAR820()

Local cString:= "JA6"
Local aOrd	 := {}
Local titulo := STR0001 //"Censo - Distribuição de Vagas"
Local cDesc1 := STR0002 //"Emite o relatório com a distribuição do número de vagas por"
Local cDesc2 := STR0003 //"curso, por tipo de processo seletivo, turno e período do ano. "
Local Tamanho:= "P"

Private cArqTmp := ""
Private aReturn := {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg   := "ACR820"
Private wnrel   := "ACAR820"
Private nomeprog:= "ACAR820"
Private nLastKey:= 0
Private m_pag   := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Processo Seletivo De                         ³
//³ mv_par02	 // Processo Seletivo Ate                        ³
//³ mv_par03	 // Curso Padrao De                              ³
//³ mv_par04	 // Curso Padrao Ate                             ³
//³ mv_par05	 // Ano Letivo De                                ³
//³ mv_par06	 // Ano Letivo Ate                               ³
//³ mv_par07	 // Periodo do Ano De                            ³
//³ mv_par08	 // Periodo do Ano Ate                           ³
//³ mv_par09	 // Unidade De                                   ³
//³ mv_par10	 // Unidade Ate                                  ³
//³ mv_par11	 // Turno De                                     ³
//³ mv_par12	 // Turno Ate                                    ³
//³ mv_par13	 // Area De                                      ³
//³ mv_par14	 // Area Ate                                     ³
//³ mv_par15	 // Tipo De                                      ³
//³ mv_par16	 // Tipo Ate                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2," ",.F.,aOrd,,Tamanho)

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
Processa({||ACATRB820() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL820(@lEnd,titulo,wnRel,tamanho)})

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACATRB820 ³ Autor ³ Priscila Arruda Prado ³ Data ³ 15/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACATRB820()

Local aCampos := {}
Local cQuery  := ""
Local cCurso  := ""
Local cSqlDiurno := AcFmtSql(GetMv("MV_ACDIURN"),)
Local cSqlNoturno:= AcFmtSql(GetMv("MV_ACNOTUR"),)
Local cCodPro := ""
Local cArea   := ""
Local nCont   := 0
Local lExiste := .F.

JA6->(DbSetOrder(1))
JAH->(DbSetOrder(1))
JAF->(DbSetOrder(1))
JA7->(DbSetOrder(1))

Aadd(aCampos,{"CODPRO","C",006,0})
Aadd(aCampos,{"DCODPR","C",030,0})
Aadd(aCampos,{"ANO"   ,"C",004,0})
Aadd(aCampos,{"PERIOD","C",002,0})
Aadd(aCampos,{"TIPO"  ,"C",003,0})
Aadd(aCampos,{"CURSO" ,"C",006,0})
Aadd(aCampos,{"TURNO" ,"C",003,0})
Aadd(aCampos,{"DCURSO","C",060,0})
Aadd(aCampos,{"AREA"  ,"C",006,0})
Aadd(aCampos,{"DAREA" ,"C",060,0})
Aadd(aCampos,{"VAGASD","N",004,0})
Aadd(aCampos,{"VAGASN","N",004,0})

cArqTmp := CriaTrab(aCampos,.T.)
dbUseArea( .T.,,cArqTmp, "TRB", .F., .F. )

IndRegua ( "TRB",cArqTmp,"CODPRO+AREA+CURSO+ANO+PERIOD+TIPO",,, STR0006) //"Selecionando Registros..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho	       					         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT SUM(JA7.JA7_NUMVAG) VAGASD, 0  VAGASN , "
cQuery += "JA6.JA6_CODIGO CODPRO , JA6.JA6_DESC  DCODPR , JA6.JA6_ANOLET ANO , JA6.JA6_PERLET PERIOD, "
cQuery += "JA6.JA6_TIPO TIPO     , JAH.JAH_CURSO CURSO  , JAH.JAH_TURNO TURNO, JAF.JAF_DESC DCURSO  , "
cQuery += "JAF.JAF_AREA AREA "
                                                      		
cQuery += "From  "+RetSQLName("JA6")+" JA6, " + RetSQLName("JAH") + " JAH, " 
cQuery += RetSQLName("JAF")+" JAF, " + RetSQLName("JA7") + " JA7 "

cQuery += " Where JA6.JA6_FILIAL  = '" + xFilial("JA6") +"' and "
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and "
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and "				
cQuery += " JA7.JA7_FILIAL  = '" + xFilial("JA7") +"' and "

cQuery += " JA6.JA6_CODIGO Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JA7.JA7_CODIGO Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JAH.JAH_CURSO  Between '" + mv_par03+ "' and '" + mv_par04 + "' "	
cQuery += " and JAF.JAF_COD    Between '" + mv_par03+ "' and '" + mv_par04 + "' "		   	
cQuery += " and JA6.JA6_ANOLET Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += " and JA6.JA6_PERLET Between '" + mv_par07+ "' and '" + mv_par08 + "' "	   
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par09+ "' and '" + mv_par10 + "' "	
cQuery += " and JAH.JAH_TURNO  Between '" + mv_par11+ "' and '" + mv_par12 + "' "		
cQuery += " and JAF.JAF_AREA   Between '" + mv_par13+ "' and '" + mv_par14 + "' "
cQuery += " and JA6.JA6_TIPO   Between '" + mv_par15+ "' and '" + mv_par16 + "' "    
cQuery += " and JAF.JAF_ATIVO  = '1' "
cQuery += " and JAH.JAH_TURNO IN("+cSqlDiurno+") "
	
cQuery += " and JA6.JA6_CODIGO = JA7.JA7_CODIGO "
cQuery += " and JA7.JA7_CODCUR = JAH.JAH_CODIGO  "
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD    "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "

cQuery += " and JA6.D_E_L_E_T_ <> '*' "
cQuery += " and JAH.D_E_L_E_T_ <> '*' "
cQuery += " and JA7.D_E_L_E_T_ <> '*' "
cQuery += " and JAF.D_E_L_E_T_ <> '*' "

cQuery += " Group by JA6.JA6_CODIGO, JA6.JA6_DESC, JA6.JA6_PERLET, JAF.JAF_AREA, JAH.JAH_CURSO, JAH.JAH_TURNO,"
cQuery += " JA6.JA6_ANOLET, JA6.JA6_TIPO, JAF.JAF_DESC"

cQuery += " UNION "

cQuery += "SELECT 0 VAGASD, SUM(JA7.JA7_NUMVAG)   VAGASN, "
cQuery += "JA6.JA6_CODIGO CODPRO , JA6.JA6_DESC   DCODPR, JA6.JA6_ANOLET ANO , JA6.JA6_PERLET PERIOD, "
cQuery += "JA6.JA6_TIPO TIPO     , JAH.JAH_CURSO  CURSO , JAH.JAH_TURNO  TURNO, JAF.JAF_DESC DCURSO , "
cQuery += "JAF.JAF_AREA AREA "

cQuery += "From  "+RetSQLName("JA6")+" JA6, " + RetSQLName("JAH") + " JAH, " 
cQuery += RetSQLName("JAF")+" JAF, " + RetSQLName("JA7") + " JA7 "

cQuery += " Where JA6.JA6_FILIAL  = '" + xFilial("JA6") +"' and "
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and "
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and "				
cQuery += " JA7.JA7_FILIAL  = '" + xFilial("JA7") +"' and "

cQuery += " JA6.JA6_CODIGO Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JA7.JA7_CODIGO Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JAH.JAH_CURSO  Between '" + mv_par03+ "' and '" + mv_par04 + "' "	
cQuery += " and JAF.JAF_COD    Between '" + mv_par03+ "' and '" + mv_par04 + "' "	
cQuery += " and JA6.JA6_ANOLET Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += " and JA6.JA6_PERLET Between '" + mv_par07+ "' and '" + mv_par08 + "' "	   
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par09+ "' and '" + mv_par10 + "' "		
cQuery += " and JAH.JAH_TURNO  Between '" + mv_par11+ "' and '" + mv_par12 + "' "		
cQuery += " and JAF.JAF_AREA   Between '" + mv_par13+ "' and '" + mv_par14 + "' "
cQuery += " and JA6.JA6_TIPO   Between '" + mv_par15+ "' and '" + mv_par16 + "' "
cQuery += " and JAF.JAF_ATIVO  = '1' "
cQuery += " and JAH.JAH_TURNO IN("+cSqlNoturno+") "
	
cQuery += " and JA6.JA6_CODIGO = JA7.JA7_CODIGO "
cQuery += " and JA7.JA7_CODCUR = JAH.JAH_CODIGO "
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD    "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "

cQuery += " and JA6.D_E_L_E_T_ <> '*' "
cQuery += " and JAH.D_E_L_E_T_ <> '*' "
cQuery += " and JA7.D_E_L_E_T_ <> '*' "
cQuery += " and JAF.D_E_L_E_T_ <> '*' "

cQuery += " Group by JA6.JA6_CODIGO, JA6.JA6_DESC, JA6.JA6_PERLET, JAF.JAF_AREA, JAH.JAH_CURSO, JAH.JAH_TURNO,"
cQuery += " JA6.JA6_ANOLET, JA6.JA6_TIPO, JAF.JAF_DESC"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)

SQL->( dbGoTop() )
SQL->( dbEval( { || nCont ++ } ) )
SQL->( dbGoTop() )                

ProcRegua( nCont )

While SQL->( ! EoF() )
                  
 	cCodPro := SQL->CODPRO
 	cArea   := SQL->AREA
 	cCurso  := SQL->CURSO

	While SQL->( ! EoF() .And. CODPRO == cCodPro .And. AREA == cArea .And. CURSO == cCurso )
        
		IncProc()

		lExiste := TRB->( dbSeek( SQL->CODPRO + SQL->AREA + SQL->CURSO + SQL->ANO + SQL->PERIOD + SQL->TIPO ) )
		
		RecLock( "TRB", ! lExiste )
		
		if ! lExiste
		     TRB->CODPRO := SQL->CODPRO
		     TRB->DCODPR := SQL->DCODPR
		     TRB->CURSO  := SQL->CURSO
		     TRB->DCURSO := SQL->DCURSO
		     TRB->AREA   := SQL->AREA
		     TRB->DAREA  := Posicione( "JAG", 1, xFilial("JAG") + SQL->AREA, "JAG_DESC" )
		     TRB->ANO    := SQL->ANO
		     TRB->PERIOD := SQL->PERIOD
		     TRB->TIPO   := SQL->TIPO
		     TRB->TURNO  := SQL->TURNO
		endif
		
		TRB->VAGASD += SQL->VAGASD
		TRB->VAGASN += SQL->VAGASN
		                   
		TRB->( MsUnlock() )
		
		SQL->( dbSkip() )
                          
	EndDo
     
EndDo

SQL->( dbCloseArea() )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PROCREL820³ Autor ³ Priscila Arruda Prado ³ Data ³ 17/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PROCREL820()    										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR820   	  							                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PROCREL820(lEnd,titulo,wnRel,tamanho)
Local cArea      := ""
Local cCurso     := ""
Local li         := 80
Local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local cabec1     := ""
Local cabec2     := ""

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())

cArea := TRB->AREA
cProc := TRB->CODPRO

While TRB->(!Eof())
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0011 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	                  
	if li > 55 .Or. TRB->( CODPRO + AREA ) # cProc + cArea
		If lACALogo
			Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(""))
		Else
			Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
		Endif
		li := 07                                           
		// Proc. Seletivo :
		@ li, 000 PSAY STR0015 + TRB->CODPRO + " - " + TRB->DCODPR
		li++              
		// Area           :
		@ li, 000 PSAY STR0016 + TRB->AREA + " - " + TRB->DAREA
		li ++                        
		@ li,000 PSAY __PrtThinLine()
		li ++
		cArea := TRB->AREA
		cProc := TRB->CODPRO
	endif	

	@ li,000 PSAY STR0012 + TRB->CURSO + " - " + TRB->DCURSO //"Curso: "
	li++
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSAY STR0013  //"Ano/Período  Tipo                                                  Vagas"
	li++
	@ li,000 PSAY STR0014  //"                                                             Diurno     Noturno"
	li++
	@ li,000 PSAY __PrtThinLine()                                                      
    li++ 

    cCurso := TRB->CURSO

    While TRB->( ! EoF() .And. cProc + cArea + cCurso == CODPRO + AREA + CURSO )
		if li > 55
			exit
		endif
		IncRegua()
		@ li,000 PSAY TRB->ANO + "/" + TRB->PERIOD
		@ li,014 PSAY AllTrim(Tabela("FV",TRB->TIPO,.F.))
		@ li,060 PSAY TRB->VAGASD Picture "@E 99,999" 
		@ li,071 PSAY TRB->VAGASN Picture "@E 99,999" 
	    li++
		@ li,000 PSAY __PrtThinLine()
		li++ 
		TRB->(dbSkip())
	Enddo

Enddo

If li <> 80
	roda(0,"",Tamanho)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

Return
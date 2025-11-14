#INCLUDE "ACAR100.CH" 
#include "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR100  ³ Autor ³ Gustavo Henrique      ³ Data ³ 14/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Ocorrencias       						      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Gestao Educacional   							          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR100()

Local cString:= "JBU"
Local aOrd	 := {}
Local titulo := STR0001 // "Relação de Ocorrências"
Local cDesc1 := STR0002 // "Emite a relação ocorrências por aluno e curso, "
Local cDesc2 := STR0003 // "conforme os parâmetros informados."
Local cDesc3 := ""
Local Tamanho:= "G"

Private cArqTmp := ""
Private aReturn := { STR0004, 1, STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administração"
Private cPerg   := "ACR100"
Private wnrel   := "ACAR100"
Private nomeprog:= "ACAR100"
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
//³ mv_par01	 // Unidade De ?                                 ³
//³ mv_par02	 // Unidade Ate ?                                ³
//³ mv_par03	 // Curso Padrao De ?                            ³
//³ mv_par04	 // Curso Padrao Ate ?                           ³
//³ mv_par05	 // Periodo Letivo De ?                          ³
//³ mv_par06	 // Periodo Letivo Ate ?                         ³
//³ mv_par07	 // Turma De ?                                   ³
//³ mv_par08	 // Turma Ate ?                                  ³
//³ mv_par09	 // Turno De ?                   				 ³
//³ mv_par10	 // Turno Ate ?         						 ³
//³ mv_par11	 //	RA De ?                                      ³
//³ mv_par12	 //	RA Ate ?                                     ³
//³ mv_par13	 //	Ano Letivo ?                                 ³
//³ mv_par14	 //	Periodo do Ano ?                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)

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
Processa({||ACATRB100() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL100(@lEnd,titulo,wnRel,tamanho)})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACAR100  º Autor ³ Gustavo Henrique   º Data ³  14/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Processa as ocorrencias do aluno, de acordo com os filtros º±±
±±º          ³ informados no pergunte.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACATRB100()

Local cQuery := ""

ProcRegua(3)

IncProc()

cQuery := "SELECT DISTINCT "
cQuery += "JAH.JAH_UNIDAD UNIDAD , JA3.JA3_DESLOC DUNIDAD , JAF.JAF_COD CURSO    , JAF.JAF_DESC DCURSO   , JAR.JAR_ANOLET ANOLET , "
cQuery += "JAR.JAR_PERIOD PERIOD , JAH.JAH_CODIGO CODCUR  , JAH.JAH_DESC DCODCUR , JAR.JAR_PERLET PERLET , JAR.JAR_HABILI HABILI , "
cQuery += "JAH.JAH_TURNO TURNO   , JBE.JBE_TURMA TURMA    , JBE.JBE_NUMRA NUMRA  , JA2.JA2_NOME NOME     , JBU.JBU_STATUS SITUAC , "
cQuery += "JBU.JBU_DTOCOR DTOCOR , JBU.JBU_TIPO TIPO      , SX5.X5_DESCRI DTIPO  , JBU.JBU_MEMO1 MEMO1 "

cQuery += "FROM "
cQuery += RetSQLName("JAH") + " JAH, " + RetSQLName("JA3") + " JA3, "
cQuery += RetSQLName("JAF") + " JAF, " + RetSQLName("JAR") + " JAR, "
cQuery += RetSQLName("JBE") + " JBE, " + RetSQLName("JA2") + " JA2, "
cQuery += RetSQLName("JBU") + " JBU, " + RetSQLName("SX5") + " SX5 "

cQuery += "WHERE "
cQuery += "JAH.JAH_FILIAL = '" + xFilial("JAH") + "' and "
cQuery += "JAF.JAF_FILIAL = '" + xFilial("JAF") + "' and "
cQuery += "JAR.JAR_FILIAL = '" + xFilial("JAR") + "' and "
cQuery += "JA3.JA3_FILIAL = '" + xFilial("JA3") + "' and "
cQuery += "JBE.JBE_FILIAL = '" + xFilial("JBE") + "' and "
cQuery += "JA2.JA2_FILIAL = '" + xFilial("JA2") + "' and "
cQuery += "JBU.JBU_FILIAL = '" + xFilial("JBU") + "' and "
cQuery += "SX5.X5_FILIAL  = '" + xFilial("SX5") + "' and "
cQuery += "JAF.JAF_COD    between '" + mv_par03 + "' and '" + mv_par04 + "' and "
cQuery += "JAH.JAH_CURSO  between '" + mv_par03 + "' and '" + mv_par04 + "' and "
cQuery += "JAH.JAH_UNIDAD between '" + mv_par01 + "' and '" + mv_par02 + "' and "
cQuery += "JAH.JAH_TURNO  between '" + mv_par09 + "' and '" + mv_par10 + "' and "
cQuery += "JAR.JAR_ANOLET = '" + mv_par13 + "' and "
cQuery += "JAR.JAR_PERIOD = '" + mv_par14 + "' and "
cQuery += "JAR.JAR_PERLET between '" + mv_par05 + "' and '" + mv_par06 + "' and "
cQuery += "JBE.JBE_NUMRA  between '" + mv_par11 + "' and '" + mv_par12 + "' and "
cQuery += "JBE.JBE_PERLET between '" + mv_par05 + "' and '" + mv_par06 + "' and "
cQuery += "JBE.JBE_TURMA  between '" + mv_par07 + "' and '" + mv_par08 + "' and "
cQuery += "JBE.JBE_ANOLET = '" + mv_par13 + "' and "
cQuery += "JBE.JBE_PERIOD = '" + mv_par14 + "' and "
cQuery += "JAH.JAH_CURSO = JAF.JAF_COD and "
cQuery += "JAH.JAH_VERSAO = JAF.JAF_VERSAO and "
cQuery += "JA3.JA3_CODLOC = JAH.JAH_UNIDAD and "
cQuery += "JAR.JAR_CODCUR = JAH.JAH_CODIGO and "
cQuery += "JBE.JBE_CODCUR = JAR.JAR_CODCUR and "
cQuery += "JBE.JBE_PERLET = JAR.JAR_PERLET and "
cQuery += "JBE.JBE_HABILI = JAR.JAR_HABILI and "
cQuery += "JA2.JA2_NUMRA = JBE.JBE_NUMRA and "
cQuery += "JBU.JBU_NUMRA = JBE.JBE_NUMRA and "
cQuery += "JBU.JBU_CODCUR = JBE.JBE_CODCUR and "
cQuery += "JBU.JBU_PERLET = JBE.JBE_PERLET and "
cQuery += "JBU.JBU_HABILI = JBE.JBE_HABILI and "
cQuery += "JBU.JBU_TURMA = JBE.JBE_TURMA and "
cQuery += "SX5.X5_TABELA = 'FA' and "
cQuery += "SX5.X5_CHAVE = JBU.JBU_TIPO and "

cQuery += "JAH.D_E_L_E_T_ <> '*' and "
cQuery += "JA3.D_E_L_E_T_ <> '*' and "
cQuery += "JAF.D_E_L_E_T_ <> '*' and "
cQuery += "JAR.D_E_L_E_T_ <> '*' and "
cQuery += "JBE.D_E_L_E_T_ <> '*' and " 
cQuery += "JA2.D_E_L_E_T_ <> '*' and "
cQuery += "JBU.D_E_L_E_T_ <> '*' and "
cQuery += "SX5.D_E_L_E_T_ <> '*' "

cQuery += "ORDER BY JAH.JAH_UNIDAD, JAF.JAF_COD "

IncProc()

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
TcSetField("TRB","DTOCOR","D",8,0)
             
IncProc()

Return( NIL )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACAR100  º Autor ³ Gustavo Henrique   º Data ³  15/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Imprime as ocorrencias por aluno e curso.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PROCREL100(lEnd,titulo,wnRel,tamanho)

local aSx3Box    := RetSX3Box( Posicione( "SX3", 2, "JBU_STATUS", "X3CBox()" ),,, 1 )
local aMemo      := {}
local cUnidade   := ""
local cCurso     := ""
local cabec1     := ""
local cabec2     := ""
local cbCont     := ""
local cbTXT      := ""
local cDesSit    := ""
local li         := 80
local nInd       := 0
local nTotUnid   := 0
local nTotCurso  := 0
local nTotGUnid  := 0
local nTotGCurso := 0
local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

/*
0  	  1	    2 	      3         4	  5	    6         7		8	  9	    0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6
012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Unidade      : XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
Curso Padrão : XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Curso Vigente                            Série  Habilitação                   Turma  Turno       Nome                                              Situação        Data      Tipo             Motivo
XXXXXXXXXXXXXXXXXXXXXX (999999999999999) XX  XXXXXXXXXXXXXXXXXXXX (999999)    XXXXXX XXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX (XXXXXXXXXXXXXXX)  XXXXXXXXXXXXXXX XX/XX/XX  XXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
*/
                      
cbTxt  := Space(10)
cbCont := 00

Titulo := Titulo + " - " + STR0011 + RTrim( mv_par13 ) + RTrim( mv_par14 )
                        
DbSelectArea("TRB")

DbGoTop()
SetRegua(RecCount())

do while TRB->(!Eof())

	if lEnd
		li++
		@ PROW()+1,001 PSAY STR0012 //"CANCELADO PELO OPERADOR"
		Exit
	endif
	
	cUnidade := TRB->UNIDAD
    cCurso   := TRB->CURSO
             
   	if li > 50 
   
		If lACALogo
			Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDAD))
		Else
			Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
		Endif
		
		li := 06
		
	else	

	    li++
		@ li,000 PSAY __PrtThinLine()
		li++		
		
	endif	    
	
	// Unidade : 		|| Curso Padrão :
	@ li,000 PSAY STR0013 + RTrim( TRB->UNIDAD ) + " - " + RTrim( TRB->DUNIDAD )
	@ li,080 PSAY STR0014 + RTrim( TRB->CURSO ) + " - " + RTrim( TRB->DCURSO )
	li++
	
	@ li,000 PSAY __PrtThinLine()
	li++
	
	// Curso Vigente                      Série  Habilitação                   Turma  Turno       Nome                                              Situação        Data      Tipo             Motivo
	@ li,000 PSAY STR0015
    li++	

	@ li,000 PSAY __PrtThinLine()
	li++

  	do while TRB->( ! eof() .and. cUnidade + cCurso == UNIDAD + CURSO )

		IncRegua()

		if li <= 52
			aMemo := ACBrkLin( MSMM( TRB->MEMO1 ), 35 )
			for nInd := 1 to Len( aMemo )
				if nInd == 1
					// Descricao da situacao
					cDesSit := Upper( RTrim(aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->SITUAC } )][3]) )	
					@ li,000 PSAY Left( RTrim( TRB->DCODCUR ), 20 ) + "(" + AllTrim(TRB->CODCUR) + ")"
					@ li,038 PSAY TRB->PERLET
					@ li,041 PSAY RTrim( Left(Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC"), 20) ) + " (" + AllTrim( TRB->HABILI ) + ")"
					@ li,071 PSAY TRB->TURMA					
					@ li,079 PSAY Tabela( "F5", TRB->TURNO, .F. )					
					@ li,088 PSAY Left( RTrim( TRB->NOME ), 25 ) + " (" + AllTrim(TRB->NUMRA) + ")"					
					@ li,138 PSAY Iif( Empty( cDesSit ), " ", Left( cDesSit, 15 ) )					
					@ li,153 PSAY TRB->DTOCOR					
					@ li,164 PSAY Left( Tabela( "FA", TRB->TIPO, .F. ), 15 )					
				endif
				@ li,181 PSAY aMemo[nInd]				
				li++
			next nInd
		endif	     
		    
		nTotUnid  ++ 
		nTotCurso ++
		
		li ++

    	TRB->( dbSkip() )
		   		
	enddo    
	
	@ li,000 PSAY __PrtThinLine()
	li++
	
	if cUnidade + cCurso # TRB->( UNIDAD + CURSO )

		@ li,000 PSAY STR0016 + AllTrim( Str( nTotUnid ) )		// Total de Alunos por Unidade:
	    li ++
		nTotGUnid += nTotUnid
		nTotUnid  := 0

		@ li,000 PSAY STR0017 + AllTrim( Str( nTotCurso ) )	// Total de Alunos por Curso:
	    li ++
	    nTotGCurso += nTotCurso
		nTotCurso  := 0

	endif

	@ li,000 PSAY __PrtThinLine()
	li++
	
enddo

@ li,000 PSAY STR0018 + AllTrim( Str( nTotGUnid ) )		// Total Geral de Alunos por Unidade:
li ++	
@ li,000 PSAY STR0019 + AllTrim( Str( nTotGCurso ) )		// Total Geral de Alunos por Curso:
li++
@ li,000 PSAY __PrtThinLine()

if Li != 80
	roda(CbCont,cbtxt,Tamanho)
endif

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
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

Return( NIL )

#include "ACAR970.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAR970  บ Autor ณ Gustavo Henrique   บ Data ณ  17/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio de Alunos Matriculados por Unidade e Curso       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAR970()

local cString:= "JBE"
local aOrd	 := {}
local titulo := STR0001 // "Rela็ใo de Alunos Matriculados por Unidade e Curso"
local cDesc1 := STR0002 // "Emite a rela็ใo dos alunos matriculados nos cursos"
local cDesc2 := STR0003 // "e unidades, conforme os parโmetros informados."
local cDesc3 := ""
local Tamanho:= "M"

private cArqTmp := ""
private aReturn := { STR0004, 1, STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administra็ใo"
private cPerg   := "ACR970"
private wnrel   := "ACAR970"
private nomeprog:= "ACAR970"
private nLastKey:= 0
private m_pag   := 1

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ mv_par01  // Curso Padrao de                                 ณ
//ณ mv_par02  // Curso Padrao ate                                ณ
//ณ mv_par03  // Ano Letivo                                      ณ
//ณ mv_par04  // Periodo do Ano                                  ณ
//ณ mv_par05  // Area de                                         ณ
//ณ mv_par06  // Area ate                                        ณ
//ณ mv_par07  // Unidade de                                      ณ
//ณ mv_par08  // Unidade ate                                     ณ
//ณ mv_par09  // Turno de                                        ณ
//ณ mv_par10  // Turno ate                                       ณ
//ณ mv_par11  // Periodo Letivo de                               ณ
//ณ mv_par12  // Periodo Letivo ate        	                     ณ
//ณ mv_par13  // Habilitacao de                                  ณ
//ณ mv_par14  // Habilitacao ate                                 ณ
//ณ mv_par15  // Turma de                                        ณ
//ณ mv_par16  // Turma ate                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

AjustaSX1(cPerg)

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

// Chamada da rotina de armazenamento de dados...
Processa( { || ACATRB970() } )

// Chamada da rotina de impressao do relatขrio...
RptStatus( { |lEnd| PROCREL970( @lEnd, titulo, wnRel, tamanho ) } )

Return( NIL )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAR970  บ Autor ณ Gustavo Henrique   บ Data ณ  17/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Seleciona as quantidades de alunos matriculados x curso e  บฑฑ
ฑฑบ          ณ unidade.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACATRB970()

local cQuery  := ""
local nCont   := 0
local aCampos := {}    
local cArqTmp := ""

AAdd(aCampos,{"TRB_CURSO" ,"C", TamSX3("JAF_COD")[1],0})
AAdd(aCampos,{"TRB_VERSAO","C", TamSX3("JAF_VERSAO")[1],0})
AAdd(aCampos,{"TRB_DCURSO","C", TamSX3("JAF_DESC")[1],0})
AAdd(aCampos,{"TRB_UNIDAD","C", TamSX3("JAH_UNIDAD")[1],0})
AAdd(aCampos,{"TRB_DESLOC","C", TamSX3("JA3_DESLOC")[1],0})
AAdd(aCampos,{"TRB_CODCUR","C", TamSX3("JAH_CODIGO")[1],0})
AAdd(aCampos,{"TRB_DCODCU","C", TamSX3("JAH_DESC")[1],0})
AAdd(aCampos,{"TRB_DTMATR","D", 8,0})
AAdd(aCampos,{"TRB_TOTALU","N", 6,0})

cArqTmp := CriaTrab(aCampos,.T.)

dbUseArea( .T.,,cArqTmp, "TRB", .F., .F. )
IndRegua("TRB",cArqTmp,"TRB_UNIDAD + TRB_CURSO + TRB_VERSAO + TRB_CODCUR + DtoS( TRB_DTMATR )",,, STR0006) // "Selecionando alunos matriculados..."

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Arquivo de Trabalho	       					         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT "

cQuery += "JAF.JAF_COD CURSO, JAF.JAF_VERSAO VERSAO, JAF.JAF_DESC DCURSO, JAH.JAH_UNIDAD UNIDAD, "
cQuery += "JAH.JAH_CODIGO CODCUR, JAH.JAH_DESC DCODCUR, JBE.JBE_DTMATR DTMATR "

cQuery += "FROM "
cQuery += RetSQLName("JAF") + " JAF, " + RetSQLName("JAH") + " JAH, " + RetSQLName("JAR") + " JAR, "
cQuery += RetSQLName("JBE") + " JBE "

cQuery += "WHERE "
cQuery += "JAF.JAF_FILIAL = '" + xFilial("JAF") + "' AND "
cQuery += "JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND "
cQuery += "JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND "
cQuery += "JAR.JAR_FILIAL = '" + xFilial("JAR") + "' AND "
cQuery += "JAF.JAF_COD BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' AND "
cQuery += "JAF.JAF_AREA BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' AND "
cQuery += "JAR.JAR_ANOLET = '" + mv_par03 + "' AND "
cQuery += "JAR.JAR_PERIOD = '" + mv_par04 + "' AND "
cQuery += "JAR.JAR_PERLET BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' AND "
cQuery += "JAR.JAR_HABILI BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "' AND "
cQuery += "JAH.JAH_UNIDAD BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' AND "
cQuery += "JAH.JAH_TURNO BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' AND "
cQuery += "JBE.JBE_TURMA BETWEEN '" + mv_par15 + "' AND '" + mv_par16 + "' AND "
cQuery += "JAF.JAF_COD = JAH.JAH_CURSO AND "
cQuery += "JAF.JAF_VERSAO = JAH.JAH_VERSAO AND "
cQuery += "JAR.JAR_CODCUR = JAH.JAH_CODIGO AND "
cQuery += "JBE.JBE_CODCUR = JAH.JAH_CODIGO AND "
cQuery += "JBE.JBE_PERLET = JAR.JAR_PERLET AND "
cQuery += "JBE.JBE_HABILI = JAR.JAR_HABILI AND "
cQuery += "JBE.JBE_ATIVO = '1' AND "
cQuery += "JBE.JBE_SITUAC = '2' AND "
cQuery += "JAF.D_E_L_E_T_ <> '*' AND "
cQuery += "JAH.D_E_L_E_T_ <> '*' AND "
cQuery += "JAR.D_E_L_E_T_ <> '*' AND "
cQuery += "JBE.D_E_L_E_T_ <> '*' "
cQuery += "ORDER BY JAH.JAH_UNIDAD, JAF.JAF_COD, JAF.JAF_VERSAO, JAH.JAH_CODIGO, JBE.JBE_DTMATR"

If Select("SQL") > 0
	SQL->( dbCloseArea() )
EndIf

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
TcSetField("SQL","DTMATR","D",8,0)
       
SQL->( dbGoTop() )
count to nCont
SQL->( dbGoTop() )

ProcRegua( nCont )

Do While SQL->( ! EoF() )
       
	IncProc()

	if ! TRB->( dbSeek( SQL->( UNIDAD + CURSO + VERSAO + CODCUR + DtoS( DTMATR ) ) ) )

		RecLock( "TRB", .T. )
		TRB->TRB_UNIDAD := SQL->UNIDAD
		TRB->TRB_DESLOC := Posicione( "JA3", 1, xFilial("JA3") + SQL->UNIDAD, "JA3_DESLOC" )
		TRB->TRB_CURSO  := SQL->CURSO
		TRB->TRB_VERSAO := SQL->VERSAO
		TRB->TRB_DCURSO := SQL->DCURSO
		TRB->TRB_CODCUR := SQL->CODCUR
		TRB->TRB_DCODCU := SQL->DCODCUR
		TRB->TRB_DTMATR := SQL->DTMATR
		TRB->TRB_TOTALU := 1
		TRB->( MsUnlock() ) 
		
	else
	
		RecLock( "TRB", .F. )
		TRB->TRB_TOTALU  ++
		TRB->( MsUnlock() )
    
    endif
     
	SQL->( dbSkip() )

EndDo

SQL->( dbCloseArea() )
           
Return( NIL )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAR970  บ Autor ณ Gustavo Henrique   บ Data ณ  17/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Imprime as matriculas dos alunos x curso.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PROCREL970(lEnd,titulo,wnRel,tamanho)

local cabec1     := ""
local cabec2     := ""
local cbCont     := ""
local cbTXT      := ""
local cUnidade   := ""
local cCurso     := ""
local cCodCur    := ""
local cTitulo    := ""
local li         := 80
local nTotCurso  := 0    
local nTotUnid   := 0
local nTotGeral  := 0
local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

/*                                                                                                  1                                                                                                   2
0  	      1		    2 		  3		    4	      5		    6		  7		    8		  9		    0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6
012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Curso Vigente                                      Dt. Matricula  Quantidade

Curso : 999999 - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

999999 - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  99/99/9999          99999
*/                                                                                                                                                                 

cbTxt  := Space(10)
cbCont := 00

dbSelectArea("TRB")
dbGoTop()

SetRegua(LastRec())

do while TRB->(!Eof())

	IncRegua()

	if lEnd
		li++
		@ PROW()+1,001 PSAY STR0007 //"CANCELADO PELO OPERADOR"
		Exit
	endif

	if li > 55 .or. cCurso # TRB->TRB_CURSO .or. cUnidade # TRB->TRB_UNIDAD

		if nTotCurso > 0 .And. ( cCurso # TRB->TRB_CURSO .or. cUnidade # TRB->TRB_UNIDAD )
			li++
			@ li,000 PSAY STR0010 + AllTrim( Str( nTotCurso ) )	// Total no Curso :
			if cUnidade # TRB->TRB_UNIDAD
				li++				
				@ li,000 PSAY STR0012 + AllTrim( Str( nTotUnid ) )		// Total na Unidade :
				nTotUnid  := 0			   
			endif
			li++
			@ li,000 PSAY __PrtThinLine()
			li+=2
			nTotCurso := 0
		endif
		                                              
	   	if li > 55 .or. cUnidade # TRB->TRB_UNIDAD
	   		cTitulo := Titulo + " - " + TRB->( mv_par03 + "/" + mv_par04 )
			If lACALogo
				Cabec(cTitulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo())
			Else
				Cabec(cTitulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
			Endif   
			li := 07
			@ li,000 PSAY STR0011 + TRB->TRB_UNIDAD + " - " + TRB->TRB_DESLOC	// Unidade :
			li++
		endif

		@ li,000 PSAY STR0009 + RTrim( TRB->TRB_CURSO ) + " - " + TRB->TRB_DCURSO		// Curso :
		li++                         
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0008	// Curso Vigente                                      Dt. Matricula  Quantidade
		li++
		@ li,000 PSAY __PrtThinLine()
		li++		
		cUnidade := TRB->TRB_UNIDAD
		cCurso   := TRB->TRB_CURSO		    		
	endif	                             
	                           
	if cCodCur # TRB->TRB_CODCUR
		@ li,000 PSAY RTrim( TRB->TRB_CODCUR ) + " - " + Left( TRB->TRB_DCODCU, 40 )
		cCodCur := TRB->TRB_CODCUR	
	endif
		
	@ li,051 PSAY TRB->TRB_DTMATR
	@ li,071 PSAY Transform( TRB->TRB_TOTALU, "99999" )
		
	li ++
	
	nTotCurso += TRB->TRB_TOTALU
	nTotUnid  += TRB->TRB_TOTALU
	nTotGeral += TRB->TRB_TOTALU
	
   	TRB->( dbSkip() )
	
enddo

if Li != 80
	li++                         
	// Total no Curso   :
	@ li,000 PSAY STR0010 + AllTrim( Str( nTotCurso ) )
	li++                    
	// Total na Unidade :
	@ li,000 PSAY STR0012 + AllTrim( Str( nTotUnid ) )
	li++
	// Total Geral :
	@ li,000 PSAY STR0013 + AllTrim( Str( nTotGeral ) )
	li++
	@ li,000 PSAY __PrtThinLine()	
	roda(CbCont,cbtxt,Tamanho)
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Apaga arquivos tempor rios							         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("TRB")

TRB->( dbCloseArea() )

Ferase(cArqTmp+GetDbExtension())
Ferase(cArqTmp+OrdBagExt())

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ AjustaSX1 บ Autor ณ Gustavo Henrique  บ Data ณ 25/05/2004  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cria as perguntas utilizadas no relatorio.                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAR580                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX1( cPerg )

Local aPerg  := {}
Local nInd   := 0
Local nLen   := 0  
Local nTam   := 0

Aadd(aPerg,{"01","Curso Padrao de    ?","C",06,0,"G","","","","","","","J03"})
Aadd(aPerg,{"02","Curso Padrao ate   ?","C",06,0,"G","","ZZZZZZ","","","","","J03"})
Aadd(aPerg,{"03","Ano Letivo         ?","C",04,0,"G","","2004","","","","",""})
Aadd(aPerg,{"04","Periodo do Ano     ?","C",02,0,"G","","01","","","","",""})
Aadd(aPerg,{"05","Area de            ?","C",06,0,"G","","","","","","","JAG"})
Aadd(aPerg,{"06","Area ate           ?","C",06,0,"G","","ZZZZZZ","","","","","JAG"})
Aadd(aPerg,{"07","Unidade de         ?","C",06,0,"G","","","","","","","JA3"})
Aadd(aPerg,{"08","Unidade de         ?","C",06,0,"G","","ZZZZZZ","","","","","JA3"})
Aadd(aPerg,{"09","Turno de           ?","C",03,0,"G","","","","","","","F5"})
Aadd(aPerg,{"10","Turno ate          ?","C",03,0,"G","","ZZZ","","","","","F5"})
Aadd(aPerg,{"11","Periodo Letivo de  ?","C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"12","Periodo Letivo ate ?","C",02,0,"G","","ZZ","","","","",""})
Aadd(aPerg,{"13","Habilitacao de     ?","C",06,0,"G","","","","","","","J50"})
Aadd(aPerg,{"14","Habilitacao ate    ?","C",06,0,"G","","ZZZZZZ","","","","","J50"})
Aadd(aPerg,{"15","Turma de           ?","C",03,0,"G","","","","","","",""})
Aadd(aPerg,{"16","Turma ate          ?","C",03,0,"G","","ZZZ","","","","",""})

nLen := Len( aPerg )            

SX1->( dbSetOrder(1) )          
nTam:=Len(SX1->X1_GRUPO)                  
for nInd := 1 To nLen        
	if SX1->( ! dbSeek( Padr(cPerg,nTam) + aPerg[nInd,1], .F. ) )
		RecLock( "SX1", .T. )
		SX1->X1_GRUPO	:= cPerg
		SX1->X1_ORDEM	:= aPerg[nInd,1]
		SX1->X1_PERGUNT	:= aPerg[nInd,2]
		SX1->X1_VARIAVL	:= "mv_ch" + if( Val(aPerg[nInd,1]) < 10, Str(Val(aPerg[nInd,1]),1), Lower(chr(55+Val(aPerg[nInd,1]))) )
		SX1->X1_TIPO	:= aPerg[nInd,3]
		SX1->X1_TAMANHO	:= aPerg[nInd,4]
		SX1->X1_DECIMAL	:= aPerg[nInd,5]
		SX1->X1_GSC		:= aPerg[nInd,6]
		SX1->X1_VAR01	:= "mv_par" + aPerg[nInd,1]
		SX1->X1_DEF01	:= aPerg[nInd,7]
		SX1->X1_CNT01	:= aPerg[nInd,8]
		SX1->X1_DEF02	:= aPerg[nInd,9]
		SX1->X1_DEF03	:= aPerg[nInd,10]
		SX1->X1_DEF04	:= aPerg[nInd,11]
		SX1->X1_DEF05	:= aPerg[nInd,12]
		SX1->X1_F3		:= aPerg[nInd,13]
		SX1->( msUnlock() )
	endif
next nInd

Return( .T. )

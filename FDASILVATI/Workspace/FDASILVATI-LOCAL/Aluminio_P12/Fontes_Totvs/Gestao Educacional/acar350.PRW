#INCLUDE "acar350.ch" 
#include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR350	³ Autor ³ Priscila Arruda Prado ³ Data ³ 01/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite as etiquetas para os envelopes do kit de re-matricula³±±
±±³          ³ conforme parametros informados.                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAR350()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

_cArqTmp  := ""
cString   := "JA2"
aOrd	  := {OemtoAnsi(STR0001),OemtoAnsi(STR0002)} //"RA do Aluno"###"Nome do Aluno"
nLastKey  := 0
m_pag     := 1
wnrel	  := "ACAR350"
titulo	  := OemtoAnsi(STR0003) //"Etiquetas - Kit Re-Matricula"
cDesc1	  := OemtoAnsi(STR0004) //"Emite as etiquetas para envelopes do Kit Re-Matricula,"
cDesc2	  := OemtoAnsi(STR0005) //"conforme os parametros informados"
cDesc3    := ""
aReturn   := { OemtoAnsi(STR0006), 1,OemtoAnsi(STR0007), 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
cPerg     := "ACR350"
cOrder    := ""
nomeprog  := "ACAR350"			
_cTamanho := "P"

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,_cTamanho)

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
Processa({||ACATRB350() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({||PROCREL350() })

DbSelectArea( "JA2" )
RetIndex("JA2")
DbSelectArea("JAF")
RetIndex("JAF")
DbSelectArea("JBE")
RetIndex("JBE")

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB350³ Autor ³ Priscila Arruda Prado ³ Data ³ 01/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Especifico Academico              				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³									        ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ACATRB350()
Local cQuery   := ""
Local _cArqTmp := ""
Local _aCampos := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			            			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(_aCampos,{"RA"           ,"C",015,0})
Aadd(_aCampos,{"NOME"         ,"C",030,0})
Aadd(_aCampos,{"CURSO"        ,"C",006,0})
Aadd(_aCampos,{"DCURSO"       ,"C",030,0})
Aadd(_aCampos,{"SERIE"        ,"C",002,0})
Aadd(_aCampos,{"HABILI"       ,"C",006,0})
Aadd(_aCampos,{"TURMA"        ,"C",003,0})

_cArqTmp := CriaTrab(_aCampos,.T.)
dbUseArea( .T.,,_cArqTmp, "TRB", .F., .F. )

If aReturn[8]== 1
	IndRegua ( "TRB",_cArqTmp,"RA",,,OemtoAnsi(STR0008)) //"Selecionando Registros TRB....."
	cOrder := "JA2.JA2_NUMRA"
Else
	IndRegua ( "TRB",_cArqTmp,"NOME",,,OemtoAnsi(STR0008)) //"Selecionando Registros TRB....."
	cOrder := "JA2.JA2_NOME"
Endif
                                   
cQuery := "SELECT " 
cQuery += "JA2.JA2_NUMRA  RA    , JA2.JA2_NOME  NOME   , " 
cQuery += "JBE.JBE_CODCUR CURSO , JBE.JBE_PERLET SERIE , "
cQuery += "JBE.JBE_TURMA  TURMA , JAF.JAF_DESC  DCURSO , JBE.JBE_HABILI HABILI "

cQuery += "From  "+RetSQLName("JA2")+" JA2, " +RetSQLName("JBE")+" JBE, "+RetSQLName("JAF")+" JAF "
cQuery += " Where JA2.JA2_FILIAL  = '" + xFilial("JA2") +"'"
cQuery += " and JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'"
cQuery += " and JBE.JBE_FILIAL  = '" + xFilial("JBE") +"'"	
cQuery += " and    JA2.JA2_NUMRA  Between '" + mv_par01+ "' and '" + mv_par02 + "'"
cQuery += " and    JA2.JA2_NOME   Between '" + mv_par03+ "' and '" + mv_par04 + "'" 
cQuery += " and    JAF.JAF_COD    Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and    JBE.JBE_CODCUR Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JA2.D_E_L_E_T_ <> '*' "
cQuery += " and JAF.D_E_L_E_T_ <> '*' "	
cQuery += " and JBE.D_E_L_E_T_ <> '*' Order by " + cOrder
cQuery := ChangeQuery(cQuery)                           
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQJ", .F., .T.)

DbSelectArea ("SQJ")
DbGoTop()
While !Eof()
	DbSelectArea( "TRB" )
	RecLock( "TRB",.T. )      

		TRB->RA      	   := SQJ->RA       
		TRB->NOME         := SQJ->NOME
		TRB->CURSO        := SQJ->CURSO    
	    TRB->DCURSO       := SQJ->DCURSO                                      
		TRB->SERIE        := SQJ->SERIE
		TRB->HABILI       := SQJ->HABILI
	    TRB->TURMA        := SQJ->TURMA 

	MsUnlock() 
	DbSelectArea("SQJ")
	Dbskip()
Enddo

Return        

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PROCREL350 º Autor ³Priscila A. Prado   º Data ³ 01/02/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Impressao das Etiquetas do Kit Re-Matricula.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³  														  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Academico                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PROCREL350()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aDriver    := ReadDriver()
Local aColuna    := { 002, 048 } 
Local nEtiquetas := 0
Local nLiB       := 2
Local aTrab      := {}
Local Opr 
li := 6

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao usando caracter comprimido.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//@ li,000 PSAY + &(aDriver[3])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le o Arquivo de Trabalho p/ imprimir as Etiquetas.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
SetRegua(LastRec())
dbGoTop()            

While !Eof()
	While !Eof() .And. Len(aTrab) < 2
		IncRegua()
		AADD(aTrab,{TRB->RA,TRB->NOME,TRB->DCURSO,TRB->SERIE,TRB->TURMA,TRB->HABILI})
		dbSelectArea("TRB")
    	Dbskip()
	Enddo		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salta a pagina.                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

  	If nEtiquetas == 6
		nEtiquetas := 0
		li := li + 2
		@ li, 0 PSAY " "
		li := 6
		nLiB := 2		
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao dos dados do candidato na Etiqueta.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPr := ReturnPrtObj()
    MSBAR("CODE128",  nLiB  ,  1 ,aTrab[1][1],oPr,NIL,NIL,NIL,NIL,NIL,NIL,NIL,"A")

    If Len(aTrab) > 1
		oPr := ReturnPrtObj()
      	MSBAR("CODE128",  nLiB  ,  12 ,aTrab[2][1],oPr,NIL,NIL,NIL,NIL,NIL,NIL,NIL,"A")
    Endif

    nLiB+=4
	@ li,aColuna[1] PSAY aTrab[1][1]
	@ li,aColuna[2] PSAY Iif(Len(aTrab) > 1, aTrab[2][1], "")
	li+=3
	@ li,aColuna[1] PSAY aTrab[1][2] + " - " +  aTrab[1][3]
	@ li,aColuna[2] PSAY Iif(Len(aTrab) > 1, aTrab[2][2] + " - " + aTrab[1][3], "")
	li++
	@ li,aColuna[1] PSAY  aTrab[1][4] 
	@ li,aColuna[2] PSAY Iif(Len(aTrab) > 1,  aTrab[2][4] , "")
	li++
    @ li,aColuna[1]  PSAY OemtoAnsi(STR0012) + aTrab[1][5] + OemtoAnsi(STR0013) + aTrab[1][6] //"Serie: "###" Turma: "
    @ li,aColuna[2]  PSAY Iif(Len(aTrab) > 1, OemtoAnsi(STR0012) + aTrab[2][5] + OemtoAnsi(STR0013) + aTrab[2][6] , "") //"Serie: "###" Turma: "

    nEtiquetas++
    li+=8
    aTrab := {}

Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a impressao usando caracter normal.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ li,000 PSAY + &(aDriver[4])

dbSelectArea("TRB")

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
EndIf

MS_FLUSH()

DbSelectArea("SQJ")
DbCloseArea()

DbSelectarea("TRB")
DbCloseArea()

Return Nil
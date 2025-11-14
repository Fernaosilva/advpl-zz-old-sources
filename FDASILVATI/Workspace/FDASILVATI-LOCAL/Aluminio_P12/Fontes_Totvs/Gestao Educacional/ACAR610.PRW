#INCLUDE "Acar610.ch" 
#include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR610	³ Autor ³ Marcello Navarro      ³ Data ³ 19/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a estatistica TOTAL dos inscritos por processos      ³±±
±±³          ³ seletivos, local de inscricao, Campus e curso.             ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³                                          ³ Data ³ 26/04/02 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR610()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cArqTmp  := ""
cString  := "JA1"
aOrd	   := {}
nLastKey := 0
m_pag    := 1
wnrel	   := "ACAR610"
titulo	:= STR0001
cDesc1	:= STR0002
cDesc2	:= STR0003
cDesc3   := ""
aReturn  := { STR0004, 1,STR0005, 2, 2, 1, "",1 }
cPerg    := "ACR610"
nomeprog := "ACAR610"			
cTamanho := "M"
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Unidade De                                    ³
//³ mv_par02	 // Unidade Ate                                   ³
//³ mv_par03	 // Processo Seletivo De                          ³
//³ mv_par04	 // Processo Seletivo Ate                         ³
//³ mv_par05	 // Local Inscricao De                            ³
//³ mv_par06	 // Local Inscricao Ate                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd)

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
Processa({||ACATRB9() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL9(@lEnd,titulo,wnRel,cTamanho)})

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB9  ³ Autor ³ Marcello Navarro      ³ Data ³ 19/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 		 ³ Especifico Academico              				   		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³                   				           ³ Data ³    		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ACATRB9()

Local cQuery     := ""




cQuery := "SELECT " 

cQuery += "JA1.JA1_PROSEL COD_PROSEL, JA1.JA1_LOCINS COD_LOCINS, JA1.JA1_CAMPUS COD_CAMPUS, "
cQuery += "JA1.JA1_CODINS, JA1.JA1_TIPO TREINEIRO, JA1.JA1_SEXO SEXO, JAH.JAH_CODIGO COD_CURSO, " 
cQuery += "JAH.JAH_TURNO TURNO, JAH.JAH_DESC DES_CURSO, JA31.JA3_DESLOC DES_CAMPUS, "
cQuery += "JA32.JA3_DESLOC DES_LOCINS, JA6.JA6_DESC DES_PROSEL "

cQuery += "FROM  "

cQuery += RetSQLName("JA1") + " JA1, "
cQuery += RetSQLName("JAH") + " JAH, "
cQuery += RetSQLName("JA3") + " JA31, "
cQuery += RetSQLName("JA3") + " JA32, "
cQuery += RetSQLName("JA6") + " JA6, "
cQuery += RetSQLName("JAX") + " JAX  "

cQuery += "WHERE "

cQuery += "JA1.JA1_FILIAL  = '" + xFilial("JA1") + "' AND "
  	cQuery += "JAH.JAH_FILIAL  = '" + xFilial("JAH") + "' AND "
cQuery += "JA31.JA3_FILIAL = '" + xFilial("JA3") + "' AND "            
cQuery += "JA32.JA3_FILIAL = '" + xFilial("JA3") + "' AND "     
cQuery += "JA6.JA6_FILIAL  = '" + xFilial("JA6") + "' AND "
cQuery += "JAX.JAX_FILIAL  = '" + xFilial("JAX") + "' AND "

cQuery += "JA1.D_E_L_E_T_ = ' ' AND "
cQuery += "JAH.D_E_L_E_T_ = ' ' AND "
cQuery += "JA31.D_E_L_E_T_ = ' ' AND "
cQuery += "JA32.D_E_L_E_T_ = ' ' AND "	
cQuery += "JA6.D_E_L_E_T_ = ' ' AND "
cQuery += "JAX.D_E_L_E_T_ = ' ' AND "

cQuery += "JA1.JA1_PROSEL BETWEEN '" + mv_par01+ "' AND '" + mv_par02 + "' AND "
cQuery += "JA1.JA1_LOCINS BETWEEN '" + mv_par03+ "' AND '" + mv_par04 + "' AND "
cQuery += "JA1.JA1_CAMPUS BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "' AND "

cQuery += "JA1.JA1_PROSEL = JA6.JA6_CODIGO AND "		 		
cQuery += "JA1.JA1_LOCAL  = JA31.JA3_CODLOC AND "
cQuery += "JA1.JA1_LOCINS = JA32.JA3_CODLOC AND "		 
cQuery += "JA1.JA1_CODINS = JAX.JAX_CODCAN AND "	
cQuery += "JAX.JAX_CODCUR = JAH.JAH_CODIGO AND "	
cQuery += "JAX.JAX_ITEM   = '01' "
           
cQuery += "ORDER BY JA1_PROSEL, JA1_LOCINS, JA1_CAMPUS, JAH_DESC"

cQuery := ChangeQuery(cQuery)     
            
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return        


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PROCREL9	³ Autor ³ Marcello Navarro      ³ Data ³ 06/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 						  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION PROCREL9(lEnd,titulo,wnRel,cTamanho)
Local nTipo	    := 0
Local cCurso    := ""                                       
Local cDescurso := "" 
Local lQuebra  := .F.
Local CbCont
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina			                 	        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li := 80
cabec1 := " "
cabec2 := " "
cabec3 := " "
cbTxt		:= Space(10)
cbCont	:= 00
*****        
*****      xxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx 99999 99999 99999 99999 99999 99999
*****	   0	       1         2		   3		    4		     5		   6		    7		     8		   9		   10	       11	     12		  13		14	  15	16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())

// Variaveis para quebra
nTMasInsc	:= 0
nTFemInsc	:= 0
nTMasTrei	:= 0
nTFemTrei	:= 0
lQuebra := .F.

DO While !Eof() 

	IncRegua()                      

  	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0012 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf                        

	cProSel 		:= TRB->COD_PROSEL
	cDesProsel 	:= TRB->COD_PROSEL + " - " + AllTrim( TRB->DES_PROSEL )

	nPMasInsc	:= 0
	nPFemInsc	:= 0
	nPMasTrei	:= 0
	nPFemTrei	:= 0


	DO WHILE cProsel == TRB->COD_PROSEL .AND. ! Eof() 
	
		cLocIns 		:= TRB->COD_LOCINS
		cDesLocIns 	:= TRB->COD_LOCINS + " - " + AllTrim( TRB->DES_LOCINS )

		nIMasInsc	:= 0
		nIFemInsc	:= 0
		nIMasTrei	:= 0
		nIFemTrei	:= 0

		DO WHILE cProsel == TRB->COD_PROSEL .AND. cLocIns == TRB->COD_LOCINS .AND. ! Eof() 
	
			cCampus 		:= TRB->COD_CAMPUS
			cDesCampus 	:= TRB->COD_CAMPUS + ' - ' + AllTrim( TRB->DES_CAMPUS )

			nCMasInsc	:= 0
			nCFemInsc	:= 0
			nCMasTrei	:= 0
			nCFemTrei	:= 0

			IF li <= 55 .AND. ! lQuebra
	         @ li,000 PSAY STR0011 + cDesCampus
				li+=2
			ENDIF
			
			DO WHILE cProsel == TRB->COD_PROSEL .AND. cLocIns == TRB->COD_LOCINS .AND. cCampus == TRB->COD_CAMPUS .AND. ! Eof() 
		
				cCurso		:= TRB->COD_CURSO
				cDesCurso 	:= TRB->COD_CURSO + ' ' + AllTrim( TRB->DES_CURSO ) + ' (' + AllTrim( Tabela("F5",TRB->TURNO,.F.) ) + ')'

				nMasInsc		:= 0
				nFemInsc		:= 0
				nMasTrei		:= 0
				nFemTrei		:= 0

				DO WHILE cProsel == TRB->COD_PROSEL .AND. cLocIns == TRB->COD_LOCINS .AND. cCampus == TRB->COD_CAMPUS .AND. ;
							cCurso  == TRB->COD_CURSO .AND. ! Eof() 

			      IF TRB->SEXO == '1'
			      	nMasInsc++
			      	nCMasInsc++
			      	nIMasInsc++
			      	nPMasInsc++
			      	nTMasInsc++
						IF TRB->TREINEIRO == "1"
							nMasTrei++
							nCMasTrei++
							nIMasTrei++
							nPMasTrei++
							nTMasTrei++
						ENDIF
			     	ELSE 	 
			      	nFemInsc++
			      	nCFemInsc++
			      	nIFemInsc++
			      	nPFemInsc++
			      	nTFemInsc++
						IF TRB->TREINEIRO == "1"
							nFemTrei++
							nCFemTrei++
							nIFemTrei++
							nPFemTrei++
							nTFemTrei++
						ENDIF
					ENDIF		

					DbSkip()

				ENDDO					

				IF li > 55 .OR. lQuebra
					lQuebra := .F.
			  		cabec1  := STR0009 + cDesProSel
			  		cabec2  := STR0010 + cDesLocIns
					Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
					li := 09
					@ li,000   PSAY STR0007
					@ ++li,000 PSAY STR0008
					@ ++li,000 PSAY __PrtThinLine()
		         @ ++li,000 PSAY STR0011 + cDesCampus
					li+=2
				Endif  

				@ li, 000 PSAY cDesCurso
				@ li, 061 PSAY nMasInsc					PICTURE '99999'
				@ li, 067 PSAY nFemInsc					PICTURE '99999'
				@ li, 073 PSAY nMasInsc + nFemInsc	PICTURE '99999'
				@ li, 079 PSAY nMasTrei					PICTURE '99999'
				@ li, 085 PSAY nFemTrei					PICTURE '99999'
				@ li, 092 PSAY nMasTrei + nFemTrei	PICTURE '99999'
				li++

			ENDDO		

			li++
			@ li, 000 PSAY STR0013 + cDesCampus //'TOTAL Campus '
			@ li, 061 PSAY nCMasInsc					PICTURE '99999'
			@ li, 067 PSAY nCFemInsc					PICTURE '99999'
			@ li, 073 PSAY nCMasInsc + nCFemInsc	PICTURE '99999'
			@ li, 079 PSAY nCMasTrei					PICTURE '99999'
			@ li, 085 PSAY nCFemTrei					PICTURE '99999'
			@ li, 092 PSAY nCMasTrei + nCFemTrei	PICTURE '99999'
			@ ++li,000 PSAY __PrtThinLine()
			li++
		ENDDO		

		li++
		@ li, 000 PSAY STR0014 + cDesLocIns //'TOTAL Local de Inscricao '
		@ li, 061 PSAY nIMasInsc					PICTURE '99999'
		@ li, 067 PSAY nIFemInsc					PICTURE '99999'
		@ li, 073 PSAY nIMasInsc + nIFemInsc	PICTURE '99999'
		@ li, 079 PSAY nIMasTrei					PICTURE '99999'
		@ li, 085 PSAY nIFemTrei					PICTURE '99999'
		@ li, 092 PSAY nIMasTrei + nIFemTrei	PICTURE '99999'
		@ ++li,000 PSAY __PrtThinLine()
		lQuebra := .T.

	ENDDO

	li++
	@ li, 000 PSAY STR0015 + cDesProSel //'TOTAL Processo Seletivo '
	@ li, 061 PSAY nPMasInsc					PICTURE '99999'
	@ li, 067 PSAY nPFemInsc					PICTURE '99999'
	@ li, 073 PSAY nPMasInsc + nIFemInsc	PICTURE '99999'
	@ li, 079 PSAY nPMasTrei					PICTURE '99999'
	@ li, 085 PSAY nPFemTrei					PICTURE '99999'
	@ li, 092 PSAY nPMasTrei + nIFemTrei	PICTURE '99999'
	@ ++li,000 PSAY __PrtThinLine()
	li++

	lQuebra := .T.

ENDDO	

If Li != 80
	@ li, 000 PSAY STR0016 //'TOTAL GERAL'
	@ li, 061 PSAY nTMasInsc					PICTURE '99999'
	@ li, 067 PSAY nTFemInsc					PICTURE '99999'
	@ li, 073 PSAY nTMasInsc + nTFemInsc	PICTURE '99999'
	@ li, 079 PSAY nTMasTrei					PICTURE '99999'
	@ li, 085 PSAY nTFemTrei					PICTURE '99999'
	@ li, 092 PSAY nTMasTrei + nTFemTrei	PICTURE '99999'
	@ ++li,000 PSAY __PrtThinLine()
	roda(CbCont,cbtxt,cTamanho)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

Return Nil
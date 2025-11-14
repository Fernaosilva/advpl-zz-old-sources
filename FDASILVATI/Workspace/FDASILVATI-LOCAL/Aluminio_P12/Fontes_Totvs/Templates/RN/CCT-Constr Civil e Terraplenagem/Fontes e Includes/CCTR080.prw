#include "CCTR080.ch"
#INCLUDE "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR080   ³ Autor ³Rodrigo Antonio	     ³ Data ³ 26.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Apontamentos de Recursos do Projeto por frente              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR080()
Local cDesc1         := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0003 //"Apontamentos de Recursos do Projeto"
Local titulo         := STR0003 //"Apontamentos de Recursos do Projeto"
Local nLin           := 80

Local Cabec1         := ""
Local Cabec2         := ""
Local aOrd           := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "CCTR080" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { STR0004, 1, STR0005, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cPerg        := "CCT080"
Private CbTxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "CCTR080" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "AFU"

Cabec1 := ""
/*
PMSUpdField("SX1", 1, "PMR25003", "X1_TAMANHO", 15, 6)
PMSUpdField("SX1", 1, "PMR25004", "X1_TAMANHO", 15, 6)
*/
dbSelectArea("AF8")
dbSetOrder(1)
dbSeek(xFilial("AF8"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as Perguntas Selecionadas                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto de  ?                                               ³
//³ MV_PAR02 : Projeto ate ?                                               ³
//³ MV_PAR03 : Recurso de  ?                                               ³
//³ MV_PAR04 : Recurso ate ?                                               ³
//³ MV_PAR05 : Data de     ?                                               ³
//³ MV_PAR06 : Data ate    ?                                               ³
//³ MV_PAR07 : Quebra      ?  1 - Por Recurso / 2 - Por Projeto /          ³
//³ MV_PAR08 : Equipe de   ?                                               ³
//³ MV_PAR09 : Equipe ate  ?                                               ³
//³ MV_PAR010 : Frente de   ?                                               ³
//³ MV_PAR011 : Frente ate  ?                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

// |   Data   | Projeto    | Descricao do Projeto                           | Tarefa       | Descricao da Tarefa                                | Equipe     | Descricao da Equipe            |H.Inicial| H.Final | Qtde.Horas |
// | 99/99/99 | 1234567890 | 1234567890123456789012345678901234567890123456 | 123456789012 | 12345678901234567890123456789012345678901234567890 | 1234567890 | 123456789012345678901234567890 |  99:99  |  99:99  | 999.999,99 |
// | Total de horas utilizadas deste recurso ...................................................................................................................................................................:

// |   Data   | Tarefa       | Descricao da Tarefa                  | Recurso         | Descricao do Recurso                     | Equipe     | Descricao da Equipe            | Hora Inicial |  Hora Final  |  Qtde. de Horas |
// | 99/99/99 | 123456789012 | 123456789012345678901234567890123456 | 123456789012345 | 1234567890123456789012345678901234567890 | 1234567890 | 123456789012345678901234567890 |    99:99     |     99:99    |    9.999.999,99 |
// | Total de horas utilizadas deste recurso nesta tarefa .................................................................................................................................................:    999,999,999.99

// | Data     | Projeto    | Descricao do Projeto                          | Tarefa       | Descricao da Tarefa            | Recurso         | Descricao do Recurso           | Hora Inicial |  Hora Final  |  Qtde. de Horas |
// | 99/99/99 | 1234567890 | 123456789012345678901234567890123456789012345 | 123456789012 | 123456789012345678901234567890 | 123456789012345 | 123456789012345678901234567890 |    99:99     |     99:99    |    9.999.999,99 |
// | Total de horas utilizadas desta equipe ................................................................................................................................................................:  999,999,999.99
//  01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//  0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2         
//	 0                                                                                                   1                                                                                                   2                             
							
Do Case
	Case mv_par07 == 1  
		If Len(AFU->AFU_TAREFA) > 12
			Cabec1 :=  STR0025	//"|   Data   | Projeto    | Descricao do Projeto                | Tarefa                                             | Descricao da Tarefa                     "
			Cabec2 :=  STR0026	//"|                                                                                                                  | Equipe     | Descricao da Equipe                 |             Custo |H.Inicial| H.Final | Qtde.Horas |"
		Else
			Cabec1 := STR0006  //"|   Data   | Projeto    | Descricao do Projeto                | Tarefa       | Descricao da Tarefa                      | Equipe     | Descricao da Equipe            |             Custo |H.Inicial| H.Final | Qtde.Horas |"
		Endif
		RptStatus({|| Pmr250Rec(Titulo,Cabec1,Cabec2,nLin)},Titulo)
	Case mv_par07 == 2
		If Len(AFU->AFU_TAREFA) > 12
			Cabec1 := 	STR0027 //"|   Data   | Tarefa                                           | Descricao da Tarefa                                                                    | Recurso           | Descricao do Recurso                           "
			Cabec2 := 	STR0028 //"                                                              | Equipe     | Descricao da Equipe                                                       |             Custo | Hora Inicial |  Hora Final  |  Qtde. de Horas |"
		Else
			Cabec1 := STR0007 //	"|   Data   | Tarefa       | Descricao da Tarefa            | Recurso         | Descricao do Recurso      | Equipe     | Descricao da Equipe            |             Custo | Hora Inicial |  Hora Final  |  Qtde. de Horas |"
		Endif
		RptStatus({|| Pmr250Prj(Titulo,Cabec1,Cabec2,nLin)},Titulo)
End Case
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Pmr250Rec ³ Autor ³ Cristiano G. da Cunha ³ Data ³ 02.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Apontamentos de Recursos por Frente e recurso               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pmr250Rec()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Pmr250Rec(Titulo,Cabec1,Cabec2,nLin)

Local nTotHrs	:= 0
Local nTotGHrs:= 0
Local nTotCus	:= 0
Local nTotGCus:= 0
Local nTotHFrent :=0
Local nTotCFrent := 0
Local cDesAF8	:= ""
Local cRevAF8	:= ""
Local cDesAF9	:= ""
Local lImpRec	:= .F.
Local lEquipe 	:= .F.
Local lTotal	:= .F.
Local cFrenteOld := ""
Local cDescFrente
Local cArq
Local cRecurso :=""          
Local cProjeto := ""
//Local cRevisao := ""
DbSelectArea("AFU")	
DbsetOrder(1)
cArq := CriaTrab(NIL, .F.)
IndRegua("AFU",cArq,"AFU_FILIAL+AFU_CODFRT+AFU_RECURS+AFU_PROJET+AFU_REVISA+DTOS(AFU_DATA)",,,"Criando Index temporario..")
nIndex := RetIndex("AFU")
#IFNDEF TOP
	DbSetIndex(cArq+OrdBagExt())
#ENDIF
DbSelectArea("AFU")
DbSetOrder(nIndex+1)
AFU->(DbSeek(xFilial("AFU") + MV_PAR10 ,.T.))
SetRegua(AFU->(RecCount()))
While AFU->(!Eof() .And. AFU_FILIAL == xFilial("AFU") .AND. AFU_CODFRT <= MV_PAR11) //).AND. AFU_RECURS <= mv_par04)
	If AFU->AFU_RECURS < mv_par03 .Or. AFU->AFU_RECURS > mv_par04 
		AFU->(dbSkip())
		Loop
	EndIf
	//Filtro do Usuario
	If !Empty(aReturn[7]) .And. !&(aReturn[7])
		dbSelecTArea("AFU")
		dbSkip()
		Loop
	EndIf
	If AFU->AFU_PROJET < mv_par01 .Or. AFU->AFU_PROJET > mv_par02 
		AFU->(dbSkip())
		Loop
	EndIf
		If AFU->AFU_PROJET != cProjeto 
		dbSelectArea("AF8")
		dbSetOrder(1)
		If dbSeek(xFilial("AF8")+AFU->AFU_PROJET)
			cDesAF8 := AF8->AF8_DESCRI
			cRevAF8 := AF8->AF8_REVISA
		EndIf                      
		cProjeto := AFU->AFU_PROJET 
	Endif 
	If AFU->AFU_REVISA != cRevAF8
		AFU->(dbSkip())
		Loop
	EndIf	

	If nLin > 58
		nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin++
		lImpRec := .T.
	Endif
	If lImpRec .Or. cRecurso != AFU->AFU_RECURS 
		If cRecurso != "" .And. cRecurso != AFU->AFU_RECURS //Imprime o total do Recurso
			If nLin > 58
				nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)						
			Endif
			nLin++
			@ nLin,00 PSAY "| "+STR0019+"..................................................................................................................................................:"
			@ nLin,168 PSAY nTotCus PICTURE PesqPict("AFU", "AFU_CUSTO1")
			@ nLin,208 PSAY nTotHrs Picture "@E 999,999.99"
			@ nLin,219 PSAY "|"
			nLin++
			@ nLin,00 PSAY __PrtThinLine()
			nLin++          
			nTotCus :=0 
			nTotHrs :=0
			lTotal := .F.
		EndIf
		If cFrenteOld != AFU->AFU_CODFRT .And. cFrenteOld != ""
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime o total da Frente.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
			nLin++
			@ nLin,00 PSAY "| Total da Frente..................................................................................................................................................:"
			@ nLin,168 PSAY nTotCFrent PICTURE PesqPict("AFU", "AFU_CUSTO1")
			@ nLin,208 PSAY nTotHFrent Picture "@E 999,999.99"
			@ nLin,219 PSAY "|"
			nLin++
			@ nLin,00 PSAY __PrtThinLine()
			nLin++          
			nTotHFrent :=0
			nTotCFrent :=0				
		Endif 
 		cDescFrente := Alltrim (AFU->AFU_CODFRT) + " - " + Alltrim(GetAdvFVal("LJM","LJM_DESCRI",XFilial("LJM")+ AFU->AFU_CODFRT ,1,""))
		cFrenteOld:= AFU->AFU_CODFRT
		@ nLin,000 PSAY "Frente: " + cDescFrente
		nLin++
		@ nLin,01 PSAY STR0009 //"Recurso: "
		@ nLin,11 PSAY AFU->AFU_RECURS + " - " + Alltrim(GetAdvFval("AE8","AE8_DESCRI",xFilial("AE8")+AFU->AFU_RECURS,1,"")) + " - " + AE8->AE8_EQUIP
		nLin++
		nLin++
		lImpRec := .F.
		cRecurso := AFU->AFU_RECURS 
	Endif
	cDesAF9 := GetAdvFval("AF9","AF9_DESCRI",xFilial("AF9")+AFU->AFU_PROJET+cRevAF8+AFU->AFU_TAREFA,1,"")
	dbSelectArea("AED")
	AED->(dbSetOrder(1))
	lEquipe := AED->(MSSeek(xFilial() + AE8->AE8_EQUIP))
	If cFrenteOld != AFU->AFU_CODFRT
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime o total da Frente.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
		nLin++
		@ nLin,00 PSAY "| Total da Frente..................................................................................................................................................:"
		@ nLin,168 PSAY nTotCFrent PICTURE PesqPict("AFU", "AFU_CUSTO1")
		@ nLin,208 PSAY nTotHFrent Picture "@E 999,999.99"
		@ nLin,219 PSAY "|"
		nLin++
		@ nLin,00 PSAY __PrtThinLine()
		nLin++          
		nTotHFrent :=0
		nTotCFrent :=0
		cDescFrente := Alltrim (AFU->AFU_CODFRT) + " - " + Alltrim(GetAdvFVal("LJM","LJM_DESCRI",XFilial("LJM")+ AFU->AFU_CODFRT ,1,""))
		cFrenteOld:= AFU->AFU_CODFRT
		nLin++
		@ nLin,000 PSAY "Frente: " + cDescFrente
		nLin++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Mudou a frente imprime o recurso novamente.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ nLin,01 PSAY STR0009 //"Recurso: "
		@ nLin,11 PSAY AFU->AFU_RECURS + " - " + Alltrim(GetAdvFval("AE8","AE8_DESCRI",xFilial("AE8")+AFU->AFU_RECURS,1,"")) + " - " + AE8->AE8_EQUIP
		nLin++
		nLin++
		lImpRec := .F.
		cRecurso := AFU->AFU_RECURS 
	Endif			
	dbSelectArea("AFU")
	@ nLin,000 PSAY "|"
	@ nLin,002 PSAY AFU->AFU_DATA
	@ nLin,011 PSAY "|"
	@ nLin,013 PSAY AFU->AFU_PROJET
	@ nLin,024 PSAY "|"
	@ nLin,026 PSAY Substr(cDesAF8, 1, 35)
	@ nLin,062 PSAY "|"
	@ nLin,064 PSAY AFU->AFU_TAREFA
	If Len(AFU->AFU_TAREFA) <= 12
		@ nLin,077 PSAY "|"
		@ nLin,079 PSAY Substr(cDesAF9,1,40)
		@ nLin,120 PSAY "|"
		If lEquipe
			@ nLin,122 PSAY AED->AED_EQUIP PICTURE PesqPict("AED", "AED_EQUIP")
		EndIf	
		@ nLin,133 PSAY "|"
		If lEquipe
			@ nLin,135 PSAY Substr(AED->AED_DESCRI, 1, 30)
		EndIf
	Else 
		@ nLin,115 PSAY "|"
		@ nLin,117 PSAY Substr(cDesAF9,1,90)
		nLin++		   		
		@ nLin,115 PSAY "|"
		If lEquipe
			@ nLin,117 PSAY AED->AED_EQUIP PICTURE PesqPict("AED", "AED_EQUIP")
		EndIf
		@ nLin,128 PSAY "|"
		If lEquipe
			@ nLin,130 PSAY Substr(AED->AED_DESCRI, 1, 25)
		EndIf
	Endif   		
	@ nLin,166 PSAY "|"
	@ nLin,168 PSAY AFU->AFU_CUSTO1 PICTURE PesqPict("AFU", "AFU_CUSTO1")
	@ nLin,186 PSAY "|"
	@ nLin,189 PSAY AFU->AFU_HORAI
	@ nLin,196 PSAY "|"
	@ nLin,199 PSAY AFU->AFU_HORAF
	@ nLin,206 PSAY "|"
	@ nLin,208 PSAY AFU->AFU_HQUANT Picture "@E 999,999.99"
	@ nLin,219 PSAY "|"
	nLin++
	nTotCus += AFU->AFU_CUSTO1
	nTotGCus+= AFU->AFU_CUSTO1
	nTotHrs += AFU->AFU_HQUANT
	nTotGHrs+= AFU->AFU_HQUANT
	nTotHFrent +=AFU->AFU_HQUANT 
	nTotCFrent +=AFU->AFU_CUSTO1
	dbSelectArea("AFU")
	dbSkip()
	IncRegua()
End
If nLin > 58
	nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
Endif
nLin++
@ nLin,00 PSAY "| "+STR0019+"..................................................................................................................................................:"
@ nLin,168 PSAY nTotCus PICTURE PesqPict("AFU", "AFU_CUSTO1")
@ nLin,208 PSAY nTotHrs Picture "@E 999,999.99"
@ nLin,219 PSAY "|"
nLin++
@ nLin,00 PSAY __PrtThinLine()
nLin++
@ nLin,00 PSAY "| Total da Frente..................................................................................................................................................:"
@ nLin,168 PSAY nTotCFrent PICTURE PesqPict("AFU", "AFU_CUSTO1")
@ nLin,208 PSAY nTotHFrent Picture "@E 999,999.99"
@ nLin,219 PSAY "|"
nLin++
@ nLin,00 PSAY __PrtThinLine()
nLin++          
If nLin > 56
	nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	lImpRec := .T.
Endif

nLin+=3
@ nLin,00 PSAY "| "+STR0020+"...........................................................................................................................................:"
@ nLin,168 PSAY nTotGCus PICTURE PesqPict("AFU", "AFU_CUSTO1")
@ nLin,208 PSAY nTotGHrs Picture "@E 999,999.99"
@ nLin,219 PSAY "|"
nLin++
@ nLin,00 PSAY __PrtThinLine()
nLin++

SET DEVICE TO SCREEN

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Pmr250Prj ³ Autor ³ Cristiano G. da Cunha ³ Data ³ 03.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Apontamentos de Recursos por projeto                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pmr250Prj()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Pmr250Prj(Titulo,Cabec1,Cabec2,nLin)

Local nTotCus :=0
Local nTotHrs :=0
Local nTotCusPrj	:= 0
Local nTotGCusPrj	:= 0
Local nTotHrsPrj	:= 0
Local nTotGHrsPrj	:= 0
Local lImpPrj	:= .T.  
Local lTotal 	:= .F.
Local lTotPrj := .F.      
Local cProjeto := ""
Local cFrenteOld := ""
Local cDescFrente :=""
Local nTotHFrent :=0
Local nTotCFrent :=0				
Local cTarefa := ""
Local cRecurs := ""
cArq := CriaTrab(NIL, .F.)
IndRegua("AFU",cArq,"AFU_FILIAL+AFU_CODFRT+AFU_PROJET+AFU_REVISA+AFU_RECURS+DTOS(AFU_DATA)",,,"Criando Index temporario..")
nIndex := RetIndex("AFU")
#IFNDEF TOP
	DbSetIndex(cArq+OrdBagExt())
#ENDIF
DbSelectArea("AFU")
DbSetOrder(nIndex+1)
AFU->(DbSeek(xFilial("AFU") + MV_PAR10 ,.T.))
SetRegua(AFU->(RecCount()))
While AFU->(!Eof() .And. AFU_FILIAL == xFilial("AFU") .AND. AFU_CODFRT <= MV_PAR11 .And. AFU->AFU_PROJET <= mv_par02 )
	//Filtra Recurso
	If AFU->AFU_RECURS < mv_par03 .Or. AFU->AFU_RECURS > mv_par04 
		AFU->(dbSkip())
		Loop
	EndIf
	//Filtro do Usuario
	If !Empty(aReturn[7]) .And. !&(aReturn[7])
		dbSelecTArea("AFU")
		dbSkip()
		Loop
	EndIf
	If AFU->AFU_PROJET < mv_par01 .Or. AFU->AFU_PROJET > mv_par02 
		AFU->(dbSkip())
		Loop
	EndIf
	If nLin > 58
		nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	Endif
	If (AFU->AFU_TAREFA <> cTarefa ) .Or. (AFU->AFU_RECURS <> cRecurs )
		If nLin > 58
			nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			lImpPrj := .T.
		Endif
	    If cTarefa != "" .Or. cRecurs != ""
			nLin++
			@ nLin,00 PSAY "| "+STR0019+" ..................................................................................................................................:" //"TOTAIS DO RECURSO"
			@ nLin,153 PSAY nTotCus PICTURE PesqPict("AFU", "AFU_CUSTO1")
			@ nLin,206 PSAY nTotHrs Picture "@E 9,999,999.99"
			@ nLin,219 PSAY "|"		
			nLin++
			nLin++
			nTotHrs := 0
			nTotCus := 0
		Endif
	cTarefa := AFU->AFU_TAREFA
	cRecurs := AFU->AFU_RECURS
	Endif
	If AFU->AFU_PROJET != cProjeto .Or. lImpPrj
		//Total do Projeto	
		If cProjeto != "" .And. !lImpPrj
			If nLin > 58
				nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			Endif
			@ nLin,00 PSAY "| "+STR0021+"..................................................................................................................................:"
			@ nLin,153 PSAY nTotCusPrj PICTURE PesqPict("AFU", "AFU_CUSTO1")
			@ nLin,206 PSAY nTotHrsPrj Picture "@E 9,999,999.99"
			@ nLin,219 PSAY "|"
			nLin++	
			nTotCusPrj := 0
			nTotHrsPrj := 0             
		Endif
		dbSelectArea("AF8")
		dbSetOrder(1)
		If dbSeek(xFilial("AF8")+AFU->AFU_PROJET)
			cRevAF8 := AF8->AF8_REVISA
			nLin++				
			@ nLin,01 PSAY STR0011 //"Projeto:"
			@ nLin,11 PSAY AF8->AF8_PROJET + " - " + AF8->AF8_DESCRI
			nLin++
			nLin++
			lImpPrj := .F.
		EndIf                      
		cProjeto := AFU->AFU_PROJET 
	Endif 

	If cFrenteOld != AFU->AFU_CODFRT
		If cFrenteOld != ""
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime o total da Frente.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
			nLin++
			@ nLin,00 PSAY "| Total da Frente..................................................................................................................................................:"
			@ nLin,168 PSAY nTotCFrent PICTURE PesqPict("AFU", "AFU_CUSTO1")
			@ nLin,208 PSAY nTotHFrent Picture "@E 999,999.99"
			@ nLin,219 PSAY "|"
			nLin++
			@ nLin,00 PSAY __PrtThinLine()
			nLin++          
			nTotHFrent :=0
			nTotCFrent :=0				
		Endif 
 		cDescFrente := Alltrim (AFU->AFU_CODFRT) + " - " + Alltrim(GetAdvFVal("LJM","LJM_DESCRI",XFilial("LJM")+ AFU->AFU_CODFRT ,1,""))
		cFrenteOld:= AFU->AFU_CODFRT
		nLin++
		@ nLin,000 PSAY "Frente: " + cDescFrente
		nLin++
	Endif

	If AFU->AFU_REVISA != cRevAF8
		AFU->(dbSkip())
		Loop
	EndIf	
	If lAbortPrint
		@nLin,00 PSAY STR0008 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif  
		dbSelecTArea("AF9")
		dbSetOrder(1)
		MsSeek(xFilial()+AFU->AFU_PROJET+AFU->AFU_REVISA+AFU->AFU_TAREFA)

		dbSelectArea("AE8")
		dbSetOrder(1)
		MsSeek(xFilial()+AFU->AFU_RECURS)	
		If AE8->AE8_EQUIP < mv_par08 .Or. AE8->AE8_EQUIP > mv_par09
			dbSelectArea("AFU")
			dbSkip()
			Loop
		EndIf		
		dbSelectArea("AED")
		dbSetOrder(1)
		MsSeek(xFilial()+AE8->AE8_EQUIP)
		If nLin > 58
			nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin++
			lImpPrj := .T.
		Endif
			@ nLin,000 PSAY "|" 
			@ nLin,002 PSAY AFU->AFU_DATA
			@ nLin,011 PSAY "|"
			@ nLin,013 PSAY AFU->AFU_TAREFA
			If Len(AFU->AFU_TAREFA) <= 12
				@ nLin,026 PSAY "|"
				@ nLin,028 PSAY Substr(AF9->AF9_DESCRI, 1, 30)
				@ nLin,059 PSAY "|"
				@ nLin,061 PSAY AFU->AFU_RECURS
				@ nLin,077 PSAY "|"
				@ nLin,079 PSAY Substr(AE8->AE8_DESCRI, 1, 25)
				@ nLin,105 PSAY "|"
				@ nLin,107 PSAY AE8->AE8_EQUIP
				@ nLin,118 PSAY "|"
				@ nLin,120 PSAY Substr(AED->AED_DESCRI, 1, 30)
				@ nLin,151 PSAY "|"
			Else 
				@ nLin,062 PSAY "|"
				@ nLin,064 PSAY Substr(AF9->AF9_DESCRI, 1, 85)
				@ nLin,151 PSAY "|"
				@ nLin,153 PSAY AFU->AFU_RECURS
				@ nLin,171 PSAY "|"
				@ nLin,173 PSAY AE8->AE8_DESCRI
				nLin++
				@ nLin,062 PSAY "|"
				@ nLin,064 PSAY AE8->AE8_EQUIP
				@ nLin,075 PSAY "|"
				@ nLin,077 PSAY Substr(AED->AED_DESCRI, 1, 75)
				@ nLin,151 PSAY "|"
			Endif
			@ nLin,153 PSAY AFU->AFU_CUSTO1 PICTURE PesqPict("AFU", "AFU_CUSTO1")			
			@ nLin,171 PSAY "|"
			@ nLin,176 PSAY AFU->AFU_HORAI
			@ nLin,186 PSAY "|"
			@ nLin,192 PSAY AFU->AFU_HORAF
			@ nLin,201 PSAY "|"
			@ nLin,206 PSAY AFU->AFU_HQUANT Picture "@E 9,999,999.99"
			@ nLin,219 PSAY "|" 
			nLin++
			nTotCus += AFU->AFU_CUSTO1
			nTotHrs += AFU->AFU_HQUANT
			nTotCusPrj += AFU->AFU_CUSTO1
			nTotGCusPrj+= AFU->AFU_CUSTO1
			nTotHrsPrj += AFU->AFU_HQUANT			
			nTotGHrsPrj+= AFU->AFU_HQUANT
			nTotHFrent += AFU->AFU_HQUANT
			nTotCFrent += AFU->AFU_CUSTO1
		AFU->(DbSkip())
		IncRegua()	
	End
	If nLin > 58
		nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	Endif
	nLin++
	@ nLin,00 PSAY "| "+STR0019+" ..................................................................................................................................:" //"TOTAIS DO RECURSO"
	@ nLin,153 PSAY nTotCus PICTURE PesqPict("AFU", "AFU_CUSTO1")
	@ nLin,206 PSAY nTotHrs Picture "@E 9,999,999.99"
	@ nLin,219 PSAY "|"		
	nLin++
	@ nLin,00 PSAY "| "+STR0021+"..................................................................................................................................:"
	@ nLin,153 PSAY nTotCusPrj PICTURE PesqPict("AFU", "AFU_CUSTO1")
	@ nLin,206 PSAY nTotHrsPrj Picture "@E 9,999,999.99"
	@ nLin,219 PSAY "|"
	nLin++
	@ nLin,00 PSAY "| Total da Frente..................................................................................................................................................:"
	@ nLin,168 PSAY nTotCFrent PICTURE PesqPict("AFU", "AFU_CUSTO1")
	@ nLin,208 PSAY nTotHFrent Picture "@E 999,999.99"
	@ nLin,219 PSAY "|"
	nLin++
	@ nLin,00 PSAY __PrtThinLine()
	nLin++          

If nLin > 56
	nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	lImpRec := .T.
Endif

nLin+=3
@ nLin,00 PSAY "| "+STR0022+"...........................................................................................................................:"
@ nLin,153 PSAY nTotGCusPrj PICTURE PesqPict("AFU", "AFU_CUSTO1")
@ nLin,206 PSAY nTotGHrsPrj Picture "@E 9,999,999.99"
@ nLin,219 PSAY "|"
nLin++
@ nLin,00 PSAY __PrtThinLine()
nLin++

SET DEVICE TO SCREEN

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()
Return

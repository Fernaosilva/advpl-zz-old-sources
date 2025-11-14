#INCLUDE "acar900.ch" 
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR900  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 27/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±                           
±±³Descri‡…o ³ Emite o relatório com o número total de alunos matriculados³±±
±±³          ³ no curso segundo o número de horas aula semanais.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAR900()              					                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 							          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAR900()                                              


Local cString:= "JAR"
Local aOrd	 := {}
Local titulo := STR0001 //"Censo - Total de Alunos por Hora Aula"
Local cDesc1 := STR0002 //"Emite o relatório com o número total de alunos matriculados "
Local cDesc2 := STR0003 //" no curso, segundo o número de horas aulas semanais, conforme "
Local cDesc3 := STR0004 //"os parâmetros informados."
Local Tamanho:= "M"

Private cArqTmp := ""
Private aReturn := {STR0005, 1,STR0006, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg   := "ACR900"
Private wnrel   := "ACAR900"
Private nomeprog:= "ACAR900"
Private nLastKey:= 0
Private m_pag   := 1
Private aInter  := {}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Curso Padrao De                              ³
//³ mv_par02	 // Curso Padrao Ate                             ³
//³ mv_par03	 // Ano Letivo De                                ³
//³ mv_par04	 // Ano Letivo Ate                               ³
//³ mv_par05	 // Periodo do Ano De                            ³
//³ mv_par06	 // Periodo do Ano Ate                           ³
//³ mv_par07	 // Unidade De                                   ³
//³ mv_par08	 // Unidade Ate                                  ³
//³ mv_par09	 // Turno De                                     ³
//³ mv_par10	 // Turno Ate                                    ³
//³ mv_par11	 // Area De                                      ³
//³ mv_par12	 // Area Ate                                     ³
//³ mv_par13     // Horas Aula                                   ³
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
Processa({||ACATRB900() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL900(@lEnd,titulo,wnRel,tamanho)})

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACATRB900 ³ Autor ³ Priscila Arruda Prado ³ Data ³ 27/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACATRB900()

Local cQuery     := ""

JAF->(DbSetOrder(1))
JAH->(DbSetOrder(1))
JBE->(DbSetOrder(1))
JB8->(DbSetOrder(1)) 
JB9->(DbSetOrder(1))
JC7->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho	       					         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT   "
cQuery += "JAF.JAF_COD  CURSO  , JBE.JBE_ANOLET ANO  , JBE.JBE_PERIOD PERIOD , JBE.JBE_NUMRA NUMRA ,  "
cQuery += "JAF.JAF_DESC DCURSO , JC7.JC7_HORA1 HORA1 , JC7.JC7_HORA2  HORA2, JC7.JC7_DIASEM "
cQuery += ",JBE.JBE_CODCUR CODCUR,JBE.JBE_PERLET PERLET , JBE.JBE_HABILI HABILI "			                                                      		
cQuery += "From  "+ RetSQLName("JBE") + " JBE, " + RetSQLName("JAF")+" JAF, "
cQuery += + RetSQLName("JAH") + " JAH, " + RetSQLName("JC7") + " JC7 "

cQuery += " Where JAH.JAH_FILIAL = '" + xFilial("JAH") +"' and "
cQuery += " JAF.JAF_FILIAL = '" + xFilial("JAF") +"' and "				
cQuery += " JBE.JBE_FILIAL = '" + xFilial("JBE") +"' and "
cQuery += " JC7.JC7_FILIAL = '" + xFilial("JC7") +"' and "

cQuery += "     JAH.JAH_CURSO  Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par07+ "' and '" + mv_par08 + "' "
cQuery += " and JAF.JAF_COD    Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JAF.JAF_AREA   Between '" + mv_par09+ "' and '" + mv_par10 + "' "
cQuery += " and JBE.JBE_ANOLET Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += " and JBE.JBE_PERIOD Between '" + mv_par05+ "' and '" + mv_par06 + "' "
cQuery += " and JBE.JBE_ATIVO = '1' "
cQuery += " and JBE.JBE_SITUAC = '2' "

cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD    "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "
cQuery += " and JBE.JBE_CODCUR = JAH.JAH_CODIGO "
cQuery += " and JC7.JC7_NUMRA = JBE.JBE_NUMRA " 
cQuery += " and JC7.JC7_CODCUR = JBE.JBE_CODCUR	 " 
cQuery += " and JC7.JC7_PERLET = JBE.JBE_PERLET	 " 
cQuery += " and JC7.JC7_HABILI = JBE.JBE_HABILI  " 
cQuery += " and JC7.JC7_TURMA = JBE.JBE_TURMA   " 
		
cQuery += " and JAH.D_E_L_E_T_ <> '*' "
cQuery += " and JAF.D_E_L_E_T_ <> '*' "
cQuery += " and JBE.D_E_L_E_T_ <> '*' "
cQuery += " and JC7.D_E_L_E_T_ <> '*' "

cQuery += " ORDER BY JAF.JAF_COD,JBE.JBE_ANOLET,JBE.JBE_PERIOD,JBE.JBE_NUMRA,JC7.JC7_HORA1,JC7.JC7_HORA2, JC7.JC7_DIASEM "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
	
cQuery := "SELECT DISTINCT   "
cQuery += "JB9.JB9_FAIXA1 FAIXA1 , JB9.JB9_FAIXA2 FAIXA2 "
cQuery += "From  "+RetSQLName("JB9")+" JB9 "
cQuery += "Where JB9.JB9_FILIAL  = '" + xFilial("JB9") +"' and "
cQuery += "JB9.JB9_COD = '" + mv_par13+ "' "
cQuery += " and JB9.D_E_L_E_T_ <> '*' "
cQuery += "Order by JB9.JB9_FAIXA1  , JB9.JB9_FAIXA2  "
			
cQuery := ChangeQuery(cQuery)
                                      
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB2", .F., .T.)
TcSetField("TRB2","FAIXA1","N",3,0)
TcSetField("TRB2","FAIXA2","N",3,0)
	
DbSelectArea( "TRB2" )
DbGoTop()
While TRB2->(!Eof())
	Aadd(aInter,{TRB2->FAIXA1,TRB2->FAIXA2})
	TRB2->(dbSkip())
Enddo

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PROCREL900³ Autor ³ Priscila Arruda Prado ³ Data ³ 28/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PROCREL900()    										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR900   	  							                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PROCREL900(lEnd,titulo,wnRel,tamanho)

Local cCurso     := ""
Local nCont      := 0     //Contador de registros
Local nRegua	 := 0
Local li         := 80
Local cabec1     := ""
Local cabec2     := ""
Local cNumra     := "" 
Local cHora      := ""
Local nHora      := 0
Local nAlu       := 0
Local nInd       := 0
Local aAlu       := {} 
Local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

For nInd := 1 to Len(aInter)
	Aadd(aAlu,{0})
Next

dbSelectArea("TRB")
dbGoTop()    
dbEval( { || nRegua ++ } )
dbGoTop()

SetRegua(nRegua)

While TRB->(!Eof())
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0014 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	if li > 55 .or. cCurso # TRB->CURSO
		if li > 55 
			Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,iif(lAcaLogo,U_ACALogo(""),NIL))
			li := 06
		endif	
	 	li+=2
		@ li,000 PSAY  STR0015 + TRB->CURSO + " - " + TRB->DCURSO //"Curso: "
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0016 //"Ano/Período                     Número de alunos por intervalos de horas-aula semanais"
		li++
	endif	                

	nCol := 14               
	
    For nInd := 1 to Len(aInter)
		If nInd == 1
        	@ li,014 PSAY STR0017 + Str(aInter[nInd][2],2) + "h" //"Até "
        ElseIf nInd <> Len(aInter)
        	@ li,(nCol+=20) PSAY STR0018 + Str(aInter[nInd][1],2) + STR0019 + Str(aInter[nInd][2],2) + "h" //" de "###" a "
        ElseIf nInd == Len(aInter) .Or. nInd == 6
        	@ li,(nCol+=20) PSAY STR0020 + Str(aInter[nInd][1],2) + "h" //"Acima de "
        	Exit
        Endif
   	Next
   	
	li++
	@ li,000 PSAY __PrtThinLine()                                                      
    li++ 

	cCurso := TRB->CURSO
    nCol   := 14

   	While TRB->( ! EoF() .And. cCurso == CURSO )

   		nCont   := 1   
	  	cAno    := TRB->ANO
    	cPeriod := TRB->PERIOD

		For nInd := 1 to Len(aInter)
			aAlu[nInd][1] := 0
		Next
		
	    While TRB->( ! EoF() .And. cCurso == CURSO .And. cAno == ANO .And. cPeriod == PERIOD )
                
           	cNumra := TRB->NUMRA
            nHora  := 0                                                     
            
			While TRB->( ! EoF() .And. cNumra == NUMRA )
				IncRegua()
      	        nHoras := ACQtdHora( cCurso, TRB->HORA1, TRB->HORA2,TRB->CODCUR,TRB->PERLET,TRB->HABILI)
        	    nHora ++  
                TRB->(dbSkip())
            Enddo 
        
			For nInd := ncont to Len(aInter)

	        	If nInd > 6
	            	nInd := 6
				Endif	
		     	If aInter[nInd][2] == 0
					aInter[nInd][2] := 999
				Endif
	
		   		If nHora >= aInter[nInd][1] .And. nHora <= aInter[nInd][2]
                    	aAlu[nInd][1] += 1
				Endif      
		   
            Next
     	Enddo
        
		@ li,000 PSAY cAno + "/" + cPeriod
		If Len(aAlu) > 6
			nAlu:= 6
		Else
			nAlu := Len(aAlu)
		Endif		         
		  	
		For nInd:=1 to nAlu
			@ li,Iif(nInd==1,nCol:=15,(nCol+=20)) PSAY aAlu[nInd][1] Picture "999"
		Next	

   	    li++                

	Enddo	

	@ li,000 PSAY __PrtThinLine()                                                      
	
Enddo

If li # 80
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
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

TRB2->(DbCloseArea())	

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACQtdHora ºAutor  ³Rafael Rodrigues    º Data ³  26/Set/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula horas de aula efetivas num intervalo de horas, de   º±±
±±º          ³acordo com o tipo de horas do curso informado.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACQtdHora( cCurso, cHora1, cHora2,cCodCur, cPerlet, cHabili)
Local nRet	:= 0
Local nHora	:= 0
Local nHora1, nHora2
Local lTpHrAula := JAR->( FieldPos("JAR_TIPHOR") ) > 0 //Verifica se existe o campo na base hora aula por periodo.
Local lTpPadr	:= .F.	// utilizar tipo hora aula do curso padrao
                
Default cPerlet := Space(TAMSX3("JBE_PERLET")[1])
Default cHabili := Space(TAMSX3("JBE_HABILI")[1])
               
If lTpHrAula
	//Posiciona no periodo letivo
	JAR->(DBSetOrder(1)) //JAR_FILIAL, JAR_CODCUR, JAR_PERLET, JAR_HABILI, R_E_C_N_O_, D_E_L_E_T_
	If JAR->(DBSeek(xFilial("JAR") + cCodCur + cPerlet + cHabili ))
		If !Empty(JAR->JAR_TIPHOR) 
			//considerar hora aula por periodo letivo
			nHora := if( JAR->JAR_TIPHOR == "1", JAR->JAR_HRAULA, 60 )
		Else      
			//considerar hora aula por curso padrao
			lTpPadr := .T.
		EndIf
	Else                                           
		//considerar hora aula por curso padrao
		lTpPadr := .T.
	EndIf
Else
	//considerar hora aula por curso padrao
	lTpPadr := .T.
EndIf

If lTpPadr
	nHora := if( Posicione("JAF",1,xFilial("JAF")+cCurso+JAH->JAH_VERSAO,"JAF_TIPHOR") == "1", GetMv("MV_ACHAULA"), 60 )
EndIf 
                                                           

nHora1 := ( Val(Subs(cHora1,1,2)) * 60 ) + Val(Subs(cHora1,4,2))
nHora2 := ( Val(Subs(cHora2,1,2)) * 60 ) + Val(Subs(cHora2,4,2))

if nHora2 > nHora1
	nRet := ( nHora2 - nHora1 ) / nHora
endif

Return nRet


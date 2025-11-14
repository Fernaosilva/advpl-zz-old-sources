#INCLUDE "ACAR500.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR500	³ Autor ³ Marco Aurelio/Priscila³ Data ³ 06/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite o relatorio estatistico de alunos matriculados por   ³±±
±±³          ³ curso, conforme os parametros informados.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Piment³02/10/02³------³ Revisao 								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR500()
Local cString		:= "JAR"
Local aOrd			:= {}
Local wnrel			:= "ACAR500"
Local cDesc1		:= STR0002 //"Emite a listagem estatistica dos alunos matriculados por curso "
Local cDesc2		:= STR0003 //"de acordo com os parametros informados"
Local cDesc3		:= ""
Private titulo		:= STR0001  //"Estatistica de Alunos Matriculados por Curso"
Private aReturn	:= {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg		:= "ACR500"
Private nomeprog	:= "ACAR500"			
Private _cTamanho	:= "G"
Private nLastKey	:= 0
Private cArqTmp  	:= ""
Private cReqTranExt := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//Faz ajuste no Dicionario de dados
AjustaSX()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros ³
//³                                      ³
//³ mv_par01			  // Curso De    ³
//³ mv_par02			  // Curso Ate	 ³
//³ mv_par03			  // Ano		 ³
//³ mv_par04			  // Semestre	 ³
//³ mv_par05			  // Unidade De	 ³
//³ mv_par06			  // Unidade Ate ³
//³ mv_par07			  // Area De     ³
//³ mv_par08			  // Area Ate    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Processa({||ACATRB500() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL500(@lEnd,wnrel,cString)},Titulo)

DbSelectArea("JAH")
RetIndex("JAH")
DbSelectArea("JAF")
RetIndex("JAF")
DbSelectArea("JBE")
RetIndex("JBE")
DbSelectArea("JC7")
RetIndex("JC7")

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB500³ Autor ³ Marco Aurelio/Priscila³ Data ³ 06/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico              				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB500()

Local cQuery   := ""
Local cOrder   := "JAH.JAH_UNIDAD, JBO.JBO_CODCUR, JBO.JBO_PERLET, JBO.JBO_HABILI, JBO.JBO_TURMA"
Local nInd 	   := 0
Local cAux 	   := ""
Local nPosAnt  := 1


//Nesse parametro (MV_ACRTREX) deve ser informado o codigo do requerimento de Transferencia de Externos, com o objetivo
//de contabilizar corretamente a qtde. de alunos que efetivamente cursaram no curso/per.let,turma.
//Desta forma nao serao contados os periodos letivos anteriores em que o aluno cursou em outra instituicao
cReqTranExt := GetNewPar("MV_ACRTREX", "")


if !empty(cReqTranExt)
	if SubStr(cReqTranExt,len(cReqTranExt),1) == ";"
		cReqTranExt := cReqTranExt
	else
		cReqTranExt := cReqTranExt+";"
	endif
	
	for nInd:=1 to len(cReqTranExt)
		if SubStr(cReqTranExt,nInd,1) == ";"
			cAux := "'"+SubStr(cReqTranExt,nPosAnt,nInd-1)+"',"
			nPosAnt := nInd+1
		endif
	next nInd
	
	cReqTranExt := SubStr(cAux,1,len(cAux)-1) //Retira a ultima virgula
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT"
cQuery += " JAH.JAH_UNIDAD UNIDADE, JBO.JBO_CODCUR CURSO, JAH.JAH_DESC DCURSO,"
cQuery += " JBO.JBO_PERLET SERIE, JBO.JBO_TURMA  TURMA, JAH.JAH_TURNO  TURNO,"
cQuery += " JBO.JBO_LUGAR QTDVAG, JBO.JBO_OCUPAD QTDMAT,"
cQuery += " JBO.JBO_QTDRES QTDRES, JBO.JBO_HABILI HABILI"

cQuery += " From "
cQuery +=  	RetSQLName("JAF")+ " JAF, "
cQuery +=  	RetSQLName("JAH")+ " JAH, "
cQuery +=  	RetSQLName("JAR")+ " JAR, "
cQuery +=  	RetSQLName("JBO")+ " JBO "

cQuery += " Where "
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and"
cQuery += " JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' and"
cQuery += " JBO.JBO_FILIAL  = '" + xFilial("JBO") +"' and"
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'"    

cQuery += " and JAF.JAF_COD  Between '" + mv_par01+ "' and '" + mv_par02 + "'"	// Curso De/Ate
cQuery += " and JAF.JAF_AREA Between '" + mv_par07+ "' and '" + mv_par08 + "'"	// Area De/Ate
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD " 
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO " 
cQuery += " and JAH.JAH_UNIDAD  Between '" + mv_par05+ "' and '" + mv_par06 +"'"// Unidade De/Ate
cQuery += " and JAR.JAR_CODCUR = JAH.JAH_CODIGO " 
cQuery += " and JAR.JAR_PERIOD = '" + mv_par04+ "' "                               // Semestre
cQuery += " and JAR.JAR_ANOLET = '" + mv_par03+ "' "                               // Ano
cQuery += " and JBO.JBO_CODCUR = JAR.JAR_CODCUR " 
cQuery += " and JBO.JBO_PERLET = JAR.JAR_PERLET " 
cQuery += " and JBO.JBO_HABILI = JAR.JAR_HABILI " 

cQuery += " and JAH.D_E_L_E_T_ <> '*'"
cQuery += " and JAF.D_E_L_E_T_ <> '*'"
cQuery += " and JAR.D_E_L_E_T_ <> '*'"
cQuery += " and JBO.D_E_L_E_T_ <> '*'"

cQuery += " GROUP BY "
cQuery += " JAH.JAH_UNIDAD, JBO.JBO_CODCUR, JAH.JAH_DESC,"
cQuery += " JBO.JBO_PERLET, JBO.JBO_TURMA, JAH.JAH_TURNO,"
cQuery += " JBO.JBO_LUGAR, JBO.JBO_OCUPAD,"
cQuery += " JBO.JBO_QTDRES, JBO.JBO_HABILI"

cQuery += "	Order by "+ cOrder

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

TcSetField("TRB","QTDVAG","N",4,0)
TcSetField("TRB","QTDMAT","N",4,0)
TcSetField("TRB","QTDRES","N",4,0)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL500³ Autor ³ Priscila Arruda Prado ³ Data ³ 05/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO						     						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL500(lEnd,wnrel,cString)
Local cUnidade	:= "" 
Local nTotGer	:= 0   // Total Geral do Relatorio
Local nTotLocal := 0   // Total por local
Local nTotTurma := 0   // Total por Turma      
Local cDiscip	:= ""
Local nBloqFin	:= 0
Local nQtdDis	:= 0
Local cabec1	:= " "
Local cabec2	:= " "
Local nBloqDP	:= 0
Local CbCont
Local lAcaLogo  := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local cQuery 	:= ""
Local nQtdMat   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li		:= 80
m_pag	:= 1
cbTxt	:= Space(10)
cbCont	:= 00

*****      XX XXXXXX X 99/99/99 99/99/99 XXXXXXXXXXXXXXXXXX 99999999999,99 99999999999,99 99999999999,99	    XXXXXXXXXXXXXXXXXXXXXXXXXX
*****	   0	   1		 2		   3		 4		   5		 6		   7		 8		   9		10	  11	12		  13		14	  15	16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
*****                                                                                                          Serie  Turma  Turno                     Limit.   Matriculas  Matriculas  Reserva  Transf.   Bloqueio  Bloqueios   Total"
*****      Curso                                                                                                99    xxx   xxxxxxxxxxxxxxxxxxxxxxxxx  9.999        9.999       9.999     9.999   9.999     9.999        9.999   9.999

DbSelectArea("TRB")
DbGoTop()

Count To nTotReg                                    
DbGoTop()

SetRegua(nTotReg)

cUnidade := TRB->UNIDADE

While !TRB->(Eof())
	
	cabec1 := TRB->UNIDADE+"-"+Posicione("JA3",1,xFilial("JA3")+TRB->UNIDADE,"JA3_DESLOC")

	If lAcaLogo
		Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
	Else
		Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
	EndIf
	
	li := 08                         
	@ li,000 PSAY STR0012 //"                                                                                                                                            Limit.   Matriculas  Matriculas  Reserva            Bloqueio  Bloqueios    Total"
	li++
	@ li,000 PSAY STR0013 //"Curso                                           Habilitacao                                        Serie  Turma  Turno                      Vagas    por Turma   por Disc.                      por DP                 Turma"	
	li++
	@ li,000 PSAY __PrtThinLine()
	li++                                 
	
	While (cUnidade == TRB->UNIDADE) .and. (li<57) .and. (!TRB->(Eof()))

		IncRegua()
		
		IF ( lEnd )
			@Prow()+1,001 PSAY STR0025 //"CANCELADO PELO OPERADOR"
			Exit
		EndIf
	                                               
		nBloqFin   := 0
		nQtdDis	   := 0
		nBloqDP    := 0 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³*** Matriculas por Curso:                                         ³
		//³Conta alunos que Cursaram ou estao Cursando no Curso/Turma        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nQtdMat := ACR500Mat( TRB->CURSO, TRB->SERIE, TRB->HABILI, TRB->TURMA, mv_par03, mv_par04, cReqTranExt )
					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³*** Matriculas por Disciplina:                                    ³
		//³Conta alunos que Cursaram apenas Disciplina deste Curso/Turma     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nQtdDis := ACR500Dis( TRB->CURSO, TRB->SERIE, TRB->HABILI, TRB->TURMA, mv_par03, mv_par04 )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³*** Bloqueados por DP:                                            ³
		//³Conta alunos Bloqueados por DP no Curso/Turma                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nBloqDP := ACRBloqDP( TRB->CURSO, TRB->SERIE, TRB->HABILI, TRB->TURMA, mv_par03, mv_par04 )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³*** Bloqueados:                                                   ³
		//³Conta alunos Bloqueados por Debitos Financeiros no Curso/Turma    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nBloqFin := ACRBloqFin( TRB->CURSO, TRB->SERIE, TRB->HABILI, TRB->TURMA, mv_par03, mv_par04 )
		
		//Total de Alunos por Turma
		nTotTurma := (nQtdMat+TRB->QTDRES) // Soma de Matriculados no Curso/Turma + Reservados
		
		//Total de Alunos por Unidade (Local)
		nTotLocal += nTotTurma
		
        dbSelectArea("JBE")
        
	 	@ li,000 PSAY TRB->CURSO+"-"+Left(TRB->DCURSO,39)

		If !Empty(TRB->HABILI)
			@ li,048 PSAY TRB->HABILI + "-" + Left(Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC"), 39)
		EndIf

		@ li,100 PSAY TRB->SERIE
		@ li,106 PSAY TRB->TURMA
		@ li,113 PSAY Left(Tabela("F5",TRB->TURNO), 22)
		@ li,140 PSAY Transform(TRB->QTDVAG,"@E 9,999")	//Qtde de Vagas
		@ li,153 PSAY Transform(nQtdMat,"@E 9,999") 	//Qtde de Matriculados
		@ li,169 PSAY nQtddis 							//Qtde de Matriculados por Disciplina
		@ li,175 PSAY Transform(TRB->QTDRES,"@E 9,999") //Qtde. Reserva
		@ li,196 PSAY nBloqDP 							//Qtde. Bloqueados por DP
		@ li,210 PSAY nBloqFin 							//Qtde. Bloqueados Financeiramente
	  	@ li,214 PSAY nTotTurma Picture "@E 99,999"		//Qtde. Total Por Turma
		li++        	
		
	    
	
		DbSelectArea("TRB")
		DbSkip()     
	
	Enddo
	
	If ( lEnd ) //Cancelado pelo Operador
		Exit
	EndIf
	
    If (cUnidade # TRB->UNIDADE) 

		cUnidade := TRB->UNIDADE
		
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,195 PSAY STR0026 + Transform(nTotLocal,"@E 99,999") //"Total por Unidade: "
		li++
		@ li,000 PSAY __PrtThinLine()
		
		//Total Geral
		nTotGer   += nTotLocal		
		nTotLocal := 0
	
	EndIf

	If TRB->(Eof())

		li++
		@ li,195 PSAY STR0014 + Transform(nTotGer,"@E 99,999") //"  Total Geral: "
		li++
		@ li,000 PSAY __PrtThinLine()
		
	EndIf
		
	roda(CbCont,cbtxt,_cTamanho)

Enddo 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("TRB")
DbCloseArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna Indice Original ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBE->(dbSetOrder(1))
JC7->(dbSetOrder(1))

Return Nil  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACR500Mat ºAutor  ³Karen Honda         º Data ³  09/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a qtde de alunos que Cursaram ou estao Cursando no º±±
±±º          ³Curso/Turma                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR   ³ DATA    ³       FNC      ³  MOTIVO DA ALTERACAO       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto(TI2744)³06/Nov/09³00000024013/2009³ Correcao para somar a qtde.³±±
±±³               ³         ³                ³de alunos de cursaram no    ³±±
±±³               ³         ³                ³curso/turma efetivamente.   ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACR500Mat( cCodcur, cPerlet, cHabili, cTurma, cAnoLet, cPeriod, cReqTranExt )
Local nTotAlu 	:= 0   // total de alunos que cursaram o curso, perlet, habili e turma 
Local cQuery  	:= " "
Local cQuery1  	:= " "
Local cQuery2  	:= " "
Local cTclEnter := Chr(10)
Local lDesconsidera

dbSelectArea("JBE")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³1o.) Seleciona apenas os alunos que nao vieram de outra Instituicao, ou seja, que nao possuem requerimento de transferencia de Externo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "select DISTINCT JBE1.JBE_NUMRA , JBE1.JBE_CODCUR, JBE1.JBE_PERLET, JBE1.JBE_HABILI, JBE1.JBE_TURMA" +cTclEnter
cQuery += "  from "+RetSqlName("JBE")+" JBE1," +cTclEnter
cQuery += "       "+RetSqlName("JAR")+" JAR" +cTclEnter
cQuery += " where JAR.JAR_FILIAL  = '"+xFilial("JAR")+"'" +cTclEnter
cQuery += "   and JBE1.JBE_FILIAL = '"+xFilial("JBE")+"'" +cTclEnter
cQuery += "   and JAR.JAR_CODCUR  = '"+cCodcur+"'" +cTclEnter
cQuery += "   and JAR.JAR_PERLET  = '"+cPerlet+"'" +cTclEnter
cQuery += "   and JAR.JAR_HABILI  = '"+cHabili+"'" +cTclEnter
cQuery += "   and JAR.JAR_ANOLET  = '"+cAnoLet+"'" +cTclEnter
cQuery += "   and JAR.JAR_PERIOD  = '"+cPeriod+"'" +cTclEnter
cQuery += "   and JBE1.JBE_CODCUR = JAR.JAR_CODCUR" +cTclEnter
cQuery += "   and JBE1.JBE_PERLET = JAR.JAR_PERLET" +cTclEnter
cQuery += "   and JBE1.JBE_HABILI = JAR.JAR_HABILI" +cTclEnter
cQuery += "   and JBE1.JBE_TURMA  = '"+cTurma+"'"   +cTclEnter
cQuery += "   and JBE1.JBE_ANOLET = JAR.JAR_ANOLET" +cTclEnter // Deve considerar Ano/Semestre regular, pois
cQuery += "   and JBE1.JBE_PERIOD = JAR.JAR_PERIOD" +cTclEnter // alunos que ficam com JBE apos o termino do curso nao ocupam vaga
cQuery += "   and JBE1.JBE_SITUAC = '2' " +cTclEnter //2=Matriculado
cQuery += "   and JBE1.JBE_ATIVO IN ('1','2','3','5','9')" +cTclEnter //1=SIM;2=NAO;3=TRANSFERIDO;5=FORMADO;9=DEBITOS FINANCEIROS
cQuery += "   and JAR.D_E_L_E_T_  = ' '" +cTclEnter
cQuery += "   and JBE1.D_E_L_E_T_ = ' '" +cTclEnter
if !empty(cReqTranExt) //Elimina os Alunos que vieram de outra Instituicao (Trans. de Externos)
	cQuery += "   and NOT EXISTS ( SELECT JBE3.JBE_NUMRA" +cTclEnter
	cQuery += "                      from " + RetSQLName("JBE") + " JBE3," +cTclEnter
	cQuery += "                           " + RetSQLName("JBH") + " JBH" +cTclEnter
	cQuery += "                     where JBE3.JBE_FILIAL = '"+xFilial("JBE")+"'" +cTclEnter
	cQuery += "                       and JBH.JBH_FILIAL  = '"+xFilial("JBH")+"'" +cTclEnter
	cQuery += "                       and JBE3.JBE_NUMRA  = JBE1.JBE_NUMRA" +cTclEnter
	cQuery += "                       and JBE3.JBE_NUMREQ = JBH_NUM" +cTclEnter
	cQuery += "                       and JBH.JBH_TIPO IN ("+cReqTranExt+")" +cTclEnter
	cQuery += "                       and JBE3.D_E_L_E_T_ = ' '" +cTclEnter
	cQuery += "                       and JBH.D_E_L_E_T_  = ' ' )" +cTclEnter
endif
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQJ1",.T.,.T.)

while SQJ1->( !EoF() )
	JBE->( dbSetOrder(3) ) //JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
	//Verifica na JBE se o aluno possui alguma Transferencia
	if !JBE->( dbSeek(xFilial("JBE")+"3"+SQJ1->JBE_NUMRA) )
		lDesconsidera := .F.
	else
		//Primeiro: Trata qdo. o curso em questao eh o curso em que o aluno esta como transferido
		if JBE->( dbSeek(xFilial("JBE")+"3"+SQJ1->JBE_NUMRA+SQJ1->JBE_CODCUR+SQJ1->JBE_PERLET+SQJ1->JBE_HABILI+SQJ1->JBE_TURMA) ) .and.; 
			!JBE->( dbSeek(xFilial("JBE")+"3"+SQJ1->JBE_NUMRA+SQJ1->JBE_CODCUR+Soma1(SQJ1->JBE_PERLET)) ) .and.; 
			!JBE->( dbSeek(xFilial("JBE")+"1"+SQJ1->JBE_NUMRA+SQJ1->JBE_CODCUR+SQJ1->JBE_PERLET+SQJ1->JBE_HABILI+SQJ1->JBE_TURMA) )
			lDesconsidera := .T.
		else
			//Segundo: Trata qdo. o curso transferido for outro
			//Verifica se este per.let. o aluno cursou em outro curso ou turma que tenha sido transferido
			//1a. Parte da query: para verificar se o aluno foi transferido de curso
			cQuery1 := "SELECT JBE_NUMRA" +cTclEnter
			cQuery1 += "  FROM " +RetSQLName("JBE") +cTclEnter
			cQuery1 += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"'"  +cTclEnter
			cQuery1 += "   AND JBE_NUMRA  = '"+SQJ1->JBE_NUMRA+"'" +cTclEnter
			cQuery1 += "   AND JBE_CODCUR <> '"+SQJ1->JBE_CODCUR+"'" +cTclEnter
			cQuery1 += "   AND JBE_PERLET = '"+Soma1(SQJ1->JBE_PERLET)+"'" +cTclEnter
			cQuery1 += "   AND JBE_ATIVO  = '3'" +cTclEnter //3=Transferido
			cQuery1 += "   AND JBE_SITUAC = '2' " +cTclEnter //2=Matriculado
			cQuery1 += "   AND D_E_L_E_T_ = ' '" +cTclEnter
			cQuery1 += " UNION "
			//2a. Parte da query: para verificar se o aluno foi transferido de turma
			cQuery1 += "SELECT JBE_NUMRA" +cTclEnter
			cQuery1 += "  FROM " +RetSQLName("JBE") +cTclEnter
			cQuery1 += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"'"  +cTclEnter
			cQuery1 += "   AND JBE_NUMRA  = '"+SQJ1->JBE_NUMRA+"'" +cTclEnter
			cQuery1 += "   AND JBE_CODCUR = '"+SQJ1->JBE_CODCUR+"'" +cTclEnter
			cQuery1 += "   AND JBE_PERLET = '"+Soma1(SQJ1->JBE_PERLET)+"'" +cTclEnter
			cQuery1 += "   AND JBE_TURMA <> '"+SQJ1->JBE_TURMA+"'" +cTclEnter
			cQuery1 += "   AND JBE_ATIVO  = '3'" +cTclEnter //3=Transferido
			cQuery1 += "   AND JBE_SITUAC = '2' " +cTclEnter //2=Matriculado
			cQuery1 += "   AND D_E_L_E_T_ = ' '" +cTclEnter
			cQuery1 := ChangeQuery(cQuery1)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),"SQJ2",.T.,.T.)
			
			if SQJ2->( EoF() )
			    //Considero o aluno, pois ele cursou este per.let neste curso
				lDesconsidera := .F.
			else
				lDesconsidera := .T.
			endif
			SQJ2->( dbCloseArea() )
		endif
		
	endif
	
	if !lDesconsidera	
		nTotAlu++
	endif
	
	SQJ1->( dbSkip() )
end

SQJ1->( dbCloseArea() )
dbSelectArea("JBE")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³2o.) Seleciona apenas os alunos que vieram de outra Instituicao, ou seja, que possuem requerimento de transferencia de Externo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !empty(cReqTranExt)
	cQuery := "select DISTINCT JBE1.JBE_NUMRA , JBE1.JBE_CODCUR, JBE1.JBE_PERLET, JBE1.JBE_HABILI, JBE1.JBE_TURMA" +cTclEnter
	cQuery += "  from "+RetSqlName("JBE")+" JBE1," +cTclEnter
	cQuery += "       "+RetSqlName("JAR")+" JAR" +cTclEnter
	cQuery += " where JAR.JAR_FILIAL  = '"+xFilial("JAR")+"'" +cTclEnter
	cQuery += "   and JBE1.JBE_FILIAL = '"+xFilial("JBE")+"'" +cTclEnter
	cQuery += "   and JAR.JAR_CODCUR  = '"+cCodcur+"'" +cTclEnter
	cQuery += "   and JAR.JAR_PERLET  = '"+cPerlet+"'" +cTclEnter
	cQuery += "   and JAR.JAR_HABILI  = '"+cHabili+"'" +cTclEnter
	cQuery += "   and JAR.JAR_ANOLET  = '"+cAnoLet+"'" +cTclEnter
	cQuery += "   and JAR.JAR_PERIOD  = '"+cPeriod+"'" +cTclEnter
	cQuery += "   and JBE1.JBE_CODCUR = JAR.JAR_CODCUR" +cTclEnter
	cQuery += "   and JBE1.JBE_PERLET = JAR.JAR_PERLET" +cTclEnter
	cQuery += "   and JBE1.JBE_HABILI = JAR.JAR_HABILI" +cTclEnter
	cQuery += "   and JBE1.JBE_TURMA  = '"+cTurma+"'"   +cTclEnter
	cQuery += "   and JBE1.JBE_ANOLET = JAR.JAR_ANOLET" +cTclEnter // Deve considerar Ano/Semestre regular, pois
	cQuery += "   and JBE1.JBE_PERIOD = JAR.JAR_PERIOD" +cTclEnter // alunos que ficam com JBE apos o termino do curso nao ocupam vaga
	cQuery += "   and JBE1.JBE_SITUAC = '2' " +cTclEnter //2=Matriculado
	cQuery += "   and JBE1.JBE_ATIVO IN ('1','2','3','5','9')" +cTclEnter //1=SIM;2=NAO;3=TRANSFERIDO;5=FORMADO;9=DEBITOS FINANCEIROS
	cQuery += "   and JAR.D_E_L_E_T_  = ' '" +cTclEnter
	cQuery += "   and JBE1.D_E_L_E_T_ = ' '" +cTclEnter
	//Seleciona apenas os Alunos que vieram de outra Instituicao (Trans. de Externos)
	cQuery += "   and EXISTS ( SELECT JBE3.JBE_NUMRA" +cTclEnter
	cQuery += "                  from " + RetSQLName("JBE") + " JBE3," +cTclEnter
	cQuery += "                       " + RetSQLName("JBH") + " JBH" +cTclEnter
	cQuery += "                 where JBE3.JBE_FILIAL = '"+xFilial("JBE")+"'" +cTclEnter
	cQuery += "                   and JBH.JBH_FILIAL  = '"+xFilial("JBH")+"'" +cTclEnter
	cQuery += "                   and JBE3.JBE_NUMRA  = JBE1.JBE_NUMRA" +cTclEnter
	cQuery += "                   and JBE3.JBE_NUMREQ = JBH_NUM" +cTclEnter
	cQuery += "                   and JBH.JBH_TIPO IN ("+cReqTranExt+")" +cTclEnter
	cQuery += "                   and JBE3.D_E_L_E_T_ = ' '" +cTclEnter
	cQuery += "                   and JBH.D_E_L_E_T_  = ' ' )" +cTclEnter
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQJ1",.T.,.T.)

	while SQJ1->( !EoF() )
		
		//Busca em qual curso e per.let que o aluno entrou na Instituicao
		cQuery1 := "SELECT DISTINCT JCS_CURSO, JCS_SERIE" +cTclEnter
        cQuery1 += "  from "+RetSQLName("JBE")+" JBE, "+RetSQLName("JBH")+" JBH, "+RetSQLName("JCS")+" JCS" +cTclEnter
        cQuery1 += " where JBE.JBE_FILIAL = '"+xFilial("JBE")+"'" +cTclEnter
        cQuery1 += "   and JBH.JBH_FILIAL = '"+xFilial("JBH")+"'" +cTclEnter
        cQuery1 += "   and JCS.JCS_FILIAL = '"+xFilial("JCS")+"'" +cTclEnter
        cQuery1 += "   and JBE.JBE_NUMRA  = '"+SQJ1->JBE_NUMRA+"'" +cTclEnter
        cQuery1 += "   and JBE.JBE_NUMREQ = JBH.JBH_NUM" +cTclEnter
        cQuery1 += "   and JBH.JBH_TIPO IN ("+cReqTranExt+")" +cTclEnter
        cQuery1 += "   and JCS.JCS_NUMREQ = JBE.JBE_NUMREQ" +cTclEnter
        cQuery1 += "   and JCS.JCS_CURSO  = JBE.JBE_CODCUR" +cTclEnter
        cQuery1 += "   and JBE.D_E_L_E_T_ = ' '" +cTclEnter
        cQuery1 += "   and JBH.D_E_L_E_T_ = ' '" +cTclEnter
        cQuery1 += "   and JCS.D_E_L_E_T_ = ' '" +cTclEnter
		cQuery1 := ChangeQuery(cQuery1)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),"SQJ2",.T.,.T.)
		
		if SQJ2->( !EoF() )
			if SQJ1->JBE_CODCUR == SQJ2->JCS_CURSO //Se for o mesmo curso que o aluno Ingressou na Instituicao
				if SQJ1->JBE_PERLET < SQJ2->JCS_SERIE //Se for per.let. anterior ao que o aluno entrou na Instituicao, desconsidera este aluno
					lDesconsidera := .T.
				else
					lDesconsidera := .F.
				endif
				
				if !lDesconsidera
					//Verifica se o aluno cursou OU ESTA CURSANDO o curso neste per.let. ou se existe 
					//o proximo periodo letivo, assim garante que o aluno cursou o per.let. anterior neste curso
					cQuery2 := "SELECT JBE_NUMRA" +cTclEnter
			        cQuery2 += "  from "+RetSQLName("JBE")+" JBE" +cTclEnter
			        cQuery2 += " where JBE_FILIAL = '"+xFilial("JBE")+"'" +cTclEnter
			        cQuery2 += "   and JBE_NUMRA  = '"+SQJ1->JBE_NUMRA+"'" +cTclEnter
			        cQuery2 += "   and JBE_CODCUR = '"+SQJ1->JBE_CODCUR+"'" +cTclEnter
			        cQuery2 += "   and JBE_PERLET = '"+SQJ1->JBE_PERLET+"'" +cTclEnter
			        cQuery2 += "   and JBE_HABILI = '"+SQJ1->JBE_HABILI+"'" +cTclEnter
			        cQuery2 += "   and JBE_TURMA  = '"+SQJ1->JBE_TURMA +"'" +cTclEnter
			        cQuery2 += "   and JBE_ATIVO IN ('1','2','5','9')" +cTclEnter //1=SIM;2=NAO;5=FORMADO;9=DEBITOS FINANCEIROS
	        		cQuery2 += "   and JBE_SITUAC = '2' " +cTclEnter //2=Matriculado
			        cQuery2 += "   and JBE.D_E_L_E_T_ = ' '" +cTclEnter
					cQuery2 += " UNION " +cTclEnter
					cQuery2 += "SELECT JBE_NUMRA" +cTclEnter
			        cQuery2 += "  from "+RetSQLName("JBE")+" JBE" +cTclEnter
			        cQuery2 += " where JBE_FILIAL = '"+xFilial("JBE")+"'" +cTclEnter
			        cQuery2 += "   and JBE_NUMRA  = '"+SQJ1->JBE_NUMRA+"'" +cTclEnter
			        cQuery2 += "   and JBE_CODCUR = '"+SQJ1->JBE_CODCUR+"'" +cTclEnter
			        cQuery2 += "   and JBE_PERLET = '"+Soma1(SQJ1->JBE_PERLET)+"'" +cTclEnter
			        cQuery2 += "   and JBE.D_E_L_E_T_ = ' '" +cTclEnter
					cQuery2 := ChangeQuery(cQuery2)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery2),"SQJ3",.T.,.T.)
					
					if SQJ3->( !EoF() )
						lDesconsidera := .F.
					else
						lDesconsidera := .T.
					endif
					
					SQJ3->( dbCloseArea() )
					dbSelectArea("JBE")
					
				endif
				
			else //Se NAO for o mesmo curso que o aluno entrou Transferido de outra Instituicao
				
				//Verifica se este per.let. o aluno cursou em outro curso ou turma que tenha sido transferido
				//1a. Parte da query: para verificar se o aluno foi transferido de curso
				cQuery1 := "SELECT JBE_NUMRA, JBE_CODCUR, JBE_PERLET" +cTclEnter
				cQuery1 += "  FROM " +RetSQLName("JBE") +cTclEnter
				cQuery1 += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"'"  +cTclEnter
				cQuery1 += "   AND JBE_NUMRA  = '"+SQJ1->JBE_NUMRA+"'" +cTclEnter
				cQuery1 += "   AND JBE_CODCUR <> '"+SQJ1->JBE_CODCUR+"'" +cTclEnter
				cQuery1 += "   AND JBE_PERLET = '"+Soma1(SQJ1->JBE_PERLET)+"'" +cTclEnter
				cQuery1 += "   AND JBE_ATIVO  = '3'" +cTclEnter //3=Transferido
				cQuery1 += "   AND JBE_SITUAC = '2' " +cTclEnter //2=Matriculado
				cQuery1 += "   AND D_E_L_E_T_ = ' '" +cTclEnter
				cQuery1 += " UNION "
				//2a. Parte da query: para verificar se o aluno foi transferido de turma
				cQuery1 += "SELECT JBE_NUMRA, JBE_CODCUR, JBE_PERLET" +cTclEnter
				cQuery1 += "  FROM " +RetSQLName("JBE") +cTclEnter
				cQuery1 += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"'"  +cTclEnter
				cQuery1 += "   AND JBE_NUMRA  = '"+SQJ1->JBE_NUMRA+"'" +cTclEnter
				cQuery1 += "   AND JBE_CODCUR = '"+SQJ1->JBE_CODCUR+"'" +cTclEnter
				cQuery1 += "   AND JBE_PERLET = '"+Soma1(SQJ1->JBE_PERLET)+"'" +cTclEnter
				cQuery1 += "   AND JBE_TURMA <> '"+SQJ1->JBE_TURMA+"'" +cTclEnter
				cQuery1 += "   AND JBE_ATIVO  = '3'" +cTclEnter //3=Transferido
				cQuery1 += "   AND JBE_SITUAC = '2' " +cTclEnter //2=Matriculado
				cQuery1 += "   AND D_E_L_E_T_ = ' '" +cTclEnter
				cQuery1 := ChangeQuery(cQuery1)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),"SQJ3",.T.,.T.)
				
				if SQJ3->( EoF() )
				    //Considero o aluno, pois ele cursou este per.let neste curso
					lDesconsidera := .F.
				else
					if SQJ3->JBE_CODCUR == SQJ2->JCS_CURSO //Se for o mesmo curso que o aluno Ingressou na Instituicao
						if SQJ3->JBE_PERLET < SQJ2->JCS_SERIE //Se for per.let. anterior ao que o aluno entrou na Instituicao, desconsidera este aluno
							lDesconsidera := .T.
						else
							lDesconsidera := .F.
						endif
					endif
				endif

				SQJ3->( dbCloseArea() )
				dbSelectArea("JBE")
				
			endif
		endif
		
		SQJ2->( dbCloseArea() )
		dbSelectArea("JBE")
		
		if !lDesconsidera
			nTotAlu++
		endif
		
		SQJ1->( dbSkip() )
	end
	
	SQJ1->( dbCloseArea() )
	dbSelectArea("JBE")
endif

Return nTotAlu  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACR500Dis ºAutor  ³Alberto Deviciente  º Data ³ 06/Nov/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a qtde de alunos pertencentes a outro curso e que  º±±
±±º          ³estao matriculados somente nas disciplinas do Curso/Turma.  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACR500Dis(cCodcur, cPerlet, cHabili, cTurma, cAnoLet, cPeriod)
Local nQtdDis := 0
Local cQuery  := " "  

dbSelectArea("JC7")
    
cQuery := " SELECT DISTINCT JC7_NUMRA, JC7_DISCIP"
cQuery += "   FROM "+RetSQLName("JC7")
cQuery += "  WHERE JC7_FILIAL = '"+xFilial("JC7")+"'"
cQuery += "    AND JC7_OUTCUR = '"+cCodcur+"'"
cQuery += "    AND JC7_OUTPER = '"+cPerlet+"'"
cQuery += "    AND JC7_OUTHAB = '"+cHabili+"'"
cQuery += "    AND JC7_OUTTUR = '"+cTurma+"'"
cQuery += "    AND JC7_CODCUR <> '"+cCodcur+"'"
cQuery += "    AND D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYJC7500", .F., .T.)
		
QRYJC7500->( dbEval( { || nQtdDis++ } ) )

QRYJC7500->( dbCloseArea() )

Return nQtdDis

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACRBloqDP ºAutor  ³Alberto Deviciente  º Data ³ 06/Nov/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a qtde de alunos Bloqueados por DP no Curso/Turma  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACRBloqDP(cCodcur, cPerlet, cHabili, cTurma, cAnoLet, cPeriod)
Local nQtdBlqDP := 0
Local cQuery  	:= " "  

dbSelectArea("JBE")

cQuery := "SELECT DISTINCT JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, JBE_ATIVO, JBE_TIPO, JBE_SITUAC"
cQuery += "  FROM "+RetSQLName("JBE")+" JBE,"
cQuery += "       "+RetSQLName("JAR")+" JAR"
cQuery += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"'"
cQuery += "   AND JAR_FILIAL = '"+xFilial("JAR")+"'"
cQuery += "   AND JAR_CODCUR = '"+cCodcur+"'"
cQuery += "   AND JAR_PERLET = '"+cPerlet+"'"
cQuery += "   AND JAR_HABILI = '"+cHabili+"'"
cQuery += "   AND JAR_ANOLET = '"+cAnoLet+"'"
cQuery += "   AND JAR_PERIOD = '"+cPeriod+"'"
cQuery += "   AND JBE_CODCUR = JAR_CODCUR"
cQuery += "   AND JBE_PERLET = JAR_PERLET"
cQuery += "   AND JBE_HABILI = JAR_HABILI"
cQuery += "   AND JBE_TURMA  = '"+cTurma+"'"
cQuery += "   AND JBE_ANOLET = JAR_ANOLET"
cQuery += "   AND JBE_PERIOD = JAR_PERIOD"
cQuery += "   AND JBE_TIPO   = '2'" //2=DEPENDENCIA
cQuery += "   AND JBE_SITUAC = '2'" //2=MATRICULADO
cQuery += "   AND JBE_ATIVO IN ('1','2','4','6','7','8')" //1=SIM;2=NAO;4=TRANCADO;6=CANCELADO;7=DESISTENCIA;8=OBITO
cQuery += "   AND JBE.D_E_L_E_T_ = ' '"
cQuery += "   AND JAR.D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYJBE500DP", .F., .T.)
	
QRYJBE500DP->( dbEval( { || nQtdBlqDP++ } ) )

QRYJBE500DP->( dbCloseArea() )

Return nQtdBlqDP

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACRBloqFinºAutor  ³Alberto Deviciente  º Data ³ 06/Nov/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a qtde de alunos Bloqueados por Debitos Financeirosº±±
±±º          ³  no Curso/Turma                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACRBloqFin(cCodcur, cPerlet, cHabili, cTurma, cAnoLet, cPeriod)
Local nQtdBlqFin := 0
Local cQuery  	:= " "  

dbSelectArea("JBE")

cQuery := "SELECT DISTINCT JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, JBE_ATIVO, JBE_TIPO, JBE_SITUAC"
cQuery += "  FROM "+RetSQLName("JBE")
cQuery += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"'"
cQuery += "   AND JBE_CODCUR = '"+cCodcur+"'"
cQuery += "   AND JBE_PERLET = '"+cPerlet+"'"
cQuery += "   AND JBE_HABILI = '"+cHabili+"'"
cQuery += "   AND JBE_TURMA  = '"+cTurma+"'"
cQuery += "   and JBE_ANOLET = '"+cAnoLet+"' "
cQuery += "   and JBE_PERIOD = '"+cPeriod+"' "
cQuery += "   AND JBE_SITUAC = '2'" //2=MATRICULADO
cQuery += "   AND JBE_ATIVO  = '9'" //9=DEBITOS FINANCEIROS
cQuery += "   AND D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYJBE500FIN", .F., .T.)
	
QRYJBE500FIN->( dbEval( { || nQtdBlqFin++ } ) )

QRYJBE500FIN->( dbCloseArea() )

Return nQtdBlqFin

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Alberto Deviciente  º Data ³ 09/Nov/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao de ajuste de dicionario de dados.                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
Local aArea := GetArea()

//Criacao do parametro MV_ACRTREX
//Esse parametro foi criado para que seja informado o codigo do requerimento de Transferencia de Externos, com o objetivo
//de contabilizar corretamente a qtde. de alunos que efetivamente cursaram no curso/per.let,turma.
//Desta forma nao serao contados os periodos letivos anteriores em que o aluno cursou em outra instituicao
SX6->(dbSetOrder(1))
if SX6->(!dbSeek(xFilial("SX6") + "MV_ACRTREX"))
	RecLock("SX6", .T.)
	SX6->X6_FIL		:= xFilial("SX6")
	SX6->X6_VAR		:= "MV_ACRTREX"
	SX6->X6_TIPO	:= "C"	
	SX6->X6_DESCRIC	:= "Identifica o código do requerimento de Transferen."
	SX6->X6_DESC1	:= "de Externos.Se tiver mais de 1, separar os codigos"
	SX6->X6_DESC2	:= "com ;"
	SX6->X6_CONTEUD	:= ""
	SX6->X6_PROPRI	:= "S"
	SX6->X6_PYME	:= "S"	
	SX6->(MsUnLock())
EndIf

RestArea(aArea)

Return
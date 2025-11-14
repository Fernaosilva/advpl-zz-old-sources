#INCLUDE "Acar060.ch"
#INCLUDE "PROTHEUS.CH"



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR060  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 08/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a listagem de classificacao geral de candidatos por  ³±±
±±³          ³ curso, conforme parametros informados.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 							          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Priscila Prado³06/03/03³------³ Listagem de até 3 opções de curso.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Icaro Queiroz ³17/08/06³103755³ Ajuste p/ impressao de 3 opcoes de curs³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAR060()
           
Private lExistJEM := TCCanOpen(RetSqlName("JEM"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cArqTmp     := ""
cString     := "JA1"
aOrd	    := {}
nLastKey    := 0
m_pag       := 1
wnrel       := "ACAR060"
titulo      := STR0001
cDesc1      := STR0002
cDesc2	    := STR0003
cDesc3      := ""
aReturn     := { STR0004, 1,STR0005, 2, 2, 1, "",1}
cPerg       := "ACAR06"
cOrder      := ""
nomeprog    := "ACAR060"
cTamanho    := "G"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Local De                                     ³
//³ mv_par02	 // Local Ate                                    ³
//³ mv_par03	 // Curso De                                     ³
//³ mv_par04	 // Curso Ate                                    ³
//³ mv_par05	 // Processo Seletivo                            ³
//³ mv_par06	 // Chamada                                      ³
//³ mv_par07	 // Opcao De		                             ³
//³ mv_par08	 // Opcao Ate		                             ³
//³ mv_par09	 // Pagantes		                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,cTamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

if val(mv_par08)-val(mv_par07) <= 1
	cTamanho    := "G"	
EndIf

// Chamada da rotina de armazenamento de dados...
Processa({||ACATRB6() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL6(@lEnd,titulo,wnRel,cTamanho)})

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACATRB6  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 08/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³		                                    ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ACATRB6()
Local aCampos   := {}
Local cQuery  	:= ""
Local cArqTmp   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       			         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aCampos,{"CODIGO"       ,"C",TamSX3("JAX_CODCAN")[1],0})
Aadd(aCampos,{"NOME"         ,"C",035,0})
Aadd(aCampos,{"OPCAO"        ,"C",TamSX3("JAH_CODIGO")[1],0})
Aadd(aCampos,{"DESOPC"       ,"C",030,0})
Aadd(aCampos,{"PONTOS"       ,"N",TamSX3("JAV_PONTUA")[1],2})
Aadd(aCampos,{"LOC"          ,"C",TamSX3("JA1_LOCAL")[1],0})
Aadd(aCampos,{"FASE"         ,"C",TamSX3("JAV_CODFAS")[1],0})
Aadd(aCampos,{"CHAMADA"      ,"C",TamSX3("JAV_CHAMAD")[1],0})
Aadd(aCampos,{"CLASSIF"      ,"N",TamSX3("JAV_POSICA")[1],0})
Aadd(aCampos,{"DESLOC"       ,"C",TamSX3("JA3_DESLOC")[1],0})
Aadd(aCampos,{"DESCON"       ,"N",TamSX3("JA1_DESCON")[1],2})
Aadd(aCampos,{"ISENTO"       ,"C",001,0})
If JA1->( FieldPos("JA1_ACAO") ) > 0
	Aadd(aCampos,{"ACAO" 	     ,"C",TamSX3("JA1_ACAO")[1],0})
Endif
If lExistJEM
	Aadd(aCampos,{"DESCRICAO"    ,"C",TamSX3("JEM_DESC")[1],0})
Endif
Aadd(aCampos,{"TREINEIRO"    ,"C",TamSX3("JA1_TIPO")[1],0})
Aadd(aCampos,{"ITEM"         ,"C",TamSX3("JAX_ITEM")[1],0})
Aadd(aCampos,{"ANO"          ,"C",TamSX3("JA6_ANOLET")[1],0})
Aadd(aCampos,{"SEMESTRE"     ,"C",TamSX3("JA6_PERLET")[1],0})
Aadd(aCampos,{"CVIGENTE"     ,"C",TamSX3("JAH_CODIGO")[1],0})
Aadd(aCampos,{"TURNO"        ,"C",TamSX3("JAH_TURNO")[1],0})
cArqTmp := CriaTrab(aCampos,.T.)
dbUseArea(.T.,"DBFCDX",cArqTmp,"TRB", .T., .F. )
//IndRegua("TRB",cArqTmp,"CVIGENTE+DESCEND(STRZERO(PONTOS,7,2))+CODIGO+ITEM+OPCAO+LOC",,,STR0006)
	
cQuery := "SELECT DISTINCT "
cQuery += "JAX.JAX_CODCAN CODIGO , JA1.JA1_NOME    NOME     , JA1.JA1_LOCAL  LOC     , JA1.JA1_DESCON DESCON , "
cQuery += "JAX.JAX_CODCUR OPCAO  , JAH.JAH_DESC    DESOPC   , JAV.JAV_CODFAS FASE    , JA1.JA1_TIPO TREINEIRO , "
cQuery += "JAV.JAV_PONTUA PONTOS , JAV.JAV_CHAMAD  CHAMADA  , JA3.JA3_DESLOC DESLOC  , "
cQuery += "JAX.JAX_ITEM   ITEM   , JA6.JA6_ANOLET  ANO      , JA6.JA6_PERLET SEMESTRE, JAH.JAH_TURNO TURNO, "
cQuery += "JAV.JAV_POSICA CLASSIF "
If JA1->( FieldPos("JA1_ACAO") ) > 0
	cQuery += ", JA1.JA1_ACAO ACAO "
Endif
If lExistJEM
	cQuery += ", JEM.JEM_DESC DESCRICAO "
Endif
cQuery += "       From " + RetSQLName("JA1") + " JA1 "
cQuery += " INNER JOIN " + RetSQLName("JA3") + " JA3 ON JA3.JA3_CODLOC = JA1.JA1_LOCAL"
cQuery += " INNER JOIN " + RetSQLName("JA6") + " JA6 ON JA1.JA1_PROSEL = JA6.JA6_CODIGO"
cQuery += " INNER JOIN " + RetSQLName("JAV") + " JAV ON JA1.JA1_CODINS = JAV.JAV_CODCAN"
cQuery += " INNER JOIN " + RetSQLName("JAX") + " JAX ON JAX.JAX_CODCAN = JAV.JAV_CODCAN AND JA1.JA1_CODINS = JAX.JAX_CODCAN"
cQuery += " INNER JOIN " + RetSQLName("JAH") + " JAH ON JAX.JAX_CODCUR = JAH.JAH_CODIGO "
If lExistJEM .AND. JA1->( FieldPos("JA1_ACAO") ) > 0
	cQuery += " LEFT OUTER JOIN " + RetSQLName("JEM") + " JEM ON JA1.JA1_ACAO   = JEM.JEM_COD and JEM.JEM_FILIAL  = '" + xFilial("JEM") +"' and JEM.D_E_L_E_T_ <> '*' "
Endif

cQuery += " Where JA1.JA1_FILIAL  = '" + xFilial("JA1") +"' and "
cQuery += " JA3.JA3_FILIAL  = '" + xFilial("JA3") +"' and "
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and "
cQuery += " JAV.JAV_FILIAL  = '" + xFilial("JAV") +"' and "
cQuery += " JAX.JAX_FILIAL  = '" + xFilial("JAX") +"' and "
cQuery += " JA6.JA6_FILIAL  = '" + xFilial("JA6") +"' and "

cQuery += " JA3.JA3_CODLOC Between '" + mv_par01+ "' and '" + mv_par02 + "' and "
cQuery += " JA1.JA1_LOCAL  Between '" + mv_par01+ "' and '" + mv_par02 + "' and "
cQuery += " JAH.JAH_CURSO  Between '" + mv_par03+ "' and '" + mv_par04 + "' and "
cQuery += " JA1.JA1_PROSEL = '" + mv_par05+ "' and "
cQuery += " JA6.JA6_CODIGO = '" + mv_par05+ "' and "
cQuery += " JAV.JAV_CHAMAD = '" + mv_par06+ "' and "
cQuery += " JAX.JAX_ITEM   Between '" + mv_par07+ "' and '" + mv_par08 + "' and "
cQuery += " JA1.JA1_STATUS = '01' and "

cQuery += " JA1.D_E_L_E_T_ <> '*' and "
cQuery += " JA3.D_E_L_E_T_ <> '*' and "
cQuery += " JAH.D_E_L_E_T_ <> '*' and "
cQuery += " JAX.D_E_L_E_T_ <> '*' and "
cQuery += " JA6.D_E_L_E_T_ <> '*' and "
cQuery += " JAV.D_E_L_E_T_ <> '*' "

cQuery += " Order by JAX.JAX_CODCAN,JAX.JAX_ITEM,JAV.JAV_POSICA"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB1", .F., .T.)
TcSetField("TRB1","PONTOS","N",7,2)
TcSetField("TRB1","DESCON","N",6,2)
TcSetField("TRB1","CLASSIF","N",5,0)

TRB1->(dbGoTop())
While TRB1->(!Eof())

	TRB->(RecLock("TRB",.T.))
	TRB->OPCAO		:= TRB1->OPCAO
	TRB->DESOPC		:= TRB1->DESOPC
	TRB->PONTOS		:= TRB1->PONTOS
	TRB->CODIGO		:= TRB1->CODIGO
	TRB->NOME		:= TRB1->NOME
	TRB->LOC		:= TRB1->LOC
	TRB->DESLOC		:= TRB1->DESLOC
	TRB->FASE		:= TRB1->FASE
	TRB->CHAMADA	:= TRB1->CHAMADA
	TRB->ANO		:= TRB1->ANO
	TRB->SEMESTRE	:= TRB1->SEMESTRE
	TRB->ITEM		:= TRB1->ITEM
	TRB->DESCON		:= TRB1->DESCON
	TRB->TREINEIRO	:= TRB1->TREINEIRO
	TRB->TURNO   	:= TRB1->TURNO
	TRB->CVIGENTE   := Posicione("JAX",1,xFilial("JAX")+TRB1->CODIGO+mv_par07,"JAX_CODCUR")
	TRB->ISENTO		:= If( TRB1->DESCON >= 100 , "S" , "N" )
	TRB->CLASSIF	:= TRB1->CLASSIF
	If JA1->( FieldPos("JA1_ACAO") ) > 0
		TRB->ACAO     	:= TRB1->ACAO
	Endif
	If lExistJEM
		TRB->DESCRICAO  := TRB1->DESCRICAO
	Endif

	TRB->(MsUnLock())

	TRB1->(dbSkip())

EndDo
TRB1->(DbCloseArea())

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PROCREL6 ³ Autor ³ Priscila Arruda Prado ³ Data ³ 14/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 	     							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO				                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION PROCREL6(lEnd,titulo,wnRel,cTamanho)
Local cLocal	:= ""
Local nOrdem	:= 0     // Ordem
Local cCodigo	:= ""    //Número de inscrição do candidato
Local nPontos   := ""    //Pontuação do candidato
Local nClassif  := ""
Local cIsento   := ""    // Pagante ou não
Local cVigente  := ""	 // Curso Vigente
Local nCol		:= 0     //numeração da coluna
Local nAcaCol	:= 0     //auxiliar para numeração de coluna
Local lACALogo	:= ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local nOpcao	:= Val(mv_par07)
Local cEscreve	:= STR0021 + StrZero((nOpcao+1),2,0) + Space(35) + STR0020	// "OPÇÃO " // "PONTOS CLASS. ORDEM ISENTO"
Local li		:= 80

Local cAcao     := ""     //codigo da acao caso haja alguma irregularidade com o status do candidato
Local cDescrAc  := ""     //descricao da acao informando a atitude a ser tomada pelo candidato
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

TRB->(dbGoTop())
While TRB->(!Eof())
	cCodigo := TRB->CODIGO
	While cCodigo == TRB->CODIGO
		nAcaCol++
		TRB->(dbSkip())
	Enddo
	If nAcaCol == nOpcao+2
		cEscreve :=STR0021 + StrZero((nOpcao+1),2,0) + Space(35) + STR0021 + StrZero((nOpcao+2),2,0) + Space(35) + STR0020	// "OPÇÃO " // "PONTOS CLASS. ORDEM ISENTO"
	ElseIf nAcaCol == nOpcao+3
		cEscreve :=STR0021 + StrZero((nOpcao+1),2,0) + Space(35) + STR0021 + StrZero((nOpcao+2),2,0) + Space(35) + STR0021 + StrZero((nOpcao+3),2,0) + Space(35) + STR0020	// "OPÇÃO " // "PONTOS CLASS. ORDEM ISENTO"
		Exit
	Endif
	nAcaCol := 0
Enddo

TRB->(DbGoTop())
SetRegua(TRB->(RecCount()))

While TRB->(!Eof())
	IncRegua()
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0018 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If cLocal <> TRB->LOC
		li:= 60
		cLocal := TRB->LOC
	Endif
	If li > 55 .or. TRB->CVIGENTE <> cVigente
		cVigente := TRB->CVIGENTE
		nOrdem	:= 0     // Ordem
		Cabec(Titulo,"","",nomeprog,cTamanho,If(aReturn[4]==1,15,18),,,If(lACALogo,U_ACALogo(TRB->LOC),NIL))
		li := 08
		@ li,000 PSAY STR0014+ TRB->FASE + STR0015; //"PROCESSO SELETIVO UNIFICADO - "###" FASE - "
		+ TRB->ANO + " - " + TRB->SEMESTRE + STR0016 + TRB->CHAMADA + STR0017; //" Semestre - "###" CHAMADA - "
		+ TRB->DESLOC
		li+=2
		@ li,000 PSAY STR0021+mv_par07+": "+TRB->CVIGENTE+" - "+AllTrim(Posicione("JAH",1,xFilial("JAH")+TRB->CVIGENTE,"JAH_DESC"))+" - "+Tabela( "F5", TRB->TURNO, .F. )
		li+=2
		If lExistJEM
			@ li,000 PSAY STR0013 + cEscreve + STR0022
		Else
			@ li,000 PSAY STR0013 + cEscreve
		Endif
		li+=2
	Endif

	If TRB->TREINEIRO <> '1'
		nOrdem++
		nCol := 0
		@ li,nCol PSAY Alltrim(TRB->NOME)
		nCol += 36
		@ li,nCol PSAY TRB->CODIGO
		nCol += 11
		cCodigo  := TRB->CODIGO
      	nPontos  := TRB->PONTOS     
      	nClassif := TRB->CLASSIF
      	cIsento  := TRB->ISENTO
		If JA1->( FieldPos("JA1_ACAO") ) > 0
		  	cAcao   := TRB->ACAO
		Else
			cAcao   := ""
		Endif
		If lExistJEM
		  	cDescrAc := TRB->DESCRICAO
		Else
			cDescrAc := ""
		Endif

		While cCodigo == TRB->CODIGO
			@ li,nCol PSAY TRB->OPCAO
			nCol += 7
			@ li,nCol PSAY Padr(TRB->DESOPC,30)
			nCol += 26
			@ li,nCol PSAY Padr(Tabela( "F5", TRB->TURNO, .F. ),10)
			nCol += 11
			TRB->(Dbskip())
		Enddo
		If nAcaCol == nOpcao+3 .And. nCol >= 91 .And. nCol < 135
			nCol += 88
		ElseIf nAcaCol == nOpcao+3 .And. nCol >= 135 .And. nCol < 179
			nCol += 44
		EndIf
	 	@ li,nCol PSAY nPontos                  // Pontuacao do candidato
	 	nCol += 10            //8 11 11 9
		@ li,nCol PSAY StrZero(nClassif,4)		// Classificacao 
		nCol += 10  //6
		@ li,nCol PSAY StrZero(nOrdem, 4)	   // Ordem
		nCol += 9  //5
	    @ li,nCol PSAY cIsento                 // Retorna se o candidato eh isento
		nCol += 9  //7 
                                                                                                                                                                                                                              

		li++
	Else
		TRB->(Dbskip())
	Endif
Enddo
@ li,000 PSAY __PrtThinLine()

If Li != 80
	roda(00,Space(10),cTamanho)
EnDif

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
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
	Ferase(cArqTmp+GetDbExtension())
	Ferase(cArqTmp+OrdBagExt())
EndIf

Return Nil

#INCLUDE "ACAR720.ch" 
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR720  ³ Autor ³ Gustavo Henrique      ³ Data ³ 26/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a listagem de alunos com regime domiciliar.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAR720                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR720()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cArqTmp   := ""
Private cString   := "JCM"
Private aOrd	  := {}
Private nLastKey  := 0
Private m_pag     := 1
Private wnrel	  := "ACAR720"
Private titulo	  := STR0001	// Relação de Alunos Cadastrados em Regime Domiciliar
Private	cabec1    := STR0010
Private	cabec2    := " "
Private cabec3    := " "
Private cDesc1	  := STR0002	// Emite a relacao de alunos em regime domiciliar em ordem
Private cDesc2	  := STR0003	// alfabetica de acordo com os parametros informados
Private cDesc3    := ""
Private aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg     := "ACR720"
Private cOrder    := "" 
Private cOrder2   := ""
Private nomeprog  := "ACAR720"
Private cTamanho  := "G"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()
                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 Area De ?           ³
//³ mv_par02 Area Ate ?  	 	 ³
//³ mv_par03 Curso Padrao De ?   ³
//³ mv_par04 Curso Padrao Ate ?  ³
//³ mv_par05 Periodo Letivo De ? ³
//³ mv_par06 Periodo Letivo Ate ?³
//³ mv_par07 Turma De ?          ³
//³ mv_par08 Turma Ate ?         ³
//³ mv_par09 Ano Letivo De ?     ³
//³ mv_par10 Ano Letivo Ate ?    ³
//³ mv_par11 Periodo do Ano De ? ³
//³ mv_par12 Periodo do Ano Ate ?³
//³ mv_par13 Ra De ?             ³
//³ mv_par14 Ra Ate ?            ³
//³ mv_par15 Situac do Aluno De ?³
//³ mv_par16 Situac do Aluno Ate?³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,cTamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

// Chamada da rotina de armazenamento de dados...
Processa({||ACATRB720() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({||PROCREL720() })

dbSelectArea("JAF")
RetIndex("JAF")
dbSelectArea("JBE")
RetIndex("JBE")

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB720³ Autor ³ Gustavo Henrique      ³ Data ³ 26/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR720                           				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB720()
Local aCampos	:= {}
Local cQuery	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aCampos, { "RA"     , "C", 015, 0 } )
Aadd( aCampos, { "NOME"   , "C", 060, 0 } )
Aadd( aCampos, { "DATA1"  , "D", 008, 0 } )
Aadd( aCampos, { "DATA2"  , "D", 008, 0 } )
Aadd( aCampos, { "CODCID" , "C", 008, 0 } )
Aadd( aCampos, { "MEMO1"  , "C", 006, 0 } )

cArqTmp := CriaTrab(aCampos,.T.)
dbUseArea( .T.,, cArqTmp, "TRB", .F., .F. )

IndRegua( "TRB",cArqTmp,"NOME+RA+DtoS(DATA1)",,,STR0006)	// Selecionando Registros TRB... 

	cQuery := "select distinct JCM_NUMRA NUMRA, JCM_DATA1 DATA1, JCM_DATA2 DATA2, JCM_CODCID CODCID, JCM_MEMO1 MEMO1 "
	cQuery += "  from "
	cQuery += RetSqlName("JCM") + " JCM, "
	cQuery += RetSqlName("JBE") + " JBE, "
	cQuery += RetSqlName("JC7") + " JC7, "
	cQuery += RetSqlName("JAH") + " JAH, "
	cQuery += RetSqlName("JAR") + " JAR, "
	cQuery += RetSqlName("JAF") + " JAF "

	cQuery += " where JAF_FILIAL = '" + xFilial("JAF") + "' "
	cQuery += "   and JAH_FILIAL = '" + xFilial("JAH") + "' "
	cQuery += "   and JAR_FILIAL = '" + xFilial("JAR") + "' "
	cQuery += "   and JC7_FILIAL = '" + xFilial("JC7") + "' "
	cQuery += "   and JBE_FILIAL = '" + xFilial("JBE") + "' "
	cQuery += "   and JC7_FILIAL = '" + xFilial("JBE") + "' "
	cQuery += "   and JCM_FILIAL = '" + xFilial("JCM") + "' "
	cQuery += "   and JAF_AREA   between '" + mv_par01 + "' and '" + mv_par02 + "' "
	cQuery += "   and JAF_COD    between '" + mv_par03 + "' and '" + mv_par04 + "' "
	cQuery += "   and JC7_PERLET between '" + mv_par05 + "' and '" + mv_par06 + "' "
	cQuery += "   and JC7_TURMA  between '" + mv_par07 + "' and '" + mv_par08 + "' "
	cQuery += "   and JAR_ANOLET between '" + mv_par09 + "' and '" + mv_par10 + "' "
	cQuery += "   and JAR_PERIOD between '" + mv_par11 + "' and '" + mv_par12 + "' "
	cQuery += "   and JC7_NUMRA  between '" + mv_par13 + "' and '" + mv_par14 + "' "
	cQuery += "   and JBE_ATIVO  between '" + mv_par15 + "' and '" + mv_par16 + "' "

	cQuery += "   and JAH_CURSO  = JAF_COD "
	cQuery += "   and JAH_VERSAO = JAF_VERSAO "
	cQuery += "   and JC7_CODCUR = JAH_CODIGO "
	cQuery += "   and JC7_NUMRA  = JBE_NUMRA "
	cQuery += "   and JC7_CODCUR = JBE_CODCUR "
	cQuery += "   and JC7_PERLET = JBE_PERLET "                   
	cQuery += "   and JC7_HABILI = JBE_HABILI "                   
	cQuery += "   and JC7_TURMA  = JBE_TURMA "
	cQuery += "   and JC7_CODCUR = JAR_CODCUR "
	cQuery += "   and JC7_PERLET = JAR_PERLET "
	cQuery += "   and JC7_HABILI = JAR_HABILI "
	cQuery += "   and JBE_SITUAC = '2' "
	cQuery += "   and JCM_NUMRA  = JBE_NUMRA "
	
	cQuery += "   and JCM.D_E_L_E_T_ <> '*' "
	cQuery += "   and JBE.D_E_L_E_T_ <> '*' "
	cQuery += "   and JC7.D_E_L_E_T_ <> '*' "
	cQuery += "   and JAH.D_E_L_E_T_ <> '*' "
	cQuery += "   and JAR.D_E_L_E_T_ <> '*' "
	cQuery += "   and JAF.D_E_L_E_T_ <> '*' "

	cQuery += " union "

	cQuery += "select distinct JCM_NUMRA NUMRA, JCM_DATA1 DATA1, JCM_DATA2 DATA2, JCM_CODCID CODCID, JCM_MEMO1 MEMO1 "
	cQuery += "  from "
	cQuery += RetSqlName("JCM") + " JCM, "
	cQuery += RetSqlName("JBE") + " JBE, "
	cQuery += RetSqlName("JC7") + " JC7, "
	cQuery += RetSqlName("JAH") + " JAH, "
	cQuery += RetSqlName("JAR") + " JAR, "
	cQuery += RetSqlName("JAF") + " JAF "

	cQuery += " where JAF_FILIAL = '" + xFilial("JAF") + "' "
	cQuery += "   and JAH_FILIAL = '" + xFilial("JAH") + "' "
	cQuery += "   and JAR_FILIAL = '" + xFilial("JAR") + "' "
	cQuery += "   and JC7_FILIAL = '" + xFilial("JC7") + "' "
	cQuery += "   and JBE_FILIAL = '" + xFilial("JBE") + "' "
	cQuery += "   and JC7_FILIAL = '" + xFilial("JBE") + "' "
	cQuery += "   and JCM_FILIAL = '" + xFilial("JCM") + "' "
	cQuery += "   and JAF_AREA   between '" + mv_par01 + "' and '" + mv_par02 + "' "
	cQuery += "   and JAF_COD    between '" + mv_par03 + "' and '" + mv_par04 + "' "
	cQuery += "   and JC7_OUTPER between '" + mv_par05 + "' and '" + mv_par06 + "' "
	cQuery += "   and JC7_OUTTUR between '" + mv_par07 + "' and '" + mv_par08 + "' "
	cQuery += "   and JAR_ANOLET between '" + mv_par09 + "' and '" + mv_par10 + "' "
	cQuery += "   and JAR_PERIOD between '" + mv_par11 + "' and '" + mv_par12 + "' "
	cQuery += "   and JC7_NUMRA  between '" + mv_par13 + "' and '" + mv_par14 + "' "
	cQuery += "   and JBE_ATIVO  between '" + mv_par15 + "' and '" + mv_par16 + "' "

	cQuery += "   and JAH_CURSO  = JAF_COD "
	cQuery += "   and JAH_VERSAO = JAF_VERSAO "
	cQuery += "   and JC7_OUTCUR = JAH_CODIGO "
	cQuery += "   and JC7_NUMRA  = JBE_NUMRA "
	cQuery += "   and JC7_CODCUR = JBE_CODCUR "
	cQuery += "   and JC7_PERLET = JBE_PERLET "
	cQuery += "   and JC7_HABILI = JBE_HABILI "
	cQuery += "   and JC7_TURMA  = JBE_TURMA "
	cQuery += "   and JC7_OUTCUR = JAR_CODCUR "
	cQuery += "   and JC7_OUTPER = JAR_PERLET "
	cQuery += "   and JC7_OUTHAB = JAR_HABILI "
	cQuery += "   and JBE_SITUAC = '2' "
	cQuery += "   and JCM_NUMRA  = JBE_NUMRA "
	
	cQuery += "   and JCM.D_E_L_E_T_ <> '*' "
	cQuery += "   and JBE.D_E_L_E_T_ <> '*' "
	cQuery += "   and JC7.D_E_L_E_T_ <> '*' "
	cQuery += "   and JAH.D_E_L_E_T_ <> '*' "
	cQuery += "   and JAR.D_E_L_E_T_ <> '*' "
	cQuery += "   and JAF.D_E_L_E_T_ <> '*' "
	
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQJ", .F., .T.)

TcSetField( "SQJ", "DATA1", "D", 8, 0 )
TcSetField( "SQJ", "DATA2", "D", 8, 0 )
                       
SQJ->( dbGoTop() )

While SQJ->( !Eof() )         

	RecLock( "TRB", .T. )
	
	TRB->RA			:= SQJ->NUMRA
	TRB->NOME		:= Posicione( "JA2", 1, xFilial("JA2") + SQJ->NUMRA, "JA2_NOME" )
	TRB->DATA1		:= SQJ->DATA1
	TRB->DATA2		:= SQJ->DATA2
	TRB->CODCID		:= SQJ->CODCID
	TRB->MEMO1		:= SQJ->MEMO1

	TRB->( MsUnlock() )
         
	SQJ->( dbSkip() )

EndDo

Return        


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL720³ Autor ³ Gustavo Henrique      ³ Data ³ 26/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR720												      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL720()

Local li		:= 80
Local aMemo		:= {}
Local nInd		:= 0
Local nTotAlu   := 1

//           1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
// RA               Nome                                                          Inicio    Fim       Cod. CID  Descricao                                 Observacao
// 999999999999999  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XX/XX/XX  XX/XX/XX  XXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TRB")
DbGoTop()

SetRegua(RecCount())

cNumRA := TRB->( NOME + RA )

While !Eof()
   
	IncRegua()

	If cNumRA <> TRB->( NOME + RA )
		cNumRA	:= TRB->( NOME + RA )
		nTotAlu	++
	EndIf
	                                           
  	If li > 55 

		Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
		li := 08
		
    Endif                    
    
	If li <= 52
		aMemo := ACBrkLin( MSMM( TRB->MEMO1 ), 60 )	
		For nInd := 1 to Len( aMemo )
			If nInd == 1
			  	@ li,000 PSAY Left( TRB->RA, 15 )
				@ li,017 PSAY Left( TRB->NOME, 60 )
				@ li,079 PSAY TRB->DATA1
				@ li,091 PSAY TRB->DATA2
				@ li,103 PSAY Left( TRB->CODCID, 8 )
				@ li,113 PSAY Left( Posicione( "TMR", 1, xFilial("TMR") + TRB->CODCID, "TMR_DOENCA" ), 40 )
			EndIf	
			@ li,155 PSAY aMemo[nInd]
			li++
		Next nInd
	EndIf	
	
	DbSkip()     
	
Enddo 

If TRB->( ! EoF() )
	li++
	@ li,000 PSAY REPLICATE("-",220)
	li++
	@ li,000 PSAY STR0011 + AllTrim( Str( nTotAlu ) )
	li++
	@ li,000 PSAY REPLICATE("-",220)
	li++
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
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->( DBCloseArea() )

DbSelectArea("SQJ")
DbCloseArea()

Return( .T. )

#INCLUDE "ACAR020.CH"
#INCLUDE "PROTHEUS.CH"



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR020	³ Autor ³ Priscila Arruda Prado ³ Data ³ 24/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a listagem de candidatos aprovados e classificados   ³±±
±±³          ³ no processo seletivo, conforme parametros selecionados     ³±±
±±³          ³ pelo usuario.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAR020()              						              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 						              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAR020()

Local titulo  := STR0001
Local cDesc1  := STR0002
Local cDesc2  := STR0003
Local cDesc3  := ""
Local cString := "JA1"
Local aOrd	  := {STR0004,STR0005}
Local Tamanho := "G"
            
Private lExistJEM := TCCanOpen(RetSqlName("JEM"))
Private wnrel   := "ACAR020"
Private nomeprog:= "ACAR020"
Private cArqTmp := ""
Private aReturn := { STR0006, 1,STR0007, 2, 2, 1, "",1 }
Private nLastKey:= 0
Private cPerg   := "ACAR02"
m_pag:= 1


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	// Processo Seletivo De                                 ³
//³ mv_par02	// Processo Seletivo Ate                                ³
//³ mv_par03	// Curso De                                             ³
//³ mv_par04	// Curso Ate                                            ³
//³ mv_par05	// Opcao De 		                                      ³
//³ mv_par06	// Opcao Ate 		                                      ³
//³ mv_par07	// Unidade De 		                                      ³
//³ mv_par08	// Unidade Ate		                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1(cPerg)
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
Processa({||ACATRB2() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL2(@lEnd,titulo,wnRel,tamanho)})

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB2  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACATRB2()                         				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso   	 ³ Especifico Academico              				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC FUNCTION ACATRB2()

Local cQuery  := ""
Local cOrder  := ""

If aReturn[8]== 1
	cOrder := "JAH.JAH_UNIDAD,JA6.JA6_CODIGO,JAH.JAH_TURNO,JAH.JAH_DESC,JA1.JA1_CODINS"
Else
	cOrder := "JAH.JAH_UNIDAD,JA6.JA6_CODIGO,JAH.JAH_TURNO,JAH.JAH_DESC,JA1.JA1_NOME"
Endif
	
cQuery := "SELECT "
cQuery += "JA6.JA6_CODIGO PROCESSO, JA1.JA1_CODINS CODIGO , JA1.JA1_NOME    NOME    , "
cQuery += "JA1.JA1_RG     RG     , JAH.JAH_DESC    CURSO   , JAX.JAX_ITEM   OPCAO, "
If JA1->( FieldPos("JA1_ACAO") ) > 0
	cQuery += "JA1.JA1_ACAO ACAO, "
Endif
If lExistJEM
	cQuery += " JEM.JEM_DESC DESCRICAO , "
Endif
cQuery += "JAH.JAH_TURNO  TURNO  , JAH.JAH_UNIDAD UNIDADE , JA3.JA3_DESLOC DESUNI "

cQuery += "From  "+RetSQLName("JA1")+" JA1 "
cQuery += "INNER JOIN " + RetSQLName("JAX") + " JAX ON JA1.JA1_CODINS = JAX.JAX_CODCAN "
cQuery += "INNER JOIN " + RetSQLName("JAH") + " JAH ON JAX.JAX_CODCUR = JAH.JAH_CODIGO "
cQuery += "INNER JOIN " + RetSQLName("JA6") + " JA6 ON JA6.JA6_CODIGO = JA1.JA1_PROSEL "
cQuery += "INNER JOIN " + RetSQLName("JA3") + " JA3 ON JAH.JAH_UNIDAD = JA3.JA3_CODLOC "
If lExistJEM
	cQuery += "LEFT OUTER JOIN " + RetSQLName("JEM")+ " JEM ON JA1.JA1_ACAO = JEM.JEM_COD AND JEM.JEM_FILIAL  = '" + xFilial("JEM") +"' and JEM.D_E_L_E_T_ = ''"
Endif
cQuery += " Where "
cQuery += " JA1.JA1_FILIAL  = '" + xFilial("JA1") +"' and "
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and "
cQuery += " JAX.JAX_FILIAL  = '" + xFilial("JAX") +"' and "
cQuery += " JA6.JA6_FILIAL  = '" + xFilial("JA6") +"' and "
cQuery += " JA3.JA3_FILIAL  = '" + xFilial("JA3") +"' and "

cQuery += " JA6.JA6_CODIGO Between '" + mv_par01+ "' and '" + mv_par02 + "'"
cQuery += " and JAH.JAH_CODIGO Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JA1.JA1_CODINS = JAX.JAX_CODCAN "
cQuery += " and JAX.JAX_CODCUR = JAH.JAH_CODIGO "
cQuery += " and JAX.JAX_ITEM  Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par07+ "' and '" + mv_par08 + "'"
cQuery += " and JA3.JA3_CODLOC Between '" + mv_par07+ "' and '" + mv_par08 + "'"
cQuery += " and JA1.JA1_STATUS = '01' "
cQuery += " and JA6.JA6_CODIGO = JA1.JA1_PROSEL "
cQuery += " and JAH.JAH_UNIDAD = JA3.JA3_CODLOC "
cQuery += " and JA1.D_E_L_E_T_ <> '*'"
cQuery += " and JAX.D_E_L_E_T_ <> '*'"
cQuery += " and JA6.D_E_L_E_T_ <> '*'"
cQuery += " and JA3.D_E_L_E_T_ <> '*'"
cQuery += " and JAH.D_E_L_E_T_ <> '*' Order by "+ cOrder
cQuery := ChangeQuery(cQuery)
DbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PROCREL2	³ Autor ³ Priscila Arruda Prado ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ PADRAO												                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC FUNCTION PROCREL2(lEnd,titulo,wnRel,tamanho)

Local cUnidade := ""
Local nTipo	   := 0
Local lPrtLin  := .F.
Local CbCont

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li    := 80
cabec1:= ""
cabec2:= ""
cbTxt		:= Space(10)
cbCont	:= 00

*****      XX XXXXXX X 99/99/99 99/99/99 XXXXXXXXXXXXXXXXXX 99999999999,99 99999999999,99 99999999999,99	    XXXXXXXXXXXXXXXXXXXXXXXXXX
*****	   0	   1		 2		   3		 4		   5		 6		   7		 8		   9		10	  11	12		  13		14	  15	16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())

While !Eof()
	IncRegua()
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0016 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55 .or. cUnidade <> TRB->UNIDADE
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
		li := 08
		@ li,000 PSAY STR0014 + TRB->UNIDADE + " - " + TRB->DESUNI //"Unidade: "
		li+=3
		@ li,000 PSAY STR0015 + Alltrim(TRB->PROCESSO) + " - " + Posicione("JA6",1,xFilial("JA6")+TRB->PROCESSO,"JA6_DESC")	// "Processo Seletivo: "
		li+=2
		If lExistJEM
			@ li,000 PSAY STR0009 + STR0017 // "CANDIDATOS                         INSCRICAO                               CURSO                                  OPCAO   PERIODO           R.G.               ACAO"
		Else
			@ li,000 PSAY STR0009 // "CANDIDATOS                         INSCRICAO                               CURSO                                  OPCAO   PERIODO           R.G."	
		Endif
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		cUnidade := TRB->UNIDADE
		cProcesso:= TRB->PROCESSO
	Endif
	
	If TRB->PROCESSO <> cProcesso
		li+=2
		@ li,000 PSAY STR0015 + TRB->PROCESSO + " - " + Posicione("JA6",1,xFilial("JA6")+TRB->PROCESSO,"JA6_DESC")	// "Processo Seletivo: "
		li+=2
		If lExistJEM
			@ li,000 PSAY STR0009 + STR0017 // "CANDIDATOS                         INSCRICAO                               CURSO                                  OPCAO   PERIODO           R.G.               ACAO"
		Else
			@ li,000 PSAY STR0009 // "CANDIDATOS                         INSCRICAO                               CURSO                                  OPCAO   PERIODO           R.G."	
		Endif
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		cProcesso := TRB->PROCESSO
	Endif
	
	@ li,000 PSAY PADR(TRB->NOME,35)
	@ li,035 PSAY TRB->CODIGO
	@ li,075 PSAY SubStr(TRB->CURSO,1,30)
	@ li,115 PSAY TRB->OPCAO
	@ li,122 PSAY SubStr(Tabela("F5",TRB->TURNO,.F.),1,10)
	@ li,140 PSAY TRB->RG
	If lExistJEM
		@ li,155 PSAY TRB->ACAO
		@ li,170 PSAY TRB->DESCRICAO
	Endif
	li++
	TRB->(Dbskip())
	lPrtLin:= .T.
EndDo

If lPrtLin
	@ li,000 PSAY __PrtThinLine()
EndIf

If Li != 80
	roda(CbCont,cbtxt,Tamanho)
EnDif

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
//³ Apaga arquivos tempor rios							              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma³ AjustaSX1º Autor ³FABIO PEREIRA RIBEIRO º Data ³  23/02/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ajusta a pergunta chamada "Opção Até".                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1(cPerg)
local cPergunt := ""
local cPerSpa  := ""     
local cPerEng  := ""
Local nTam := 0    

DbSelectArea("SX1")
DbSetOrder(1)
nTam:=Len(SX1->X1_GRUPO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca as descricoes em portugues, espanhol e ingles da pergunta "Opção Até" ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX1->( dbSetOrder( 1 ) )
SX1->( dbSeek( Padr("ACAR06",nTam)+"08" ) )

cPergunt := SX1->X1_PERGUNT
cPerSpa  := SX1->X1_PERSPA
cPerEng  := SX1->X1_PERENG

SX1->( dbSeek( Padr("ACAR02",nTam)+"06" ) )
             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso nao seja a pergunta "Opção Ate", atualiza o dicionario SX1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cPergunt # SX1->X1_PERGUNT
	RecLock( "SX1", .F. )
	SX1->X1_PERGUNT := cPergunt
	SX1->X1_PERSPA  := cPerSpa
	SX1->X1_PERENG  := cPerEng
	SX1->( msUnlock() )
endif

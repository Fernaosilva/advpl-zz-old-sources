#INCLUDE "ACAR120.CH"
#include "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR120  ³ Autor ³ Gustavo Henrique      ³ Data ³ 22/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Solicitacoes de Requerimentos                 ³±±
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
Function ACAR120()

local cString:= "JBH"
local aOrd	 := {}
local titulo := STR0001 // "Relação de Solicitação de Requerimentos"
local cDesc1 := STR0002 // "Emite a relação das solicitações de requerimentos, "
local cDesc2 := STR0003 // "conforme os parâmetros informados."
local cDesc3 := ""
local Tamanho:= "G"

private cArqTmp := ""
private aReturn := { STR0004, 1, STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administração"
private cPerg   := "ACR120"
private wnrel   := "ACAR120"
private nomeprog:= "ACAR120"
private nLastKey:= 0
private m_pag   := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o dicionario de dados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 //	Solicitante De ?                             ³
//³ mv_par02	 //	Solicitante Ate ?                            ³
//³ mv_par03	 //	Data Solic. De ?                             ³
//³ mv_par04	 //	Data Solic. Ate ?                            ³
//³ mv_par05	 //	Tipo De ?                                    ³
//³ mv_par06	 //	Tipo Ate ?                                   ³
//³ mv_par07	 //	Status ?                                     ³
//³ mv_par08	 //	Unidade De ?                                 ³
//³ mv_par09	 //	Unidade Ate ?                                ³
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
Processa({||ACATRB120() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL120(@lEnd,titulo,wnRel,tamanho)})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACAR120  º Autor ³ Gustavo Henrique   º Data ³  22/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Processa os requerimentos do aluno de acordo com os filtrosº±±
±±º          ³ informados no pergunte.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACATRB120()

local aSx3Box    := RetSX3Box( Posicione( "SX3", 2, "JBH_TIPSOL", "X3CBox()" ),,, 1 )
local aSx3BoxSt  := RetSX3Box( Posicione( "SX3", 2, "JBH_STATUS", "X3CBox()" ),,, 1 )
local cQuery     := ""
local nCont      := 0
local nTipSol    := 0
local aCampos    := {}
local aSolic

If TCCanOpen(RetSqlName( "JH3" ))	// Valida Existencia da Tabela JH3 - Cad. de Professores
	aSolic := {	{ "JH3", { || JH3->JH3_NOME  } },;
			{ "JA2", { || JA2->JA2_NOME } },;
			{ "JA1", { || JA1->JA1_NOME } },;
			{ "JCR", { || JCR->JCR_NOME } } }
Else
	aSolic := {	{ "SRA", { || SRA->RA_NOME  } },;
			{ "JA2", { || JA2->JA2_NOME } },;
			{ "JA1", { || JA1->JA1_NOME } },;
			{ "JCR", { || JCR->JCR_NOME } } }
EndIf

AAdd(aCampos,{"TRB_NUM"   ,"C",TamSX3("JBH_NUM")[1],0})
AAdd(aCampos,{"TRB_DATA"  ,"D",TamSX3("JBH_DATA")[1],0})
AAdd(aCampos,{"TRB_DTIPSO","C",20,0})
AAdd(aCampos,{"TRB_CODIDE","C",TamSX3("JBH_CODIDE")[1],0})
AAdd(aCampos,{"TRB_NOME"  ,"C",TamSX3("JA2_NOME")[1],0})
AAdd(aCampos,{"TRB_DESC"  ,"C",TamSX3("JBF_DESC")[1],0})
AAdd(aCampos,{"TRB_STATUS","C",20,0})
AAdd(aCampos,{"TRB_CODDEP","C",TamSX3("JBJ_COD")[1],0})
AAdd(aCampos,{"TRB_UNIDAD","C",TamSX3("JBJ_UNIDAD")[1],0})
AAdd(aCampos,{"TRB_ORDEM" ,"C",TamSX3("JBI_ORDEM")[1],0})
AAdd(aCampos,{"TRB_DESLOC","C",TamSX3("JA3_DESLOC")[1],0})

cArqTmp := CriaTrab(aCampos,.T.)

If Select("TRB") > 0
	TRB->( dbCloseArea() )
EndIf

dbUseArea( .T.,,cArqTmp, "TRB", .F., .F. )
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trabalha os dados dos arquivos gerados pela TCQuery     	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IndRegua("TRB",cArqTmp,"TRB_UNIDAD + TRB_NUM",,, STR0006) //"Selecionando registros TRB..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho	       					         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT "
cQuery += "JBH.JBH_NUM NUM, JBH.JBH_DATA DATASOL, JBH.JBH_TIPSOL TIPSOL, JBH.JBH_CODIDE CODIDE, JBF.JBF_DESC DESCRI, "
cQuery += "JBH.JBH_STATUS STATUSREQ, JBI.JBI_ORDEM ORDEM "

cQuery += "FROM "
cQuery += RetSQLName("JBH") + " JBH, " + RetSQLName("JBF") + " JBF, " + RetSQLName( "JBI" ) + " JBI, "
cQuery += RetSQLName("JBJ") + " JBJ "

cQuery += "WHERE "
cQuery += "JBH.JBH_FILIAL = '" + xFilial("JBH") + "' AND "
cQuery += "JBF.JBF_FILIAL = '" + xFilial("JBF") + "' AND "
cQuery += "JBI.JBI_FILIAL = '" + xFilial("JBI") + "' AND "
cQuery += "JBJ.JBJ_FILIAL = '" + xFilial("JBJ") + "' AND "

cQuery += "JBH.JBH_TIPO BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' AND "
cQuery += "JBH.JBH_DATA BETWEEN '" + DtoS( mv_par03 ) + "' AND '" + DtoS( mv_par04 ) + "' AND "
cQuery += "JBH.JBH_CODIDE BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' AND "
cQuery += "JBJ.JBJ_UNIDAD BETWEEN '" + mv_par08 + "' AND '" + mv_par09 + "' AND "

if mv_par07 # "99"
	cQuery += "JBH.JBH_STATUS = '" + mv_par07 + "' AND "
endif                                           

cQuery += "JBF.JBF_COD = JBH.JBH_TIPO AND "
cQuery += "JBF.JBF_VERSAO = JBH.JBH_VERSAO AND "
cQuery += "JBI.JBI_NUM = JBH.JBH_NUM AND "
cQuery += "JBJ.JBJ_COD = JBI.JBI_CODDEP AND "
cQuery += "( ( JBI.JBI_DTENT <> '' AND JBI.JBI_DTSAI = '' ) OR "
cQuery += "  ( JBI.JBI_DTENT <> '' AND JBI.JBI_DTSAI <> '' AND JBI.JBI_STATUS = '2' ) OR "
cQuery += "  ( JBI.JBI_DTENT = '' AND JBI.JBI_ORDEM = '01' ) ) AND "

cQuery += "JBH.D_E_L_E_T_ <> '*' AND "
cQuery += "JBF.D_E_L_E_T_ <> '*' AND "
cQuery += "JBI.D_E_L_E_T_ <> '*' AND "
cQuery += "JBJ.D_E_L_E_T_ <> '*' "

cQuery += "GROUP BY JBH.JBH_NUM, JBH.JBH_DATA, JBH.JBH_TIPSOL, JBH.JBH_CODIDE, JBF.JBF_DESC, JBH.JBH_STATUS, JBI.JBI_ORDEM "
cQuery += "UNION "
cQuery += "SELECT "
cQuery += "JBH.JBH_NUM NUM, JBH.JBH_DATA DATASOL, JBH.JBH_TIPSOL TIPSOL, JBH.JBH_CODIDE CODIDE, JBF.JBF_DESC DESCRI, "
cQuery += "JBH.JBH_STATUS STATUSREQ, MAX(JBI.JBI_ORDEM) ORDEM "

cQuery += "FROM "
cQuery += RetSQLName("JBH") + " JBH, " + RetSQLName("JBF") + " JBF, " + RetSQLName( "JBI" ) + " JBI, "
cQuery += RetSQLName("JBJ") + " JBJ "

cQuery += "WHERE "
cQuery += "JBH.JBH_FILIAL = '" + xFilial("JBH") + "' AND "
cQuery += "JBF.JBF_FILIAL = '" + xFilial("JBF") + "' AND "
cQuery += "JBI.JBI_FILIAL = '" + xFilial("JBI") + "' AND "
cQuery += "JBJ.JBJ_FILIAL = '" + xFilial("JBJ") + "' AND "
cQuery += "JBH.JBH_TIPO BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' AND "
cQuery += "JBH.JBH_DATA BETWEEN '" + DtoS( mv_par03 ) + "' AND '" + DtoS( mv_par04 ) + "' AND "
cQuery += "JBH.JBH_CODIDE BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' AND "
cQuery += "JBJ.JBJ_UNIDAD BETWEEN '" + mv_par08 + "' AND '" + mv_par09 + "' AND "

if mv_par07 # "99"
	cQuery += "JBH.JBH_STATUS = '" + mv_par07 + "' AND "
endif                                           

cQuery += "JBF.JBF_COD = JBH.JBH_TIPO AND "
cQuery += "JBF.JBF_VERSAO = JBH.JBH_VERSAO AND "
cQuery += "JBI.JBI_NUM = JBH.JBH_NUM AND "
cQuery += "JBJ.JBJ_COD = JBI.JBI_CODDEP AND "
cQuery += "JBH.JBH_STATUS IN ('1','5') AND "
cQuery += "JBH.D_E_L_E_T_ <> '*' AND "
cQuery += "JBF.D_E_L_E_T_ <> '*' AND "
cQuery += "JBI.D_E_L_E_T_ <> '*' AND "
cQuery += "JBJ.D_E_L_E_T_ <> '*' "

cQuery += "GROUP BY JBH.JBH_NUM, JBH.JBH_DATA, JBH.JBH_TIPSOL, JBH.JBH_CODIDE, JBF.JBF_DESC, JBH.JBH_STATUS"

If Select("SQL") > 0
	SQL->( dbCloseArea() )
EndIf
                           
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
TcSetField("SQL","DATASOL","D",8,0)

SQL->( dbSelectArea("SQL") )

SQL->( dbGoTop() )
SQL->( dbEval( { || nCont ++ } ) )
SQL->( dbGoTop() )
                        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona a ordem das tabela que serao pesquisadas dentro do loop ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBI->( dbSetOrder( 1 ) )
If TCCanOpen(RetSqlName( "JH3" ))	// Valida Existencia da Tabela JH3 - Cad. de Professores
	JH3->( dbSetOrder( 1 ) )
Else 
	SRA->( dbSetOrder( 1 ) )
EndIf
JA2->( dbSetOrder( 1 ) )
JA1->( dbSetOrder( 1 ) )
JCR->( dbSetOrder( 1 ) )
JBJ->( dbSetOrder( 1 ) )
JA3->( dbSetOrder( 1 ) )

ProcRegua( nCont )

do while SQL->( ! EoF() )
                  
	IncProc() 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona tabela de fluxo de departamentos da solicitacao do requerimento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBI->( dbSeek( xFilial("JBI") + SQL->( NUM + ORDEM ) ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca o nome do solicitante de acordo com o tipo de solicitante ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTipSol := Val( SQL->TIPSOL ) 
  
  	dbSelectArea( aSolic[ nTipSol, 1 ] )
  	dbSeek( xFilial( aSolic[ nTipSol, 1 ] ) + SQL->CODIDE )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca codigo e nome da unidade ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBJ->( dbSeek( xFilial("JBJ") + JBI->JBI_CODDEP ) )
	JA3->( dbSeek( xFilial("JA3") + JBJ->JBJ_UNIDAD ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava tabela temporaria com os dados do relatorio ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Reclock( "TRB", .T. )         
		               
	TRB->TRB_NUM    := SQL->NUM
	TRB->TRB_DATA   := SQL->DATASOL
	TRB->TRB_DTIPSO := Upper( RTrim(aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = SQL->TIPSOL } )][3]) )
	TRB->TRB_CODIDE := SQL->CODIDE
	TRB->TRB_NOME   := Eval( aSolic[ Val( SQL->TIPSOL ), 2 ] )
	TRB->TRB_DESC   := SQL->DESCRI
	TRB->TRB_STATUS := Upper( RTrim(aSx3BoxSt[Ascan( aSx3BoxSt, { |aBox| aBox[2] = SQL->STATUSREQ } )][3]) )
	TRB->TRB_CODDEP := JBI->JBI_CODDEP
	TRB->TRB_ORDEM  := SQL->ORDEM          
	TRB->TRB_UNIDAD := JBJ->JBJ_UNIDAD
	TRB->TRB_DESLOC := JA3->JA3_DESLOC
	
	TRB->( MsUnlock() )
     
	SQL->( dbSkip() )

enddo
             
Return( NIL )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACAR120  º Autor ³ Gustavo Henrique   º Data ³  22/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Imprime as solicitacoes de requerimentos.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PROCREL120(lEnd,titulo,wnRel,tamanho)

local cabec2     := ""
local cbCont     := ""
local cbTXT      := ""
local cUnidade   := ""
local li         := 80
local nTotal	 := 0
local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

/*                                                                                                  1                                                                                                   2
0  	      1		    2 		  3		    4	      5		    6		  7		    8		  9		    0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6
012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Unidade : XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
Protocolo  Data        Tipo Sol.             Identificação         Nome                                      Solicitação                              Status           Departamento
XXXXXX     XX/XX/XXXX  XXXXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
*/                                                                                                                                                                 
                                                                                                                                                                   
cbTxt  := Space(10)
cbCont := 00

DbSelectArea("TRB")

DbGoTop()
SetRegua(LastRec())

do while TRB->(!Eof())

	IncRegua()

	if lEnd
		li++
		@ PROW()+1,001 PSAY STR0007 //"CANCELADO PELO OPERADOR"
		Exit
	endif
	
	if li > 55 .or. cUnidade # TRB->TRB_UNIDAD

	   	if li > 55
			If lACALogo
				Cabec(Titulo,STR0008,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo())
			Else
				Cabec(Titulo,STR0008,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
			Endif 
			li := 08
		endif
		
		if nTotal > 0 .And. cUnidade # TRB->TRB_UNIDAD
			@ li,000 PSAY __PrtThinLine()
			li++                         
			@ li,000 PSAY STR0010 + AllTrim( Str( nTotal ) )
			li++       
			nTotal := 0              
		endif	
		@ li,000 PSAY __PrtThinLine()			
		li++
		@ li,000 PSAY STR0009 + RTrim( TRB->TRB_UNIDAD ) + " - " + TRB->TRB_DESLOC
		li++
		@ li,000 PSAY __PrtThinLine()
		li++                         
		    
		cUnidade := TRB->TRB_UNIDAD	

	endif	                             
	
	@ li,000 PSAY TRB->TRB_NUM
	@ li,011 PSAY TRB->TRB_DATA
	@ li,023 PSAY TRB->TRB_DTIPSO
	@ li,045 PSAY TRB->TRB_CODIDE
	@ li,067 PSAY Left( TRB->TRB_NOME, 40 )
	@ li,109 PSAY Left( TRB->TRB_DESC, 40 )
	@ li,150 PSAY TRB->TRB_STATUS
	@ li,170 PSAY STR0011 + AllTrim( Str( Val( TRB->TRB_ORDEM ) ) ) + " - " + Left( Posicione( "JBJ", 1, xFilial("JBJ") + TRB->TRB_CODDEP, "JBJ_DESC" ), 30 )
		
	li ++   
	
	nTotal ++

   	TRB->( dbSkip() )
	
enddo

if Li != 80
	@ li,000 PSAY __PrtThinLine()
	li++                         
	@ li,000 PSAY STR0010 + AllTrim( Str( nTotal ) )
	li++
	@ li,000 PSAY __PrtThinLine()	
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
If Select("SQL") > 0
	SQL->(DbCloseArea())
EndIf

dbSelectArea("TRB")
TRB->( dbCloseArea() )

Ferase(cArqTmp+GetDbExtension())
Ferase(cArqTmp+OrdBagExt())

Return( NIL ) 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Denis               º Data ³ 11/04/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta SX1.                                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()

Local i := 0
Local aAux := {}
Local nTam := 0    

DbSelectArea("SX1")
DbSetOrder(1)
nTam:=Len(SX1->X1_GRUPO)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Consulta F3 na SX1                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CRIA CONSULTA SXB JBF001 - CLONE DA JBF                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
dbSelectArea("SXB")
dbSetOrder(1)           

IF SXB->( !dbSeek( "JBF001" ) )
	SXB->( dbSeek( "JBF" ) )
	While SXB->( !Eof() .and. Alltrim(XB_ALIAS) == "JBF" )
		IF !((SXB->XB_TIPO == "5" .AND. SXB->XB_SEQ == "02") .OR. (SXB->XB_TIPO == "5" .AND. SXB->XB_SEQ == "03"))
			nRecno := SXB->( Recno() )
			
			aAux := {}
			for i := 1 to SXB->( FCount() )
				aAdd( aAux, SXB->( FieldGet(i) ) )
			next i
			
			RecLock( "SXB", .T. )
			for i := 1 to SXB->( FCount() )
				if Alltrim( SXB->( FieldName(i) ) ) == "XB_ALIAS"
					SXB->XB_ALIAS	:= "JBF001"
				else
					SXB->( FieldPut(i, aAux[i]) )
				endif
			next i
			SXB->( MsUnlock() )
		
			SXB->( dbGoTo( nRecno ) )
		ENDIF
		SXB->( dbSkip() )
	End
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Consulta F3 na SX1                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  



SX1->( dbSetOrder( 1 ) )
if SX1->( dbSeek( Padr("ACR120",nTam)+"05" ) ) .and.  Alltrim( SX1->X1_F3 ) <> "JBF001"
	RecLock( "SX1",.F. )
	SX1->X1_F3 := "JBF001"
	SX1->( msUnlock() )
endif

if SX1->( dbSeek( Padr("ACR120",nTam)+"06" ) ) .and. Alltrim( SX1->X1_F3 ) <> "JBF001"
	RecLock( "SX1",.F. )
	SX1->X1_F3 := "JBF001"
	SX1->( msUnlock() )
endif







Return




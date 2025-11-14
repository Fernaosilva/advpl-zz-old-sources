#include "PROTHEUS.CH" 
#include "Acar240.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAR240   ºAutor  ³Leandro Duarte      º Data ³  11/25/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatorio de ficha de Matricula                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ mp8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function Acar240()
cArqTmp     := ""
cString     := "JA2"
aOrd	    := {}
nLastKey    := 0
M_pag       := 1
Wnrel       := "ACAR240"
cTitulo      := STR0001
cDesc1      := STR0002
cDesc2	    := STR0003
cDesc3      := STR0004
aReturn     := { STR0005, 1,STR0006, 2, 2, 1, "",1}
cPerg       := "ACR240"
cOrder      := ""
cNomeprog   := "ACAR240"
cTamanho    := "G"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Ra De                                        ³
//³ mv_par02	 // Ra Ate                                       ³
//³ mv_par03	 // Curso De                                     ³
//³ mv_par04	 // Curso Ate                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1( cPerg )
Pergunte(cPerg,.F.)

WNREL := SetPrint(cString,Wnrel,cPerg,@ctitulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,cTamanho)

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
Processa({||ACATRBM() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCRELM(@lEnd,ctitulo,wnRel,cTamanho)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
	Ferase(cArqTmp+GetDbExtension())
	Ferase(cArqTmp+OrdBagExt())
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PROCRELM  ºAutor  ³Leandro Duarte      º Data ³  11/25/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressão do relatorio                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ mp8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION PROCRELm(lEnd,ctitulo,wnRel,cTamanho)
Local aStruct0	:= {}
Local aDados	:= {}
Local aStruct1 	:= TRB->(DBSTRUCT())
TRB->(DbGoTop())
SetRegua(TRB->(RecCount()))
while TRB->(!eof())
	IncRegua()
	aStruct0	:= {}
	aDados		:= {}
	aStruct0 	:= aStruct1
	aeval(aStruct0,{|y| aadd(aDados,{y[1],&('TRB->'+y[1]) } ) } )
	ACImpDoc( "Ficha_de_Matricula.Dot", aDados )
	TRB->(Dbskip())
Enddo
return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACATRBM  ³ Autor ³ Leandro Duarte        ³ Data ³ 25/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ academico                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³		                                    ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ACATRBM()
Local aCampos   := {}
Local cQuery  	:= ""
Local cArqTmp   := ""
Local aSx3Box1  := RetSx3Box( Posicione("SX3", 2, "JA2_SEXO", "X3CBox()" ),,, 1 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       			         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aCampos,{"CRA"					,TamSX3("JA2_NUMRA")[3],	TamSX3("JA2_NUMRA")[1],		TamSX3("JA2_NUMRA")[2]})
Aadd(aCampos,{"CURSO"	 			,TamSX3("JAF_DESMEC")[3],	TamSX3("JAF_DESMEC")[1],	TamSX3("JAF_DESMEC")[2]})
Aadd(aCampos,{"CLASSIFIC"			,TamSX3("JA2_CLASSF")[3],	TamSX3("JA2_CLASSF")[1],	TamSX3("JA2_CLASSF")[2]})
Aadd(aCampos,{"DTMAT"				,TamSX3("JBE_DTMATR")[3],	TamSX3("JBE_DTMATR")[1],	TamSX3("JBE_DTMATR")[2]})
Aadd(aCampos,{"NOME"				,TamSX3("JA2_NOME")[3],		TamSX3("JA2_NOME")[1],		TamSX3("JA2_NOME")[2]})
Aadd(aCampos,{"FONE"				,TamSX3("JA2_FCONTA")[3],	TamSX3("JA2_FCONTA")[1],	TamSX3("JA2_FCONTA")[2]})
Aadd(aCampos,{"MUNICI"				,TamSX3("JA2_DESCNA")[3],	TamSX3("JA2_DESCNA")[1],	TamSX3("JA2_DESCNA")[2]})
Aadd(aCampos,{"UF"					,TamSX3("JA2_NATURA")[3],	TamSX3("JA2_NATURA")[1],	TamSX3("JA2_NATURA")[2]})
Aadd(aCampos,{"NACIO"				,TamSX3("JA2_DESCNA")[3],	TamSX3("JA2_DESCNA")[1],	TamSX3("JA2_DESCNA")[2]})
Aadd(aCampos,{"ENDERECO"			,TamSX3("JA2_END")[3],		TamSX3("JA2_END")[1],		TamSX3("JA2_END")[2]})
Aadd(aCampos,{"BAIRRO"				,TamSX3("JA2_BAIRRO")[3],	TamSX3("JA2_BAIRRO")[1],	TamSX3("JA2_BAIRRO")[2]})
Aadd(aCampos,{"CEP"					,TamSX3("JA2_CEP")[3],		TamSX3("JA2_CEP")[1],		TamSX3("JA2_CEP")[2]})
If JA2->( FieldPos("JA2_NASCMN") ) > 0
	Aadd(aCampos,{"NATURAL"			,TamSX3("JA2_NASCMN")[3],	TamSX3("JA2_NASCMN")[1],	TamSX3("JA2_NASCMN")[2]})
Endif
Aadd(aCampos,{"ESTADO"				,TamSX3("JA2_EST")[3],		TamSX3("JA2_EST")[1],		TamSX3("JA2_EST")[2]})
Aadd(aCampos,{"DTNASC"				,TamSX3("JA2_DTNASC")[3],	TamSX3("JA2_DTNASC")[1],	TamSX3("JA2_DTNASC")[2]})
Aadd(aCampos,{"SEXO"				,"C",		9,		0})
If JA2->( FieldPos("JA2_RELIGI") ) > 0
	Aadd(aCampos,{"RELIGIAO"		,TamSX3("JA2_RELIGI")[3],	TamSX3("JA2_RELIGI")[1],	TamSX3("JA2_RELIGI")[2]})
ENDIF
Aadd(aCampos,{"RG"					,TamSX3("JA2_RG")[3],		TamSX3("JA2_RG")[1],		TamSX3("JA2_RG")[2]})
Aadd(aCampos,{"EMISSOR"				,TamSX3("JA2_ESTRG")[3],	TamSX3("JA2_ESTRG")[1],		TamSX3("JA2_ESTRG")[2]})
Aadd(aCampos,{"NOMEPAI"				,TamSX3("JA2_PAI")[3],		TamSX3("JA2_PAI")[1],		TamSX3("JA2_PAI")[2]})
If JA2->( FieldPos("JA2_PAIPRO") ) > 0
	Aadd(aCampos,{"PROFPAI"			,TamSX3("JA2_PAIPRO")[3],	TamSX3("JA2_PAIPRO")[1],	TamSX3("JA2_PAIPRO")[2]})
ENDIF
If JA2->( FieldPos("JA2_PAICAR") ) > 0
	Aadd(aCampos,{"CARGOPAI"		,TamSX3("JA2_PAICAR")[3],	TamSX3("JA2_PAICAR")[1],	TamSX3("JA2_PAICAR")[2]})
ENDIF
If JA2->( FieldPos("JA2_PAILCT") ) > 0
	Aadd(aCampos,{"LOCTRBPAI"		,TamSX3("JA2_PAILCT")[3],	TamSX3("JA2_PAILCT")[1],	TamSX3("JA2_PAILCT")[2]})
ENDIF
If JA2->( FieldPos("JA2_PAIFON") ) > 0
	Aadd(aCampos,{"FCONTPAI"		,TamSX3("JA2_PAIFON")[3],	TamSX3("JA2_PAIFON")[1],	TamSX3("JA2_PAIFON")[2]})
ENDIF
Aadd(aCampos,{"NOMEMAE"				,TamSX3("JA2_MAE")[3],		TamSX3("JA2_MAE")[1],		TamSX3("JA2_MAE")[2]})
If JA2->( FieldPos("JA2_MAEPRO") ) > 0
	Aadd(aCampos,{"PROFMAE"			,TamSX3("JA2_MAEPRO")[3],	TamSX3("JA2_MAEPRO")[1],	TamSX3("JA2_MAEPRO")[2]})
ENDIF
If JA2->( FieldPos("JA2_MAECAR") ) > 0
	Aadd(aCampos,{"CARGOMAE"		,TamSX3("JA2_MAECAR")[3],	TamSX3("JA2_MAECAR")[1],	TamSX3("JA2_MAECAR")[2]})
ENDIF
If JA2->( FieldPos("JA2_MAELCT") ) > 0
	Aadd(aCampos,{"LOCTRBMAE"		,TamSX3("JA2_MAELCT")[3],	TamSX3("JA2_MAELCT")[1],	TamSX3("JA2_MAELCT")[2]})
ENDIF
If JA2->( FieldPos("JA2_MAEFON") ) > 0
	Aadd(aCampos,{"FCONTMAE"		,TamSX3("JA2_MAEFON")[3],	TamSX3("JA2_MAEFON")[1],	TamSX3("JA2_MAEFON")[2]})
ENDIF
Aadd(aCampos,{"ESCOLA"				,TamSX3("JCL_NOME")[3],		TamSX3("JCL_NOME")[1],		TamSX3("JCL_NOME")[2]})
Aadd(aCampos,{"MUNESCOLA"			,TamSX3("JCL_CIDADE")[3],	TamSX3("JCL_CIDADE")[1],	TamSX3("JCL_CIDADE")[2]})
Aadd(aCampos,{"ESTESCOLA"		,TamSX3("JCL_ESTADO")[3],	TamSX3("JCL_ESTADO")[1],	TamSX3("JCL_ESTADO")[2]})
If JCL->( FieldPos("JCL_REDESC") ) > 0
	Aadd(aCampos,{"REDE"			,TamSX3("JCL_REDESC")[3],	30,	TamSX3("JCL_REDESC")[2]})
ENDIF
Aadd(aCampos,{"ANOCONCL"			,TamSX3("JA2_CONCLU")[3],	TamSX3("JA2_CONCLU")[1],	TamSX3("JA2_CONCLU")[2]})

cArqTmp := CriaTrab(aCampos,.T.)
dbUseArea(.T.,"DBFCDX",cArqTmp,"TRB", .T., .F. )
IndRegua("TRB",cArqTmp,"CRA+CURSO",,,"Selecionando Registros...")

cQuery := "SELECT DISTINCT "
cQuery += " JA2_NUMRA, JBE_CODCUR, JA2_CLASSF, JA2_NOME, JA2_FCONTA, "
cQuery += " JA2_NATURA, JA2_NACION, JA2_END, JA2_BAIRRO, JA2_CEP, JA2_EST, JA2_DTNASC,  "
cQuery += " JA2_SEXO,  JA2_ENTIDA, JA2_CIDADE, "                  
If JA2->( FieldPos("JA2_NASCMN") ) > 0
	cQuery += " JA2_NASCMN, "
ENDIF
If JA2->( FieldPos("JA2_PAIPRO") ) > 0
	cQuery += " JA2_PAIPRO, "
ENDIF
If JA2->( FieldPos("JA2_PAICAR") ) > 0
	cQuery += " JA2_PAICAR, "
ENDIF
If JA2->( FieldPos("JA2_PAILCT") ) > 0
	cQuery += " JA2_PAILCT, "
ENDIF
If JA2->( FieldPos("JA2_PAIFON") ) > 0
	cQuery += " JA2_PAIFON, "
ENDIF
If JA2->( FieldPos("JA2_MAEPRO") ) > 0
	cQuery += " JA2_MAEPRO, "
ENDIF
If JA2->( FieldPos("JA2_MAECAR") ) > 0
	cQuery += " JA2_MAECAR, "
ENDIF
If JA2->( FieldPos("JA2_MAELCT") ) > 0
	cQuery += " JA2_MAELCT, "
ENDIF
If JA2->( FieldPos("JA2_MAEFON") ) > 0
	cQuery += " JA2_MAEFON,  "
ENDIF
If JA2->( FieldPos("JA2_RELIGI") ) > 0
	cQuery += " JA2_RELIGI, "
ENDIF
cQuery += " JA2_RG, JA2_ESTRG, JA2_PAI, JA2_MAE, "

cQuery += " JA2_CONCLU  "
cQuery += "       From " + RetSQLName("JA2") + " A," + RetSQLName("JBE") + " B "
cQuery += " Where A.JA2_FILIAL  = '" + xFilial("JA2") +"' "
cQuery += "   AND B.JBE_FILIAL  = '" + xFilial("JBE") +"' "
cQuery += "   AND A.D_E_L_E_T_ <> '*' "
cQuery += "   AND B.D_E_L_E_T_ <> '*' "
cQuery += "   AND A.JA2_NUMRA = B.JBE_NUMRA
cQuery += "   AND A.JA2_NUMRA Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += "   AND B.JBE_CODCUR Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB1", .F., .T.)

TRB1->(dbGoTop())
While TRB1->(!Eof())
	
	TRB->(RecLock("TRB",.T.))
	TRB->CRA				:= TRB1->JA2_NUMRA
	TRB->CURSO				:= POSICIONE("JAF",1,XFILIAL("JAF")+ACACURPAD(TRB1->JBE_CODCUR),"JAF_DESMEC")
	TRB->CLASSIFIC			:= TRB1->JA2_CLASSF
	TRB->DTMAT				:= POSICIONE("JBE",1,XFILIAL("JBE")+TRB1->JA2_NUMRA+TRB1->JBE_CODCUR,"JBE_DTMATR")
	TRB->NOME				:= TRB1->JA2_NOME
	TRB->FONE				:= TRB1->JA2_FCONTA
	If JA2->( FieldPos("JA2_NASCMN") ) > 0
		TRB->NATURAL			:= TRB1->JA2_NASCMN
	endif
	TRB->UF					:= TRB1->JA2_NATURA
	TRB->NACIO				:= Tabela("34", TRB1->JA2_NACION, .F.)
	TRB->ENDERECO			:= TRB1->JA2_END
	TRB->BAIRRO				:= TRB1->JA2_BAIRRO
	TRB->CEP				:= TRB1->JA2_CEP
	TRB->MUNICI		   		:= TRB1->JA2_CIDADE //alltrim(tabela("12",TRB1->JA2_NATURA,.F.))
	TRB->ESTADO				:= TRB1->JA2_EST
	TRB->DTNASC				:= STOD(TRB1->JA2_DTNASC)
	TRB->SEXO				:= AllTrim( aSx3Box1[Ascan( aSx3Box1, { |aBox| aBox[2] = TRB1->JA2_SEXO } )][3] )
	If JA2->( FieldPos("JA2_RELIGI") ) > 0
		TRB->RELIGIAO		:= alltrim(TRB1->JA2_RELIGI)
	ENDIF
	TRB->RG					:= TRB1->JA2_RG
	TRB->EMISSOR			:= TRB1->JA2_ESTRG
	TRB->NOMEPAI			:= TRB1->JA2_PAI
	If JA2->( FieldPos("JA2_PAIPRO") ) > 0
		TRB->PROFPAI		:= TRB1->JA2_PAIPRO
	ENDIF
	If JA2->( FieldPos("JA2_PAICAR") ) > 0
		TRB->CARGOPAI		:= TRB1->JA2_PAICAR
	ENDIF
	If JA2->( FieldPos("JA2_PAILCT") ) > 0
		TRB->LOCTRBPAI	:= TRB1->JA2_PAILCT
	ENDIF
	If JA2->( FieldPos("JA2_PAIFON") ) > 0
		TRB->FCONTPAI		:= TRB1->JA2_PAIFON
	ENDIF
	TRB->NOMEMAE			:= TRB1->JA2_MAE
	If JA2->( FieldPos("JA2_MAEPRO") ) > 0
		TRB->PROFMAE		:= TRB1->JA2_MAEPRO
	ENDIF
	If JA2->( FieldPos("JA2_MAECAR") ) > 0
		TRB->CARGOMAE		:= TRB1->JA2_MAECAR
	ENDIF
	If JA2->( FieldPos("JA2_MAELCT") ) > 0
		TRB->LOCTRBMAE	:= TRB1->JA2_MAELCT
	ENDIF
	If JA2->( FieldPos("JA2_MAEFON") ) > 0
		TRB->FCONTMAE		:= TRB1->JA2_MAEFON
	ENDIF
	TRB->ESCOLA				:= POSICIONE("JCL",1,XFILIAL("JCL")+TRB1->JA2_ENTIDA,"JCL_NOME")
	TRB->MUNESCOLA			:= POSICIONE("JCL",1,XFILIAL("JCL")+TRB1->JA2_ENTIDA,"JCL_CIDADE")
	TRB->ESTESCOLA			:= ALLTRIM(TABELA("12",POSICIONE("JCL",1,XFILIAL("JCL")+TRB1->JA2_ENTIDA,"JCL_ESTADO"),.F.))
	If JCL->( FieldPos("JCL_REDESC") ) > 0
		TRB->REDE			:= AcaX3Combo( "JCL_REDESC", POSICIONE("JCL",1,XFILIAL("JCL")+TRB1->JA2_ENTIDA,"JCL_REDESC") )
	ENDIF
	TRB->ANOCONCL			:= TRB1->JA2_CONCLU
	TRB->(MsUnLock())
	
	TRB1->(dbSkip())
	
EndDo
TRB1->(DbCloseArea())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ AjustaSX1 º Autor ³ Gustavo Henrique  º Data ³ 25/05/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cria algumas perguntas a mais caso elas nao existam        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR580                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1( cPerg )

Local aPerg  := {}
Local nInd   := 0
Local nLen   := 0
Local nTam   := 0

Aadd(aPerg,{"01","RA De              ?",tamsx3("JA2_NUMRA")[3],tamsx3("JA2_NUMRA")[1],tamsx3("JA2_NUMRA")[2],"G","","","","","","","JA2"})
Aadd(aPerg,{"02","RA Ate            ?",tamsx3("JA2_NUMRA")[3],tamsx3("JA2_NUMRA")[1],tamsx3("JA2_NUMRA")[2],"G","","","","","","","JA2"})
Aadd(aPerg,{"03","Curso Vigente De   ?",tamsx3("JBE_CODCUR")[3],tamsx3("JBE_CODCUR")[1],tamsx3("JBE_CODCUR")[2],"G","","","","","","","JAH"})
Aadd(aPerg,{"04","Curso Vigente Ate  ?",tamsx3("JBE_CODCUR")[3],tamsx3("JBE_CODCUR")[1],tamsx3("JBE_CODCUR")[2],"G","","ZZZZZZ","","","","","JAH"})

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

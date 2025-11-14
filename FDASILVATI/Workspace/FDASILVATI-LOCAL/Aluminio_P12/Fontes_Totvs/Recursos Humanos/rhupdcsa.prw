#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "RHUPDCSA.CH"

//?-Data da ultima atualizacao realizada
//?-====================================
//?-#define CMP_LAST_UPDATED "01/04/2009"		//-01-"Ajusta campos Fatores/Grau"
//?-#define CMP_LAST_UPDATED "22/05/2009"		//-02-"Ajusta campos para salario"
//?-#define CMP_LAST_UPDATED "12/05/2010"		//-03-"Ajusta dicionario para tabela salarial"
#define CMP_LAST_UPDATED "20/07/2014"		    //-04-"Ajusta problema de limitação na exibição do Cadastro de Habilidades"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RHUPDCSA ³ Autor ³ Leandro Drumond       ³ Data ³ 01/04/09     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina padrao do CSA de Atualizacao dos SXs                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RHUPDCSA - Para execucao a partir do Remote                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACSA                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ FNCS     ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Leandro Dr. ³30/04/09³8040/2009 ³Inclusao de campos para controle de cargo ³±±
±±³            ³        ³          ³na tabela RB7.                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programador  ³ Data     ³ FNC            ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Rogerio R.   ³29/07/2009³00000018274/2009³Compatibilizacao dos fontes para aumento do³±±
±±³             ³          ³                ³campo filial e gestão corporativa.         ³±±
±±³Allyson M.   ³12/05/2010³00000009670/2010³Obrigar usuario a executar RHUPDMOD.       ³±±
±±³             ³          ³                ³Inclusao do UPD 03 para tratar controle    ³±±
±±³             ³          ³                ³da versao da tabela salarial.     			³±±
±±³Allyson M.   ³14/05/2010³00000008808/2009³Ajuste no update 02, p/ adicionar consulta ³±±
±±³             ³          ³                ³F3 do campo cargo.         				³±±
±±³Will C.      ³18/07/2014³TPWJHT          ³Criacao de uma nova consulta de habilidades³±±
±±³             ³          ³                ³para solucionar o error log gerado pela 	³±±
±±³             ³          ³                ³limitacao do filtro da consulta Padrao. 	³±±
±±³             ³          ³                ³Além disso, a função CMPUpdField foi imple-³±±
±±³             ³          ³                ³mentada também.                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Main Function RHUPDCSA()

Local cMsg := ""

Private cTitTop := OemToAnsi(STR0001)	//"Atualização de Dados"

cArqEmp := "SigaMat.Emp"
nModulo	:= 09

__cInterNet := Nil

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

//--ABERTURA DO SIGAMAT
OpenSm0()
DbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Rotina estah sendo executada via Menu                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF ( Type( "oMainWnd" ) == "O" )
	cMsg := OemToAnsi(STR0002) + CRLF	//"Esta rotina nao Pode ser Executada a Partir do Menu."
	cMsg += CRLF
	cMsg += OemToAnsi(STR0003)	//"Devera ser executada via IDE ou atraves do SIGAADV."
	MsgInfo( OemToAnsi(cMsg) , OemToAnsi(STR0011) )	//"Atencao !"
	Return( NIL )
EndIF

//#ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//#³ - Devido o modo de atualizacao RHUPDCSA ter mudado para ser executado via RHUPDMOD, estaremos ³
//#³   descontinuando esta funcao CMPProc() , apresentando uma mensagem de alerta e forcando o uso ³
//#³   da funcao RHUPDMOD.                                                                         ³
//#ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
cLanguage := GetSrvProfString("RpoLanguage","")
If Upper(cLanguage) == "PORTUGUESE"
	MsgAlert("Por favor, use a função RHUPDMOD !")
ElseIf Upper(cLanguage) == "SPANISH"
	MsgAlert("Por favor, use la función RHUPDMOD !")
ElseIf Upper(cLanguage) == "ENGLISH"
	MsgAlert("Please, use the function RHUPDMOD !")
EndIf

Return

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³LoadListCsa³ Autor ³Leandro Drumond        ³ Data ³01/04/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega a lista de atualizacoes do SIGACSA					 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³LoadListCsa													 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ RHUPDMOD   												 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function LoadListCsa()

aAdd(aLista, { .F., "01", OemToAnsi(STR0043), Ctod("01/04/2009"), Ctod("//") }) //"Ajusta Campos Fatores/Grau"
aAdd(aLista, { .F., "02", OemToAnsi(STR0044), Ctod("22/05/2009"), Ctod("//") }) //"Ajusta campos para salario"
aAdd(aLista, { .F., "03", OemToAnsi(STR0045), Ctod("12/05/2010"), Ctod("//") }) //"Ajusta dicionario para tabela salarial"
aAdd(aLista, { .F., "04", OemToAnsi(STR0047), Ctod("20/07/2014"), Ctod("//") }) //"Ajusta problema de limitação na exibição do Cadastro de habilidades"

Return (Nil)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³LoadUpdCsa ³ Autor ³Leandro Drumond        ³ Data ³01/04/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega as atualizacoes do SIGACSA							 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³LoadUpdCsa													 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ RHUPDMOD												 	 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function LoadUpdCsa( cAtu )

DEFAULT cAtu 	:= ""

//"Ajusta Campos Fatores/Grau"
If ( cAtu == "01" )
	aAdd( aSX3Cpos, { "SQ1","04","Q1_DESCSUM","C",100,0,"Desc.Sumaria","Ds.Sumaria" ,"Summ. Descr.","Descrição Sumaria" ,"Descripcion Sumaria"   ,"Summary Description"  ,"@!","NaoVazio() .And. Rs110NPode()","€Š„€„€€€€€€€€",""											 ,"",1,"–€","","","","S","V","" ,"","","","","","","","","","","S","","#Q1_DESCSUM<>'                              '" } )
	aAdd( aSX3Cpos, { "SQ2","05","Q2_DESC"   ,"C",100,0,"Descrição"   ,"Descripcion","Description" ,"Descricao do Grau" ,"Descripcion del Grado" ,"Level Description"    ,"@!","NaoVazio() .And. Rs110NPode()","€Š„€„€€€€€€€€",""											 ,"",1,"–€","","","","S","V","" ,"","","","","","","","","","","S","","#Q2_DESC   <>'                              '" } )	
	aAdd( aSX3Cpos, { "SQ4","05","Q4_DESCFAT","C",100,0,"Descrição"   ,"Descripcion","Description" ,"Descricao do Fator","Descripcion del Factor","Description of Factor","@!",""                             ,"€Š„€„€€€€€€€€",'FTr020Desc("SQ1","Q1_DESCUM","Q4_FATOR",.T.)',"",1,"–€","","","","S","V","V","","","","","","","","","","","S","","" } )
	aAdd( aSX3Cpos, { "SQ4","07","Q4_DESCGRA","C",100,0,"Desc. Grau"  ,"Desc.Grado" ,"Degree Descr","Descricao do Grau" ,"Descripcion del Grado" ,"Level Description"    ,"@!",""                             ,"€Š„€„€€€€€€€€",'FTr020Desc("SQ2","Q2_DESC","Q4_GRAU",.T.)'   ,"",1,"–€","","","","S","V","V","","","","","","","","","","","S","","" } )	
	aAdd( aSX3Cpos, { "SQ8","04","Q8_DESCFAT","C",100,0,"Descrição"   ,"Descripcion","Description" ,"Descricao do Fator","Descripcion del Factor","Description of Factor","@!",""                             ,"€Š„€„€€€€€€€€","Tr100Desc(1)"                                ,"",1,"–€","","","","S","V","V","","","","","","","","","","","S","","" } )
	aAdd( aSX3Cpos, { "SQ8","06","Q8_DESCGRA","C",100,0,"Desc. Grau"  ,"Desc.Grado" ,"Degree Descr","Descricao do Grau" ,"Descripcion del Grado" ,"Level Description"    ,"@!",""                             ,"€Š„€„€€€€€€€€","Tr100Desc(2)"								 ,"",1,"–€","","","","S","V","V","","","","","","","","","","","S","","" } )

//"Ajusta campos para salario"
ElseIf ( cAtu == "02" )
	aAdd( aSX3Cpos, { "RB7","14","RB7_CARGO","C",5,0,"Cargo","Cargo" ,"Position","Cargo" ,"Cargo"   ,"Position"  ,"@!",'( (ExistCpo("SQ3") .and. Cs080Desc(4) ) .Or. Vazio() )  .and. CS080ATUA()',"€€€€€€€€€€€€€€ ","","SQ3",1,"ãÇ","","","","","A","R" ,"","","","","","","","","","","S","","" } )
	aAdd( aSX3Cpos, { "RB7","15","RB7_DESCAR","C",30,0,"Desc.Cargo","Desc.Cargo" ,"Posit. Descr","Desc.Cargo" ,"Desc.Cargo"   ,"Position  description"  ,"",'ExistCpo("SQ3") .Or. Vazio()',"€€€€€€€€€€€€€€ ",'IF(INCLUI,"",fDesc("SQ3",RB7->RB7_CARGO,"Q3_DESCSUM"))',"",1,"ÍÇ","","","","","V","V" ,"","","","","","","","","","","S","","" } )

//"Ajusta dicionario para tabela salarial"
ElseIf ( cAtu == "03" )
	aAdd( aSX3Cpos, { "RB6","15","RB6_ATUAL","C",1,0,"Últ. Versão","Más Reciente" ,"Last Version","Última Versão" ,"Más Reciente" ,"Last Version","","","€€€€€€€€€€€€€€€","","",1,"şA","","","U","N","A","R" ,"","","","","","","","","","","S","","" } )    
ElseIf ( cAtu == "04" )
				  //{"XB_ALIAS"	,XB_TIPO,XB_SEQ	,XB_COLUNA	,XB_DESCRI"		,"XB_DESCSPA"	,"XB_DESCENG"	,"XB_CONTEM"}
	aAdd( aSXBCpos, {"RBJ001"	,"1"	,"01"	,"DB"		,"Habilidades"	,"Habilidades"	,"Skills"		,"SBJ"})
	aAdd( aSXBCpos, {"RBJ001"	,"2"	,"01"	,"01"		,"Habilidade"	,"Habilidad"	,"Skill"		,""})
	aAdd( aSXBCpos, {"RBJ001"	,"4"	,"01"	,"01"		,"Habilidade"	,"Habilidad" 	,"Skill"		,"RBJ->RBJ_HABIL"})
	aAdd( aSXBCpos, {"RBJ001"	,"4"	,"01"	,"02"		,"Descrição"	,"Descripcion"	,"Description"	,'Fdesc("RBG",RBJ->RBJ_HABIL,"RBG_DESC")'})
	aAdd( aSXBCpos, {"RBJ001"	,"5"	,"01"	,""			,""				,""				,""				,"RBJ->RBJ_HABIL"})
	aAdd( aSXBCpos, {"RBJ001"	,"6"	,"01"	,""			,"" 			,""  			,"" 			,"@#RbjSxbFilter()"})
	CMPUpdField("SX3", 2, "RBH_HABIL", "X3_F3", "RBJ001")
	
EndIf

Return (Nil)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPUpdFIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CMPUpdField(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue)

Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0
Local aStruct     := {}
Local nPosField   := 0
Local uValueField := 0

	dbSelectArea(cAlias)
	(cAlias)->(dbSetOrder(nOrder))

	// verifica se o registro existe no alias
	If !(cAlias)->(dbSeek(cIndexKey))
		RestArea(aArea)
		Return lRet
	EndIf

	// verificar se o campo existe no alias
	nFieldPos := (cAlias)->(FieldPos(cField))

	If nFieldPos == 0
		RestArea(aArea)
		Return lRet
	EndIf

	// teste por valor
	If uTestValue == Nil
		// se o teste nao existe altera o valor
		RecLock(cAlias, .F.)
		(cAlias)->(FieldPut(nFieldPos, uNewValue))
		MsUnlock()

		IF Alltrim(cField) == "X3_TAMANHO"  // Se Alterar o Tamanho do campo atualiza a estrutura da Tabela
			X31UpdTable(SX3->X3_ARQUIVO)
			If __GetX31Error()
				Alert(__GetX31Trace())
			Endif
		Endif

		RestArea(aArea)
		lRet := .T.
	Else

		uValueField := (cAlias)->(FieldGet(nFieldPos))

		aStruct := (cAlias)->(dbStruct())
		nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )
		If nPosFIELD >0

			// se for caracter deve retirar os brancos e maiusculas antes de comparar.
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(Upper(uValueField))
				uTestValue  := AllTrim(Upper(uTestValue))
			EndIf
		EndIf

		// se o teste existe, testa e altera o valor
		If uTestValue == uValueField
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()

			RestArea(aArea)
			lRet := .T.
		EndIf
	EndIf

	// Guarda as informacoes dos campos que foram alterados para exibicao no Log de processamento
	If Type("aSX3Upds") # "U" .And. cAlias == "SX3"
		If aScan( aSX3Upds, {|x| x[1] == cIndexKey}) == 0
			aAdd( aSX3Upds, {cIndexKey} )
		EndIf
	EndIf

	RestArea(aArea)
Return lRet



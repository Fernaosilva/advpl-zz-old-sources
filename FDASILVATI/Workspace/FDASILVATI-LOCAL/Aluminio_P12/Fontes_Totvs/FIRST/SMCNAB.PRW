#include "Dbstruct.ch"
#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSMCNAB    บAutor  ณPaulo Carnelossi    บ Data ณ  29/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณprograma para popular as tabelas de cadastro utilizadas p/  บฑฑ
ฑฑบ          ณcomunicacao bancaria CNAB                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SMCNAB()
Local cFile, nHandFile
Local cArqTrb

If !File("SMCNAB.DAT")

	//Popular Tabela SEI - Rejeicoes CNAB
	If cPaisLoc $ "BRA"  //Portugues
	   cArqTrb := Sm_SEI_Por()
	   Sm_Popular("SEI", cArqTrb)
	   
	ElseIf cPaisLoc $ "EUA"  //Ingles
		cArqTrb := Sm_SEI_Eng()
		Sm_Popular("SEI", cArqTrb)
		
	ElseIf cPaisLoc $ "ARG|CHI|PAR|MEX|POR|URU|DOM|COL"
		cArqTrb := Sm_SEI_Spa()
		Sm_Popular("SEI", cArqTrb)
		
	EndIf
	
	//Popular Tabela SEH - Ocorrencias CNAB
	If cPaisLoc $ "BRA"  //Portugues
	   cArqTrb := Sm_SEH_Por()
	   Sm_Popular("SEH", cArqTrb)
	   
	ElseIf cPaisLoc $ "EUA"  //Ingles
		cArqTrb := Sm_SEH_Eng()
		Sm_Popular("SEH", cArqTrb)
		
	ElseIf cPaisLoc $ "ARG|CHI|PAR|MEX|POR|URU|DOM|COL"
		cArqTrb := Sm_SEH_Spa()
		Sm_Popular("SEH", cArqTrb)
		
	EndIf

	//popular tabela SEO - Situacao de Cobranca
	cArqTrb := Sm_Trb_SEO()
	Sm_Popular("SEO", cArqTrb)
	
	//popular tabela SEJ - Tipos de Titulos x Ocorr CNAB
	cArqTrb := Sm_Trb_SEJ()
	Sm_Popular("SEJ", cArqTrb)
	
	cFile			:= "POPULAR TABELAS CADASTRO DO CNAB FIRST - NAO APAGAR"
	nHandFile	:= MSfCreate("SMCNAB.DAT")
	fWrite(nHandFile,cFile,Len(cFile))
	fClose(nHandFile)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm_PopularบAutor  ณPaulo Carnelossi    บ Data ณ  29/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPopula a tabela <cAlias> a partir de arquivo de Trabalho    บฑฑ
ฑฑบ          ณcujo alias = <cAlias>+"1"                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Sm_Popular(cAlias, cArqTrb)
Local cAliasTrb := cAlias+"1"
Local nCtd

dbSelectArea(cAlias)
dbSetOrder(1)
cIndKey := IndexKey()

dbSelectArea(cAliasTrb)
(cAliasTrb)->(dbGotop())

While (cAliasTrb)->(! Eof())
	cChave := (cAliasTrb)->&cIndKey
	
	dbSelectArea(cAlias)
	If !dbSeek(cChave)
      //popular o registro
      Reclock(cAlias, .T.)

      For nCtd := 1 TO FCOUNT()
          cCampo := FieldName(nCtd)
          nPosCpo := (cAliasTrb)->(FieldPos(cCampo))
          If nPosCpo > 0
             FieldPut(nCtd, (cAliasTrb)->(FieldGet(nPosCpo)))
          EndIf
      
      Next
      
      MsUnLock()   
      
   EndIf    

	dbSelectArea(cAliasTrb)
	dbSkip()

End   

dbSelectArea(cAliasTrb)
dbCloseArea()
Ferase(cArqTrb+GetDBExtension())

dbSelectArea(cAlias)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm_SEI_PorบAutor  ณPaulo Carnelossi    บ Data ณ  29/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria arquivo de trabalho para popular tabela SEI-Portugues  บฑฑ
ฑฑบ          ณRejeicoes CNAB == Tabela SX5 46 MASTER                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Sm_SEI_Por()
Local aDbfCria,aStruDbf
Local cArqCpos, x, nCtd, xConteudo

// Posicao Array (aDbfCria) -->   1 - EI_CODREJ
// Posicao Array (aDbfCria) -->   2 - EI_DESCRI
aDbfCria := {}

aAdd(aDbfCria, {Space(2),'03','CEP INVALIDO'} )
aAdd(aDbfCria, {Space(2),'04','SIGLA ESTADO INVALIDO'} )
aAdd(aDbfCria, {Space(2),'05','FORA DO PRAZO DE OPERACAO (MIN OU MAX)'} )
aAdd(aDbfCria, {Space(2),'07','VALOR DO TITULO MUITO GRANDE'} )
aAdd(aDbfCria, {Space(2),'08','NOME SACADO INCORRETO'} )
aAdd(aDbfCria, {Space(2),'09','AGENCIA ENCERRADA'} )
aAdd(aDbfCria, {Space(2),'10','LOGRADOURO ENCERRADO'} )
aAdd(aDbfCria, {Space(2),'11','CEP NAO NUMERICO'} )
aAdd(aDbfCria, {Space(2),'12','SAC. AVALISTA INCORRETO'} )
aAdd(aDbfCria, {Space(2),'13','CEP INCOMPATIVEL COM ESTADO'} )
aAdd(aDbfCria, {Space(2),'14','NOSSO NUMERO INCORRETO'} )
aAdd(aDbfCria, {Space(2),'21','AGENCIA COBRADORA INCORRETA'} )
aAdd(aDbfCria, {Space(2),'22','CLIENTE NAO OPERA FAIXA LIVRE'} )
aAdd(aDbfCria, {Space(2),'29','CATEGORIA DE CONTA INVALIDA'} )
aAdd(aDbfCria, {Space(2),'52','ATRIB BANCO - EMPRESA NAO ACEITA'} )
aAdd(aDbfCria, {Space(2),'53','CLIENTE NAO ACEITA DESPOSITARIA'} )
aAdd(aDbfCria, {Space(2),'54','TITULO VENCTO INFERIOR 15 DIAS'} )
aAdd(aDbfCria, {Space(2),'57','VENCTO INFERIOR A 8 DIAS'} )
aAdd(aDbfCria, {Space(2),'98','FLASH INCORRETO'} )
aAdd(aDbfCria, {Space(2),'99','FLASH CADASTRADO E SEM REGISTRO'} )

aStruDbf := {}
aAdd(aStruDbf,{ 'EI_FILIAL', 'C', 2, 0})
aAdd(aStruDbf,{ 'EI_CODREJ', 'C', 2, 0})
aAdd(aStruDbf,{ 'EI_DESCRI', 'C', 40, 0})

cArqCpos := CriaTrab(aStruDbf)
DbUseArea(.T.,,cArqCpos,'SEI1',.F.,.F.)

For x := 1 TO Len(aDbfCria)
   RecLock("SEI1",.T.)
      For nCtd := 1 TO Len(aStruDbf)
         xConteudo := If(aStruDbf[nCtd][DBS_TYPE] == "D", STOD(aDbfCria[x][nCtd]),aDbfCria[x][nCtd])
         FieldPut(nCtd, xConteudo)
     Next
   MsUnLock()
Next

Return(cArqCpos)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm_SEI_SpaบAutor  ณPaulo Carnelossi    บ Data ณ  29/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria arquivo de trabalho para popular tabela SEI-Espanhol   บฑฑ
ฑฑบ          ณRejeicoes CNAB == Tabela SX5 46 MASTER                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Sm_SEI_Spa()
Local aDbfCria,aStruDbf
Local cArqCpos, x, nCtd, xConteudo

// Posicao Array (aDbfCria) -->   1 - EI_CODREJ
// Posicao Array (aDbfCria) -->   2 - EI_DESCRI
aDbfCria := {}

aAdd(aDbfCria, {'03','CP INVALIDO'} )
aAdd(aDbfCria, {'04','SIGLA ESTADO INVALIDA'} )
aAdd(aDbfCria, {'05','FUERA DEL PLAZO DE OPERACION (MIN O MAX)'} )
aAdd(aDbfCria, {'07','VALOR DEL TITULO DEMASIADO GRANDE'} )
aAdd(aDbfCria, {'08','NOMBRE PAGADOR INCORRECTO'} )
aAdd(aDbfCria, {'09','AGENCIA CERRADA'} )
aAdd(aDbfCria, {'10','CALLE CERRADA'} )
aAdd(aDbfCria, {'11','CP NO NUMERICO'} )
aAdd(aDbfCria, {'12','SAC GARANTE INCORRECTO'} )
aAdd(aDbfCria, {'13','CP INCOMPATIBLE CON ESTADO'} )
aAdd(aDbfCria, {'14','NUESTRO NUMERO INCORRECTO'} )
aAdd(aDbfCria, {'21','AGENCIA DE COBRANZAS INCORRECTA'} )
aAdd(aDbfCria, {'22','CLIENTE NO OPERA BANDA LIBRE'} )
aAdd(aDbfCria, {'29','CATEGORIA DE CUENTA INVALIDA'} )
aAdd(aDbfCria, {'52','ATRIB BANCO - EMPRESA NO ACEPTA'} )
aAdd(aDbfCria, {'53','CLIENTE NO ACEPTA DEPOSITARIA'} )
aAdd(aDbfCria, {'54','TITULO VENCIMIENTO INFERIOR 15 DIAS'} )
aAdd(aDbfCria, {'57','VENCIMIENTO INFERIOR A 8 DIAS'} )
aAdd(aDbfCria, {'98','FLASH INCORRECTO'} )
aAdd(aDbfCria, {'99','FLASH REGISTRADO Y SIN REGISTRO'} )

aStruDbf := {}
aAdd(aStruDbf,{ 'EI_CODREJ', 'C', 2, 0})
aAdd(aStruDbf,{ 'EI_DESCRI', 'C', 40, 0})

cArqCpos := CriaTrab(aStruDbf)
DbUseArea(.T.,,cArqCpos,'SEI1',.F.,.F.)

For x := 1 TO Len(aDbfCria)
   RecLock("SEI1",.T.)
      For nCtd := 1 TO Len(aStruDbf)
         xConteudo := If(aStruDbf[nCtd][DBS_TYPE] == "D", STOD(aDbfCria[x][nCtd]),aDbfCria[x][nCtd])
         FieldPut(nCtd, xConteudo)
     Next
   MsUnLock()
Next

Return(cArqCpos)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm_SEI_EngบAutor  ณPaulo Carnelossi    บ Data ณ  29/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria arquivo de trabalho para popular tabela SEI-Ingles     บฑฑ
ฑฑบ          ณRejeicoes CNAB == Tabela SX5 46 MASTER                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Sm_SEI_Eng()
Local aDbfCria,aStruDbf
Local cArqCpos, x, nCtd, xConteudo

// Posicao Array (aDbfCria) -->   1 - EI_CODREJ
// Posicao Array (aDbfCria) -->   2 - EI_DESCRI
aDbfCria := {}

aAdd(aDbfCria, {'03','INVALID ZIP CODE'} )
aAdd(aDbfCria, {'04','INVALID STATE INITIALS'} )
aAdd(aDbfCria, {'05','OUT OF OPERATION DEADLINE (MIN. OR MAX.)'} )
aAdd(aDbfCria, {'07','VERY HIGH BILL VALUE'} )
aAdd(aDbfCria, {'08','INCORRECT DRAWEE NAME'} )
aAdd(aDbfCria, {'09','CLOSED AGENCY'} )
aAdd(aDbfCria, {'10','CLOSED ESTABLISHMENT'} )
aAdd(aDbfCria, {'11','NON NUMERIC ZIP CODE'} )
aAdd(aDbfCria, {'12','INCORRECT DRAW.GARANTOR'} )
aAdd(aDbfCria, {'13','ZIP CODE NOT MATCHING WITH STATE'} )
aAdd(aDbfCria, {'14','OUR NUMBER IS INCORRECT'} )
aAdd(aDbfCria, {'21','INCORRECT COLLECTING AGENCY'} )
aAdd(aDbfCria, {'22','CUSTOMER DOES NOT OPERATE FREE ZONE'} )
aAdd(aDbfCria, {'29','INVALID ACCOUNT CATEGORY'} )
aAdd(aDbfCria, {'52','BANK ATTRIB.- COMPANY DOES NOT ACCEPT'} )
aAdd(aDbfCria, {'53','CUSTOMER DOES NOT ACCEPT DEPOSITARY'} )
aAdd(aDbfCria, {'54','BILL MATURITY DATE - LESS THAN 15 DAYS'} )
aAdd(aDbfCria, {'57','MATURITY DATE - LESS THAN 8 DAYS'} )
aAdd(aDbfCria, {'98','INCORRECT FLASH'} )
aAdd(aDbfCria, {'99','FLASH RECORDED AND WITHOUT REGISTRATION'} )

aStruDbf := {}
aAdd(aStruDbf,{ 'EI_CODREJ', 'C', 2, 0})
aAdd(aStruDbf,{ 'EI_DESCRI', 'C', 40, 0})

cArqCpos := CriaTrab(aStruDbf)
DbUseArea(.T.,,cArqCpos,'SEI1',.F.,.F.)

For x := 1 TO Len(aDbfCria)
   RecLock("SEI1",.T.)
      For nCtd := 1 TO Len(aStruDbf)
         xConteudo := If(aStruDbf[nCtd][DBS_TYPE] == "D", STOD(aDbfCria[x][nCtd]),aDbfCria[x][nCtd])
         FieldPut(nCtd, xConteudo)
     Next
   MsUnLock()
Next

Return(cArqCpos)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm_SEH_PorบAutor  ณPaulo Carnelossi    บ Data ณ  29/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria arquivo de trabalho para popular tabela SEH-Portugues  บฑฑ
ฑฑบ          ณOcorrencias CNAB == Tabela SX5 10 MASTER                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Sm_SEH_Por()
Local aDbfCria,aStruDbf
Local cArqCpos, x, nCtd, xConteudo

// Posicao Array (aDbfCria) -->   1 - EH_TIPO
// Posicao Array (aDbfCria) -->   2 - EH_CODOCO
// Posicao Array (aDbfCria) -->   3 - EH_DESCRI
aDbfCria := {}

aAdd(aDbfCria, {Space(2),'1','01','REMESSA'} )
aAdd(aDbfCria, {Space(2),'3','01','BAIXA DE TITULO A PAGAR'} )
aAdd(aDbfCria, {Space(2),'1','02','PEDIDO DE BAIXA'} )
aAdd(aDbfCria, {Space(2),'2','02','ENTRADA CONFIRMADA'} )
aAdd(aDbfCria, {Space(2),'3','03','ENTRADA REJEITADA DO CNAB A PAGAR'} )
aAdd(aDbfCria, {Space(2),'2','03','ENTRADA REJEITADA'} )
aAdd(aDbfCria, {Space(2),'1','04','CONCESSAO DE ABATIMENTO'} )
aAdd(aDbfCria, {Space(2),'2','04','ALTERACAO DE DADOS - NOVA ENTRADA'} )
aAdd(aDbfCria, {Space(2),'1','05','CANCELAMENTO DE ABATIMENTO'} )
aAdd(aDbfCria, {Space(2),'2','05','ALTERACAO DE DADOS - BAIXA'} )
aAdd(aDbfCria, {Space(2),'1','06','ALTERACAO DE VENCIMENTO'} )
aAdd(aDbfCria, {Space(2),'2','06','LIQUIDACAO NORMAL'} )
aAdd(aDbfCria, {Space(2),'1','07','ALTERACAO DO USO DA EMPRESA'} )
aAdd(aDbfCria, {Space(2),'2','07','LIQUIDACAO PARCIAL'} )
aAdd(aDbfCria, {Space(2),'1','08','ALTERACAO DO SEU NUMERO'} )
aAdd(aDbfCria, {Space(2),'2','08','LIQUIDACAO EM CARTORIO'} )
aAdd(aDbfCria, {Space(2),'1','09','PROTESTAR'} )
aAdd(aDbfCria, {Space(2),'2','09','BAIXA SIMPLES'} )
aAdd(aDbfCria, {Space(2),'1','10','NAO PROTESTAR'} )
aAdd(aDbfCria, {Space(2),'2','10','BAIXA POR TER SIDO LIQUIDADO'} )
aAdd(aDbfCria, {Space(2),'2','11','EM SER (SO PARA RETORNO MENSAL)'} )
aAdd(aDbfCria, {Space(2),'2','12','CONFIRMACAO DE ABATIMENTO'} )
aAdd(aDbfCria, {Space(2),'2','13','ABATIMENTO CANCELADO'} )
aAdd(aDbfCria, {Space(2),'2','14','ALTERACAO DE DADOS - REENTRADA'} )
aAdd(aDbfCria, {Space(2),'2','15','BAIXAS REJEITADAS'} )
aAdd(aDbfCria, {Space(2),'2','16','INSTRUCOES REJEITADAS'} )
aAdd(aDbfCria, {Space(2),'2','17','ALTERACAO DE DADOS REJEITADA'} )
aAdd(aDbfCria, {Space(2),'1','18','SUSTAR O PROTESTO'} )
aAdd(aDbfCria, {Space(2),'2','18','REGISTRO COM BLOQUEIO'} )
aAdd(aDbfCria, {Space(2),'2','19','CONFIRMACAO DO RECEBIMENTO DA INSTRUCAO'} )
aAdd(aDbfCria, {Space(2),'2','20','CONFIRMACAO DO RECEBIMENTO DA SITUACAO P'} )
aAdd(aDbfCria, {Space(2),'2','21','CONFIRMACAO DO RECEBIMENTO DA INSTR.NAO'} )
aAdd(aDbfCria, {Space(2),'2','23','PROTESTO ENVIADO AO CARTORIO'} )
aAdd(aDbfCria, {Space(2),'2','25','OCORRENCIA DO SACADO'} )
aAdd(aDbfCria, {Space(2),'2','26','TARIFA DE AVISO DE COBRANCA'} )
aAdd(aDbfCria, {Space(2),'2','27','TARIFA DE EXTRATO DE POSICAO'} )
aAdd(aDbfCria, {Space(2),'2','28','TARIFA DA RELACAO DAS LIQUIDACOES'} )
aAdd(aDbfCria, {Space(2),'2','29','TARIFA DE MANUTENCAO DO TITULO VENCIDO'} )
aAdd(aDbfCria, {Space(2),'2','30','DEBITO MENSAL DE TARIFA'} )
aAdd(aDbfCria, {Space(2),'1','31','ALTERACAO DE OUTROS DADOS'} )
aAdd(aDbfCria, {Space(2),'1','32','PEDIDO DE DEVOLUCAO DO TITULO'} )
aAdd(aDbfCria, {Space(2),'2','32','BAIXA POR TER SIDO PROTESTADO'} )
aAdd(aDbfCria, {Space(2),'1','33','PEDIDO DE ENTREGA FRANCO DE PAGAMENTO'} )
aAdd(aDbfCria, {Space(2),'2','33','CUSTAS DE PROTESTO'} )
aAdd(aDbfCria, {Space(2),'1','34','BAIXA POR TER SIDO PAGO DIRETO AO CEDENT'} )
aAdd(aDbfCria, {Space(2),'2','34','CUSTAS DE SUSTACAO'} )
aAdd(aDbfCria, {Space(2),'2','35','CUSTAS DO CARTORIO DISTRIBUIDOR'} )
aAdd(aDbfCria, {Space(2),'2','36','LIQUIDACAO NORMAL EM CHEQUE/COMP/BCO COR'} )
aAdd(aDbfCria, {Space(2),'2','37','LIQUIDACAO EM CARTORIO EM CHEQUE'} )
aAdd(aDbfCria, {Space(2),'2','38','LIQUIDACAO POR CONTA EM CHEQUE'} )
aAdd(aDbfCria, {Space(2),'2','39','RECEBIMENTO SEM BOLETO'} )
aAdd(aDbfCria, {Space(2),'2','40','REJEICAO POR CEP'} )
aAdd(aDbfCria, {Space(2),'2','41','REJEICAO POR ENDERECO'} )
aAdd(aDbfCria, {Space(2),'2','42','REJEICAO POR CGC INCORRETO'} )

aStruDbf := {}
aAdd(aStruDbf,{ 'EH_FILIAL', 'C', 2, 0})
aAdd(aStruDbf,{ 'EH_TIPO', 'C', 1, 0})
aAdd(aStruDbf,{ 'EH_CODOCO', 'C', 2, 0})
aAdd(aStruDbf,{ 'EH_DESCRI', 'C', 40, 0})

cArqCpos := CriaTrab(aStruDbf)
DbUseArea(.T.,,cArqCpos,'SEH1',.F.,.F.)

For x := 1 TO Len(aDbfCria)
   RecLock("SEH1",.T.)
      For nCtd := 1 TO Len(aStruDbf)
         xConteudo := If(aStruDbf[nCtd][DBS_TYPE] == "D", STOD(aDbfCria[x][nCtd]),aDbfCria[x][nCtd])
         FieldPut(nCtd, xConteudo)
     Next
   MsUnLock()
Next

Return(cArqCpos)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm_SEH_SpaบAutor  ณPaulo Carnelossi    บ Data ณ  29/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria arquivo de trabalho para popular tabela SEH-Espanhol   บฑฑ
ฑฑบ          ณOcorrencias CNAB == Tabela SX5 10 MASTER                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Sm_SEH_Spa()
Local aDbfCria,aStruDbf
Local cArqCpos, x, nCtd, xConteudo

// Posicao Array (aDbfCria) -->   1 - EH_TIPO
// Posicao Array (aDbfCria) -->   2 - EH_CODOCO
// Posicao Array (aDbfCria) -->   3 - EH_DESCRI
aDbfCria := {}

aAdd(aDbfCria, {'1','01','ENVIO'} )
aAdd(aDbfCria, {'3','01','CANCELACION DE TITULO POR PAGAR'} )
aAdd(aDbfCria, {'1','02','PEDIDO DE CANCELACION'} )
aAdd(aDbfCria, {'2','02','ENTRADA CONFIRMADA'} )
aAdd(aDbfCria, {'3','03','ENTRADA RECHAZADA COMUN.BANCARIA ELETRON'} )
aAdd(aDbfCria, {'2','03','ENTRADA RECHAZADA'} )
aAdd(aDbfCria, {'1','04','CONCESION DE DESCUENTO'} )
aAdd(aDbfCria, {'2','04','MODIFICACION DE DATOS - NUEVA ENTRADA'} )
aAdd(aDbfCria, {'1','05','ANULACION DE DESCUENTO'} )
aAdd(aDbfCria, {'2','05','MODIFICACION DE DATOS - CANCELACION'} )
aAdd(aDbfCria, {'1','06','MODIFICACION DEL VENCIMIENTO'} )
aAdd(aDbfCria, {'2','06','LIQUIDACION NORMAL'} )
aAdd(aDbfCria, {'1','07','MODIFICACION DEL USO DE LA EMPRESA'} )
aAdd(aDbfCria, {'2','07','LIQUIDACION PARCIAL'} )
aAdd(aDbfCria, {'1','08','MODIFICACION DE SU NUMERO'} )
aAdd(aDbfCria, {'2','08','LIQUIDACION EN NOTARIA'} )
aAdd(aDbfCria, {'1','09','PROTESTAR'} )
aAdd(aDbfCria, {'2','09','CANCELACION SIMPLE'} )
aAdd(aDbfCria, {'1','10','NO PROTESTAR'} )
aAdd(aDbfCria, {'2','10','BAJA POR LIQUIDACION'} )
aAdd(aDbfCria, {'2','11','EN SER (SOLO PARA REVERSION MENSUAL)'} )
aAdd(aDbfCria, {'2','12','CONFIRMACION DE DESCUENTO'} )
aAdd(aDbfCria, {'2','13','DESCUENTO ANULADO'} )
aAdd(aDbfCria, {'2','14','MODIFICACION DE DATOS - REENVIO'} )
aAdd(aDbfCria, {'2','15','BAJAS RECHAZADAS'} )
aAdd(aDbfCria, {'2','16','INSTRUCCIONES RECHAZADAS'} )
aAdd(aDbfCria, {'2','17','MODIFICACION DE DATOS RECHAZADA'} )
aAdd(aDbfCria, {'1','18','CESAR EL PROTESTO'} )
aAdd(aDbfCria, {'2','18','REGISTRO CON BLOQUEO'} )
aAdd(aDbfCria, {'2','19','CONFIRMACION DE RECEPCION DE LA INSTRUCC'} )
aAdd(aDbfCria, {'2','20','CONFIRMACION DE RECEPCION DE LA SITUACIO'} )
aAdd(aDbfCria, {'2','21','CONFIRMACION DE RECEPCION DE LA INSTR. N'} )
aAdd(aDbfCria, {'2','23','PROTESTO ENVIADO A LA NOTARIA'} )
aAdd(aDbfCria, {'2','25','OCURRENCIA DEL GIRO BANCARIO'} )
aAdd(aDbfCria, {'2','26','TARIFA DE AVISO DE COBRANZA'} )
aAdd(aDbfCria, {'2','27','TARIFA DE EXTRACTO'} )
aAdd(aDbfCria, {'2','28','TARIFA DE LISTADO DE LAS LIQUIDACIONES'} )
aAdd(aDbfCria, {'2','29','TARIFA DE MANTENIMIENTO DEL TITULO CADUC'} )
aAdd(aDbfCria, {'2','30','DEBITO MENSUAL DE TARIFA'} )
aAdd(aDbfCria, {'1','31','MODIFICACION DE OTROS DATOS'} )
aAdd(aDbfCria, {'1','32','PEDIDO DE DEVOLUCION DEL TITULO'} )
aAdd(aDbfCria, {'2','32','BAJA POR HABER SIDO PROTESTADO'} )
aAdd(aDbfCria, {'1','33','PEDIDO DE ENTREGA EXENTO DE PAGO'} )
aAdd(aDbfCria, {'2','33','COSTOS DEL PROTESTO'} )
aAdd(aDbfCria, {'1','34','BAJA POR HABER SIDO PAGO AL CEDENTE'} )
aAdd(aDbfCria, {'2','34','COSTOS DE LA SUSPENSION DEL PAGO DE CHEQ'} )
aAdd(aDbfCria, {'2','35','COSTOS DE LA NOTARIA'} )
aAdd(aDbfCria, {'2','36','LIQUIDACION NORMAL EN CHEQUE/COMPENS/BAN'} )
aAdd(aDbfCria, {'2','37','LIQUIDACION EN CHEQUE PAGO EN NOTARIA'} )
aAdd(aDbfCria, {'2','38','LIQUIDACION EN CHEQUE PAGO EN CUENTA'} )
aAdd(aDbfCria, {'2','39','RECIBIDO SIN BOLETA'} )
aAdd(aDbfCria, {'2','40','RECHAZO POR CP'} )
aAdd(aDbfCria, {'2','41','RECHAZO POR DIRECCION'} )
aAdd(aDbfCria, {'2','42','RECHAZO POR Nบ CONTRIBUYENTE JURIDICO IN'} )

aStruDbf := {}
aAdd(aStruDbf,{ 'EH_TIPO', 'C', 1, 0})
aAdd(aStruDbf,{ 'EH_CODOCO', 'C', 2, 0})
aAdd(aStruDbf,{ 'EH_DESCRI', 'C', 40, 0})

cArqCpos := CriaTrab(aStruDbf)
DbUseArea(.T.,,cArqCpos,'SEH1',.F.,.F.)

For x := 1 TO Len(aDbfCria)
   RecLock("SEH1",.T.)
      For nCtd := 1 TO Len(aStruDbf)
         xConteudo := If(aStruDbf[nCtd][DBS_TYPE] == "D", STOD(aDbfCria[x][nCtd]),aDbfCria[x][nCtd])
         FieldPut(nCtd, xConteudo)
     Next
   MsUnLock()
Next

Return(cArqCpos)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm_SEH_EngบAutor  ณPaulo Carnelossi    บ Data ณ  29/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria arquivo de trabalho para popular tabela SEH-Inglesบฑฑ
ฑฑบ          ณOcorrencias CNAB == Tabela SX5 10 MASTER                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Sm_SEH_Eng()
Local aDbfCria,aStruDbf
Local cArqCpos, x, nCtd, xConteudo

// Posicao Array (aDbfCria) -->   1 - EH_TIPO
// Posicao Array (aDbfCria) -->   2 - EH_CODOCO
// Posicao Array (aDbfCria) -->   3 - EH_DESCRI
aDbfCria := {}

aAdd(aDbfCria, {'1','01','REMITTANCE'} )
aAdd(aDbfCria, {'3','01','BILLS PAYABLE POSTING'} )
aAdd(aDbfCria, {'1','02','POSTING REQUEST'} )
aAdd(aDbfCria, {'2','02','ENTRY CONFIRMED'} )
aAdd(aDbfCria, {'3','03','REJECTED ENTRY OF (CNAB) - PAYMENT'} )
aAdd(aDbfCria, {'2','03','ENTRY REJECTED'} )
aAdd(aDbfCria, {'1','04','REDUCTION CONCESSION'} )
aAdd(aDbfCria, {'2','04','DATA CHANGE - NEW ENTRY'} )
aAdd(aDbfCria, {'1','05','REDUCTION CANCELLATION'} )
aAdd(aDbfCria, {'2','05','DATA CHANGE - POSTING'} )
aAdd(aDbfCria, {'1','06','DUE DATE CHANGE'} )
aAdd(aDbfCria, {'2','06','REGULAR LIQUIDATION'} )
aAdd(aDbfCria, {'1','07','CHANGE OF COMPANY USAGE'} )
aAdd(aDbfCria, {'2','07','PARTIAL LIQUIDATION'} )
aAdd(aDbfCria, {'1','08','CHANGE OF YOUR NUMBER'} )
aAdd(aDbfCria, {'2','08','LIQUIDATION - NOTARYs OFFICE'} )
aAdd(aDbfCria, {'1','09','PROTEST'} )
aAdd(aDbfCria, {'2','09','SIMPLE POSTING'} )
aAdd(aDbfCria, {'1','10','DO NOT PROTEST'} )
aAdd(aDbfCria, {'2','10','POSTING DUE TO PAYMENT'} )
aAdd(aDbfCria, {'2','11','IN SERVICE (ONLY FOR MONTHLY RETURN)'} )
aAdd(aDbfCria, {'2','12','REDUCTION CONFIRMATION'} )
aAdd(aDbfCria, {'2','13','REDUCTION CANCELLED'} )
aAdd(aDbfCria, {'2','14','DATA CHANGE - REENTRY'} )
aAdd(aDbfCria, {'2','15','REJECTED POSTING'} )
aAdd(aDbfCria, {'2','16','REJECTED INSTRUCTIONS'} )
aAdd(aDbfCria, {'2','17','REJECTED DATA CHANGE'} )
aAdd(aDbfCria, {'1','18','INTERRUPT PROTEST'} )
aAdd(aDbfCria, {'2','18','LOCKED RECORD'} )
aAdd(aDbfCria, {'2','19','PROTEST INSTRUCTION RECEIPT CONFIRMATION'} )
aAdd(aDbfCria, {'2','20','PROTEST STATUS RECEIPT CONFIRMATION'} )
aAdd(aDbfCria, {'2','21','INSTRUCTION RECEIPT CONFIRMATION DO NOT'} )
aAdd(aDbfCria, {'2','23','PROTEST SENT TO NOTARYs OFFICE'} )
aAdd(aDbfCria, {'2','25','DRAWEE OCCURENCE'} )
aAdd(aDbfCria, {'2','26','COLLECTION NOTIFICATION FEE'} )
aAdd(aDbfCria, {'2','27','STATUS STATEMENT FEE'} )
aAdd(aDbfCria, {'2','28','LIQUIDATION LIST FEE'} )
aAdd(aDbfCria, {'2','29','OVERDUE BILL MAINTENANCE FEE'} )
aAdd(aDbfCria, {'2','30','FEE MONTHLY DEBT'} )
aAdd(aDbfCria, {'1','31','OTHER DATA CHANGE'} )
aAdd(aDbfCria, {'1','32','BILL RETURN REQUEST'} )
aAdd(aDbfCria, {'2','32','POSTING DUE TO PROTEST'} )
aAdd(aDbfCria, {'1','33','DELIVERY REQUEST - FREE OF PAYMENT'} )
aAdd(aDbfCria, {'2','33','PROTEST COSTS'} )
aAdd(aDbfCria, {'1','34','POSTING DUE TO DIRECT PAYMENT TO ASSIGNO'} )
aAdd(aDbfCria, {'2','34','CANCELLATION COSTS'} )
aAdd(aDbfCria, {'2','35','DISTRIBUTION NOTARYs OFFICE COSTS'} )
aAdd(aDbfCria, {'2','36','REGULAR PAYMENT THROUGH CHECK/COMP./CORR'} )
aAdd(aDbfCria, {'2','37','PAYMENT TO NOTARYS OFFICE BY CHECK'} )
aAdd(aDbfCria, {'2','38','ACCOUNT PAYMENT BY CHECK'} )
aAdd(aDbfCria, {'2','39','RECEPTION  WITHOUT BANK DOCKET'} )
aAdd(aDbfCria, {'2','40','REJECTION BY ZIP CODE'} )
aAdd(aDbfCria, {'2','41','REJECTION BY ADDRESS'} )
aAdd(aDbfCria, {'2','42','REJECTION BY INCORRECT CGC'} )

aStruDbf := {}
aAdd(aStruDbf,{ 'EH_TIPO', 'C', 1, 0})
aAdd(aStruDbf,{ 'EH_CODOCO', 'C', 2, 0})
aAdd(aStruDbf,{ 'EH_DESCRI', 'C', 40, 0})

cArqCpos := CriaTrab(aStruDbf)
DbUseArea(.T.,,cArqCpos,'SEH1',.F.,.F.)

For x := 1 TO Len(aDbfCria)
   RecLock("SEH1",.T.)
      For nCtd := 1 TO Len(aStruDbf)
         xConteudo := If(aStruDbf[nCtd][DBS_TYPE] == "D", STOD(aDbfCria[x][nCtd]),aDbfCria[x][nCtd])
         FieldPut(nCtd, xConteudo)
     Next
   MsUnLock()
Next

Return(cArqCpos)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm_Trb_SEOบAutor  ณPaulo Carnelossi    บ Data ณ  29/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria arquivo de trabalho para popular tabela SEO            บฑฑ
ฑฑบ          ณSituacoes de Cobranca                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Sm_Trb_SEO()
Local aDbfCria,aStruDbf
Local cArqCpos, x, nCtd, xConteudo

// Posicao Array (aDbfCria) -->   1 - EO_CODSIT
// Posicao Array (aDbfCria) -->   2 - EO_DESCSIT
// Posicao Array (aDbfCria) -->   3 - EO_TPBORD
// Posicao Array (aDbfCria) -->   4 - EO_DESCONT
aDbfCria := {}

aAdd(aDbfCria, {Space(2),'0','CARTEIRA','0','0'} )
aAdd(aDbfCria, {Space(2),'1','COBRANCA SIMPLES','1','0'} )
aAdd(aDbfCria, {Space(2),'2','COBRANCA DESCONTADA','1','1'} )
aAdd(aDbfCria, {Space(2),'3','COBRANCA CAUCIONADA','1','0'} )
aAdd(aDbfCria, {Space(2),'4','COBRANCA VINCULADA','1','0'} )
aAdd(aDbfCria, {Space(2),'5','COBRANCA C/ADVOGADO','1','0'} )
aAdd(aDbfCria, {Space(2),'6','COBRANCA JUDICIAL','1','0'} )
aAdd(aDbfCria, {Space(2),'7','COB CAUCAO DESCONT','1','1'} )

aStruDbf := {}
aAdd(aStruDbf,{ 'EO_FILIAL', 'C', 2, 0})
aAdd(aStruDbf,{ 'EO_CODSIT', 'C', 1, 0})
aAdd(aStruDbf,{ 'EO_DESCSIT', 'C', 25, 0})
aAdd(aStruDbf,{ 'EO_TPBORD', 'C', 1, 0})
aAdd(aStruDbf,{ 'EO_DESCONT', 'C', 1, 0})

cArqCpos := CriaTrab(aStruDbf)
DbUseArea(.T.,,cArqCpos,'SEO1',.F.,.F.)

For x := 1 TO Len(aDbfCria)
   RecLock("SEO1",.T.)
      For nCtd := 1 TO Len(aStruDbf)
         xConteudo := If(aStruDbf[nCtd][DBS_TYPE] == "D", STOD(aDbfCria[x][nCtd]),aDbfCria[x][nCtd])
         FieldPut(nCtd, xConteudo)
     Next
   MsUnLock()
Next

Return(cArqCpos)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm_Trb_SEJบAutor  ณPaulo Carnelossi    บ Data ณ  29/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria arquivo de trabalho para popular tabela SEJ            บฑฑ
ฑฑบ          ณTipos de Titulos + Ocorrencia CNAB                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Sm_Trb_SEJ()
Local aDbfCria,aStruDbf
Local cArqCpos, x, nCtd, xConteudo

// Posicao Array (aDbfCria) -->   1 - EJ_CODTIP
// Posicao Array (aDbfCria) -->   2 - EJ_DESCRI
// Posicao Array (aDbfCria) -->   3 - EJ_CDCNAB


aDbfCria := {}

aAdd(aDbfCria, {Space(2),'1','NOTA FISCAL DE ENTRADA','01'} )
aAdd(aDbfCria, {Space(2),'3','DUPLICATA','01'} )
aAdd(aDbfCria, {Space(2),'2','NOTA FISCAL DE SAIDA','01'} )
aAdd(aDbfCria, {Space(2),'4','CARNET','01'} )
aAdd(aDbfCria, {Space(2),'5','FATURA','01'} )
aAdd(aDbfCria, {Space(2),'6','NOTA PROMISSORIA','02'} )
aAdd(aDbfCria, {Space(2),'7','CHEQUE','01'} )
aAdd(aDbfCria, {Space(2),'8','DOCUMENTO','05'} )

aStruDbf := {}
aAdd(aStruDbf,{ 'EJ_FILIAL', 'C', 2, 0})
aAdd(aStruDbf,{ 'EJ_CODTIP', 'C', 3, 0})
aAdd(aStruDbf,{ 'EJ_DESCRI', 'C', 40, 0})
aAdd(aStruDbf,{ 'EJ_CDCNAB', 'C', 2, 0})

cArqCpos := CriaTrab(aStruDbf)
DbUseArea(.T.,,cArqCpos,'SEJ1',.F.,.F.)

For x := 1 TO Len(aDbfCria)
   RecLock("SEJ1",.T.)
      For nCtd := 1 TO Len(aStruDbf)
         xConteudo := If(aStruDbf[nCtd][DBS_TYPE] == "D", STOD(aDbfCria[x][nCtd]),aDbfCria[x][nCtd])
         FieldPut(nCtd, xConteudo)
     Next
   MsUnLock()
Next

Return(cArqCpos)

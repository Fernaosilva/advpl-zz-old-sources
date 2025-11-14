#include "protheus.ch"
#include "PCPPgOn05.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PCPPgOn05³ Autor ³ Felipe Nunes de Toledo³ Data ³ 22/01/07   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta array para Painel de Gestao On-line Tipo 4:            ³±±
±±³          ³ Alocação Carga Acumulativa por Centro de Trabalho            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PCPPgOn05(oPGOnline)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ oPGOnline = obj do proces.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array = {cText1,nPosIni,nPosFim,{cValor,cLegenda,nColorValor,³±±
±±³          ³ cClick,nPos},{cValor,cLegenda,nColorValor,cClick,nPos}}      ³±±
±±³          ³ cText1      = Texto da Barra                         		³±±
±±³          ³ nPosIni     = Valor Inicial                      		    ³±±
±±³          ³ nPosFim     = Valor Final                                    ³±±
±±³          ³ cValor      = Valor a ser exibido                            ³±±
±±³          ³ cLegenda    = Nome da Legenda                                ³±±
±±³          ³ nColorValor = Cor do Valor no formato RGB (opcional)         ³±±
±±³          ³ cClick      = Funcao executada no click do valor (opcional)  ³±±
±±³          ³ nPos        = Valor da Barra                                 ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAPCP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCPPgOn05(oPGOnline)
Local aRet      := {}
Local cPerg     := PadR('PCPP05',10)
Local cAliasQry := ''
Local aInfo     := {} 
Local nCntFor   := 0
Local cTipoTemp := GetMV("MV_TPHR")
Local cMsnVazio := "'"+STR0001+"'+chr(13)+chr(10)" //'Centro de Trabalho informado não localizado no arquivo de Carga Acumulativa !'
Local bAddVazio := {|x|Aadd(x, { '', '', 0, 0, 0, CLR_HRED, cMsnVazio })}
Local bAddInfo  := {|x|Aadd(x, { HB_COD, HB_COD, HB_UTEIS, HB_USO, (HB_USO/HB_UTEIS)*100, CLR_HBLUE,'' })}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01            // C. Trabalho Um                        ³
//³ mv_par02            // C. Trabalho Dois                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

#IFDEF TOP
 	cAliasQry := GetNextAlias()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query p/ filtrar os Centros de Trabalhos na tabela SHB                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	BeginSql Alias cAliasQry
		SELECT SHB.HB_COD, SHB.HB_NOME, SHB.HB_UTEIS, SHB.HB_USO
		FROM %table:SHB% SHB
		WHERE SHB.HB_FILIAL = %xFilial:SHB%
		 	  AND (SHB.HB_COD = %Exp:mv_par01% OR SHB.HB_COD = %Exp:mv_par02%)
			  AND SHB.%NotDel%						 
		ORDER BY SHB.HB_COD
	EndSql
	
	Do While (cAliasQry)->(!Eof())
		(cAliasQry)->(Eval(bAddInfo, aInfo))
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())
    
	For nCntFor := Len(aInfo) To 1
		Eval(bAddVazio, aInfo)
	Next nCntFor

#ELSE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca os Centros de Trabalhos na tabela SHB                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SHB->(dbSetOrder(1))
	If SHB->(MsSeek(xFilial('SHB')+mv_par01))
		SHB->(Eval(bAddInfo, aInfo))
	Else
		Eval(bAddVazio, aInfo)
	EndIf
	
	If SHB->(MsSeek(xFilial('SHB')+mv_par02))
		SHB->(Eval(bAddInfo, aInfo))
	Else
		Eval(bAddVazio, aInfo)
	EndIf
		
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta mensagens apresentadas ao clicar no percentual                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aInfo[1][7])
	aInfo[1][7]  := "'"+STR0002 + Trim(aInfo[1][1]) + "'+chr(13)+chr(10)+" //"Calculo do (%) Alocado para o Centro de Trabalho "
	aInfo[1][7]  += "chr(13)+chr(10)+"
	aInfo[1][7]  += "'"+STR0003 + R855Time(aInfo[1][3],cTipoTemp) + "'+chr(13)+chr(10)+" //"Total de Horas Úteis no período: "
	aInfo[1][7]  += "'"+STR0004 + R855Time(aInfo[1][4],cTipoTemp) + "'+chr(13)+chr(10)+" //"Total de Horas Alocadas no período: "
	aInfo[1][7]  += "'"+STR0005 + Transform(aInfo[1][5],"@E 999.99") + " %" + "'+chr(13)+chr(10)" //"(%) Alocado: "
EndIf

If Empty(aInfo[2][7])
	aInfo[2][7]  := "'"+STR0002 + Trim(aInfo[2][1]) + "'+chr(13)+chr(10)+" //"Calculo do (%) Alocado para o Centro de Trabalho "
	aInfo[2][7]  += "chr(13)+chr(10)+"
	aInfo[2][7]  += "'"+STR0003 + R855Time(aInfo[2][3],cTipoTemp) + "'+chr(13)+chr(10)+" //"Total de Horas Úteis no período: "
	aInfo[2][7]  += "'"+STR0004 + R855Time(aInfo[2][4],cTipoTemp) + "'+chr(13)+chr(10)+" //"Total de Horas Alocadas no período: "
	aInfo[2][7]  += "'"+STR0005 + Transform(aInfo[2][5],"@E 999.99") + " %" + "'+chr(13)+chr(10)" //"(%) Alocado: "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche array do Painel de Gestao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := { STR0006,0,100,; //"(%) Alocação Centro de Trabalho"
		{{Transform(aInfo[1][5],"@E 999.99")+" % ","% "+aInfo[1][2],aInfo[1][6], "{ || MsgInfo("+aInfo[1][7]+") }",aInfo[1][5]},;
		 {Transform(aInfo[2][5],"@E 999.99")+" % ","% "+aInfo[2][2],aInfo[2][6], "{ || MsgInfo("+aInfo[2][7]+") }",aInfo[2][5]}}}

Return aRet

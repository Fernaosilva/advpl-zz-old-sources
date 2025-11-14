#include "protheus.ch"
#include "PCPPgOn07.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PCPPgOn07³ Autor ³ Felipe Nunes de Toledo³ Data ³ 22/01/07   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta array para Painel de Gestao On-line Tipo 4:            ³±±
±±³          ³ Alocação Carga Acumulativa por Centro de Custos              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PCPPgOn07(oPGOnline)                                          ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PCPPgOn07(oPGOnline)                                          ³±±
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
Function PCPPgOn07(oPGOnline)
Local aRet      := {}
Local cPerg     := PadR('PCPP07',10)
Local cAliasQry := ''
Local aInfo     := {} 
Local nCntFor   := 0
Local cTipoTemp := GetMV("MV_TPHR")
Local cMsnVazio := "'"+STR0001+"'+chr(13)+chr(10)" //'Centro de Custo informado não localizado no arquivo de Carga Acumulativa !'
Local nHrUtil   := 0
Local nHrUso    := 0
Local bAddVazio := {|x|Aadd(x, { '', 0, 0, 0, CLR_HRED, cMsnVazio })}
Local bAddInfo  := {|x|Aadd(x, { HB_CC, nHrUtil, nHrUso, (nHrUso/nHrUtil)*100, CLR_HBLUE,'' })}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01            // C. Custo Um                           ³
//³ mv_par02            // C. Custo Dois                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

#IFDEF TOP
 	cAliasQry := GetNextAlias()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query p/ filtrar os Centro de Custos na tabela SHB                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	BeginSql Alias cAliasQry
		SELECT HB_CC, SUM(HB_UTEIS) HB_UTEIS, SUM(HB_USO) HB_USO
		FROM %table:SHB% SHB
		WHERE SHB.HB_FILIAL = %xFilial:SHB%
		 	  AND (SHB.HB_CC = %Exp:mv_par01% OR SHB.HB_CC = %Exp:mv_par02%)
			  AND SHB.%NotDel%						 
		GROUP BY HB_CC
		ORDER BY HB_CC
	EndSql
	
	Do While (cAliasQry)->(!Eof())
		nHrUtil := (cAliasQry)->HB_UTEIS
		nHrUso  := (cAliasQry)->HB_USO
		(cAliasQry)->(Eval(bAddInfo, aInfo))
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())
    
	For nCntFor := Len(aInfo) To 1
		Eval(bAddVazio, aInfo)
	Next nCntFor

#ELSE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca os Centro de Custos na tabela SHB                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SHB->(dbSetOrder(2))

	If SHB->(MsSeek(xFilial('SHB')+mv_par01))
		Do While SHB->( !Eof() .And. HB_FILIAL+HB_CC == xFilial('SHB')+mv_par01 )
		    nHrUtil += SHB->HB_UTEIS
		    nHrUso  += SHB->HB_USO
			SHB->(dbSkip())
		EndDo
		SHB->(Eval(bAddInfo, aInfo))
	Else
		Eval(bAddVazio, aInfo)
	EndIf
	
	If SHB->(MsSeek(xFilial('SHB')+mv_par02))
	    nHrUtil := 0
	    nHrUso  := 0
		Do While SHB->( !Eof() .And. HB_FILIAL+HB_CC == xFilial('SHB')+mv_par01 )
		    nHrUtil += SHB->HB_UTEIS
		    nHrUso  += SHB->HB_USO
			SHB->(dbSkip())
		EndDo
		SHB->(Eval(bAddInfo, aInfo))
	Else
		Eval(bAddVazio, aInfo)
	EndIf
		
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta mensagens apresentadas ao clicar no percentual                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aInfo[1][6])
	aInfo[1][6]  := "'"+STR0002 + Trim(aInfo[1][1]) + "'+chr(13)+chr(10)+" //"Calculo do (%) Alocado para o Centro de Custo "
	aInfo[1][6]  += "chr(13)+chr(10)+"
	aInfo[1][6]  += "'"+STR0003 + R855Time(aInfo[1][2],cTipoTemp) + "'+chr(13)+chr(10)+" //"Total de Horas Úteis no período: "
	aInfo[1][6]  += "'"+STR0004 + R855Time(aInfo[1][3],cTipoTemp) + "'+chr(13)+chr(10)+" //"Total de Horas Alocadas no período: "
	aInfo[1][6]  += "'"+STR0005 + Transform(aInfo[1][4],"@E 999.99") + " %" + "'+chr(13)+chr(10)" //"(%) Alocado: "
EndIf

If Empty(aInfo[2][6])
	aInfo[2][6]  := "'"+STR0002 + Trim(aInfo[2][1]) + "'+chr(13)+chr(10)+" //"Calculo do (%) Alocado para o Centro de Custo "
	aInfo[2][6]  += "chr(13)+chr(10)+"
	aInfo[2][6]  += "'"+STR0003 + R855Time(aInfo[2][2],cTipoTemp) + "'+chr(13)+chr(10)+" //"Total de Horas Úteis no período: "
	aInfo[2][6]  += "'"+STR0004 + R855Time(aInfo[2][3],cTipoTemp) + "'+chr(13)+chr(10)+" //"Total de Horas Alocadas no período: "
	aInfo[2][6]  += "'"+STR0005 + Transform(aInfo[2][4],"@E 999.99") + " %" + "'+chr(13)+chr(10)" //"(%) Alocado: "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche array do Painel de Gestao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := { STR0006,0,100,; //"(%) Alocação Centro de Custos"
		{{Transform(aInfo[1][4],"@E 999.99")+" % - C.C. "+aInfo[1][1],"" ,aInfo[1][5] ,"{ || MsgInfo("+aInfo[1][6]+") }",aInfo[1][4]},;
		 {Transform(aInfo[2][4],"@E 999.99")+" % - C.C. "+aInfo[2][1],"" ,aInfo[2][5] ,"{ || MsgInfo("+aInfo[2][6]+") }",aInfo[2][4]}}}

Return aRet

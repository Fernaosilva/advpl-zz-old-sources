#INCLUDE "Protheus.ch"
#INCLUDE "LOJP701.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ LOJP701     ³ Autor ³ Conrado Q. Gomes   ³ Data ³ 27.02.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Painel de gestão on-line (Ranking de venda das lojas)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                 											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data   ³ Bops ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Conrado Q.³11/04/07³123672³Incluído parâmetro 4 no dicionário e adicio ³±±
±±³          ³        ³      ³nado informações no código-fonte.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function LOJP701()

Local aInfo			:= {}				// Array com os dados que serão exibidos no painel
Local cAliasQry		:= GetNextAlias()	// Alias de conexão TOP
Local nCntFor		:= 0				// Contador
Local aArea			:= {}				// Para salva area
Local nTop			:= 0				// Exibe somente as mais n
Local dDataIni		:= dDataBase		// Processar desde ?

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                       PARAMETROS                             ³
//³                                                              ³
//³ MV_PAR01 : Filial de ?                                       ³
//³ MV_PAR02 : Filial até ?                                      ³
//³ MV_PAR03 : Mostrar TOP ?                                     ³	
//³ MV_PAR04 : Dias a analisar ?                                 ³		
//³                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
Pergunte("LJP701",.F.)
	
dDataIni -= MV_PAR04

MakeSqlExpr("LJP701")	

BeginSql Alias cAliasQry

	Column D2_EMISSAO As Date
	
	SELECT SUM(F2_VALBRUT) TOTAL	,D2_FILIAL
	
		FROM %table:SD2% SD2
		
		JOIN %table:SF2% SF2 ON
			F2_DOC = D2_DOC				AND
			F2_SERIE = D2_SERIE			AND
		   	SF2.%NotDel%
		   	
		WHERE
			F2_TIPO <> 'D'										AND
			D2_ORIGLAN = 'LO'									AND			
			D2_FILIAL BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%	AND
			D2_EMISSAO > %Exp:dDataIni%							AND
			SD2.%NotDel%
			
		GROUP BY D2_FILIAL
	
	ORDER BY TOTAL DESC
	
EndSql

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega o limite de registros a serem exibidos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTOP := MV_PAR03
nCntFor := 0
dbSelectArea(cAliasQry)
If !(cAliasQry)->(Eof())
	While !(cAliasQry)->(Eof())
		nCntFor++
		If nCntFor <= nTOP
			aAdd( aInfo, { (cAliasQry)->D2_FILIAL	, Transform( (cAliasQry)->TOTAL ,PesqPict("SF2", "F2_VALBRUT") )	,If( Len(aInfo) > 0,CLR_BLACK,CLR_BLUE ), {||} } )
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
EndIf
(cAliasQry)->(DbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Substitui o número da filial pelo seu nome.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SM0" )
aArea := GetArea()
DbSetOrder(1)
For nCntFor := 1 To Len( aInfo )
	If DbSeek( SubStr(cNumEmp, 1, 2) + aInfo[nCntFor,1] )
		aInfo[nCntFor,1] := Alltrim(Str(nCntFor)) + "º - " + M0_FILIAL
	EndIf
Next
RestArea( aArea )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se não tiver nenhuma informação.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len( aInfo ) == 0
	aAdd( aInfo, { STR0001, "0", CLR_BLACK, {||} } )
EndIf

Return aInfo
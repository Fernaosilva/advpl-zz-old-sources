#INCLUDE "PROTHEUS.CH"
#INCLUDE "RUP_LOJA.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} RUP_LOJA 
Função para compatibilização do release incremental. 
Esta função é relativa ao módulo Controle de Lojas (SIGALOJA). 

@param  cVersion   - Versão do Protheus
@param  cMode      - Modo de execução. 1=Por grupo de empresas / 2=Por grupo de empresas + filial (filial completa)
@param  cRelStart  - Release de partida  Ex: 002  
@param  cRelFinish - Release de chegada Ex: 005 
@param  cLocaliz   - Localização (país). Ex: BRA  

@Author Edilson Cruz
@since 19/10/2015
@version P12
*/
//-------------------------------------------------------------------

Function RUP_LOJA(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
Local aSX2			:= {}
Local aSX3			:= {}											//Dados da SX3
Local aSX3Old		:= {}											//Dados anteriores da estrutura SX3
Local aSX3Estr		:= {}											//Estrutura da SX3
Local aSX2Estr		:= {}
Local aTabelasLJ	:= {}											//Tabelas para Loja
Local nCountTabLJ	:= 0											//Contador

//-------------------------------------------------------------------
//Atualizações necessárias para o release V12.1.17
//-------------------------------------------------------------------
If cMode = "1" .AND. cRelStart >= "001"

	aSX2Estr := {"X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"    , "X2_NOMESPA", "X2_NOMEENG", ;
				"X2_DELET"  , "X2_MODO"   , "X2_MODOUN" , "X2_MODOEMP" , "X2_TTS"     , "X2_ROTINA",;
				"X2_PYME"   , "X2_UNICO"  , "X2_MODULO" }

	aSX3Estr := { "X3_ARQUIVO"	,	"X3_ORDEM"		,	"X3_CAMPO"		,	"X3_TIPO",;
					"X3_TAMANHO"	,	"X3_DECIMAL"	,	"X3_TITULO"	,	"X3_TITSPA",;
					"X3_TITENG"	,	"X3_DESCRIC"	,	"X3_DESCSPA"	,	"X3_DESCENG",;
					"X3_PICTURE"	,	"X3_VALID"		,	"X3_USADO"		,	"X3_RELACAO",;
					"X3_F3"		,	"X3_NIVEL"		,	"X3_RESERV"	,	"X3_CHECK",;
					"X3_TRIGGER"	,	"X3_PROPRI"	,	"X3_BROWSE"	,	"X3_VISUAL",;
					"X3_CONTEXT"	,	"X3_OBRIGAT"	,	"X3_VLDUSER"	,	"X3_CBOX",;
					"X3_CBOXSPA"	,	"X3_CBOXENG"	,	"X3_PICTVAR"	,	"X3_WHEN",;
					"X3_INIBRW"	,	"X3_GRPSXG"	,	"X3_FOLDER"	,	"X3_PYME" }
	
	
	//SX2 que precisam ser alterados, baseados em seus alias
	aSX2 := {"MBU","MBV","MBW","MBX"}

	//
	//Adiciona campos MSEXP e HREXP para as tabelas padroes do Loja
	//
	aTabelasLJ := {	"SB1", "SB0", "SLH", "SBZ", "SM2", "SA1", "SA3", "SA6", "SAE", "SAF",;
				"SBI", "SB2", "SE4", "SED", "SF4", "SF7", "SFB", "SFC", "SFE", "SFF",;
				"SFP", "SFH", "SFZ", "SLF", "SLG", "SLK", "SFM", "ACO", "ACP", "DA0",;
				"DA1", "ACQ", "ACR", "SL6", "SL8", "SLD", "SL7", "SUG", "SUH", "SU1",;
				"MDE", "MBS", "MBT", "MEN", "MEK", "MEI", "MEJ", "MB2", "MB3", "MB4",;
				"MB5", "MB6", "MB7", "MB8", "CLK"	}
				
	For nCountTabLJ := 1 to Len(aTabelasLJ)
		FSAddMSEXP(@aSX3, aTabelasLJ[nCountTabLJ]) //adiciona campo MSEXP na tabela
		FSAddHREXP(@aSX3, aTabelasLJ[nCountTabLJ]) //adiciona campo HREXP na tabela
	Next nCountTabLJ
		
	//Atualiza o dicionario de dados
	AtuSX2(aSX2, aSX2Estr)
	     	                                                          
	AtuSX3(aSX3, aSX3Estr, aSX3Old)
	
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuSX2()
@Param aSX2Estr, Array , contendo campos do SX2

@author Julio.Nery
@since 18/04/18
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuSX2(aSX2,aSX2Estr)
Local cAltX2Rot	:= "MBU,MBV,MBW,MBX" 
Local nX		:= 0

DbSelectArea('SX2')
SX2->(DbSetOrder(1))

For nX := 1 to Len(aSX2)
	If (aSX2[nX] $ cAltX2Rot) .And. SX2->(DbSeek(aSX2[nX]))
		RecLock("SX2",.F.)
		REPLACE SX2->X2_ROTINA WITH "LOJA1156()"
		SX2->(MsUnlock())
		SX2->(dbCommit())
		Conout(JurTimeStamp( 2 ) + " X2_ROTINA alterado [" + SX2->X2_ARQUIVO + " ] ")
	EndIf
Next nX

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuSX3(aSX3)
Função para ajustar o SX3. Caso aSX3Old tenha conteúdo, a alteração é 
realizada apenas se o conteúdo for igual a base do cliente.
Uso Geral

@Param aSX3 Array com alterações do arquivo SX3
@Return

@author Cristina Cintra
@since 15/04/15
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuSX3(aSX3, aSX3Estr, aSX3Old)
Local nI	   := 0
Local nJ	   := 0
Local lSX3  := .F.
Local cKey	  := ""
Local lInclui	:= .T.			//Status de inclusão ou alteração
/*
aSX3Estr/aSX3
[1]X3_ARQUIVO
[2]X3_CAMPO
*/

DbSelectArea("SX3")
SX3->( DbSetOrder(2) )		//X3_CAMPO

For nI:= 1 To Len(aSX3)

	If !Empty(aSX3[nI][1])
		
		cKey := PadR( aSX3[nI][3], 10)
		
		If SX3->( DbSeek(cKey) ) 
			lInclui := .F.
		Else
			lInclui := .T.
		EndIf
		
		If lInclui
			//Atribuo a ordem nova para o registro
			aSX3[nI][2] := ProxSX3(aSX3[nI][1],aSX3[nI][3])
		
			RecLock("SX3",lInclui)
		
			For nJ:=1 To Len(aSX3[nI])
				If FieldPos(aSX3Estr[nJ]) > 0
				
					//Só altera se não tiver conteudo anterior ou o conteudo do campo X3_XXX atual for igual ao conteudo do release para não alterar customizações.
					If Len(aSX3Old) == 0 .OR. ( Upper(Alltrim(SX3->&(aSX3Estr[nJ]))) == Upper(Alltrim(aSX3Old[nI][nJ])) )
						
						//Adiciona novo valor no X3_XXX do campo
						FieldPut(FieldPos(Alltrim(aSX3Estr[nJ])),aSX3[nI,nJ])
					EndIf	
				EndIf
			Next nJ
		
			MsUnLock("SX3")
			SX3->(dbCommit())
		
			ConOut( JurTimeStamp( 2 ) + " " + STR0001 + cKey )	//"Campo não encontrado: Criado campo "
		EndIf
		
	EndIf
Next nI

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAddMSEXP º Autor ³ TOTVS Protheus     º Data ³  03/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAddMSEXP   -      ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAddMSEXP( aSX3, cAlias )

Local cPrefixo := If(SubStr(cAlias,1,1) == "S", SubStr(cAlias,2,3), cAlias)
Local cCpo		:= cPrefixo + '_MSEXP'

aAdd( aSX3, { ;
	cAlias																	, ; //X3_ARQUIVO
	'K2'																	, ; //X3_ORDEM
	cCpo																	, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0002																, ; //X3_TITULO //'Ident.Exp.'
	STR0002																, ; //X3_TITSPA
	STR0002																, ; //X3_TITENG
	STR0003																, ; //X3_DESCRIC //'Ident.Exp.Dados'
	STR0003																, ; //X3_DESCSPA
	STR0003																, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	9																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'L'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAddHREXP º Autor ³ TOTVS Protheus     º Data ³  03/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAddHREXP   -      ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAddHREXP( aSX3, cAlias )

Local cPrefixo := If(SubStr(cAlias,1,1) == "S", SubStr(cAlias,2,3), cAlias)
Local cCpo		:= cPrefixo + '_HREXP'

aAdd( aSX3, { ;
	cAlias																	, ; //X3_ARQUIVO
	'K3'																	, ; //X3_ORDEM
	cCpo																	, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0004																, ; //X3_TITULO  //'Hora Exp'
	STR0004																, ; //X3_TITSPA
	STR0004																, ; //X3_TITENG
	STR0005																, ; //X3_DESCRIC  //'Hora da Exportacao'
	STR0005																, ; //X3_DESCSPA
	STR0005																, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ProxSX3  ³ Autor ³                       ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a próxima ordem disponivel no SX3 para o ALIAS     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxSX3(cAlias,cCpo)
Local aArea 		:= GetArea()
Local aAreaSX3 		:= SX3->(GetArea())
Local nOrdem		:= 0
Local nPosOrdem		:= 0

Static aOrdem		:= {}

Default cCpo		:= ""

If !Empty(cCpo)
	SX3->(DbSetOrder(2))
	If SX3->(MsSeek(cCpo))
		nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
	Endif
Endif
If Empty(cCpo) .OR. nOrdem == 0
	If (nPosOrdem := aScan(aOrdem, {|aLinha| aLinha[1] == cAlias})) == 0
		SX3->(dbSetOrder(1))
		SX3->(MsSeek(cAlias))
		While !SX3->(Eof()) .AND. SX3->X3_ARQUIVO == cAlias
			nOrdem++
			SX3->(dbSkip())
		EndDo
		nOrdem++
		aAdd(aOrdem,{cAlias,nOrdem})
	Else
    	aOrdem[nPosOrdem][2]++
		nOrdem := aOrdem[nPosOrdem][2]
    Endif
Endif
RestArea(aAreaSX3)
RestArea(aArea)

Return RetAsc(Str(nOrdem),2,.T.)

/////////////////////////////////////////////////////////////////////////////


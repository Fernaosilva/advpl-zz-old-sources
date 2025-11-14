#include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SPEDPROD ³ Autor ³ Alex Borges        ³ Data ³  13/12/16   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ P.E. do SPEDFISCAL para a alteração do bloco 0200.         ³±±
±±³			 ³ Projeto A028/16 - Chamado 355527                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Bruno Silva    ³17/05/18³Correção para o REINF, chamado 378260.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function SPEDPROD()

Local _aGetArea := GetArea()
Local aProd     := {}
Local cAlias    := Iif(Len(paramixb) >= 1 , paramixb[1], '')
Local cRegspd   := Iif(Len(paramixb) >= 2 , paramixb[2], '')
Local cUnid     := Iif(Len(paramixb) >= 3 , paramixb[3], '')

dbSelectArea("SB1")
If cRegspd = "K200"
	dbSeek(xFilial("SB1")+K200->COD_ITEM)
Else
//	dbSeek(xFilial("SB1")+(cAlias)->FT_PRODUTO) --Bruno Silva - Ocasiona erro no REINF, usaremos o Case para correto posicionamento chamado 378260.
	Do Case
  	  //Verifica se o campo FT_PRODUTO existe no alias
	    Case ( paramixb[1])->(FieldPos('FT_PRODUTO')) > 0
	          lFTProduto := .T.
	     //Verifica se o campo B1_COD existe no alias
	     Case ( paramixb[1])->(FieldPos('B1_COD')) > 0
	          lB1Cod := .T.
	     //Verifica se o campo COD_ITEM existe no alias
	     Case ( paramixb[1])->(FieldPos('COD_ITEM')) > 0
	          lCodItem := .T.
	     //Verifica se o campo D2_COD existe no alias
	     Case ( paramixb[1])->(FieldPos('D2_COD')) > 0
	          lD2Cod := .T.
	     //Verifica se o campo CF8_ITEM existe no alias
	     Case ( paramixb[1])->(FieldPos('CF8_ITEM')) > 0
	          lCF8Item := .T.
	EndCase
EndIf
aadd( aProd, SB1->B1_COD                ) // Código do Produto
aadd( aProd, SB1->B1_DESC               ) // Descrição do produto
aadd( aProd, SB1->B1_CODBAR             ) // Código de barras
aadd( aProd, SB1->B1_CODANT             ) // Código Anterior
aadd( aProd, SB1->B1_UM                 ) // Unidade de medida
aadd( aProd, SB1->B1_A_TPBLK            ) // Tipo do Item (Tipo SPED)
aadd( aProd, SB1->B1_POSIPI             ) // Código de NCM
aadd( aProd, SB1->B1_EX_NCM             ) // Exceção da NCM
aadd( aProd, SubStr(SB1->B1_POSIPI,1,2) ) // Código do gênero do item
aadd( aProd, SB1->B1_CODISS             ) // Código de ISS
aadd( aProd, SuperGetMV("MV_ICMPAD",,18) ) // Alíquota de ICMS

RestArea(_aGetArea)  

Return(aProd)
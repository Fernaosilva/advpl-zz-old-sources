#INCLUDE "PROTHEUS.CH"  
#INCLUDE "TOPCONN.CH"
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ALUCOM78   ³AUTOR: ³Alex Borges (MRC)      ³DATA: ³ 15/08/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Função que retorna se o Valor está dentro da alçada do     ³±±
±±³          ³ grupo de aprovação. Adaptação da nova regra do Proteus 12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³15/08/17³ Chamado:362811 Protheus 12                   ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function ALUCOM78(nValor,cGrupo,cNivel,cAprovador)  
 
Local _aAreaSAL  := SAL->(GetArea())

Default nValor     := 0 //Esta variavel deverá vir com a moeda em Reais
Default cGrupo     := ""
Default cAprovador := ""                    
Default cNivel     := ""

If Empty(cAprovador)
	
	_cQuery := "   SELECT DISTINCT AL_PERFIL "
	_cQuery += "     FROM "+RetSqlName("SAL")
	_cQuery += "    WHERE AL_FILIAL = '"+xFilial("SAL")+"' "
	_cQuery += "      AND AL_COD    = '"+cGrupo+"' "
	If !Empty(cNivel)
		_cQuery += "      AND AL_NIVEL  = '"+cNivel+"' "
	EndIf
	_cQuery += "      AND D_E_L_E_T_ <> '*' "
	_cQuery += "    ORDER BY 1 "
	
	_cQuery  := ChangeQuery(_cQuery)
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBPERFIL", .F., .F. )
	
	//Verifica todos os perfis do nivel de aprovação do Grupo de aprovação 
	Do While TRBPERFIL->(!Eof())
    	dbSelectArea("DHL")
		dbSetOrder(1)	                                     
		//Busca no cadastro de perfil de aprovação do aprovador
		If dbSeek(xFilial("DHL")+TRBPERFIL->AL_PERFIL)
			//Verifica se o valor esta dentro do perfil do aprovador
			If  nValor >= DHL->DHL_LIMMIN .AND.  nValor <= DHL->DHL_LIMMAX
				lRet := .T.
				Exit
			Else
				lRet := .F.
			EndIf
		EndIf	
    	TRBPERFIL->(dbSkip())	
	EndDo
	
	TRBPERFIL->(dbCloseArea())
	
Else
	dbSelectArea("SAL")
	SAL->(dbgotop())
	dbSetOrder(3)
	//Busca o Perfil de aprovação do Aprovador
	If DbSeek(xFilial("SAL")+cGrupo+cAprovador) 
		dbSelectArea("DHL")
		dbSetOrder(1)	                                     
		//Busca no cadastro de perfil de aprovação do aprovador
		If dbSeek(xFilial("DHL")+SAL->AL_PERFIL) 
			//Verifica se o valor esta dentro do perfil do aprovador
			If nValor < 0
				lRet := .T.	
			Else
				If  nValor >= DHL->DHL_LIMMIN .AND.  nValor <= DHL->DHL_LIMMAX
					lRet := .T. 
				Else
					lRet := .F.
				EndIf 
			EndIf
		EndIf
	EndIf
EndIf

RestArea(_aAreaSAL)
		
Return lRet


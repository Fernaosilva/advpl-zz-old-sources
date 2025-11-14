#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT110LOK ³ Autor ³ Cristiane Giabardo    ³ Data ³ 03/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pto entrada - bloquea Sol.Compra - sem num para prod.Ativo ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ponto de entrada padrao.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion      ³12/11/07³      ³Validar digitacao do campo Codigo Bem ATF ³±±
±±³            ³        ³      ³na empresa Aruma Sergipe (0301)           ³±±
±±³Marion      ³19/12/07³      ³Tratamento codigos "IM" Importacao        ³±± 
±±³Fernando    ³15/09/10³      ³Tratamento p/ empresa Cema PTG (0104)     ³±±
±±³Felipe      ³26/07/11³      ³Tratamento p/ todas as filiais de Aruma   ³±±
±±³Luis Alberto³18/04/13³      |Projeto TOTVS Colaboracao-Chamado 259985  ³±±
±±³            ³        ³      |Validacao para preenchimento dos campos   ³±±
±±³            ³        ³      |C1_A_TPCP e C1_A_TPTRA quando o grupo do  ³±±
±±³            ³        ³      |produto for referente ao aluminio.        ³±±
±±³Alex Borges ³03/03/15³      |Chamado 316094. Não deixar incluir/alterar³±±
±±³            ³        ³      |SC com PAR bloqueada.                     ³±±
±±³Alex Borges ³09/03/15³      |Chamado 317008. Problema na validação da  ³±±
±±³            ³        ³      |PAR.                                      ³±±
±±³Alex Borges ³14/05/15³      |Chamado 321345. Validar se o grupo de     ³±±
±±³            ³        ³      |aprovação ira ficar 000001 no PC.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³06/07/16³      |Chamado 350681. Inclusao das novas filiais³±±
±±³            ³        ³      |Cema Estancia e Teresina.                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT110LOK()

_lRet := PARAMIXB[1]

If _lRet 
	
	aAreaant	:= {}
	aAreaant := Getarea()
	
	nPosPro    := aScan(aHeader,{|x| Trim(x[2])=="C1_PRODUTO"})
	nPosPar   := aScan(aHeader,{|x| Trim(x[2])=="C1_PARNUM"})
	nPosIte    := aScan(aHeader,{|x| Trim(x[2])=="C1_ITEM"}) 
	*------------------------------*
	* Incluido por Marion em 12/11/07 *
	*------------------------------*	
      _nPosATF    := aScan(aHeader,{|x| Trim(x[2])=="C1_A_ATF"})
	*------------------------------*	
	*------------------------------*
	* Incluido por Alberto em 18/04/13 *
	*------------------------------*	
      _nPosTPCP   := aScan(aHeader,{|x| Trim(x[2])=="C1_A_TPCP"})
      _nPosTPTRA  := aScan(aHeader,{|x| Trim(x[2])=="C1_A_TPTRA"})
	*------------------------------*	
		
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1") + acols[n,nPosPro])
	
	cTipPro := SB1->B1_TIPO
	
	*------------------------------*
	* Alterado por Marion em 19/12/07 *
	*------------------------------*	
	IF (SUBST(acols[n,nPosPro],1,3) = "162" .OR. SUBST(acols[n,nPosPro],1,2) = "IM" .OR. CTipPro = "AF")
	*------------------------------*			
		IF(alltrim(acols[n,nPosPar]) = "")
			Alert("ATENCAO! Informe o Numero da PAR !")
			_lRet := .F.
		ENDIF

    	*------------------------------*
	    * Incluido por Marion em 12/11/07 *
	    *------------------------------*
    	*---------------------------------------------------------*
	    * Incluido tratamento para empresa 04. por Fernando em 15/09/10 *
	    *---------------------------------------------------------*	    
	    
        If (SM0->M0_CODIGO == '03' .or. SM0->M0_CODIGO+SM0->M0_CODFIL == '0105' .or. SM0->M0_CODIGO+SM0->M0_CODFIL == '0106' .or. SM0->M0_CODIGO+SM0->M0_CODFIL == '0104') .and. (alltrim(acols[n,_nPosATF]) = "") // Ricardo Lima - 06/07/16
			Alert("ATENCAO! Informe o Codigo do Bem ATF !")
			_lRet := .F.
		ENDIF
	    *------------------------------*
		
	ENDIF
	*------------------------------*
	* Incluido por Alberto em 18/04/13 *
	*------------------------------*	
	IF (SUBSTR(SB1->B1_GRUPO,1,2) = "AL" .AND. empty(acols[n,_nPosTPCP]) )
	*------------------------------*	
			Alert("ATENCAO! Informe o Tipo de compra do aluminio!")
			_lRet := .F.
    Endif	
	IF (SUBSTR(SB1->B1_GRUPO,1,2) = "AL" .AND. empty(acols[n,_nPosTPTRA]) )
	*------------------------------*	
			Alert("ATENCAO! Informe o Tipo de transporte(modal) do aluminio!")
			_lRet := .F.
    Endif	
	
	//Alex Borges - 03/03/15 - Chamado 316094 - Valida se a PAR esta bloqueada
	//Posiciona no cadastro da PAR
	_cParNum := alltrim(acols[n,nPosPar])
	If !Empty(_cParNum) //Alex Borges - 09/03/15 - Chamado 316094
		dbSelectArea("ZZA")
		dbSetOrder(1)
		If dbSeek( xFilial("ZZA") + _cParNum )
			If ZZA->ZZA_MSBLQL = "1"
				Alert("O numero da PAR "+_cParNum+" esta bloqueado no cadastro de PAR!")
				_lRet := .F.
				Return( _lRet )
			EndIf
		Else
			Alert("O numero da PAR "+_cParNum+" nao foi encontrado no cadastro de PAR!")
			_lRet := .F.
			Return( _lRet )	
		EndIf
	EndIf
	// 
	//Alex Borges - 14/05/15 - Chamado 321345
	// Função que verifica se o grupo de aprovação do grupo de produto está "000001"
	If !VldGrApr() 
		_lRet := .F.
		Return( _lRet )	              
	EndIf
	RestArea(aAreaant)
Endif
Return( _lRet )


Static Function VldGrApr

lRet      := .T.  
_cGrupoAp := ""

If Empty(_cParNum) // Verifica se a PAR está em branco
	
	_cCenCus:=  acols[n,aScan(aHeader,{|x| Trim(x[2])=="C1_CC"})] //Centro de custo do item da solicitação
    
 	If Empty(_cCenCus) //Verifica se o centro de custo está em branco
			
		_cGrpProd := Posicione("SB1" , 1 , xFilial("SB1") + acols[n,nPosPro] , "B1_GRUPO" ) // Grupo de produto do item da solicitação
			
		// Busca o grupo de aprovação do grupo de produto
		dbSelectArea("SBM")
		dbSetOrder(1)
		If dbSeek( xFilial("SBM") + _cGrpProd )
			_cGrupoAp := Alltrim(SBM->BM_A_GAPR) //Grupo de aprovação do grupo de produto.
		EndIf
	    
	    // Verifica se o grupo de aprovação do grupo grupo de produto é o grupo de aprovação genérico.
		If _cGrupoAp $ GETMV("MV_PCAPROV")
			MsgAlert("Este grupo de produto exige informação de centro de custo. Grupo de Produto = '"+_cGrupoAp+"'.")	
			lRet := .F.
		EndIf
	
	EndIf
EndIF


Return lRet

#Include 'Protheus.ch'

/*/{Protheus.doc} ALTM600

Função desenvolvida para preencher os itens do movimento interno mod 2 com os empenhos de uma determinada OP. 
Quando o tipo de movimento utilizado for igual ao conteúdo do parametro AL_TM600, será apresentada uma tela
para que o usuário selecione a OP, com opção de busca via F3. Uma vez selecionadaa OP, a rotina busca os 
empenhos dessa OP e preenche automaticamente os itens do movimento.
Caso já haja um movimento no SD3 para a combinaçao de TM+Produto+OP, nada será feito.
	
@author MLEAL TI
@since 10/12/2013
@version 1.0
		
@param cALTM, character, Tipo de Movimento utilizado na rotina MATA241

@return lRet, sempre retornará .T.

/*/
User Function ALTM600(cALTM)
Local aAreaSD3 		:= SD3->(GetArea())
Local aAreaSD4 		:= SD4->(GetArea())
Local cOP			:= Space(11)
Local lRet			:= .T.
Local nLenAcols		:= 0 
Local lNewLine		:= .F.
Local cTM			:= Alltrim(GETMV('AL_TM600'))
Local nPosAcols		:= 0

Static lALProc		:= .T.
Static nALContPrc 	:= 0

//Utilização de variáveis para comparação de filial para melhorar a performance e não ficar usando xFilial diversas vezes.
Private cFilSD3	:= xFilial('SD3')
Private cFilSD4	:= xFilial('SD4')
Private cFilSC2	:= xFilial('SC2')
Private cFilSB1 := xFilial('SB1')

If nALContPrc >= 2
	nALContPrc 	:= 0
	lALProc		:= .T.
Endif

dbSelectArea('SD4')
dbSetOrder(2)

dbSelectArea('SD3')
dbOrderNickName('ALTM600')

dbSelectArea('SC2')
dbSetOrder(1)

nLenAcols := Len(aCols)

nALContPrc	+= 1

If FunName() == 'MATA241' .AND. lALProc //Só executa na rotina Movimentos Internos Mod 2.

	lALProc 		:= .F.	

	If ( cALTM == cTM ) .AND. ( ( nLenAcols == 1 .AND. Alltrim(aCols[1,GDFieldPos('D3_COD')]) == '' ) )
	
		cOP	:= GetOP()
		
		If Alltrim(cOP) == ''
			MsgAlert('OP não informada!!!')
		Else
			If MsgYesNo('Confirma a importação dos empenhos da OP: ' + cOP + ' para esse movimento?')
				If SD4->(MsSeek(cFilSD4 + cOP))
					While SD4->D4_FILIAL == cFilSD4 ;
						.AND. SD4->D4_OP == cOP ;
						.AND. !SD4->(Eof())
						
						//If !(SD3->(MsSeek(cFilSD3 + cALTM + SD4->D4_COD))) .AND. SD4->D4_QUANT > 0
						If SD4->D4_QUANT > 0
							If (nPosAcols := aScan(aCols,{|x| ( x[GDFieldPos('D3_COD')] == SD4->D4_COD .AND. x[GDFieldPos('D3_OP')] == cOP) } ) ) == 0
								If lNewLine
									AddLinAcol()
								Endif
								
								aTail(aCols)[GDFieldPos('D3_COD')]		:= SD4->D4_COD
								aTail(aCols)[GDFieldPos('D3_UM')]		:= Posicione('SB1', 1, cFilSB1 + SD4->D4_COD, 'B1_UM')
								aTail(aCols)[GDFieldPos('D3_QUANT')]	:= SD4->D4_QUANT
								aTail(aCols)[GDFieldPos('D3_OP')]		:= cOP
								aTail(aCols)[GDFieldPos('D3_LOCAL')]	:= SD4->D4_LOCAL
								aTail(aCols)[GDFieldPos('D3_LOTECTL')]	:= SD4->D4_LOTECTL
								aTail(aCols)[GDFieldPos('D3_NUMLOTE')]	:= SD4->D4_NUMLOTE
								aTail(aCols)[GDFieldPos('D3_DTVALID')]	:= SD4->D4_DTVALID
								
								lNewLine := .T.
								
								oGet:ForceRefresh()
							Endif
						Endif
						
						SD4->(dbSkip())
					Enddo
				Endif
			Endif
		Endif
	Endif

Endif

RestArea(aAreaSD4)
RestArea(aAreaSD3)
Return (lRet)



/*/{Protheus.doc} GetOP
Abre uma tela (Parambox) para que o usuário informe a OP cujos empenhos serão utilizados para preencher
os itens do movimento interno.
	
@author MLEAL TI
@since 10/12/2013
@version 1.0		

@return cNumOP, Numero da OP selecionada pelo usuário
/*/
Static Function GetOP()
Local cNumOP 	:= PadR('',TamSX3('D4_OP')[1])
Local aPergs 	:= {}
Local aRet 		:= {}

aAdd( aPergs ,{1,"Num. OP",cNumOP,"@!","U_ALTM600V()",'SC2','.T.',50,.F.})

If ParamBox(aPergs ,"Parametros ",aRet)
	cNumOP := aRet[1]
Endif

Return (cNumOP)



/*/{Protheus.doc} ALTM600V
Valida se a OP digitada pelo usuário é valida.
	
@author MLEAL TI
@since 10/12/2013
@version 1.0		

@return lRet, Returna .T. se a OP foi encontrada ou .F. se a OP não foi encontrada
/*/
User Function ALTM600V()
Local lRet	:= .T.
Local aAreaSC2	:= SC2->(GetArea())

If SC2->(MsSeek(cFilSC2 + MV_PAR01))
	lRet := .T.
Else
	lRet :=	.F.
	MsgStop('OP não encontrada!!!')
Endif

RestArea(aAreaSC2)
Return (lRet)


/*/{Protheus.doc} AddLinAcol
Adiciona uma linha nova no aCols respeitando os campos existentes no aHeader.
	
@author MLEAL TI
@since 10/12/2013
@version 1.0		

@return Nil, Não tem nenhum retorno.
/*/
Static Function AddLinAcol()
Local nI		:= 0
Local nLenCab	:= Len(aHeader)
Local aItens	:= {}

For nI := 1 To nLenCab
	If aHeader[nI,2] == 'D3_ALI_WT' 
		aAdd(aItens,'SD3')
	ElseIf aHeader[nI,2] == 'D3_REC_WT' 
		aAdd(aItens,0)
	Else 
		aAdd(aItens,CriaVar(aHeader[nI,2]))
	Endif
Next
aAdd(aItens,.F.)

aAdd(aCols,aItens)

Return (Nil)
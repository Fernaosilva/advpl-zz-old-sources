#Include "Totvs.ch"
#Include "RPTDEF.CH"
#Include "FWPrintSetup.ch"
#Include "TURR003.ch"

/*/{Protheus.doc} TURR003
Função para impressão de etiquetas em papel carta 10 linhas 2 colunas
@type function
@author Anderson Toledo
@since 27/11/2017
@version 1.0
/*/
Function TURR003()
	Local lDisabeSetup	:= .T.
	Local lRaw			:= .F.
	Local oPrintSetup	:= FwPrintSetup():New ( PD_ISTOTVSPRINTER + PD_DISABLEDESTINATION + PD_DISABLEORIENTATION + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN, "Impressão de etiquetas" )
	Local oPrinter 		:= nil 
	
	oPrintSetup:SetProperty(PD_DESTINATION	, AMB_CLIENT 		)
	oPrintSetup:SetProperty(PD_PRINTTYPE	, IMP_SPOOL 		)
	oPrintSetup:SetProperty(PD_ORIENTATION	, PORTRAIT  		)
	oPrintSetup:SetProperty(PD_PAPERSIZE	, DMPAPER_LETTER 	)
	oPrintSetup:SetProperty(PD_MARGIN		, {0,0,0,0}  		)
	oPrintSetup:SetUserParms( {|| Pergunte("TURR003",.T.) } )
	
	oPrinter := FwMsPrinter():New( "etiqueta.rel", IMP_PDF, .F., , lDisabeSetup, .F., @oPrintSetup, , .F., .T., lRaw, .F., 1 )
	
	Pergunte("TURR003",.F.)
	
	If oPrintSetup:Activate() == PD_CANCEL	
		oPrinter:Deactivate() 
		Return
		
	Else
		If oPrintSetup:GetProperty( PD_PRINTTYPE ) == IMP_SPOOL  
			oPrinter:nDevice 	:= IMP_SPOOL
			oPrinter:cPrinter 	:= oPrintSetup:aOptions[PD_VALUETYPE]
		
		ElseIf oPrintSetup:GetProperty( PD_PRINTTYPE ) == IMP_PDF
			oPrinter:nDevice 	:= IMP_PDF
			oPrinter:cPathPDF 	:= oPrintSetup:aOptions[PD_VALUETYPE]
			
		EndIf
		
		TR05PrtEtq( oPrinter )
		
	EndIf
	

Return


/*/{Protheus.doc} TR05PrtEtq
Função para geração de etiquetas
@author anderson.toledo
@since 27/11/2017
@version P12
@param oPrinter, object, Objeto da FwMsPrinter
@type function
/*/
Static Function TR05PrtEtq( oPrinter )
 	Local cAliasTMP		:= GetNextAlias()
 	Local cEndereco		:= ""
 	Local cCidade		:= ""
 	Local cAC			:= ""
	Local nEtiq			:= 0
	Local nEtiqIni		:= Max( ( MV_PAR07 * 2 + IIF( MV_PAR08 == 1, -1, 0 ) ), 1 ) - 1
	Local nPrintEtiq 	:= 0
	Local nTotEtiq		:= 0
	Local nCol			:= 0
	Local nLin			:= 0
	Local nPos			:= 0
	Local oFont1 		:= TFont():New("Courier New", 09, 09, , .F., , , , .T., .F.) // Normal
	
	
	If nEtiqIni % 2 == 0
		nLin := 52 + ( nEtiqIni / 2 * 72 )
	Else
		nLin := 52 + ( ( nEtiqIni - 1 ) / 2 * 72 )
	EndIf

	TR05OpnTMP( cAliasTMP )
	nTotEtiq := ( cAliasTMP )->( ScopeCount() ) 
	( cAliasTMP )->( dbGoTop() )

	If nTotEtiq > 0
	
		While nPrintEtiq < nTotEtiq 
			
			oPrinter:StartPage()
		
			For nEtiq := nEtiqIni to 19
				If nPrintEtiq >= nTotEtiq
					Exit
				EndIf	
			
				nCol 	:= IIF( nEtiq % 2 == 0, 30, 325 )
				nPos	:= 0
				
				If nEtiq % 2 == 0
					nLin	:= 52 + ( nEtiq / 2 * 72 )
				EndIf	
				
				cEndereco	:= AllTrim( AllTrim( ( cAliasTMP )->G4P_ENDER ) + Space(1) + AllTrim( ( cAliasTMP )->G4P_COMPL ) + " - " + AllTrim( ( cAliasTMP )->G4P_BAIRRO ) )
				cCidade 	:= PadR( AllTrim( ( cAliasTMP )->G5S_CIDADE ), 37 ) + Space(1) +  AllTrim(  ( cAliasTMP )->G4P_UF ) + Space(1) + TransForm(( cAliasTMP )->G4P_CEP, PesqPict("G4P", "G4P_CEP"))
				cAC			:= STR0005 + AllTrim( ( cAliasTMP )->G4P_AC )	
				
				If Empty((cAliasTMP)->G4P_AC)
					cAC	 := STR0005 + TR03Soli((cAliasTMP)->G9I_FILIAL, (cAliasTMP)->G9I_CODIGO)
				Else
					cAC	 := STR0005 + AllTrim( ( cAliasTMP )->G4P_AC )	
				EndIf
							
				oPrinter:Say( nLin     , nCol, SubStr(( cAliasTMP )->A1_NOME,1,50), oFont1 )
				
				nPos += 10
				oPrinter:Say( nLin + nPos, nCol, SubStr(cEndereco,1,50) 	, oFont1 )
				
				If len( AllTrim( cEndereco ) ) > 50
					nPos += 10
					oPrinter:Say( nLin + nPos, nCol, SubStr(cEndereco,51,50) 	, oFont1 )
				EndIf
					
				If len( AllTrim( cEndereco ) ) > 100
					nPos += 10
					oPrinter:Say( nLin + nPos, nCol, SubStr(cEndereco,101,50) 	, oFont1 )				
				EndIf
				
				nPos += 10
				oPrinter:Say( nLin + nPos, nCol, SubStr( cCidade ,1 ,50 )  , oFont1 )
			
				If !Empty( cAC )
					nPos += 10
					oPrinter:Say( nLin + nPos, nCol, SubStr( cAC,1,50), oFont1 ) //"A/C "
					
					If len(cAC) > 50
						nPos += 10
						oPrinter:Say( nLin + nPos, nCol, SubStr(cAC,51,50), oFont1 )	
					EndIf
					
				EndIf	
								
				nPrintEtiq++
				( cAliasTMP )->( dbSkip() )
			Next
			
			nEtiqIni := 0
	
			oPrinter:EndPage()
		
			
		EndDo
		
		oPrinter:Print()
		
		oPrinter:Deactivate()
			
	Else
		Alert(STR0006) //'Sem protocolos a serem impressos.'
	
	EndIF
	
	
	
Return


/*/{Protheus.doc} TR05OpnTMP
Função para pesquisa e geração da tabela temporária com as etiquetas a serem impressas
@author anderson.toledo
@since 27/11/2017
@version undefined
@param cAliasTMP, characters, Alias da tabela temporária que será criada
@type function
/*/
Static Function TR05OpnTMP( cAliasTMP )

	BeginSql Alias cAliasTMP
			
		SELECT	G9I_FILIAL,
				G9I_CODIGO,
				A1_NOME,
				G4P_ENDER,
				G4P_COMPL,
				G4P_BAIRRO,
				G5S_CIDADE,
				G4P_UF,
				G4P_CEP,
				G4P_AC
			FROM %Table:G9I% G9I
			INNER JOIN %Table:G9J% G9J
				ON G9J_FILIAL = G9I_FILIAL
					AND G9J_CODIGO = G9I_CODIGO
					AND G9J.%notDel%
			INNER JOIN %Table:G84% G84
				ON G84_FILIAL = G9J_FILFAT
					AND G84_PREFIX = G9J_PREFIX
					AND G84_NUMFAT = G9J_FATURA
					AND G84.%notDel%
			INNER JOIN %Table:G4P% G4P
				ON G4P_FILIAL = G84_FILCMP
					AND G4P_CODIGO = G84_CMPCLI
					AND G4P.%notDel%
			INNER JOIN %Table:SA1% SA1
				ON A1_FILIAL = G4P_FILIAL
					AND A1_COD = G84_CLIENT
					AND A1_LOJA = G84_LOJA
					AND SA1.%NotDel%
			LEFT JOIN %Table:G5S% G5S	
				ON G5S_FILIAL = %xFilial:G5S%
					AND G5S_CODIGO = G4P_MUNIC
					AND G5S.%notDel%
			WHERE G9I_FILIAL = %xFilial:G9I% 
				AND G9I_CODIGO BETWEEN %Exp:MV_PAR01% AND %Exp:MV_PAR02%
				AND G9I_CLIENT BETWEEN %Exp:MV_PAR03% AND %Exp:MV_PAR05%
				AND G9I_LOJA   BETWEEN %Exp:MV_PAR04% AND %Exp:MV_PAR06%
				AND G9I.%notDel% 
			GROUP BY G9I_FILIAL,
					 G9I_CODIGO,
					 A1_NOME,
					 G4P_ENDER,
					 G4P_COMPL,
					 G4P_BAIRRO,
					 G5S_CIDADE,
					 G4P_UF,
					 G4P_CEP,
					 G4P_AC			 
			ORDER BY G9I_FILIAL,
					 G9I_CODIGO
	EndSql

Return


/*/{Protheus.doc} TR03Soli
Função para buscar o solicitante das faturas com quebra por solicitante do protocolo informado
@author anderson.toledo
@since 27/11/2017
@version P12
@param cFilPro, Caracter, Filial do protocolo
@param cCodPro, Caracter, Código do protocolo
@type function
/*/
Static Function TR03Soli(cFilPro, cCodPro)

Local cQryAlias 	:= GetNextAlias()
Local cSolic		:= ""

	BeginSql Alias cQryAlias
		SELECT	U5_CONTAT
			FROM %Table:G9I% G9I
			INNER JOIN %Table:G9J% G9J
				ON G9J_FILIAL = G9I_FILIAL
					AND G9J_CODIGO = G9I_CODIGO
					AND G9J.%notDel%
			INNER JOIN %Table:G84% G84
				ON G84_FILIAL = G9J_FILFAT
					AND G84_PREFIX = G9J_PREFIX
					AND G84_NUMFAT = G9J_FATURA
					AND G84.%notDel%
			INNER JOIN %Table:G86% G86
				ON G86_FILIAL = G84_FILIAL
					AND G86_PREFIX = G84_PREFIX
					AND G86_NUMFAT = G84_NUMFAT
					AND G86_TPAGRU = '2'
					AND G86.%notDel%
			INNER JOIN %Table:G85% G85
				ON G85_FILIAL = G84_FILIAL
					AND G85_PREFIX = G84_PREFIX
					AND G85_NUMFAT = G84_NUMFAT
					AND G85_SOLIC <> ' '
					AND G85.%notDel%
			INNER JOIN %Table:SU5% SU5
				ON  U5_CODCONT = G85_SOLIC
					AND U5_CONTAT <> ' '
					AND SU5.%notDel%
			WHERE G9I_FILIAL = %Exp:cFilPro%
				AND G9I_CODIGO = %Exp:cCodPro%
				AND G9I.%notDel% 
			ORDER BY G9J_ITEM DESC
				
	EndSql
	
	If (cQryAlias)->(!Eof())
		cSolic := AllTrim((cQryAlias)->(U5_CONTAT))
	EndIf
	
	(cQryAlias)->(DbCloseArea())
				
Return cSolic

/*/{Protheus.doc} cExpFil
Retorna expressão para utilização na query de venda
@type function
@author osmar.junior
@since 27/04/2017
@version 1.0
@param cTabela, character, (Nome da tabela relacionada no Join)
@param cAliasTab, character, (Alias da tabela relacionada no Join, caso diferente do cTabela)
@param cTabBase, character, (Nome da tabela base do Join)
@return ${return}, ${return_description}
@example cExpFil('G4L','G4L1','G81')
@see (links_or_references)
/*/
Static Function cExpFil(cTabela,cAliasTab,cTabBase,cAliasTBas)
Local cCompE		:= FWModeAccess(cTabela,1)
Local cCompU		:= FWModeAccess(cTabela,2)
Local cCompF		:= FWModeAccess(cTabela,3)
Local nTam			:= FWSizeFilial()
Local cRet			:= '%%'

Default cAliasTab		:= cTabela
Default cAliasTBas	:= cTabBase

If cCompE=='C' //Empresa Compartilhada
	nTam -= Len(FWSM0Layout(,1))                                                                                                          
EndIf

If cCompU=='C' //Unidade Compartilhada
	nTam -= Len(FWSM0Layout(,2))
EndIf

If cCompF=='C' //Filial Compartilhada
	nTam -= Len(FWSM0Layout(,3))
EndIf

If nTam > 0
	cRet := "%SUBSTRING("+cAliasTab+"."+PrefixoCpo(cTabela)+"_FILIAL,1,"+ALLTRIM(STR(nTam))+") = SUBSTRING("+cAliasTBas+"."+PrefixoCpo(cTabBase)+"_FILREF,1,"+ALLTRIM(STR(nTam))+") %"
EndIf

Return cRet
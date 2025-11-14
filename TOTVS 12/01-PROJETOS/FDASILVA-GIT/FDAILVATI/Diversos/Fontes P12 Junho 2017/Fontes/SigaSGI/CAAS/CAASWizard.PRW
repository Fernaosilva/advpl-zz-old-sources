#include "protheus.ch"
#INCLUDE "APWIZARD.CH"
#include "colors.ch" 


main function CAASWizard()
	PUBLIC oCASSWizard := CASSWizard():new()
	oCASSWizard:show()
return


class CASSWizard
	data foWizard
	data foContaPanel
	data foGetDados
	data faContasRef
	data fnContaPanel
	data foAjuda
	data fcAjuda
	data foIrPara
	data fnIrPara

	method new() CONSTRUCTOR
	method nextPanel( nParam1, nParam2 )
	method addContaRef( cContaRef, cDescricao, cAjuda )
	method addBemvindoPanel()
	method addConfigPanel()
	method addAlterarPanel()
	method addContasPanel()
	method addGravarPanel()
	method addExportarPanel()
	method addFinalPanel()
	method lerCVD()
	method gravaCVD() 
	method gravaCtaRef( nConta )
	method chkContasRef()
	method gotoPanel( nPanel )
	method geraExportacao()
	method exportar()
	method show()
	method validaConta()
	method nextConta()
	method backConta()
	method setContaPanel()
	method btnGravaConta()
	method dlgImportar()
	method validIrPara( nIrPara )
	
endclass

method new() class CASSWizard
	local n
	local aContas := CAASCTASREF()
	
	::fnIrPara := ::fnContaPanel := 1
	::faContasRef := {}
	
	for n := 1 to len( aContas )
		::addContaRef( aContas[ n,1 ], aContas[ n,2 ], aContas[ n,3 ] )
	next

	::faContasRef := ASort( ::faContasRef,,, { |x,y| x[1] < y[1] } )
	::lerCVD()

	::addBemvindoPanel()
//	::addConfigPanel()
//	::addAlterarPanel()
	::addContasPanel()
	::addGravarPanel()
	::addExportarPanel()
	::addFinalPanel()

return

method validaConta() class CASSWizard
	local lResult := .f.
	local cFindKey
	local oGetDados
	
	dbSelectArea( "CT1" )
	dbSetOrder( 1 )
	
	cFindKey := xFilial( "CT1" )
	cFindKey += &( ReadVar() )
	
	if ( lResult := dbSeek( cFindKey ) )
		::faContasRef[ ::fnContaPanel,5 ] := .t.  // ocorreu alteracao.
	
		if ( CT1_CLASSE == "1" )
			lResult := .f.
			MsgAlert( "Somente as contas analiticas poderão fazer parte da configuração" )
			::foGetDados:aCols[ ::foGetDados:nAt,2 ] := CriaVar( "CVD_CONTA" )
		else
			::foGetDados:aCols[ ::foGetDados:nAt,2 ] := CT1_DESC01
		endIf
		
	endIf
	
return lResult

method addContaRef( cContaRef, cDescricao, cAjuda ) class CASSWizard
	default cContaRef := "", cDescricao := "", cAjuda := ""
	
	aadd( ::faContasRef, { PadR( cContaRef, 30 ), cDescricao, {}, .f., .f., cAjuda } )

return len( ::faContasRef )

method lerCVD() class CASSWizard
	local nPos
	local cFindKey

	dbSelectArea( "CT1" )
	dbSetOrder( 1 )

	dbSelectArea( "CVD" )
	dbSetOrder( 1 )
	dbGoTop()
	
	while !eof()
	
		if ( CVD_ENTREF == "10" )
		
			if ( nPos := AScan( ::faContasRef, { |x| x[1] == CVD_CTAREF } ) ) == 0
				nPos := ::addContaRef( CVD_CTAREF, "Conta referencial desconhecida" )
			else
				::faContasRef[nPos,4] := .t.
			endIf
			
			cFindKey := xFilial( "CT1" )
			cFindKey += CVD_CONTA
			CT1->( dbSeek( cFindKey ) )
			
			aadd( ::faContasRef[nPos,3], { CVD_CONTA, CT1->CT1_DESC01, .f. } )
		endIf
		
		dbSkip()
	endDo
	
return

method addBemvindoPanel() class CASSWizard
	local	cCaption := "Instrucao"
	local cMessage	:= "Clique no botão avançar para passar para o próximo passo."
	local cTitle 	:= "CAAS - Plano de Contas Referenciais"
	local cText
	local bNext		:= { || AllwaysTrue(	::fnContaPanel := 1, ::setContaPanel() ) }
	local bFinish	:= { || .t. }

	cText := "Você está no CAAS, Consulting As A Software." + CRLF
	cText += "A partir de agora este assistente o auxiliará no cadastro dos dados" + CRLF
	cText += "para o CAAS - Gestão de Indicadores."	
	
	::foWizard := APWizard():New( cCaption, cMessage, cTitle, cText, bNext, bFinish )
return

method nextPanel( nParam1, nParam2 ) class CASSWizard
	
	do case
		case ::foWizard:nPanel == 1 // Bem-vindo

			if AScan( ::faContasRef, { |x| !x[4] } ) > 0 
			
				if AScan( ::faContasRef, { |x| x[4] } ) > 0
					::gotoPanel( 1 )
				endIf
		
			else
				::gotoPanel( 2 )
			endIf
			
		case ( ::foWizard:nPanel == 2 ) .or. ( ::foWizard:nPanel == 3 ) // configurar
		
			if ( nParam1 == 1 )
				::fnContaPanel := 1
				::setContaPanel()
				::gotoPanel( 3 )
			else
				::gotoPanel( 6 )
			endIf

	endcase
			
return .t.

method addConfigPanel() class CASSWizard
	local cCaption	:= "Configuração"
	local cMessage	:= "Configuração de contas referenciais - SPED"
	local oPanel
	local oRadio
	local nRadio	:= 1
	local bNext		:= { || ::nextPanel( nRadio ) }
	local bBack		:= { || .t. }
	local bFinish	:= { || .t. }
	local bExecute	:= { || .t. }

	::foWizard:NewPanel( cCaption, cMessage, bBack, bNext, bFinish, .t., bExecute )
	
	oPanel := ::foWizard:oMPanel[ ::foWizard:nTPanel ]
	
	cMessage := "Existe uma ou mais contas referenciais que não possui lançamentos de contas contábeis no SPED. A configuração é obrigatória. Deseja configurá-lo nesse momento?"

	@ 030,030 SAY cMessage FONT ::foWizard:oMFont SIZE 250,30 PIXEL OF oPanel
	@ 060,040 RADIO oRadio VAR nRadio PROMPT "Sim", "Não" SIZE 60,10 PIXEL OF oPanel	
	
return

method addAlterarPanel() class CASSWizard
	local cCaption	:= "Alteração"
	local cMessage	:= "Alteração de contas referenciais - SPED"
	local oPanel
	local oRadio
	local nRadio	:= 1
	local bNext		:= { || ::nextPanel( nRadio ) }
	local bBack		:= { || .t. }
	local bFinish	:= { || .t. }
	local bExecute	:= { || .t. }

	::foWizard:NewPanel( cCaption, cMessage, bBack, bNext, bFinish, .t., bExecute )
	
	oPanel := ::foWizard:oMPanel[ ::foWizard:nTPanel ]

	cMessage := "Deseja alterar as configurações no SPED?"

	@ 030,030 SAY cMessage FONT ::foWizard:oMFont SIZE 250,30 PIXEL OF oPanel	
	@ 050,040 RADIO oRadio VAR nRadio PROMPT "Sim", "Não" SIZE 60,10 PIXEL OF oPanel	
	
return

method gotoPanel( nPanel ) class CASSWizard

	default nPanel := ::foWizard:nPanel 
	
	if ( ::foWizard:nTPanel >= nPanel )
		::foWizard:setPanel( nPanel )
	endIf
	
return .t.

method addContasPanel() class CASSWizard
	local cCaption	:= ""
	local cMessage	:= ""
	local aHeader	:= {}
	local aCols		:= {}
	local oPanelBottom
	local oBtnImportar
	local oBtnGravar
	local oBtnIrInicio
	local oBtnIrFinal
	local bNext		:= { || ::nextConta() }
	local bBack		:= { || ::backConta() }
	local bFinish	:= { || .t. }
	local bExecute	:= { || .t. }
	
	dbSelectArea( "SX3" )
	dbSetOrder( 2 )
	dbSeek( "CVD_CONTA " )

	aadd( aHeader,{ "Conta",;
		TRIM(SX3->X3_CAMPO),;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		"oCASSWizard:validaConta()",;
		SX3->X3_USADO,;
		SX3->X3_TIPO,;
		SX3->X3_F3,;
		SX3->X3_CONTEXT,;
		SX3->X3_CBOX,;
		SX3->X3_RELACAO } )
	
	dbSeek( "CT1_DESC01 " )
	aadd( aHeader,{ "Descrição",;
		"CVD_DESCR",;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		"" ,;
		"ÇÇäÇÇÇ+ÇÇÇÇÇÇÇÇ",;
		SX3->X3_TIPO,;
		SX3->X3_F3,;
		"V",;
		SX3->X3_CBOX,;
		"",;
		".f." } )

	::foWizard:NewPanel( cCaption, cMessage, bBack, bNext, bFinish, .t., bExecute )
	::foContaPanel := ::foWizard:GetPanel( ::foWizard:ntPanel )

	aadd( aCols, { CriaVar( "CVD_CONTA" ), CriaVar( "CT1_DESC01" ), .f. } )

	@ 0,0 MSPANEL oPanelBottom SIZE 250,36 LOWERED OF ::foContaPanel
	oPanelBottom:Align := CONTROL_ALIGN_BOTTOM

	@ 0,0 GET ::foAjuda VAR ::fcAjuda MEMO SIZE 225,36 OF oPanelBottom PIXEL READONLY
	::foAjuda:nTop := 0
	::foAjuda:nLeft := 0
	::foAjuda:nWidth := 450
	::foAjuda:nHeight := oPanelBottom:nHeight

	@ 0,0 BUTTON oBtnImportar PROMPT "Importar..." SIZE 30,13 OF oPanelBottom PIXEL ACTION {|| ::dlgImportar() }
	oBtnImportar:nTop := 10
	oBtnImportar:nLeft := 453
	oBtnImportar:cToolTip := "Importa as contas contábeis a partir do plano de contas"

	@ 0,0 BUTTON oBtnGravar PROMPT "Gravar" SIZE 30,13 OF oPanelBottom PIXEL ACTION {|| ::btnGravaConta() }
	oBtnGravar:nTop := 10
	oBtnGravar:nLeft := 515
	oBtnGravar:cToolTip := "Grava os lançamentos para essa conta referencial"

	@ 0,0 BTNBMP oBtnIrInicio RESOURCE "top16x16" SIZE 18,20 OF oPanelBottom PIXEL
	oBtnIrInicio:nTop := 45
	oBtnIrInicio:nLeft := 453
	oBtnIrInicio:bAction := {|| ::validIrPara( 1 ) }
	oBtnIrInicio:cToolTip := "Ir para a primeira conta referencial"

	@ 0,0 MSGET ::foIrPara VAR ::fnIrPara PICTURE "999" SIZE 20,10 PIXEL OF oPanelBottom 
	::foIrPara:nTop := 43
	::foIrPara:nLeft := 495
	::foIrPara:bValid := { || ::validIrPara( ::fnIrPara ) }

	@ 0,0 BTNBMP oBtnIrFinal RESOURCE "bottom16x16" SIZE 20,20 OF oPanelBottom PIXEL
	oBtnIrFinal:nTop := 45
	oBtnIrFinal:nLeft := 555
	oBtnIrFinal:bAction := {|| ::validIrPara( len( ::faContasRef ) ) }
	oBtnIrFinal:cToolTip := "Ir para a ultima conta referencial"
	
	::foGetDados := MsNewGetDados():New(0,0,300,300,GD_INSERT+GD_DELETE+GD_UPDATE,"AllwaysTrue()","AllwaysTrue()",,,,,,,,::foContaPanel, aHeader, aCols )
	::foGetDados:nMax := 500
	::foGetDados:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	::foGetDados:aCols := aCols
		
return

method validIrPara( nIrPara ) class CASSWizard
	local cMsg := "Somente valores entre 1 e"

	if ( nIrPara < 1 ) .or. ( nIrPara > len( ::faContasRef ) )
		cMsg += " " + alltrim( str( len( ::faContasRef ) ) ) + " "
		cMsg += "serão considerados válidos."
		MsgAlert( cMsg, "Valor inválido" )
		return .f.
	endIf

	::faContasRef[ ::fnContaPanel,3 ] := ::foGetDados:aCols
	::fnContaPanel := nIrPara
	::gotoPanel()
	::setContaPanel()
	
return .t.

method nextConta() class CASSWizard

	if ( ::fnContaPanel < len( ::faContasRef ) )
		::faContasRef[ ::fnContaPanel,3 ] := ::foGetDados:aCols
		::fnContaPanel++
		::gotoPanel()
		::setContaPanel()
		return .f.
	endIf
	
return .t.

method backConta() class CASSWizard

	if ( ::fnContaPanel > 1 )
		::faContasRef[ ::fnContaPanel,3 ] := ::foGetDados:aCols
		::fnContaPanel--
		::gotoPanel()
		::setContaPanel()
		return .f.
	endIf
	
return .t.

method setContaPanel() class CASSWizard
	local cCaption
	local cMessage
	local cPicture := "9-99-99-99-99-99-99-99-99-99"
	local aCols		:= {}

	cCaption := ::faContasRef[ ::fnContaPanel,2 ]

	cMessage := alltrim( ::faContasRef[ ::fnContaPanel,1 ] )
	cMessage := transform( val( cMessage ), left( cPicture, ( len( cMessage )/2 ) + len( cMessage ) ) )
	cMessage := strTran( cMessage, "-", "." )
	cMessage += "   (" + alltrim( str( ::fnContaPanel ) ) + "/" + alltrim( str( len( ::faContasRef ) ) ) + ")"
	
	::foWizard:acHeader[2,1] := cCaption
	::foWizard:acHeader[2,2] := cMessage

//	::foWizard:setPanel(2)

	::fcAjuda := ::faContasRef[ ::fnContaPanel,6 ]
	::foAjuda:setText( ::faContasRef[ ::fnContaPanel,6 ] )
	::foAjuda:refresh()
	
	::fnIrPara := ::fnContaPanel
	
	if len( ::faContasRef[ ::fnContaPanel,3 ] ) == 0
		aadd( aCols, { CriaVar( "CVD_CONTA" ), CriaVar( "CT1_DESC01" ), .f. } )
	else
		aCols := ::faContasRef[ ::fnContaPanel,3 ]
	endIf

	::foGetDados:aCols := aCols
	::foGetDados:refresh()	

return

method addGravarPanel() class CASSWizard
	local cCaption	:= "Atualizar"
	local cMessage	:= "Grava atualizações de contas referenciais - SPED"
	local oPanel
	local oRadio
	local nRadio	:= 1
	local bNext		:= { || if( nRadio == 1, ::gravaCVD(), .t. ) }
	local bBack		:= { || .t. }
	local bFinish	:= { || .t. }
	local bExecute	:= { || .t. }

	::foWizard:NewPanel( cCaption, cMessage, bBack, bNext, bFinish, .t., bExecute )
	
	oPanel := ::foWizard:oMPanel[ ::foWizard:nTPanel ]

	cMessage := "Deseja gravar as alterações?"

	@ 030,030 SAY cMessage FONT ::foWizard:oMFont SIZE 250,30 PIXEL OF oPanel
	@ 060,040 RADIO oRadio VAR nRadio PROMPT "Sim", "Não" SIZE 60,10 PIXEL OF oPanel	

return

method btnGravaConta() class CASSWizard
	local n := 1
	
	::faContasRef[ ::fnContaPanel,3 ] := ::foGetDados:aCols
	::gravaCtaRef( ::fnContaPanel )
	
	while n <= len( ::faContasRef[ ::fnContaPanel,3 ] )

		if ::faContasRef[ ::fnContaPanel,3,n,len(::faContasRef[ ::fnContaPanel,3,n ] ) ]
			ADel( ::faContasRef[ ::fnContaPanel,3 ], n )
			ASize( ::faContasRef[ ::fnContaPanel,3 ], len( ::faContasRef[ ::fnContaPanel,3 ] ) -1 )
		else
			n++
		endIf
		
	endDo
	
	if len( ::faContasRef[ ::fnContaPanel,3 ] ) == 0
		aadd( ::faContasRef[ ::fnContaPanel,3 ], { CriaVar( "CVD_CONTA" ), CriaVar( "CT1_DESC01" ), .f. } )
	endIf
	
	MsgAlert( "Conta referencial " + alltrim( ::faContasRef[ ::fnContaPanel,1 ] ) + " gravada com sucesso !", "Gravar" )
	
return

method gravaCVD() class CASSWizard
	local n

	for n := 1 to len( ::faContasRef )
		::gravaCtaRef( n )
	next

return .t.	
	
method gravaCtaRef( nConta ) class CASSWizard
	local n
	local cFindKey
	local lFound
	local aCols
	
	dbSelectArea("CVD")
	dbSetOrder(1)
	
	aCols := ::faContasRef[ nConta,3 ]

	for n := 1 to len( aCols )
	
		if !empty( aCols[ n,1 ] )
			cFindKey := xFilial( "CVD" )
			cFindKey += aCols[ n,1 ]
			cFindKey += "10"
			cFindKey += ::faContasRef[ nConta,1 ]
			
			lFound := dbSeek( cFindKey )

			if ( aCols[ n,len( aCols[ n ] ) ] .and. ( lFound ) )

				if RecLock( "CVD", .f. )
					dbDelete()
					MsUnlock()
				endIf
				
			else
				
				if RecLock( "CVD", !lFound )
					CVD->CVD_FILIAL := xFilial("CVD")
					CVD->CVD_CONTA	 := aCols[ n,1 ]
					CVD->CVD_ENTREF := "10"
					CVD->CVD_CTAREF := ::faContasRef[ nConta,1 ]
					MsUnlock()							
				endIf
						
			endIf
			
		endIf
		
	next
	
return .t.

method addExportarPanel() class CASSWizard
	local cCaption	:= "Exportação"
	local cMessage	:= "Exportação de contas referenciais - SPED"
	local oPanel
	local oRadio
	local nRadio	:= 1
	local bNext		:= { || if( nRadio == 1, ::exportar(), .t. ) }
	local bBack		:= { || .f. }
	local bFinish	:= { || .t. }
	local bExecute	:= { || .t. }

	::foWizard:NewPanel( cCaption, cMessage, bBack, bNext, bFinish, .t., bExecute )
	
	oPanel := ::foWizard:oMPanel[ ::foWizard:nTPanel ]
	
	cMessage := "Deseja exportar os dados agora?"

	@ 030,030 SAY cMessage FONT ::foWizard:oMFont SIZE 250,30 PIXEL OF oPanel
	@ 060,040 RADIO oRadio VAR nRadio PROMPT "Sim", "Não" SIZE 60,10 PIXEL OF oPanel	
	
return

method exportar() class CASSWizard
	CAASCTB()
return .t.

method addFinalPanel() class CASSWizard
	local cCaption	:= "Finalização"
	local cMessage	:= "Operacao realizada com sucesso"
	local bNext		:= { || .t. }
	local bBack		:= { || .t. }
	local bFinish	:= { || .t. }
	local bExecute	:= { || .t. }

	::foWizard:NewPanel( cCaption, cMessage, bBack, bNext, bFinish, .t., bExecute )

return

method dlgImportar() class CASSWizard
	local oDlg
	local oGroup
	local oContaDe
	local oContaAte
	local cChave
	local cIndice
	local cCondicao
	local nIndice
	local nBtnResult := 0

	PRIVATE cContaDe := CriaVar( "CT1_CONTA" )
	PRIVATE cContaAte := CriaVar( "CT1_CONTA" )

	DEFINE MSDIALOG oDlg TITLE "Importacao do plano de contas" From 0,0 To 185,305 OF oMainWnd PIXEL
	
	@  5,5 GROUP oGroup TO 70,150 LABEL "Plano de Contas:" PIXEL OF oDlg
	@ 20,15 SAY "A partir de:" SIZE 93,10 PIXEL OF oDlg
	@ 18,65 MSGET oContaDe VAR cContaDe F3 "CT1" SIZE 80,10 PIXEL OF oDlg VALID { || ExistCpo( "CT1" ) }
	@ 35,15 SAY "Até:" SIZE 93,10 PIXEL OF oDlg
	@ 33,65 MSGET oContaAte VAR cContaAte F3 "CT1" SIZE 80,10 PIXEL OF oDlg VALID { || ExistCpo( "CT1" ) }
	
	DEFINE SBUTTON FROM 75,95 TYPE 1 ENABLE OF oDlg PIXEL ACTION ( nBtnResult := 1, oDlg:end() )
	DEFINE SBUTTON FROM 75,125 TYPE 2 ENABLE OF oDlg PIXEL ACTION ( nBtnResult := 2, oDlg:end() )
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	if ( nBtnResult == 1 )
	
		dbSelectArea( "CT1" )
		
		cChave := IndexKey()
		cIndice := CriaTrab( nil,.f. )
		cCondicao := "CT1_FILIAL == '" + xFilial("CT1") + "' .AND. "
		cCondicao += "( CT1_CONTA >= '" + cContaDe + "' .AND. CT1_CONTA <= '" + cContaAte + "' )" 

		IndRegua( "CT1", cIndice, cChave,, cCondicao, 'Aguarde...Adicionando contas contábeis', .f. )
		nIndice := RetIndex("CT1")
	
#IFNDEF TOP
		dbSetIndex( cIndice + OrdBagExt() )
#ENDIF

		dbSetOrder( nIndice +1 )
		dbGoTop()
	
		while !Eof()
		::foGetDados:aCols

			if AScan( ::foGetDados:aCols, { |x| x[1] == CT1->CT1_CONTA } ) == 0
			
				if len( ::foGetDados:aCols ) == 1
				
					if empty( ::foGetDados:aCols[ 1,1 ] )
						::foGetDados:aCols := {}
					endIf
					
				endIf
				
				aadd( ::foGetDados:aCols, { CT1->CT1_CONTA, CT1->CT1_DESC01, .f. } )
			endIf
			
			dbSkip()
		end
		
		dbCloseArea()
		fErase( cIndice + OrdBagExt() )
		dbSelectArea( "CT1" )
		::foGetDados:refresh()
	endIf

return

method show() class CASSWizard
	::foWizard:Activate( .T./*<.lCenter.>*/,;
						 {||.T.}/*<bValid>*/, ;
						 {||.t.}/*<bInit>*/, ;
						 {||.T.}/*<bWhen>*/)
	
return



function CAASCTASREF()
	local aContas := {}
	
	aadd( aContas,	{ "10101        ",;
		"DISPONIBILIDADES",;
		"" } )
	aadd( aContas, { "10103        ",;
		"ESTOQUES",;
		"Contas que registram o valor do saldo das contas dos estoques de matérias-primas, materiais secundários, produtos em elaboração, produtos acabados e mercadorias para revenda, na data da apuração dos resultados. Observar, quanto aos estoques, as orientações contidas na Instrução Normativa SRF no 51, de 1978, e no PN CST no 6, de 1979.", "" } )
	aadd( aContas, { "10105        ",;
		"CRÉDITOS",;
		"" } )
	aadd( aContas, { "10107        ",;
		"DESPESAS DO EXERCICIO SEGUINTE",;
		"" } )
	aadd( aContas, { "10109        ",;
		"CONTAS RETIFICADORAS",;
		"Contas que registram parcelas a serem subtraídas do circulante, correspondentes a valores que retificam este grupo, tais como: duplicatas descontadas, provisões para créditos de liquidação duvidosa, provisões para ajuste do estoque ao valor de mercado , quando este for inferior, contas redutoras dos créditos e provisões para ajuste ao valor provável de realização.", "" } )
	aadd( aContas, { "10401        ",;
		"CRÉDITOS",;
		"" } )
	aadd( aContas, { "10701        ",;
		"INVESTIMENTOS",;
		"" } )
	aadd( aContas, { "10704        ",;
		"IMOBILIZADO",;
		"" } )
	aadd( aContas, { "10707        ",;
		"DIFERIDO",;
		"" } )
	aadd( aContas, { "10710        ",;
		"INTANGÍVEL",;
		"" } )
	aadd( aContas, { "201010100    ",;
		"FORNECEDORES",;
		"Contas que registram o valor pagar correspondentes à compra de matérias-primas, bens, insumos e mercadorias.Informar, também, o valor correspondente a adiantamentos de clientes." } )
	aadd( aContas, { "201010200    ",;
		"FINANCIAMENTO A CURTO PRAZO",;
		"Contas que registram os credores por financiamentos e financiamentos bancários a curto prazo, encargos financeiros a transcorrer e juros a pagar de empréstimos e financiamentos." + CRLF + "Atenção: as obrigações resultantes de financiamentos obtidos com pessoas físicas ou outras empresas que não sejam instituições financeiras devem ser informadas nesta linha." } )
	aadd( aContas, { "201010300    ",;
		"IMPOSTOS, TAXAS E CONTRIBUIÇÕES A RECOLHER",;
		"Contas que registram as obrigações da pessoa jurídica relativas a impostos, taxas e contribuições." + CRLF + ;
		"Atenção: Incluir, nesta linha, o valor do FGTS, do PIS, da COFINS e das Contribuições Previdenciárias a recolher e o valor correspondente à provisão para a contribuição social sobre o lucro líquido e para o imposto de renda." } )
	aadd( aContas, { "201010400    ",;
		"FGTS A RECOLHER",;
		"Contas que registram o valor do FGTS a recolher." } )
	aadd( aContas, { "201010500    ",;
		"PIS E CONFINS A RECOLHER",;
		"Contas que registram o valor do PIS e da COFINS a recolher." } )
	aadd( aContas, { "201010600    ",;
		"CONTRIBUIÇÕES PREVIDENCIÁRIAS A RECOLHER",;
		"Contas que registram  o valor das Contribuições Previdenciárias a recolher." } )
	aadd( aContas, { "201010700    ",;
		"SALARIOS A PAGAR",;
		"Contas que registram o valor correspondente aos salários, ordenados, horas extras, adicionais e prêmios a serem pagos no exercício subseqüente." } )
	aadd( aContas, { "201010800    ",;
		"DIVIDENDOS PROPOSTOS OU LUCROS CREDITADOS",;
		"Contas correspondentes aos dividendos aprovados pela Assembléia, creditados aos acionistas ou propostos pela administração da pessoa jurídica na data do balanço, como parte da destinação proposta para os lucros." } )
	aadd( aContas, { "201010900    ",;
		"PROVISÃO PARA A SOCIAL SOBRE O LUCRO LÍQUIDO",;
		"Conta correspondente à provisão para a contribuição social sobre o lucro líquido a pagar." } )
	aadd( aContas, { "201011000    ",;
		"PROVISÃO PARA O IMPOSTO DE RENDA",;
		"Conta correspondente à pagar da provisão para o imposto de renda a pagar." } )
	aadd( aContas, { "201011100    ",;
		"DÉBITOS FISCAIS CSLL - DIFERENÇAS TEMPORÁRIAS",;
		"As companhias abertas, obrigatoriamente, deverão informar, nestas contas, o valor dos débitos fiscais com realização no exercício seguinte e das diferenças temporárias, relativos à CSLL, conforme Deliberação CVM no 273, de 20 de agosto de 1998." } )
	aadd( aContas, { "201011200    ",;
		"DÉBITOS FISCAIS IRPJ - DIFERENÇAS TEMPORÁRIAS",;
		"As companhias abertas, obrigatoriamente, deverão informar, nestas contas, o valor dos débitos fiscais com realização no exercício seguinte e das diferenças temporárias, relativos ao IRPJ, conforme Deliberação CVM no 273, de 1998." } )
	aadd( aContas, { "201011300    ",;
		"OUTRAS CONTAS",;
		"Contas que registram comissões a pagar ou provisionadas, de retenções contratuais, de arrendamento mercantil a pagar, de obrigações decorrentes do fornecimento ou utilização de serviços  (energia elétrica, água, telefone, propaganda, honorários profissionais de terceiros, aluguéis) e outras contas não citadas nas linhas anteriores." + CRLF + ;
		"Atenção: também são incluídas, nesta linha, as provisões para registro de obrigações, tais como as provisões para: férias, gratificações a empregados (inclusive encargos sociais a pagar e FGTS a recolher sobre tais provisões), e outras de natureza semelhante, ainda que não dedutíveis." } )
	aadd( aContas, { "201011400    ",;
		"(-} ) CONTAS RETIFICADORAS",;
		"Contas correspondentes às contas retificadoras do passivo circulante." } )
	aadd( aContas, { "203010100    ",;
		"FORNECEDORES",;
		"Contas que registram valores a pagar relativos à compra de matérias-primas, bens, insumos e mercadorias e o valor correspondente a adiantamentos de clientes, com prazo de pagamento posterior ao exercício seguinte à data do balanço." } )
	aadd( aContas, { "3010101      ",;
		"RECEITA LIQUIDA",;
		"" } )
	aadd( aContas, { "3010103      ",;
		"CUSTO DOS BENS E SERVIÇOS VENDIDOS",;
		"" } )
	aadd( aContas, { "3010103010100",;
		"ESTOQUES NO INICIO DO PERÍODO DA APURAÇÃO",;
		"Contas que registram os estoques de insumos, de produtos em elaboração e de produtos acabados existentes no início do período de apuração." } )
	aadd( aContas, { "3010103010200",;
		"COMPRAS DE INSUMOS À VISTA",;
		"Contas que registram as aquisições à vista, durante o período de apuração, de matéria-prima, material secundário e material de embalagem, no mercado interno e externo, para utilização no processo produtivo, os valores referentes aos custos com transporte e seguro até o estabelecimento do contribuinte, os tributos não recuperáveis devidos na importação e o custo relativo ao desembaraço aduaneiro." } )
	aadd( aContas, { "3010103010300",;
		"COMPRAS DE INSUMOS A PRAZO",;
		"Contas que registram as aquisições a prazo, durante o período de apuração, de matéria-prima, material secundário e material de embalagem, no mercado interno e externo, para utilização no processo produtivo, os valores referentes aos custos com transporte e seguro até o estabelecimento do contribuinte, os tributos não recuperáveis devidos na importação e o custo relativo ao desembaraço aduaneiro." } )
	aadd( aContas, { "3010103010400",;
		"REMUNERAÇÃO A DIRIGENTES DE INDÚSTRIA",;
		"Contas que registram:" + CRLF + ;
		"a) a remuneração mensal e fixa dos dirigentes diretamente ligados à produção, pelo valor total do custo incorrido no período de apuração, exceto os encargos sociais (Previdência Social e FGTS) que são informados em conta distinta;" + CRLF + ;
		"b) o valor relativo aos custos incorridos com salários indiretos concedidos pela empresa a administradores, diretores, gerentes e seus assessores, se ligados diretamente à produção (PN Cosit no 11, de 30 de setembro de 1992)." + CRLF + ;
		"Atenção: devem ser incluídas as contas nesta linha o valor das gratificações dos dirigentes ligados à produção, inclusive o 13o salário." } )
	aadd( aContas, { "3010103010500",;
		"CUSTO DO PESSOAL APLICADO NA PRODUÇÃO",;
		"Contas que representem do custo com ordenados, salários e outros custos com empregados ligados à produção da empresa, tais como: seguro de vida, contribuições ao plano PAIT, custos com programa de  previdência privada, contribuições para os Fundos de Aposentadoria Programada Individual (Fapi), e outras de caráter remuneratório.Inclusive os custos com supervisão direta, manutenção e guarda das instalações, decorrentes de vínculo empregatício com a pessoa jurídica." } )
	aadd( aContas, { "3010103010600",;
		"ENCARGOS SOCIAIS - PREVIDÊNCIA SOCIAL",;
		"Contas que registram as contribuições para a Previdência Social (inclusive dos dirigentes de indústria - PN CST no 35, de 31 de agosto de 1981), relativas ao pessoal ligado diretamente à produção." } )
	aadd( aContas, { "3010103010700",;
		"ENCARGOS SOCIAIS - FGTS",;
		"Contas que registram as contribuições para o FGTS (inclusive dos dirigentes de indústria - PN CST no 35, de 31 de agosto de 1981), relativas ao pessoal ligado diretamente à produção." } )
	aadd( aContas, { "3010103010800",;
		"ENCARGOS SOCIAIS - OUTROS",;
		"Contas que registram encargos sociais, relativos ao pessoal ligado diretamente à produção, não classificados nas contas 3.01.01.03.01.06.00 ou 3.01.01.03.01.07.00" } )
	aadd( aContas, { "3010103010900",;
		"ALIMENTAÇÃO DO TRABALHADOR",;
		"Contas que registram os custos com alimentação do pessoal ligado diretamente à produção, realizados durante o período de apuração, ainda que a pessoa jurídica não tenha Programa de Alimentação do Trabalhador aprovado pelo Ministério do Trabalho." } )
	aadd( aContas, { "3010103011000",;
		"MANUTENÇÃO E REPARO DE BENS APLICADOS NA PRODUÇÃO",;
		"Contas que representam somente os custos realizados com reparos que não implicaram aumento superior a um ano da vida útil prevista no ato da aquisição do bem." } )
	aadd( aContas, { "3010103011100",;
		"ARRENDAMENTO MERCANTIL",;
		"Contas que representam o valor do custo incorrido a título de contraprestação de arrendamento mercantil de bens alocados na produção, segundo contratos celebrados com observância da Lei nº 6.099, de 12 de setembro de 1974, com as alterações da Lei nº 7.132, de 26 de outubro de 1983. Os custos com aluguel de outros bens alocados à produção, mediante contrato diferente do de arrendamento mercantil, devem ser indicados em 'Outros Custos'. Os valores referentes a bens que não sejam intrinsecamente relacionados com a produção devem ser informados na conta 3.01.01.07.01.15.00" } )
	aadd( aContas, { "3010103011200",;
		"ENCARGOS DE DEPRECIAÇÃO, AMORTIZAÇÃO E EXAUSTÃO",;
		"Contas que registram os encargos a esses títulos com bens aplicados diretamente na produção. Os encargos que não forem decorrentes de bens intrinsecamente relacionados com a produção devem ser informados na conta 3.01.01.07.01.20.00" } )
	aadd( aContas, { "3010103011300",;
		"CONSTITUIÇÃO DE PROVISÕES",;
		"Contas que registram os encargos com a constituição de provisões que devam ser imputados aos custos de produção da empresa no período de apuração." } )
	aadd( aContas, { "3010103011400",;
		"SERVIÇOS PRESTADOS POR PESSOA FÍSICA SEM VÍNCULO EMPREGATÍCIO",;
		"Contas que registram, salvo se houver conta mais específica neste plano referencial, os custos correspondentes aos serviços prestados à pessoa jurídica por pessoa física sem vínculo empregatício, relacionados com a atividade industrial da pessoa jurídica ." } )
	aadd( aContas, { "3010103011500",;
		"SERVIÇOS PRESTADOS POR PESSOA JURÍDICA",;
		"Contas que registram, salvo se houver conta mais específica neste plano referencial, os custos correspondentes aos serviços prestados por pessoa jurídica, relacionados com atividade industrial da pessoa jurídica declarante." } )
	aadd( aContas, { "3010103011600",;
		"ROYALTIES E ASSISTÊNCIA TÉCNICA - PAÍS",;
		"Contas que registram  as importâncias pagas a beneficiário pessoa física ou jurídica, residente ou domiciliado no Brasil, a título de royalties e assistência técnica, científica ou assemelhada, que estejam relacionadas com a atividade industrial." } )
	aadd( aContas, { "3010103011700",;
		"ROYALTIES E ASSISTÊNCIA TÉCNICA - EXTERIOR",;
		"Contas que registram as importâncias pagas a beneficiário pessoa física ou jurídica, residente ou domiciliado no exterior, a título de royalties e assistência técnica, científica ou assemelhada, que estejam relacionadas com a atividade industrial." } )
	aadd( aContas, { "3010103011800",;
		"OUTROS CUSTOS",;
		"Contas que representam os demais custos da empresa no processo de produção, para os quais não haja linha maIs específica ou cujas classificações contábeis não se adaptem à nomenclatura específica, tais como: custo referente ao valor de bens de consumo eventual; as quebras ou perdas de estoque, e as ocorridas na fabricação, no transporte e manuseio." } )
	aadd( aContas, { "3010103011900",;
		"(-} ) ESTOQUES NO FINAL DO PERÍODO DE APURAÇÃO",;
		"Contas que representam o valor total dos estoques existentes no final do período de apuração, conforme a seguir:" + CRLF +;
		"a) os estoques relativos aos insumos devem ser avaliados com exclusão dos impostos e contribuições recuperáveis, observadas as disposições da legislação pertinente;" + CRLF + ;
		"b) os estoques de produtos em elaboração devem ser avaliados com exclusão dos impostos e contribuições recuperáveis. O contribuinte que mantiver sistema de contabilidade de custo integrado e coordenado com o restante da escrituração pode utilizar os custos nele apurados para avaliação dos estoques de produtos em fabricação. Em caso negativo, tais estoques devem ser avaliados segundo o disposto no art. 296 do Decreto no 3.000, de 1999, hipótese em que o valor de uma unidade em fabricação é avaliada:" + CRLF +;
		"b.1) pela soma dos produtos obtidos mediante a multiplicação da quantidade de cada matéria-prima agregada por uma vez e meia o maior custo dessa matéria - prima no período de apuração; ou" + CRLF + ;
		"b.2) em 80% (oitenta por cento) do valor do produto acabado que tiver sido avaliado em 70% (setenta por cento) do maior preço de venda, sem exclusão do ICMS, no período de apuração. Os critérios de avaliação acima referidos devem ser observados na escrituração da empresa." + CRLF +;
		"c) os estoques de produtos acabados de fabricação própria devem ser inventariados no último dia do período de apuração. Se a empresa mantiver sistema de contabilidade de custo integrado e	coordenado com o restante da escrituração pode utilizar os custos nele apurados para avaliação dos estoques de produtos acabados. Caso contrário, deverá observar, na contabilidade, a avaliação desses estoques tomando por base 70% (setenta por cento) do maior preço de venda do produto durante o período de apuração, sem exclusão do ICMS." } )
	aadd( aContas, { "3010103030100",;
		"ESTOQUES NO INICIO DO PERÍODO DA APURAÇÃO",;
		"Contas que registram os estoques de mercadorias para revenda existentes no início do período de apuração." } )
	aadd( aContas, { "3010103030200",;
		"COMPRAS DE MERCADORIAS À VISTA",;
		"Contas que representam:" + CRLF +;
		"a) o valor das mercadorias adquiridas à vista, no período de apuração, e destinadas à revenda;" + CRLF +;
		"b) valor das mercadorias para revenda importadas do exterior pela própria pessoa jurídica. Quando for o caso, devem ser adicionados ao valor das compras de mercadorias os custos com transporte e seguro dessas mercadorias até o estabelecimento do contribuinte, os tributos não recuperáveis devidos na importação e o custo relativo ao desembaraço aduaneiro." + CRLF + ;
		"Atenção: não devem ser informados os valores relativos a transferências de mercadorias entre matriz e filiais e entre filiais." } )
	aadd( aContas, { "3010103030300",;
		"COMPRAS DE MERCADORIAS A PRAZO",;
		"Contas que representam:" + CRLF +;
		"a) o valor das mercadorias adquiridas a prazo, no período de apuração, e destinadas à revenda;" + CRLF +;
		"b) valor das mercadorias para revenda importadas do exterior pela própria pessoa jurídica. Quando for o caso, devem ser adicionados ao valor das compras de mercadorias os custos com transporte e seguro dessas mercadorias até o estabelecimento do contribuinte, os tributos não recuperáveis devidos na importação e o custo relativo ao desembaraço aduaneiro." + CRLF +;
		"Atenção: não devem ser informados os valores relativos a transferências de mercadorias entre matriz e filiais e entre filiais." } )
	aadd( aContas, { "3010103030400",;
		"(-} ESTOQUES NO FINAL DO PERÍODO DE APURAÇÃO",;
		"Contas que registram dos estoques de mercadorias para revenda existentes na data de encerramento do período de apuração." } )
	aadd( aContas, { "3010103050100",;
		"SALDO INICIAL DE SERVIÇOS EM ANDAMENTO",;
		"Contas que registram os serviços não acabados constante do balanço correspondente ao período de apuração imediatamente anterior." } )
	aadd( aContas, { "3010103050200",;
		"MATERIAL APLICADO NA PRODUÇÃO DOS SERVIÇOS",;
		"Contas correspondentes aos materiais aplicados diretamente na produção dos serviços durante o período de apuração." } )
	aadd( aContas, { "3010103050300",;
		"REMUNERAÇÃO DE DIRIGENTES DE PRODUÇÃO DOS SERVIÇOS",;
		"Contas que registram:" + CRLF +;
		"a) a remuneração mensal e fixa dos dirigentes diretamente ligados à produção dos serviços pelo valor total do custo incorrido no período de apuração, exceto os encargos sociais (Previdência Social e FGTS) que são informados em conta distinta;" + CRLF +;
		"b) o valor relativo aos custos incorridos com salários indiretos concedidos pela empresa a administradores, diretores, gerentes e seus assessores, se ligados diretamente à produção (PN Cosit no 11, de 30 de setembro de 1992)." + CRLF +;
		"Atenção: devem ser incluídas as contas nesta linha o valor das gratificações dos dirigentes ligados à produção, inclusive o 13o salário." } )
	aadd( aContas, { "3010103050400",;
		"CUSTO DO PESSOAL APLICADO NA PRODUÇÃO DOS SERVIÇOS",;
		"Contas que registram os custos com mão-de-obra com vínculo empregatício aplicada diretamente na produção dos serviços." } )
	aadd( aContas, { "3010103050500",;
		"SERVIÇOS PRESTADOS POR PESSOA FÍSICA SEM VÍNCULO EMPREGATÍCIO",;
		"Contas que registram, salvo se houver conta mais específica neste plano referencial, os custos correspondentes aos serviços prestados à pessoa jurídica por pessoa física sem vínculo empregatício, relacionados com a atividade de prestação de serviços da empresa." } )
	aadd( aContas, { "3010103050600",;
		"SERVIÇOS PRESTADOS POR PESSOA JURÍDICA",;
		"Contas que registram, salvo se houver conta mais específica neste plano referencial, os custos correspondentes aos serviços prestados por pessoa jurídica à pessoa jurídica declarante, relacionados com sua atividade de prestação de serviços." } )
	aadd( aContas, { "3010103050700",;
		"ENCARGOS SOCIAIS - PREVIDÊNCIA SOCIAL",;
		"Contas que registram as contribuições para a Previdência Social (inclusive dos dirigentes ligados à prestação dos serviços - PN CST no 35, de 31 de agosto de 1981), relativas ao pessoal ligado diretamente à produção dos serviços." } )
	aadd( aContas, { "3010103050800",;
		"ENCARGOS SOCIAIS - FGTS",;
		"Contas que registram as contribuições para o FGTS (inclusive dos dirigentes de empresa - PN CST no 35, de 31 de agosto de 1981), relativas ao pessoal ligado diretamente à produção dos serviços." } )
	aadd( aContas, { "3010103050900",;
		"ENCARGOS SOCIAIS - OUTROS",;
		"Contas que registram encargos sociais, relativos ao pessoal ligado diretamente à produção dos serviços, não classificados nas contas 3.01.01.03.05.07.00 ou 3.01.01.03.05.08.00" } )
	aadd( aContas, { "3010103051000",;
		"ALIMENTAÇÃO DO TRABALHADOR",;
		"Contas que registram os custos com alimentação do pessoal ligado diretamente à produção dos serviços, realizados durante o período de apuração, ainda que a pessoa jurídica não tenha Programa de Alimentação do Trabalhador aprovado pelo Ministério do Trabalho." } )
	aadd( aContas, { "3010103051100",;
		"ENCARGOS DE DEPRECIAÇÃO E AMORTIZAÇÃO",;
		"Contas que registram os encargos a esses títulos com bens aplicados diretamente na produção dos serviços. Os encargos que não forem decorrentes de bens intrinsecamente relacionados com a produção devem ser informados na conta 3.01.01.07.01.20.00." } )
	aadd( aContas, { "3010103051200",;
		"ARRENDAMENTO MERCANTIL",;
		"Contas que representam o valor do custo incorrido a título de contraprestação de arrendamento mercantil de bens alocados na produção dos serviços, segundo contratos celebrados com observância da Lei no 6.099, de 12 de setembro de 1974, com as alterações da Lei no 7.132, de 26 de outubro de 1983. Os custos com aluguel de outros bens alocados à produção, mediante contrato diferente do de arrendamento mercantil, devem ser indicados em 'Outros Custos'. Os valores referentes a bens que não sejam intrinsecamente relacionados com a produção devem ser informados na conta 3.01.01.07.01.15.00" } )
	aadd( aContas, { "3010103051300",;
		"CONSTITUIÇÃO DE PROVISÕES",;
		"Contas que registram os encargos com a constituição de provisões que devam ser imputados aos custos de produção da empresa no período de apuração." } )
	aadd( aContas, { "3010103051400",;
		"ROYALTIES E ASSISTÊNCIA TÉCNICA - PAÍS",;
		"Contas que registram  as importâncias pagas a beneficiário pessoa física ou jurídica, residente ou domiciliado no Brasil, a título de royalties e assistência técnica, científica ou assemelhada, que estejam relacionadas com a atividade de prestação de serviços." } )
	aadd( aContas, { "3010103051500",;
		"ROYALTIES E ASSISTÊNCIA TÉCNICA - EXTERIOR",;
		"Contas que registram as importâncias pagas a beneficiário pessoa física ou jurídica, residente ou domiciliado no exterior, a título de royalties e assistência técnica, científica ou assemelhada, que estejam relacionadas com a atividade de prestação de serviços." } )
	aadd( aContas, { "3010103051600",;
		"OUTROS CUSTOS",;
		"Contas que representam os demais custos da empresa no processo de produção dos serviços, para os quais não haja linha mais específica ou cujas classificações contábeis não se adaptem à nomenclatura específica, tais como:custo referente ao valor de bens de consumo eventual; as quebras ou perdas de estoque, e as ocorridas na fabricação, no transporte e manuseio." } )
	aadd( aContas, { "3010103051700",;
		"(-} ) SALDOS FINAL DE SERVIÇOS EM ANDAMENTO",;
		"Contas que representam os serviços não acabados e não faturados constante do balanço correspondente ao período de apuração." } )
	aadd( aContas, { "301010307    ",;
		"CUSTO DAS UNIDADES IMOBILIÁRIAS VENDIDAS",;
		"" } )
	aadd( aContas, { "3010103070100",;
		"CUSTO DAS UNIDADES IMOBILIÁRIAS VENDIDAS",;
		"Contas que registram, na empresa que tiver por objeto a compra de imóveis para venda ou que Promover empreendimento de desmembramento ou loteamento de terrenos, incorporação imobiliária ou construção de prédio destinado à venda, os valores dos custos correspondentes às unidades imobiliárias vendidas apropriados ao resultado do período de apuração. A recuperação de custos do próprio período é computada no montante a ser indicado nesta linha. Os custos recuperados correspondentes a períodos de apuração anteriores devem ser indicados na conta 3.01.01.01.01.05.00" } )
	aadd( aContas, { "301010309    ",;
		"AJUSTE DE ESTOQUES DECORRENTES DE ARBITRAMENTO",;
		"" } )
	aadd( aContas, { "3010105      ",;
		"OUTRAS RECEITAS OPERACIONAIS",;
		"" } )
	aadd( aContas, { "301010501    ",;
		"OUTRAS RECEITAS OPERACIONAIS",;
		"" } )
	aadd( aContas, { "3010105010100",;
		"VARIAÇÕES CAMBIAIS ATIVAS",;
		"Contas que registram os ganhos apurados em razão de variações ativas Decorrentes da atualização dos direitos de crédito e obrigações, calculados com base nas variações nas taxas de câmbio." + CRLF + ;
		"Atenção:" + CRLF + ;
		"1) As variações cambiais ativas decorrentes dos direitos de crédito e de obrigações, em função da taxa de câmbio, são consideradas como receita financeira, inclusive para fins de cálculo do lucro da exploração (Lei no 9.718, art. 9o c/c art. 17);" + CRLF +; 
		"2) Nas atividades de compra e venda, loteamento, incorporação e construção de imóveis, as variações cambiais ativas são reconhecidas como receita segundo as normas constantes da IN SRF no 84/79, de 20 de dezembro de 1979, da IN SRF no 23/83, de 25 de março de 1983, e da IN SRF no 67/88, de 21 de abril de 1988 (IN SRF no 25/99, de 25 de fevereiro de 1999)." } )
	aadd( aContas, { "3010105010200",;
		"GANHOS AUFERIDOS NO MERCADO DE RENDA VARIAVEL, EXCETO DAY-TRADE",;
		"Contas que registram:" + CRLF +;
		"a) o somatório dos ganhos auferidos, em cada mês do período de apuração, em operações realizadas nas bolsas de valores, de mercadorias, de futuros e assemelhadas, existentes no País;" + CRLF +;
		"b) os ganhos auferidos nas alienações, fora de bolsa, de ouro, ativo financeiro, e de participações societárias, exceto as alienações de participações societárias permanentes em sociedades coligadas e controladas e de participações societárias que permanecerem no ativo da pessoa jurídica até o término do ano-calendário seguinte ao de suas aquisições;" + CRLF +;
		"c) os rendimentos auferidos em operações de swap e no resgate de quota de fundo de investimento cujas carteiras sejam constituídas, no mínimo, por 67% (sessenta e sete por cento) de ações no mercado à vista de bolsa de valores ou entidade assemelhada (Lei no 9.532, de 1997, art. 28, alterado pela MP no 1.636, de 1998, art. 2o, e reedições).Considera-se ganho o resultado positivo auferido nas operações citadas acima, realizadas em cada mês, admitida a dedução dos custos e despesas incorridos, necessários à realização das operações." + CRLF +;
		"Atenção:" + CRLF +;
		"1) Os ganhos auferidos em operações day-trade devem ser informados em conta específica." + CRLF +;
		"2) O valor correspondente às perdas incorridas no mercado de renda variável, exceto day-trade, deve ser informado em conta específica. 3) São consideradas assemelhadas às bolsas de valores, de mercadorias e de futuros as entidades cujo objeto social seja  análogo ao das referidas bolsas e que funcionem sob a supervisão e fiscalização da Comissão de Valores Mobiliários (CVM)." } )
	aadd( aContas, { "3010105010300",;
		"GANHOS EM OPERAÇÕES DAY-TRADE",;
		"Contas que registram os ganhos diários auferidos, em cada mês do período de apuração, em operações day-trade. Considera-se ganho o resultado positivo auferido nas operações citadas acima, realizadas em cada mês, admitida a dedução dos custos e despesas incorridos, necessários à realização das operações.Não se caracteriza como day-trade o exercício da opção e a venda ou compra do ativo no mercado à vista, no mesmo dia.Também não se caracterizam como day-trade as operações iniciadas por intermédio de uma instituição e encerradas em outra, quando houver a liquidação física mediante movimentação de títulos ou valores mobiliários em custódia." + CRLF +;
		"Atenção: o valor correspondente às perdas incorridas nas operações day-trade deve ser informado em conta específica." } )
	aadd( aContas, { "3010105010400",;
		"RECEITAS DE JUROS SOBRE O CAPITAL PRÓPRIO",;
		"Contas que registram os juros recebidos, a título de remuneração do capital próprio, em conformidade com o art. 9o da Lei no 9.249, de 1995. O valor informado deve corresponder ao total dos juros recebidos antes do desconto do imposto de renda na fonte. O valor do imposto de renda retido na fonte, para as pessoas jurídicas tributadas pelo lucro real, é considerado antecipação do imposto devido no encerramento do período de apuração ou, ainda, pode ser compensado com aquele que for retido, pela beneficiária, por ocasião do pagamento ou crédito de juros a título de remuneração do capital próprio, ao seu titular ou aos seus sócios." } )
	aadd( aContas, { "3010105010500",;
		"OUTRAS RECEITAS FINANCEIRAS",;
		"Contas que registram receitas auferidas no período de apuração relativas a juros, descontos, lucro na operação de reporte, prêmio de resgate de títulos ou debêntures e rendimento nominal auferido em aplicações financeiras de renda fixa, não incluídas nas em outras contas deste  3.01.01.05.01.01.00 a 3.01.01.05.01.05.00 As receitas dessa natureza, derivadas de operações com títulos vencíveis após o encerramento do período de apuração, serão rateadas segundo o regime de competência." + CRLF +;
		"Atenção:" + CRLF +;
		"1) As variações monetárias ativas decorrentes da atualização dos direitos de crédito e das obrigações, em função de índices ou coeficientes aplicáveis por disposição legal ou contratual, devem ser informadas como receita financeira;" + CRLF +;
		"2) As variações cambiais ativas devem ser informadas na conta 3.01.01.05.01.01.00." } )
	aadd( aContas, { "3010105010600",;
		"GANHOS NA ALIENAÇÃO DE PARTICIPAÇÕES NÃO INTEGRANTE DO ATIVO PERMANENTE",;
		"Contas que registram os ganhos auferidos na alienação de ações, títulos ou quotas de capital não integrantes do ativo permanente, desde que não incluídos na conta 3.01.01.05.01.02.00." } )
	aadd( aContas, { "3010105010700",;
		"RESULTADOS POSITIVOS EM PARTICIPAÇÕES SOCIETÁRIAS",;
		"Contas que registram:" + CRLF +;
		"a) os lucros e dividendos derivados de investimentos avaliados pelo custo de aquisição;" + CRLF +;
		"b) os ganhos por ajustes no valor de investimentos relevantes avaliados pelo método da equivalência patrimonial, decorrentes de lucros apurados nas controladas e coligadas." + CRLF +;
		"Atenção: considera-se controlada a filial, a agência, a sucursal, a dependência ou o escritório de representação no exterior, sempre que os respectivos ativos e passivos não estejam incluídos na contabilidade da investidora, por força de normatização específica." + CRLF +;
		"c) as amortizações de deságios nas aquisições de investimentos avaliados pelo patrimônio líquido. O valor amortizado que for excluído do lucro líquido para determinação do lucro real deve ser controlado na Parte B do Livro de Apuração do Lucro Real até a alienação ou baixa da participação societária, quando, então, deve ser adicionado ao lucro líquido para determinação do lucro real no período de apuração em que for computado o ganho ou perda de capital havido.d) as bonificações recebidas;" + CRLF + ;
		"Atenção:" + CRLF +;
		"1) as bonificações recebidas, decorrentes da incorporação de lucros ou reservas não tributados na forma do art. 35 da Lei no 7.713, de 1988, ou apurados nos anos-calendário de 1994 ou 1995, são consideradas a custo zero, não afetando o valor do investimento nem o resultado do período de apuração (art. 3o da Lei no 8.849, de 1994, e art. 3o da Lei no 9.064, de 1995)." + CRLF + ;
		"2) o caso de investimento avaliado pelo custo de aquisição, as bonificações recebidas, decorrentes da incorporação de lucros ou reservas tributados na forma do art. 35 da Lei no 7.713, de 1988, e de lucros ou reservas apurados no ano-calendário de 1993 ou a partir do ano-calendário de 1996, são registradas tomando-se como custo o valor da parcela dos lucros ou reservas capitalizados." + CRLF +;
		"e) os lucros e dividendos de participações societárias avaliadas pelo custo de aquisição;Atenção:Os lucros ou dividendos recebidos em decorrência de participações societárias avaliadas pelo custo de aquisição adquiridas até 6 (seis) meses antes da data do recebimento devem ser registrados como diminuição do valor do custo, não sendo incluídos nesta conta." + CRLF +;
		"f) os resultados positivos decorrentes de participações societárias no exterior avaliadas pelo patrimônio líquido, os dividendos de participações avaliadas pelo custo de aquisição e os resultados de equivalência patrimonial relativos a filiais, sucursais ou agências da pessoa jurídica localizadas no exterior, em decorrência de operações realizadas naquelas filiais, sucursais ou agências.Os lucros auferidos no exterior serão adicionados ao lucro líquido, para efeito de determinação do lucro real, no período de apuração correspondente ao balanço levantado em 31 de dezembro do ano-calendário em que tiverem sido disponibilizados, observando-se o disposto nos arts. 394 e 395 do Decreto no 3.000, de 1999, e no art. 74 da Medida Provisória no 2.158-35, de 24 de agosto de 2001." } )
	aadd( aContas, { "3010105010800",;
		"RESULTADOS POSITIVOS EM SCP",;
		"Conta utilizada pelas pessoas jurídicas que forem sócias ostensivas de sociedades em conta de participação, para a registro: " + CRLF + ;
		"a) de lucros derivados de participação em SCP, avaliadas pelo custo de aquisição;" + CRLF +;
		"b) dos ganhos por ajustes no valor de participação em SCP, avaliadas pelo método da equivalência patrimonial." + CRLF +;
		"Atenção:os lucros recebidos de investimento em SCP, avaliado pelo custo de aquisição, ou a contrapartida do ajuste do investimento ao valor do patrimônio líquido da SCP, no caso de investimento avaliado por esse método, podem ser excluídos na determinação do lucro real dos sócios, pessoas jurídicas, das referidas sociedades (Decreto no 3.000, de 1999, art. 149)." } )
	aadd( aContas, { "3010105010900",;
		"RENDIMENTOS E GANHOS DE CAPITAL AUFERIDOS NO EXTERIOR",;
		"Contas que registram os rendimentos e ganhos de capital auferidos no exterior diretamente pela pessoa jurídica domiciliada no Brasil, pelos seus valores antes de descontado o tributo pago no país de origem. Esses valores podem, no caso de apuração trimestral do imposto, ser excluídos na apuração do lucro real do 1o ao 3o trimestres, devendo ser adicionados ao lucro líquido na apuração do lucro real referente ao 4o trimestre. Atenção:Os ganhos de capital referentes a alienações de bens e direitos do ativo permanente situados no exterior devem ser informados na conta 3.01.03.01.01.02.00." } )
	aadd( aContas, { "3010105011000",;
		"REVERSÃO DOS SLADOS DAS PROVISÕES OPERACIONAIS",;
		" Contas que registram a reversão de  saldos não utilizados das provisões constituídas no balanço do período de apuração imediatamente anterior para fins de apuração do lucro real (Lei no 9.430, de 1996, art. 14)." } )
	aadd( aContas, { "3010105011100",;
		"OUTRAS RECEITAS OPERACIONAIS",;
		"Contas que registram todas as demais receitas que, por definição legal, sejam consideradas operacionais, tais como:" + CRLF +;
		"a) aluguéis de bens por empresa que não tenha por objeto a locação de móveis e imóveis;" + CRLF +;
		"b) recuperações de despesas operacionais de períodos de apuração anteriores, tais como: prêmios de seguros, importâncias levantadas das contas vinculadas do FGTS, ressarcimento de desfalques, roubos e furtos, etc. As recuperações de custos e despesas no decurso do próprio período de apuração devem ser creditadas diretamente às contas de resultado em que foram debitadas;" + CRLF +;
		"c) os créditos presumidos do IPI para ressarcimento do valor da Contribuição ao PIS/Pasep e Cofins;" + CRLF +;
		"d) multas ou vantagens a título de indenização em virtude de rescisão contratual (Lei no 9.430, de 1996, art. 70, § 3o, II);e) o crédito presumido da contribuição para o PIS/Pasep e da Cofins concedido na forma do art. 3o da Lei no 10.147, de 2000." } )
	aadd( aContas, { "3010105011200",;
		"PRÊMIOS RECEBIDOS NA EMISSÃO DE DEBÊNTURES",;
		"Contas que registram, a partir de 01.01.2008, os prêmios recebidos na emissão de debêntures." } )
	aadd( aContas, { "3010105011300",;
		"DOAÇÃO E SUBVENÇÕES PARA INVESTIMENTOS",;
		"Contas que registram, a partir de 01.01.2008, as doações e subvenções para investimento." } )
	aadd( aContas, { "3010105011400",;
		"CONTRAPARTIDA DOS AJUSTES AO VALOR PRESENTE DO REALIZÁVEL A LONGO PRAZO",;
		"Contrapartida do ajuste ao valor presente das obrigações, encargos e riscos classificados no passivo exigível a longo prazo, ou decorrentes de efeitos relevantes (art. 183, inciso VIII, da Lei 6.404/76)" } )
	aadd( aContas, { "3010105011500",;
		"CONTRAPARTIDA DOS AJUSTES AO VALOR PRESENTE DO EXIGÍVEL A LONGO PRAZO",;
		"Contrapartida do ajuste ao valor presente das obrigações, encargos e riscos classificados no passivo exigível a longo prazo, ou decorrentes de efeitos relevantes (art. 184, inciso III, da Lei 6.404/76)" } )
	aadd( aContas, { "3010107      ",;
		"DESPESAS OPERACIONAIS",;
		"" } )
	aadd( aContas, { "301010701    ",;
		"DESPESAS OPERACIONAIS DAS ATIVIDADES EM GERAL",;
		"" } )
	aadd( aContas, { "3010107010100",;
		"REMUNERAÇÃO A DIRIGENTES E A CONSELHOS DE ADMINISTRAÇÃO",;
		"Contas que registram as despesas com ordenados, salários, gratificações e outras despesas com empregados, tais como: comissões, moradia, seguro de vida, contribuições pagas ao plano PAIT, despesas com programa de previdência privada, contribuições para os Fundos de Aposentadoria Programada Individual (Fapi), e outras de caráter remuneratório." + CRLF +;
		"Atenção:" +  CRLF +;
		"1) As despesas correspondentes a salários, ordenados, gratificações e outras remunerações referentes à área de saúde, tais como assistência médica, odontológica e farmacêutica, devem ser indicadas na Linha 05A/27." + CRLF +;
		"2) Não deve ser informado nesta linha o valor referente às participações dos empregados no lucro da pessoa jurídica. Esse valor deve ser informado na conta 3.01.01.07.01.28.00." } )
	aadd( aContas, { "3010107010200",;
		"ORDENADOS, SALARIOS, GRATIFICAÇÕES E OUTRAS REMUNERAÇÕES A EMPREGADOS",;
		"Contas que registram as despesas com ordenados, salários, gratificações e outras despesas com empregados, tais como: comissões, moradia, seguro de vida, contribuições pagas ao plano PAIT, despesas com programa de previdência privada, contribuições para os Fundos de Aposentadoria Programada Individual (Fapi), e outras de caráter remuneratório." + CRLF +;
		"Atenção: " + CRLF +;
		"1) As despesas correspondentes a salários, ordenados, gratificações e outras remunerações referentes à área de saúde, tais como assistência médica, odontológica e farmacêutica, devem ser indicadas conta  3.01.01.07.01.30.00;" + CRLF +;
		"2) não deve ser informado nesta linha o valor referente às participações dos empregados no lucro da pessoa jurídica. Esse valor deve ser informado na conta 3.01.01.07.01.28.00." } )	
	aadd( aContas, { "3010107010300",;
		"PRESTAÇÃO DE SERVIÇOS POR PESSOA FÍSICA SEM VÍNCULO EMPREGATÍCIO",;
		"Contas que registram, salvo se houver conta mais específica, as despesas correspondentes aos serviços prestados por pessoa física que não tenha vínculo empregatício com a pessoa jurídica, tais como: comissões, corretagens, gratificações, honorários, direitos autorais e outras remunerações, inclusive as relativas a empreitadas de obras exclusivamente de trabalho e as decorrentes de fretes e carretos em geral." } )	
	aadd( aContas, { "3010107010400",;
		"PRESTAÇÃO DE SERVIÇOS PESSOA JURÍDICA",;
		"Contas que registram, salvo se houver conta mais específica, o valor das despesas correspondentes aos serviços prestados por outra pessoa jurídica à pessoa jurídica declarante." } )	
	aadd( aContas, { "3010107010500",;
		"ENCARGOS SOCIAIS - PREVIDÊNCIA SOCIAL",;
		"Contas que registram as contribuições para a Previdência Social, não computadas nos custos (inclusive dos dirigentes - PN CST no 35, de 31 de agosto de 1981)." } )	
	aadd( aContas, { "3010107010600",;
		"ENCARGOS SOCIAIS - FGTS",;
		"Contas que registram as contribuições para a o FGTS, não computadas nos custos (inclusive dos dirigentes - PN CST no 35, de 31 de agosto de 1981)." } )	
	aadd( aContas, { "3010107010700",;
		"ENCARGOS SOCIAIS - OUTROS",;
		"Contas que registram os demais encargos sociais, não computados nos custos ou nas contas 3.01.01.07.01.05.00 ou 3.01.01.07.01.06.00" } )	
	aadd( aContas, { "3010107010800",;
		"DOAÇÕES E PATROCÍNIOS DE CARÁTER CULTURAL E ARTÍSTICO(LEI nº 8.313/1991} )",;
		"Contas que registram as doações e patrocínios efetuados no período de apuração em favor de projetos culturais previamente aprovados pelo Ministério da Cultura ou pela Agência Nacional do Cinema (Ancine), observada a legislação de concessão dos projetos." } )	
	aadd( aContas, { "3010107010900",;
		"DOAÇÕES A INSTITUIÇÕES DE ENSINO E PESQUISA (LEI nº 9.249/1995, art 13, § 2º",;
		"Contas que registram as doações a instituições de ensino e pesquisa cuja criação tenha sido autorizada por lei federal e que preencham os requisitos dos incisos I e II do art. 213 da Constituição Federal, de 1988, que são:" + CRLF +;
		"a) comprovação de finalidade não-lucrativa e aplicação dos excedentes financeiros em educação;" + CRLF +;
		"b) assegurar a destinação do seu patrimônio a outra escola comunitária, filantrópica ou confessional, ou ao Poder Público, no caso de encerramento de suas atividades." } )
	aadd( aContas, { "3010107011000",;
		"DOAÇÕES A ENTIDADES CIVIS",;
		"Contas que registram as doações efetuadas a:" + CRLF +;
		"a) entidades civis, legalmente constituídas no Brasil, sem fins lucrativos, que prestem serviços gratuitos em benefício de empregados da pessoa jurídica doadora, e respectivos dependentes, ou em benefício da comunidade na qual atuem;" + CRLF +;
		"b) organizações da Sociedade Civil de Interesse Público (OSCIP), qualificadas segundo as normas estabelecidas na Lei no 9.790, de 23 de março de 1999." } )	
	aadd( aContas, { "3010107011100",;
		"OUTRAS CONTRIBUIÇÕES E DOAÇÕES",;
		"Contas que registram as doações feitas, entre outras, aos Fundos controlados pelos Conselhos Municipais, Estaduais e Nacional dos Direitos da Criança e do Adolescente." } )	
	aadd( aContas, { "3010107011200",;
		"ALIMENTAÇÃO DO TRABALHADOR",;
		"Contas que registram as despesas com alimentação do pessoal não ligado à produção, realizadas durante o período de apuração, ainda que a pessoa jurídica não tenha Programa de Alimentação do Trabalhador aprovado pelo Ministério do Trabalho." } )	
	aadd( aContas, { "3010107011300",;
		"PIS/PASEP",;
		"Contas que registram as Contribuições para o PIS/Pasep incidente sobre as demais receitas operacionais." } )	
	aadd( aContas, { "3010107011400",;
		"COFINS",;
		"Contas que registram a parcela da Cofins incidente sobre as demais receitas operacionais." } )	
	aadd( aContas, { "3010107011500",;
		"CPMF",;
		"Contas que registram a Contribuição Provisória sobre Movimentação ou Transmissão de Valores e de Créditos de Natureza Financeira." } )	
	aadd( aContas, { "3010107011600",;
		"DEMAIS IMPOSTOS, TAXAS E CONTRIBUIÇÕES, EXCETO IR E CSLL",;
		"Contas que registram os demais Impostos, Taxas e Contribuições, exceto:" + CRLF +;
		"a) incorporadas ao custo de bens do ativo permanente;" + CRLF +;
		"b) correspondentes aos impostos não recuperáveis, incorporados ao custo das matérias-primas, materiais secundários, materiais de embalagem e mercadorias destinadas à revenda;" + CRLF +;
		"c) correspondentes aos impostos recuperáveis;d) correspondentes aos impostos e contribuições redutores da receita bruta (Linhas 06A/12 a 06A/16);" + CRLF +;
		"d) correspondentes às Contribuições para o PIS/Pasep e à Cofins incidentes sobre as demais receitas operacionais, e à CPMF, indicados em contas específicas;" + CRLF +;
		"e) correspondentes à contribuição social sobre o lucro líquido e ao imposto de renda devidos, que são informados em contas específicas." } )	
	aadd( aContas, { "3010107011700",;
		"ARRENDAMENTO MERCANTIL",;
		"Contas que registram as despesas, não computadas nos custos, pagas ou creditadas a título de contraprestação de arrendamento mercantil, decorrentes de contrato celebrado com observância da Lei no 6.099, de 12 de setembro de 1974, com as alterações da Lei no 7.132, de 26 de outubro de 1983, e da Portaria MF no 140, de 1984" } )	
	aadd( aContas, { "3010107011800",;
		"ALUGUÉIS",;
		"Contas que registram as despesas com aluguéis não decorrentes de arrendamento mercantil." } )	
	aadd( aContas, { "3010107011900",;
		"DESPESAS COM VEÍCULOS E DE CONSERVAÇÃO DE BENS E INSTALAÇÕES",;
		"Contas que registram as despesas relativas aos bens que não estejam ligados diretamente à produção, as realizadas com reparos que não impliquem aumento superior a um ano da vida útil do bem, prevista no ato de sua aquisição, e as relativas a combustíveis e lubrificantes para veículos." } )	
	aadd( aContas, { "3010107012000",;
		"PROPAGANDA E PUBLICIDADE",;
		"Contas que registram as despesas com propaganda e publicidade." } )	
	aadd( aContas, { "3010107012100",;
		"MULTAS",;
		"Contas que registram as despesas com multas." } )	
	aadd( aContas, { "3010107012200",;
		"ENCARGOS DE DEPRECIAÇÃO E AMORTIZAÇÃO",;
		"Contas que registram apenas os encargos a esses títulos, com bens não aplicados diretamente na produção. Inclui a amortização dos ajustes de variação cambial contabilizada no ativo diferido, relativa à atividade geral da pessoa jurídica." } )	
	aadd( aContas, { "3010107012300",;
		"PERDAS EM OPERAÇÕES DE CRÉDITO",;
		"Contas que registram as perdas no recebimento de créditos decorrentes das atividades da pessoa jurídica." } )	
	aadd( aContas, { "3010107012400",;
		"PROVISÕES PARA FÉRIAS E 13º SALARIO DE EMPREGADOS",;
		"Contas que registram as despesas com a constituição de provisões para:" + CRLF +;
		"a) pagamento de remuneração correspondente a férias e adicional de férias de empregados, inclusive encargos sociais (Decreto no 3.000, de 1999, art. 337, e PN CST no 7, de 1980); " + CRLF +;
		"b) o 13o salário, no caso de apuração trimestral do imposto, inclusive encargos sociais (Decreto no 3.000, de 1999, art. 338)." } )	
	aadd( aContas, { "3010107012500",;
		"PROVISÕES PARA PERDA DE ESTOQUE",;
		"Contas que registram as despesas com a constituição de provisão para perda de estoque" } )	
	aadd( aContas, { "3010107012600",;
		"DEMAIS PROVISÕES",;
		"Contas que registram as despesas com provisões não relacionadas nas contas 3.01.01.07.01.24.00" } )	
	aadd( aContas, { "3010107012700",;
		"GRATIFICAÇÕES A ADMINISTRADORES",;
		"Contas que registram as gratificações a administradores." } )	
	aadd( aContas, { "3010107012800",;
		"ROYALTIES E ASSISTENCIA TÉCNICA - PAÍS",;
		"Contas que registram as despesas correspondentes às importâncias pagas a beneficiário pessoa física ou jurídica, residente ou domiciliado no Brasil, a título de royalties e assistência técnica, científica ou assemelhada, que não estejam relacionados com a produção de bens e/ou serviços." } )	
	aadd( aContas, { "3010107012900",;
		"ROYALTIES E ASSISTENCIA TÉCNICA - EXTERIOR",;
		"Contas que registram as despesas correspondentes às importâncias pagas a beneficiário pessoa física ou jurídica, residente ou domiciliado no exterior, a título de royalties e assistência técnica, científica ou assemelhada, que não estejam relacionados com a produção de bens e/ou serviços." } )	
	aadd( aContas, { "3010107013000",;
		"ASSISTENCIA MÉDICA, ODONTOLÓGICA E FARMACÊUTICA A EMPREGADOS",;
		"Atenção: o valor referente à contratação de serviços de profissionais liberais sem vínculo empregatício ou de sociedades civis deve ser informado nas contas 3.01.01.07.01.03.00 ou 3.01.01.07.01.04.00, conforme o caso." } )	
	aadd( aContas, { "3010107013100",;
		"PESQUISAS CIENTÍFICAS E TECNOLÓGICAS",;
		"Contas que registram as despesas efetuadas a esse título, inclusive a contrapartida das amortizações daquelas registradas no ativo diferido" } )	
	aadd( aContas, { "3010107013200",;
		"BENS DE NATUREZA PERMANENTE DEDUZIDOS COMO DESPESA",;
		"Contas que registram as despesas com aquisição de bens do ativo imobilizado cujo prazo de vida útil não ultrapasse um ano, ou, caso exceda esse prazo, tenha valor unitário igual ou inferior ao fixado no art. 301 do Decreto no 3.000, de 1999." } )	
	aadd( aContas, { "3010107013300",;
		"OUTRAS DESPESAS OPERACIONAIS",;
		"Contas que registram as demais despesas operacionais, cujos títulos não se adaptem à nomenclatura específica desta ficha, tais como:" + CRLF +;
		"a) contribuição sindical;" + CRLF +;
		"b) prêmios de seguro;" + CRLF +;
		"c) fretes e carretos que não componham os custos;" + CRLF +;
		"d) despesas com viagens, diárias e ajudas de custo;" + CRLF +;
		"f) transporte de empregados." } )	
	aadd( aContas, { "3010109010100",;
		"(-} ) VARIAÇÕES CAMBIAIS PASSIVAS",;
		"Contas que registram as perdas monetárias passivas resultantes da atualização dos direitos de créditos e das obrigações, calculadas com base nas variações nas taxas de câmbio (Lei no 9.069, de 1995, art.52, e Lei no 9.249, de 1995, art. 8o).Inclusive a variação cambial passiva correspondente:" + CRLF +;
		"a) à atualização das obrigações e dos créditos em moeda estrangeira, registrada em qualquer data e apurada no encerramento do período de apuração em função da taxa de câmbio vigente;" + CRLF +;
		"b) às operações com moeda estrangeira e conversão de obrigações para moeda nacional, ou novação dessas obrigações, ou sua extinção, total ou parcial, em virtude de capitalização, dação em pagamento, compensação, ou qualquer outro modo, desde que observadas as condições fixadas pelo Banco Central do Brasil." + CRLF +;
		"Atenção: a amortização dos ajustes de variação cambial contabilizada no ativo diferido deve ser informada na contas 3.01.01.07.01.22.00 (Lei no 9.816, de 1999, art. 2o, e Lei no 10.305, de 2001)." } )
	aadd( aContas, { "3010109010200",;
		"(-} ) PERDAS INCORRIDAS NO MERCADO DE RENDA VARIÁVEL, EXCETO DAY-TRADE",;
		"Contas que registram:" + CRLF +;
		"a) o somatório das perdas incorridas, em cada mês do período de apuração, em operações realizadas nas bolsas de valores, de mercadorias, de futuros e assemelhadas, existentes no País;" + CRLF +;
		"b) as perdas incorridas nas alienações, fora de bolsa, de ouro, ativo financeiro, e de participações societárias, exceto as alienações de participações societárias permanentes em sociedades coligadas e controladas e de participações societárias que permanecerem no ativo da pessoa jurídica até o término do ano-calendário seguinte ao de suas aquisições;" + CRLF +;
		"c) as perdas em operações de swap e no resgate de quota de fundo de investimento que mantenha, no mínimo, 67% (sessenta e sete por cento) de ações negociadas no mercado à vista de bolsa de valores ou entidade assemelhada (Lei no 9.532, de 1997, art. 28, alterado pela MP no 1.636, de 1998, art. 2o, e reedições). São consideradas assemelhadas às bolsas de valores, de mercadorias e de futuros as entidades cujo objeto social seja análogo ao das referidas bolsas e que funcionem sob a supervisão e fiscalização da Comissão de Valores Mobiliários (CVM)." + CRLF +;
		"Atenção: as perdas apuradas em operações day-trade devem ser informadas em conta própria." } )
	aadd( aContas, { "3010109010300",;
		"(-} ) PERDAS EM OPERAÇÕES DAY-TRADE",;
		"Contas que registram o somatório das perdas diárias apuradas, em cada mês do período de apuração, em operações day-trade.Não se caracteriza como day-trade o exercício da opção e a venda ou compra do ativo no mercado à vista, no mesmo dia.Também não se caracterizam como day-trade as operações iniciadas por intermédio de uma instituição e encerradas em outra, quando houver a liquidação física mediante movimentação de títulos ou valores mobiliários em custódia." } )
	aadd( aContas, { "3010109010400",;
		"(-} ) JUROS SOBRE O CAPITAL PRÓPRIO",;
		"Contas que registram as despesas com juros pagos ou creditados individualizadamente a titular, sócios ou acionistas, a título de remuneração do capital próprio, calculados sobre as contas do patrimônio liquido e limitados à variação, pro rata dia, da Taxa de Juros de Longo Prazo (TJLP) observando-se o regime de competência (Lei no 9.249, de 1995, art. 9o)." } )
	aadd( aContas, { "3010109010500",;
		"(-} ) OUTRAS DESPESAS FINANCEIRAS",;
		"Contas que registram as despesas relativas a juros, não incluídas nas em outras contas, a descontos de títulos de crédito e ao deságio na colocação de debêntures ou outros títulos. Tais despesas serão obrigatoriamente rateadas, segundo o regime de competência." + CRLF +;
		"Atenção:" + CRLF +;
		"1) as variações monetárias passivas decorrentes da atualização das obrigações, em função de índices ou coeficientes aplicáveis por disposição legal ou contratual, devem ser informadas como despesa financeira;" + CRLF +;
		"2) as variações cambiais passivas não devem ser informadas nesta linha, e sim na conta 3.01.01.09.01.01.00." } )
	aadd( aContas, { "3010109010600",;
		"(-} ) PREJUÍZOS NA ALIENAÇÃO DE PARTICIPAÇÕES NÃO INTEGRANTES DO ATIVO PERMANENTE",;
		"Contas que registram os prejuízos havidos em virtude de alienação de ações, títulos ou quotas de capital não integrantes do ativo permanente, desde que não incluídos nas contas 3.01.01.09.01.02.00 ou 3.01.01.09.01.03.00" } )
	aadd( aContas, { "3010109010700",;
		"(-} ) RESULTADOS NEGATIVOS EM PARTIPAÇÕES SOCIETÁRIAS",;
		"Contas que registram as perdas por ajustes no valor de investimentos relevantes avaliados pelo método da equivalência patrimonial, decorrentes de prejuízos apurados nas controladas e coligadas." + CRLF +;
		"Atenção:considera-se controlada a filial, a agência, a sucursal, a dependência ou o escritório de representação no exterior, sempre que os respectivos ativos e passivos não estejam incluídos na contabilidade da investidora, por força de normatização específica.Devem, também, ser indicados nesta conta os resultados negativos derivados de participações societárias no exterior, avaliadas pelo patrimônio líquido. Incluem-se, nestas informações, as perdas apuradas em filiais, sucursais e agências da pessoa jurídica localizadas no exterior." } )
	aadd( aContas, { "3010109010800",;
		"(-} ) RETULSTADOS NEGATIVOS EM SCP",;
		"Conta utilizada pelos sócios ostensivos, pessoas jurídicas, de sociedades em conta de participação, para indicar as perdas por ajustes no valor de participação em SCP, avaliada pelo método da equivalência patrimonial." } )
	aadd( aContas, { "3010109010900",;
		"(-} ) PERDAS EM OPERAÇÕES REALIZADAS NO EXTERIOR",;
		"Contas que registram as perdas em operações realizadas no exterior diretamente pela pessoa jurídica domiciliada no Brasil, com exceção das perdas de capital decorrentes da alienação de bens e direitos do ativo permanente situados no exterior, que devem ser indicadas na conta 3.01.03.01.03.02.00." } )
	aadd( aContas, { "3010109011000",;
		"(-} ) CONTRAPARTIDA DOS AJUSTES AO VALOR PRESENTE DO REALIZÁVEL A LONGO PRAZO",;
		"Contrapartida do ajuste ao valor presente das obrigações, encargos e riscos classificados no passivo exigível a longo prazo, ou decorrentes de efeitos relevantes (art. 183, inciso VIII, da Lei 6.404/76)" } )
	aadd( aContas, { "3010109011100",;
		"(-} ) CONTRAPARTIDA DOS AJUSTES AO VALOR PRESENTE DO EXIGÍVEL A LONGO PRAZO",;
		"Contrapartida do ajuste ao valor presente das obrigações, encargos e riscos classificados no passivo exigível a longo prazo, ou decorrentes de efeitos relevantes (art. 184, inciso III, da Lei 6.404/76)" } )
	aadd( aContas, { "30103        ",;
		"RESULTADO NÃO OPERACIONAL",;
		"" } )
	aadd( aContas, { "30105        ",;
		"PARTICIPAÇÕES",;
		"" } )
	aadd( aContas, { "302          ",;
		"PROVISÃO PARA CSLL E IRPJ (ATIVIDADES EM GERAL} )",;
		"" } )
	aadd( aContas, { "3050101      ",;
		"RECEITA OPERACIONAL LÍQUIDA DA ATIVIDADE RURAL",;
		"" } )
	aadd( aContas, { "3050103010101",;
		"ESTOQUES INICIAIS DE INSUMOS AGROPECUÁRIOS",;
		"Contas que registram os estoques de insumos agropecuários existentes no início do período de apuração." } )
	aadd( aContas, { "3050103010102",;
		"ESTOQUES INICIAIS DE PRODUTOS AGROPECUÁRIOS ACABADOS",;
		"Contas que registram os estoques de produtos agropecuários acabados existentes no início do período de apuração." } )
	aadd( aContas, { "3050103010103",;
		"ESTOQUES INICIAIS DE PRODUTOS AGROPECUÁRIOS EM FORMAÇÃO",;
		"Contas que registram os estoques de produtos agropecuários acabados existentes no início do período de apuração." } )
	aadd( aContas, { "3050103010200",;
		"COMPRAS DE INSUMOS AGROPECUÁRIOS À VISTA",;
		"Contas que registram as aquisições à vista, durante o período de apuração, de insumos agropecuários, no mercado interno e externo, para utilização na formação de produtos agropecuários. Também compõem os valores de compras desses insumos os valores refere" } )
	aadd( aContas, { "3050103010300",;
		"COMPRAS DE INSUMOS AGROPECUÁRIOS A PRAZO",;
		"Contas que registram as aquisições a prazo, durante o período de apuração, de insumos agropecuários, no mercado interno e externo, para utilização na formação de produtos agropecuários. Também compõem os valores de compras desses insumos, os valores referente a importação e o custo relativo ao desembaraço aduaneiro." } )
	aadd( aContas, { "3050103010400",;
		"REMUNERAÇÃO A DIRIGENTES DA PRODUÇÃO",;
		"Contas que registram:" + CRLF +;
		"a) a remuneração mensal e fixa dos dirigentes diretamente ligados à produção, pelo valor total do custo incorrido no período de apuração, exceto os encargos sociais (Previdência Social e FGTS) que são informados em conta distinta;" + CRLF +;
		"b) o valor relativo aos c" + CRLF +;
		"Atenção: devem ser incluídas as contas nesta linha o valor das gratificações dos dirigentes ligados à produção, inclusive o 13o salário." } )
	aadd( aContas, { "3050103010500",;
		"CUSTO DO PESSOAL APLICADO NA PRODUÇÃO",;
		"Contas que representem do custo com ordenados, salários e outros custos com empregados ligados à produção da empresa, tais como: seguro de vida, contribuições ao plano PAIT, custos com programa de previdência privada, contribuições para os Fundos de Apose outras de caráter remuneratório.Inclusive os custos com supervisão direta, manutenção e guarda das instalações, decorrentes de vínculo empregatício com a pessoa jurídica." } )
	aadd( aContas, { "3050103010600",;
		"ENCARGOS SOCIAIS - PREVIDÊNCIA SOCIAL",;
		"Contas que registram as contribuições para a Previdência Social, relativas ao pessoal ligado diretamente à produção, inclusive dirigentes." } )
	aadd( aContas, { "3050103010700",;
		"ENCARGOS SOCIAIS - FGTS",;
		"Contas que registram as contribuições para o FGTS, relativas ao pessoal ligado diretamente à produção, inclusive dirigentes." } )
	aadd( aContas, { "3050103010800",;
		"ENCARGOS SOCIAIS - OUTROS",;
		"Contas que registram encargos sociais, relativos ao pessoal ligado diretamente à produção , não classificados nas contas 3.03.01.03.01.06.00 ou 3.03.01.03.01.07.00" } )
	aadd( aContas, { "3050103010900",;
		"ALIMENTAÇÃO DO TRABALHADOR",;
		"Contas que registram os custos com alimentação do pessoal ligado diretamente à produção, realizados" } )
	aadd( aContas, { "3050103011000",;
		"MANUTENÇÃO E REPARO DE BENS APLICADOS NA PRODUÇÃO",;
		"Contas que representam somente os custos realizados com reparos que não implicaram aumento superior a um ano da vida útil prevista no ato da aquisição do bem." } )
	aadd( aContas, { "3050103011100",;
		"ARRENDAMENTO MERCANTIL",;
		"Contas que representam o valor do custo incorrido a título de contraprestação de arrendamento mercantil de bens alocados na produção, segundo contratos celebrados com observância da Lei no 6.099, de 12 de setembro de 1974, com as alterações da Lei no 7.13" } )
	aadd( aContas, { "3050103011200",;
		"ENCARGOS DE DEPRECIAÇÃO, AMORTIZAÇÃO E EXAUSTÃO",;
		"Contas que registram os encargos a esses títulos com bens aplicados diretamente na produção. Os’ encargos que não forem decorrentes de bens intrinsecamente relacionados com a produção devem ser informados na conta 3.03.01.07.01.20.00" } )
	aadd( aContas, { "3050103011300",;
		"CONSTITUIÇÃO DE PROVISÕES",;
		"Contas que registram os encargos com a constituição de provisões que devam ser imputados aos custos de produção da empresa no período de apuração." } )
	aadd( aContas, { "3050103011400",;
		"SERVIÇOS PRESTADOS POR PESSOA FÍSICA SEM VÍNCLUO EMPREGATÍCIO",;
		"Contas que registram, salvo se houver conta mais específica neste plano referencial, os custos correspondentes aos serviços prestados à pessoa jurídica por pessoa física sem vínculo empregatício, relacionados com a atividade rural da pessoa jurídica." } )
	aadd( aContas, { "3050103011500",;
		"SERVIÇOS PRESTADOS POR PESSOA JURÍDICA",;
		"Contas que registram, salvo se houver conta mais específica neste plano referencial, os custos correspondentes aos serviços prestados por pessoa jurídica à pessoa jurídica declarante, relacionados com sua atividade rural." } )
	aadd( aContas, { "3050103011600",;
		"ROYALTIES E ASSISTÊNCIA TÉCNICA - PAÍS",;
		"Contas que registram  as importâncias pagas a beneficiário pessoa física ou jurídica, residente ou domiciliado no Brasil, a título de royalties e assistência técnica, científica ou assemelhada, que estejam relacionadas com a atividade industrial." } )
	aadd( aContas, { "3050103011700",;
		"ROYALTIES E ASSISTÊNCIA TÉCNICA - EXTERIOR",;
		"Contas que registram as importâncias pagas a beneficiário pessoa física ou jurídica, residente ou domiciliado no exterior, a título de royalties e assistência técnica, científica ou assemelhada, que estejam relacionadas com a atividade industrial." } )
	aadd( aContas, { "3050103011800",;
		"OUTROS CUSTOS",;
		"Contas que representam os demais custos da empresa no processo de produção, para os quais não haja linha mais específica ou cujas classificações contábeis não se adaptem à nomenclatura específica desta ficha, tais como:custo referente ao valor de bens de" } )
	aadd( aContas, { "3050103011901",;
		"(-} ) ESTOQUES FINAIS DE INSUMOS AGROPECUÁRIOS",;
		"Contas que registram os estoques de insumos agropecuários existentes no final do período de apuração." } )
	aadd( aContas, { "3050103011902",;
		"(-} ) ESTOQUES FINAIS DE PRODUTOS AGROPECUÁRIOS EM FORMAÇÃO",;
		"Contas que registram os estoques de produtos agropecuários em formação existentes no final do período de apuração." } )
	aadd( aContas, { "3050103011903",;
		"(-} ) ESTOQUES FINAIS DE PRODUTOS AGROPECUÁRIOS ACABADO",;
		"Contas que registram os estoques de produtos agropecuários acabados existentes no final do período de apuração" } )
	aadd( aContas, { "305010309    ",;
		"AJUSTES DE ESTOQUES DECORRENTES DE ARBITRAMENTO",;
		"Contas que, na pessoa jurídica submetida à apuração anual do imposto e que teve seu lucro arbitrado em um ou mais trimestres do ano-calendário, representam o valor, positivo ou negativo, correspondente à diferença entre os estoques iniciais do período ime" } )
	aadd( aContas, { "3050105010100",;
		"VARIAÇÕES CAMBIAIS ATIVAS",;
		"Contas que registram os ganhos apurados em razão de variações ativas decorrentes da atualização dos direitos de crédito e obrigações, calculados com base nas variações nas taxas de câmbio." + CRLF +;
		"Atenção:" + CRLF +;
		"1) as variações cambiais ativas decorrentes dos direitos de crédito e de obrigações, em função da taxa de câmbio, são consideradas como receita financeira, inclusive para fins de cálculo do lucro da exploração (Lei no 9.718, art. 9o c/c art. 17)" + CRLF +;
		"2) nas atividades de compra e venda, loteamento, incorporação e construção de imóveis, as variações cambiais ativas são reconhecidas como receita segundo as normas constantes da IN SRF no 84/79, de 20 de dezembro de 1979, da IN SRF no 23/83, de 25 de março" } )
	aadd( aContas, { "3050105010200",;
		"GANHOS AUFERIDOS NO MERCADO DE RENDA VARIÁVEL, EXCETO DAY-TRADE",;
		"Contas que registram:" + CRLF +;
		"a) o somatório dos ganhos auferidos, em cada mês do período de apuração, em operações realizadas nas bolsas de valores, de mercadorias, de futuros e assemelhadas, existentes no País; " + CRLF +;
		"b) os ganhos auferidos nas alienações, fora de bolsa, de ouro, ativo financeiro, e de participações societárias, exceto as alienações de participações societárias permanentes em sociedades coligadas e controladas e de participações societárias que permanecerem no ativo da pessoa jurídica até o término do ano-calendário seguinte ao de suas aquisições;" + CRLF +;
		"c) os rendimentos auferidos em operações de swap e no resgate de quota de fundo de investimento cujas carteiras sejam constituídas, no mínimo, por 67% (sessenta e sete por cento) de ações no mercado à vista de bolsa de valores ou entidade assemelhada (Lei Considera-se ganho o resultado positivo auferido nas operações citadas acima, realizadas em cada mês, admitida a dedução dos custos e despesas incorridos, necessários à realização das operações." + CRLF +;
		"Atenção:" + CRLF +;
		"1) os ganhos auferidos em operações day-trade devem ser informados em conta específica;" + CRLF +;
		"2) o valor correspondente às perdas incorridas no mercado de renda variável, exceto day-trade, deve ser informado em conta específica." + CRLF +;
		"3) são consideradas assemelhadas às bolsas de valores, de mercadorias e de futuros as entidades cujo objeto social seja análogo ao das referidas bolsas e que funcionem sob a supervisão e fiscalização da Comissão de Valores Mobiliários (CVM)." } )
	aadd( aContas, { "3050105010300",;
		"GANHOS EM OPERAÇÕES DAY-TRADE",;
		"Contas que registram os ganhos diários auferidos, em cada mês do período de apuração, em operações day-trade. Considera-se ganho o resultado positivo auferido nas operações citadas acima, realizadas em cada mês, admitida a dedução dos custos e despesas em compra do ativo no mercado à vista, no mesmo dia.Também não se caracterizam como day-trade as operações iniciadas por intermédio de uma instituição e encerradas em outra, quando houver a liquidação física mediante movimentação de títulos ou valores mobiliários em custódia." + CRLF +;
		"Atenção: O valor correspondente às perdas incorridas nas operações day-trade deve ser informado em conta específica." } )
	aadd( aContas, { "3050105010400",;
		"RECEITAS DE JUROS SOBRE O CAPITAL PRÓPRIO",;
		"Contas que registram os juros recebidos, a título de remuneração do capital próprio, em conformidade com o art. 9o da Lei no 9.249, de 1995." + CRLF +;
		"O valor  informado deve corresponder ao total dos juros recebidos antes do desconto do imposto de renda na fonte. devido no encerramento do período de apuração ou, ainda, pode ser compensado com aquele que for retido, pela beneficiária, por ocasião do pagamento ou crédito de juros a título de remuneração do capital próprio, ao seu titular ou aos seus sócios." } )
	aadd( aContas, { "3050105010500",;
		"OUTRAS RECEITAS FINANCEIRAS",;
		"Contas que registram receitas auferidas no período de apuração relativas a juros, descontos, lucro na operação de reporte, prêmio de resgate de títulos ou debêntures e rendimento nominal auferido em aplicações financeiras de renda fixa, não incluídas nas Atenção:" + CRLF +;
		"1) as variações monetárias ativas decorrentes da atualização dos direitos de crédito e das obrigações, em função de índices ou coeficientes aplicáveis por disposição legal ou contratual, devem ser informadas como receita financeira;" + CRLF +;
		"2) As variações cambiais ativas devem ser informadas na conta 3.03.01.05.01.01.00" } )
	aadd( aContas, { "3050105010600",;
		"GANHOS NA ALIENAÇÃO DE PARTICIPAÇÕES NÃO INTEGRANTES DO ATIVO PERMANENTE",;
		"Contas que registram os ganhos auferidos na alienação de ações, títulos ou quotas de capital não integrantes do ativo permanente, desde que não incluídos na conta 3.03.01.05.01.02.00." } )
	aadd( aContas, { "3050105010700",;
		"RESULTADOS POSITIVOS EM PARTICIPAÇÕES SOCIETÁRIAS",;
		"Contas que registram:" + CRLF +;
		"a) os lucros e dividendos derivados de investimentos avaliados pelo custo de aquisição;" + CRLF +;
		"b) os ganhos por ajustes no valor de investimentos relevantes avaliados pelo método da equivalência patrimonial, decorrentes de lucros apurados nas controladas e coligadas;" + CRLF +;
		"Atenção: Considera-se controlada a filial, a agência, a sucursal, a dependência ou o escritório de representação no exterior, sempre que os respectivos ativos e passivos não estejam incluídos na contabilidade da investidora, por força de normatização espe" + CRLF +;
		"c) as amortizações de deságios nas aquisições de investimentos avaliados pelo patrimônio líquido. O valor amortizado que for excluído do lucro líquido para determinação do lucro real deve ser controlado na Parte B do Livro de Apuração do Lucro Real até a alienação ou baixa da participação societária, quando, então, deve ser adicionado ao lucro líquido para determinação do lucro real no período de apuração capital havido." + CRLF +;
		"d) as bonificações recebidas;" + CRLF +;
		"Atenção:" + CRLF +;
		"1) as bonificações recebidas, decorrentes da incorporação de lucros ou reservas não tributados na forma do art. 35 da Lei no 7.713, de 1988, ou apurados nos anos-calendário de 1994 ou 1995, são consideradas a custo zero, não afetando o valor do investimento nem o resultado do período de apuração (art. 3o da Lei no 8.849, de 1994, e art. 3o da Lei no 9.064, de 1995).;" + CRLF +;
		"2) no caso de investimento avaliado pelo custo de aquisição, as bonificações recebidas, decorrentes da incorporação de lucros ou reservas tributados na forma do art. 35 da Lei no 7.713, de 1988, e de lucros ou reservas apurados no ano-calendário de 1993" + CRLF +;
		"e) os lucros e dividendos de participações societárias avaliadas pelo custo de aquisição;" + CRLF +;
		"Atenção: Os lucros ou dividendos recebidos em decorrência de participações societárias avaliadas pelo custo de aquisição adquiridas até 6 (seis) meses antes da data do recebimento devem ser registrados como diminuição do valor do custo, não sendo incluídos" + CRLF +;
		"f) os resultados positivos decorrentes de participações societárias no exterior avaliadas pelo patrimônio líquido, os dividendos de participações avaliadas pelo custo de aquisição e os resultados de equivalência patrimonial relativos a filiais, sucursais ou agências da pessoa jurídica localizadas no exterior, em decorrência de operações realizadas naquelas filiais, sucursais ou agências.Os lucros auferidos no exterior serão adicionados ao lucro líquido, para efeito de determinação do lucro real, no período de apuração correspondente ao balanço levantado em 31 de dezembro do ano-calendário em que tiverem sido disponibilizados, observando-se o disposto nos arts. 394 e 395 do Decreto no 3.000, de 1999, e no art. 74 da Medida Provisória no 2.158-35, de 24 de agosto" } )
	aadd( aContas, { "3050105010800",;
		"RESULTADOS POSITIVOS EM SCP",;
		"Conta utilizada pelas pessoas jurídicas que forem sócias ostensivas de sociedades em conta de participação, para a registro:" + CRLF +;
		"a) de lucros derivados de participação em SCP, avaliadas pelo custo de aquisição;" + CRLF +;
		"b) dos ganhos por ajustes no valor de participação em SCP, avaliadas pelo método da equivalência patrimonial." + CRLF +;
		"Atenção:os lucros recebidos de investimento em SCP, avaliado pelo custo de aquisição, ou a contrapartida do ajuste do investimento ao valor do patrimônio líquido da SCP, no caso de investimento avaliado por esse método, podem ser excluídos na determinação do lucro real dos sócios, pessoas jurídicas, das referidas sociedades" } )
	aadd( aContas, { "3050105010900",;
		"RENDIMENTOS E GANHOS DE CAPITAL AUFERIDOS NO EXTERIOR",;
		"Contas que registram os rendimentos e ganhos de capital auferidos no exterior diretamente pela pessoa jurídica domiciliada no Brasil, pelos seus valores antes de descontado o tributo pago no país de origem. Esses valores podem, no caso de apuração trimestre referente ao 4o trimestre." + CRLF +;
		"Atenção: Os ganhos de capital referentes a alienações de bens e direitos do ativo permanente situados no exterior devem ser informados na conta 3.03.03.01.01.02.00" } )
	aadd( aContas, { "3050105011000",;
		"REVERSÃO DOS SALDOS DAS PROVISÕES OPERACIONAIS",;
		"Contas que registram a reversão de  saldos não utilizados das provisões constituídas no balanço do período de apuração imediatamente anterior para fins de apuração do lucro real (Lei no 9.430, de 1996, art. 14)." } )
	aadd( aContas, { "3050105011100",;
		"OUTRAS RECEITAS OPERACIONAIS",;
		"Contas que registram todas as demais receitas que, por definição legal, sejam consideradas operacionais, tais como:" + CRLF +;
		"a) aluguéis de bens por empresa que não tenha por objeto a locação de móveis e imóveis;" + CRLF +;
		"b) recuperações de despesas operacionais de períodos de apuração anteriores, tais como: prêmios de seguros, importâncias levantadas das contas vinculadas do FGTS, ressarcimento de desfalques, roubos e furtos, etc. As recuperações de custos e despesas no d" + CRLF +;
		"c) os créditos presumidos do IPI para ressarcimento do valor da Contribuição ao PIS/Pasep e Cofins;" + CRLF +;
		"d) multas ou vantagens a título de indenização em virtude de rescisão contratual (Lei no 9.430, de 1996, art. 70, § 3o, II);e) o crédito presumido da contribuição para o PIS/Pasep e da Cofins concedido na forma do art. 3o da Lei no 10.147, de 2000." } )
	aadd( aContas, { "3050105011200",;
		"PRÊMIOS RECEBIDOS NA EMISSÃO DE DEBÊNTURES",;
		"Contas que registram, a partir de 01.01.2008, os prêmios recebidos na emissão de debêntures." } )
	aadd( aContas, { "3050105011300",;
		"DOAÇÕES E SUBVENÇÕES PARA INVESTIMENTOS",;
		"Contas que registram, a partir de 01.01.2008, as doações e subvenções para investimento." } )
	aadd( aContas, { "3050105011400",;
		"CONTRAPARTIDA DOS AJUSTES AO VALOR PRESENTE DO REALIZÁVEL A LONGO PRAZO",;
		"Contrapartida do ajuste ao valor presente das obrigações, encargos e riscos classificados no passivo exigível a longo prazo, ou decorrentes de efeitos relevantes (art. 183, inciso VIII, da Lei 6.404/76)" } )
	aadd( aContas, { "3050105011500",;
		"CONTRAPARTIDA DOS AJUSTES AO VALOR PRESENTE DO EXIGÍVEL A LONGO PRAZO",;
		"Contrapartida do ajuste ao valor presente das obrigações, encargos e riscos classificados no passivo exigível a longo prazo, ou decorrentes de efeitos relevantes (art. 184, inciso III, da Lei 6.404/76)" } )
	aadd( aContas, { "3050107010100",;
		"REMUNERAÇÃO A DIRIGENTES E A CONSELHOS DE ADMINISTRAÇÃO",;
		"Contas que registram a despesa incorrida relativa à remuneração mensal e fixa atribuída ao titular de firma individual, aos sócios, diretores e administradores de sociedades, ou aos representantes legais de sociedades estrangeiras, as despesas incorridas administradores, diretores, gerentes e seus assessores (PN Cosit no 11, de 1992), e o valor referente às remunerações atribuídas aos membros do conselho fiscal ou consultivo." + CRLF +;
		"Atenção:" + CRLF +;
		"1) os valores das gratificações aos dirigentes que estejam ligados à área de produção rural devem ser informados na conta 3.05.01.03.01.04.00." } )
	aadd( aContas, { "3050107010200",;
		"ORDENADOS, SALÁRIOS, GRATIFICAÇÕES E OUTRAS REMUNERAÇÕES A EMPREGADOS",;
		"Empregados, tais como: comissões, moradia, seguro de vida, contribuições pagas ao plano PAIT, despesas com programa de previdência privada, contribuições para os Fundos de Aposentadoria Programada Individual (Fapi), e outras de caráter remuneratório." + CRLF +;
		"Atenção:" + CRLF +;
		"1) As despesas correspondentes a salários, ordenados, gratificações e outras remunerações referentes à área de saúde, tais como assistência médica, odontológica e farmacêutica, devem ser indicadas na conta 3.05.01.07.01.30.00;" + CRLF +;
		"2) não deve ser informado nesta linha o valor referente às participações dos empregados no lucro da pessoa jurídica. Esse valor deve ser informado na conta 3.03.01.07.01.28.00." } )
	aadd( aContas, { "3050107010300",;
		"PRESTAÇÃO DE SERVIÇOS POR PESSOA FÍSICA SEM VÍNCULO EMPREGATÍCIO",;
		"Contas que registram, salvo se houver conta mais específica, as despesas correspondentes aos serviços prestados por pessoa física que não tenha vínculo empregatício com a pessoa jurídica declarante, tais como: comissões, corretagens, gratificações, honorários, direitos autorais e outras remunerações, inclusive as relativas a empreitadas de obras exclusivamente de trabalho e as decorrentes de fretes e carretos em geral." } )
	aadd( aContas, { "3050107010400",;
		"PRESTAÇÃO DE SERVIÇO POR PESSOA JURÍDICA",;
		"Contas que registram, salvo se houver conta mais específica, o valor das despesas correspondentes aos serviços prestados por outra pessoa jurídica à pessoa jurídica declarante." } )
	aadd( aContas, { "3050107010500",;
		"ENCARGOS SOCIAIS - PREVIDÊNCIA SOCIAL",;
		"Contas que registram as contribuições para a Previdência Social, não computadas nos custos (inclusive dos dirigentes - PN CST no 35, de 31 de agosto de 1981)." } )
	aadd( aContas, { "3050107010600",;
		"ENCARGOS SOCIAIS - FGTS",;
		"Contas que registram as contribuições para a o FGTS, não computadas nos custos (inclusive dos dirigentes - PN CST no 35, de 31 de agosto de 1981)." } )
	aadd( aContas, { "3050107010700",;
		"ENCARGOS SOCIAIS - OUTROS",;
		"Contas que registram os demais encargos sociais, não computados nos custos ou nas contas 3.03.01.07.01.05.00 ou 3.03.01.07.01.06.00" } )
	aadd( aContas, { "3050107010800",;
		"DOAÇÕES E PATROCÍNIOS DE CARÁTER CULTURAL E ARTÍSTICO (LEI Nº 8.313/1991} )",;
		"Contas que registram as doações e patrocínios efetuados no período de apuração em favor de projetos culturais previamente aprovados pelo Ministério da Cultura ou pela Agência Nacional do Cinema (Ancine), observada a legislação de concessão dos projetos." } )
	aadd( aContas, { "3050107010900",;
		"DOAÇÕES A INSTITUIÇÕES DE ENSINO E PESQUISA (LEI Nº 9.249/1995, art.13, § 2º",;
		"Por lei federal e que preencham os requisitos dos incisos I e II do art. 213 da Constituição Federal, de 1988, que são:" + CRLF +;
		"a) comprovação de finalidade não-lucrativa e aplicação dos excedentes financeiros em educação;" + CRLF +;
		"b) assegurar a destinação do seu patrimônio a outra escola comunitária, filantrópica ou confessional, ou ao Poder Público, no caso de encerramento de suas atividades." } )
	aadd( aContas, { "3050107011000",;
		"DOAÇÕES A ENTIDADES CIVIS",;
		"Contas que registram as doações efetuadas a:" + CRLF +;
		"a) entidades civis, legalmente constituídas no Brasil, sem fins lucrativos, que prestem serviços gratuitos em benefício de empregados da pessoa jurídica doadora, e respectivos dependentes, ou em benefício da comunidade na qual atuem;" + CRLF +;
		"b) Organizações da Sociedade Civil de Interesse Público (OSCIP), qualificadas segundo as normas estabelecidas na Lei no 9.790, de 23 de março de 1999." } )
	aadd( aContas, { "3050107011100",;
		"OUTRAS CONTRIBUIÇÕES E DOAÇÕES",;
		"Contas que registram as doações feitas, entre outras, aos Fundos controlados pelos Conselhos Municipais, Estaduais e Nacional dos Direitos da Criança e do Adolescente." } )
	aadd( aContas, { "3050107011200",;
		"ALIMENTAÇÃO DO TRABALHADOR",;
		"Contas que registram as despesas com alimentação do pessoal não ligado à produção, realizadas durante o período de apuração, ainda que a pessoa jurídica não tenha Programa de Alimentação do Trabalhador aprovado pelo Ministério do Trabalho." } )
	aadd( aContas, { "3050107011300",;
		"PIS/PASEP",;
		"Contas que registram as Contribuições para o PIS/Pasep incidente sobre as demais receitas operacionais." } )
	aadd( aContas, { "3050107011400",;
		"COFINS",;
		"Contas que registram a parcela da Cofins incidente sobre as demais receitas operacionais." } )
	aadd( aContas, { "3050107011500",;
		"CPMF",;
		"Contas que registram a Contribuição Provisória sobre Movimentação ou Transmissão de Valores e de Créditos de Natureza Financeira." } )
	aadd( aContas, { "3050107011600",;
		"DEMAIS IMPOSTOS, TAXAS E CONTRIBUIÇÕES, EXCETO IR E CSLL",;
		"Contas que registram os demais Impostos, Taxas e Contribuições, exceto: " + CRLF +;
		"a) incorporadas ao custo de bens do ativo permanente;" + CRLF +;
		"b) correspondentes aos impostos não recuperáveis, incorporados ao custo das matérias-primas, materiais secundários, materiais de embalagem e mercadorias destinadas à revenda;" + CRLF +;
		"c) correspondentes aos impostos recuperáveis;" + CRLF +;
		"d) correspondentes aos impostos e contribuições redutores da receita bruta ;" + CRLF +;
		"e) correspondentes às Contribuições para o PIS/Pasep e à Cofins incidentes sobre as demais receitas operacionais, e à CPMF, indicados em contas específicas;" + CRLF +;
		"f) correspondentes à contribuição social sobre o lucro líquido e ao imposto de renda devidos, que são informados em contas específicas." } )
	aadd( aContas, { "3050107011700",;
		"ARRENDAMENTO MERCANTIL",;
		"Contas que registram as despesas, não computadas nos custos, pagas ou creditadas a título de contraprestação de arrendamento mercantil, decorrentes de contrato celebrado com observância da Lei no 6.099, de 12 de setembro de 1974, com as alterações da Lei" } )
	aadd( aContas, { "3050107011800",;
		"ALUGUÉIS",;
		"Contas que registram as despesas com aluguéis não decorrentes de arrendamento mercantil." } )
	aadd( aContas, { "3050107011900",;
		"DESPESAS COM VEÍCULOS E DE CONSERVAÇÃO DE BENS E INSTALAÇÕES",;
		"Contas que registram as despesas relativas aos bens que não estejam ligados diretamente à produção, as realizadas com reparos que não impliquem aumento superior a um ano da vida útil do bem, prevista no ato de sua aquisição, e as relativas a combustíveis" } )
	aadd( aContas, { "3050107012000",;
		"PROPAGANDAS E PUBLICIDADE",;
		"Contas que registram as despesas com propaganda e publicidade." } )
	aadd( aContas, { "3050107012100",;
		"MULTAS",;
		"Contas que registram as despesas com multas." } )
	aadd( aContas, { "3050107012200",;
		"ENCARGOS DE DEPRECIAÇÃO E AMORTIZAÇÃO",;
		"Contas que registram apenas os encargos a esses títulos, com bens não aplicados diretamente na produção. Inclui a amortização dos ajustes de variação cambial contabilizada no ativo diferido, relativa à atividade geral da pessoa jurídica." } )
	aadd( aContas, { "3050107012300",;
		"PERDAS EM OPERAÇÕES DE CRÉDITO",;
		"Contas que registram as perdas no recebimento de créditos decorrentes das atividades da pessoa jurídica." } )
	aadd( aContas, { "3050107012400",;
		"PROVISÕES PARA FÉRIAS E 13º SALÁRIO DE EMPREGADOS",;
		"Contas que registram as despesas com a constituição de provisões para:" + CRLF +;
		"a) pagamento de remuneração correspondente a férias e adicional de férias de empregados, inclusive encargos sociais (Decreto no 3.000, de 1999, art. 337, e PN CST no 7, de 1980); " + CRLF +;
		"b) o 13o salário, no caso de apuração trimestral do imposto, inclusive encargos sociais (Decreto no 3.000, de 1999, art. 338)." } )
	aadd( aContas, { "3050107012500",;
		"PROVISÃO PARA PERDA DE ESTOQUE",;
		"Contas que registram as despesas com a constituição de provisão para perda de estoque" } )
	aadd( aContas, { "3050107012600",;
		"DEMAIS PROVISÕES",;
		"Contas que registram as despesas com provisões não relacionadas nas contas 3.03.01.07.01.24.00 ou 3.03.01.07.01.25.00" } )
	aadd( aContas, { "3050107012700",;
		"GRATIFICAÇÕES A ADMINISTRADORES",;
		"Contas que registram as gratificações a administradores." } )
	aadd( aContas, { "3050107012800",;
		"ROYALTIES E ASSISTÊNCIA TÉCNICAS - PAÍS",;
		"Contas que registram as despesas correspondentes às importâncias pagas a beneficiário pessoa física ou jurídica, residente ou domiciliado no Brasil, a título de royalties e assistência técnica, científica ou assemelhada, que não estejam relacionados com a" } )
	aadd( aContas, { "3050107012900",;
		"ROYALTIES E ASSISTÊNCIA TÉCNICAS - EXTERIOR",;
		"Contas que registram as despesas correspondentes às importâncias pagas a beneficiário pessoa física ou jurídica, residente ou domiciliado no exterior, a título de royalties e assistência técnica, científica ou assemelhada, que não estejam relacionados com" } )
	aadd( aContas, { "3050107013000",;
		"ASSISTENTÊNCIA MÉDICA, ODONTOLÓGICA E FARMACÊUTICA A EMPREGADOS",;
		"Indicar o valor das despesas com assistência médica, odontológica e farmacêutica. " + CRLF +;
		"Atenção: O valor referente à contratação de serviços de profissionais liberais sem vínculo empregatício ou de sociedades civis deve ser informado nas contas 3.05.01.07.01.03.00 ou 3.05.01.07.01.04.00, conforme o caso." } )
	aadd( aContas, { "3050107013100",;
		"PESQUISAS CIENTÍFICAS E TECNOLÓGICAS",;
		"Contas que registram as despesas efetuadas a esse título, inclusive a contrapartida das amortizações daquelas registradas no ativo diferido" } )
	aadd( aContas, { "3050107013200",;
		"BENS DE NATUREZA PERMANENTE DEDUZIDOS COMO DESPESA",;
		"Contas que registram as despesas com aquisição de bens do ativo imobilizado cujo prazo de vida útil não ultrapasse um ano, ou, caso exceda esse prazo, tenha valor unitário igual ou inferior ao fixado noart. 301 do Decreto no 3.000, de 1999." } )
	aadd( aContas, { "3050107013300",;
		"OUTRAS DESPESAS OPERACIONAIS",;
		"Contas que registram as demais despesas operacionais, cujos títulos não se adaptem à nomenclatura específica de outras contas, tais como:" + CRLF +;
		"a) contribuição sindical;" + CRLF +;
		"b) prêmios de seguro;" + CRLF +;
		"c) fretes e carretosque não componham os custos;" + CRLF +;
		"d) despesas com viagens, diárias e ajudas de custo;" + CRLF +;
		"f) transporte de empregados." } )
	aadd( aContas, { "3050109010100",;
		"(-} ) VARIAÇÕES CAMBIAIS PASSIVAS",;
		"Contas que registram as perdas monetárias passivas resultantes da atualização dos direitos de créditos e das obrigações, calculadas com base nas variações nas taxas de câmbio (Lei no 9.069, de 1995, art. 52, e Lei no 9.249, de 1995, art. 8o).Inclusive a v" + CRLF +;
		"a) à atualização das obrigações e dos créditos em moeda estrangeira, registrada em qualquer data e apurada no encerramento do período de apuração em função da taxa de câmbio vigente;" + CRLF +;
		"b) às operações com moeda estrangeira e conversão de obrigações para moeda nacional, ou novação dessas obrigações, ou sua extinção, total ou parcial, em virtude de capitalização,dação em pagamento, compensação, ou qualquer outro modo, desde que observadas" + CRLF +;
		"Atenção: A amortização dos ajustes de variação cambial contabilizada no ativo diferido deve ser informada na contas 3.03.01.07.01.22.00 (Lei no 9.816, de 1999, art. 2o, e Lei no 10.305, de 2001)." } )
	aadd( aContas, { "3050109010200",;
		"(-} ) PERDAS INCORRIDAS NO MERCADO DE RENDA VARIÁVEL, EXCETO DAY-TRADE",;
		"Contas que registram:" + CRLF +;
		"a) o somatório das perdas incorridas, em cada mês do período de apuração, em operações realizadas nas bolsas de valores, de mercadorias, de futuros e assemelhadas, existentes no País;" + CRLF +;
		"b) as perdas incorridas nas alienações, fora de bolsa, de ouro, ativo financeiro, e de participações societárias, exceto as alienações de participações societárias permanentes em sociedades coligadas e controladas e de participações societárias que perman" + CRLF +;
		"c) as perdas em operações de swap e no resgate de quota de fundo de investimento que mantenha, no mínimo, 67% (sessenta e sete por cento) de ações negociadas no mercado à vista de bolsa de valores ou entidade assemelhada (Lei no 9.532, de 1997, art. 28, a São consideradas assemelhadas às bolsas de valores, de mercadorias e de futuros as entidades cujo objeto social seja análogo ao das referidas bolsas e que funcionem sob a supervisão e fiscalização da Comissão de Valores Mobiliários (CVM)." + CRLF +;
		"Atenção: as perdas apuradas em operações day-trade devem ser informadas em conta própria." } )
	aadd( aContas, { "3050109010300",;
		"(-} ) PERDAS EM OPERAÇÕES DAY-TRADE",;
		"Contas que registram o somatório das perdas diárias apuradas, em cada mês do período de apuração, em operações day-trade.Não se caracteriza como day-trade o exercício da opção e a venda oucompra do ativo no mercado à vista, no mesmo dia.Também não se cara" } )
	aadd( aContas, { "3050109010400",;
		"(-} ) JUROS SOBRE O CAPITAL PRÓPRIO",;
		"Contas que registram as despesas com juros pagos ou creditados individualizadamente a titular, sócios ou acionistas, a título de remuneração do capital próprio, calculados sobre as contas do patrimônio líquido e limitados à variação, pro rata dia, da Taxa de Juros de Longo Prazo (TJLP), observando-se o regime de competência (Lei no 9.249, de 1995, art. 9o)." } )
	aadd( aContas, { "3050109010500",;
		"(-} ) OUTRAS DESPESAS FINANCEIRAS",;
		"Contas que registram as despesas relativas a juros, não incluídas nas em outras contas, a descontos de títulos de crédito e ao deságio na colocação de debêntures ou outros títulos. Tais despesas serão obrigatoriamente rateadas, segundo o regime de competê" + CRLF +;
		"Atenção:" + CRLF +;
		"1) as variações monetárias passivas decorrentes da atualização das obrigações, em função de índices ou coeficientes aplicáveis por disposição legal ou contratual, devem ser informadas como despesa financeira." + CRLF +;
		"2) As variações cambiais passivas não devem ser informadas nesta linha, e sim na conta 3.05.01.09.01.01.00." } )
	aadd( aContas, { "3050109010600",;
		"(-} ) PREJUÍZOS NA ALIENAÇÃO DE PARTICIPAÇÕES NAO INTEGRANTES DO ATIVO PERMANENTE",;
		"Contas que registram os prejuízos havidos em virtude de alienação de ações, títulos ou quotas de capital não integrantes do ativo permanente, desde que não incluídos nas contas 3.05.01.09.01.02.00 ou 3.05.01.09.01.03.00" } )
	aadd( aContas, { "3050109010700",;
		"(-} ) RESULTADOS NEGATIVOS EM PARTICIPAÇÕES SOCIETÁRIAS",;
		"Contas que registram as perdas por ajustes no valor de investimentos relevantes avaliados pelo método da equivalência patrimonial, decorrentes de prejuízos apurados nas controladas e coligadas. " + CRLF +;
		"Atenção: Considera-se controlada a filial, a agência, a sucursal, a dependência ou o escritório de representação no exterior, sempre que os respectivos ativos e passivos não estejam incluídos na contabilidade da investidora, por força de normatização espec" + CRLF +;
		"Devem, também, ser indicados nesta conta os resultados negativos derivados de participações societárias no exterior, avaliadas pelo patrimônio líquido. Incluem-se, nestas informações, as perdas apuradas em filiais, sucursais e agências da pessoa jurídica localizadas no exterior." } )
	aadd( aContas, { "3050109010800",;
		"(-} ) RESULTADOS NEGATIVOS EM SCP",;
		"Conta utilizada pelos sócios ostensivos, pessoas jurídicas, de sociedades em conta de participação, para indicar as perdas por ajustes no valor de participação em SCP, avaliada pelo método da equivalência patrimonial." } )
	aadd( aContas, { "3050109010900",;
		"(-} ) PERDAS EM OPERAÇÕES REALIZADAS NO EXTERIOR",;
		"domiciliada no Brasil, com exceção das perdas de capital decorrentes da alienação de bens e direitos do ativo permanente situados no exterior, que devem ser indicadas na conta 3.05.03.01.03.02.00." } )
	aadd( aContas, { "3050109011000",;
		"(-} ) CONTRAPARTIDA DOS AJUSTES AO VALOR PRESENTE DO REALIZAVEL A LONGO PRAZO",;
		"Contrapartida do ajuste ao valor presente das obrigações, encargos e riscos classificados no passivo exigível a longo prazo, ou decorrentes de efeitos relevantes (art. 183, inciso VIII, da Lei 6.404/76)" } )
	aadd( aContas, { "3050109011100",;
		"(-} ) CONTRAPARTIDA DOS AJUSTES AO VALOR PRESENTE DO EXIGÍVEL A LONGO PRAZO",;
		"Contrapartida do ajuste ao valor presente das obrigações, encargos e riscos classificados no passivo exigível a longo prazo, ou decorrentes de efeitos relevantes (art. 184, inciso III, da Lei 6.404/76)" } )
	aadd( aContas, { "30503        ",;
		"PARTICIPAÇÔES",;
		"" } )
	aadd( aContas, { "306          ",;
		"PROVISÃO PARA CSLL E IRPJ (ATIVIDADE RURAL} )",;
		"" } )
return aContas

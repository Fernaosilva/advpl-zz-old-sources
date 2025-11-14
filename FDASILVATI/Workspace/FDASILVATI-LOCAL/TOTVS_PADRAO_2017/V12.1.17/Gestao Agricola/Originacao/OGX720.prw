#include 'protheus.ch'
#include 'parmtype.ch'
#include 'fwmvcdef.ch'
#include 'ogx720.ch'


/*{Protheus.doc} OGX720
Aglutinação de Fixação
@author jean.schulze
@since 13/11/2017
@version 1.0
@return ${return}, ${return_description}
@param cFilOrg, characters, descricao
@param cCodCtr, characters, descricao
@param cCodCad, characters, descricao
@type function
*/
Function OGX720(cFilOrg, cCodCtr, cCodCad)
	Local aArea		  := GetArea()
	Local aCoors      := FWGetDialogSize( oMainWnd )
	Local oSize       := {}
	Local oFWL        := ""
	Local oDlg		  := Nil
	Local aFilBrowFix := {}
	Local nCont       := 0
	Local nOpcX       := 0
	Local aButtons    := {}
	Local aCpsBrwFix  := {}
	Local cNegocio    := ""


	Private _cFilOrg    := cFilOrg
	Private _cCodCtr    := cCodCtr
	Private _cCodCad	:= cCodCad
	Private _cTabFix    := ""
	Private _oBrowse1   := nil


	//verifica se existe algum cancelamento em andamento
	if !empty(cNegocio := OGX700VNGA(_cFilOrg, _cCodCtr, "3"))
		Help( , , STR0001, , STR0002+cNegocio+STR0003, 1, 0 )
		return .t.
	endif

	aCpsBrwFix := {{STR0004, "MARK"       , "C",1, , "@!"},; //control utilização
				   {STR0005, "NN8_ITEMFX" , TamSX3( "NN8_ITEMFX" )[3]	, TamSX3( "NN8_ITEMFX" )[1]	, TamSX3( "NN8_ITEMFX" )[2]	, PesqPict("NN8","NN8_ITEMFX") 	},; //"Qtd. Take-Up"
				   {STR0006, "NN8_CODNGC" , TamSX3( "NN8_CODNGC" )[3]	, TamSX3( "NN8_CODNGC" )[1]	, TamSX3( "NN8_CODNGC" )[2]	, PesqPict("NN8","NN8_CODNGC") 	},;
				   {STR0007, "NN8_VERSAO" , TamSX3( "NN8_VERSAO" )[3]	, TamSX3( "NN8_VERSAO" )[1]	, TamSX3( "NN8_VERSAO" )[2]	, PesqPict("NN8","NN8_VERSAO") 	},;
			       {STR0008, "NN8_CODCAD" , TamSX3( "NN8_CODCAD" )[3]	, TamSX3( "NN8_CODCAD" )[1]	, TamSX3( "NN8_CODCAD" )[2]	, PesqPict("NN8","NN8_CODCAD") 	},;
			       {STR0009, "NN8_DATA"   , TamSX3( "NN8_DATA" )[3]	    , TamSX3( "NN8_DATA" )[1]	, TamSX3( "NN8_DATA" )[2]	, PesqPict("NN8","NN8_DATA") 	},;
			       {STR0010, "NN8_VALUNI" , TamSX3( "NN8_VALUNI" )[3]	, TamSX3( "NN8_VALUNI" )[1]	, TamSX3( "NN8_VALUNI" )[2]	, PesqPict("NN8","NN8_VALUNI") 	},;
			       {STR0011, "NN8_QTDFIX" , TamSX3( "NN8_QTDFIX" )[3]	, TamSX3( "NN8_QTDFIX" )[1]	, TamSX3( "NN8_QTDFIX" )[2]	, PesqPict("NN8","NN8_QTDFIX") 	},;
			       {STR0012, "NN8_QTDENT" , TamSX3( "NN8_QTDENT" )[3]	, TamSX3( "NN8_QTDENT" )[1]	, TamSX3( "NN8_QTDENT" )[2]	, PesqPict("NN8","NN8_QTDENT") 	},;
			       {STR0013, "SALDO"      , TamSX3( "NN8_QTDENT" )[3]	, TamSX3( "NN8_QTDENT" )[1]	, TamSX3( "NN8_QTDENT" )[2]	, PesqPict("NN8","NN8_QTDENT") 	},;
			       {STR0014, "NN8_VALTOT" , TamSX3( "NN8_VALTOT" )[3]	, TamSX3( "NN8_VALTOT" )[1]	, TamSX3( "NN8_VALTOT" )[2]	, PesqPict("NN8","NN8_VALTOT") 	},;
			       {STR0015, "NN8_MOEDA"  , TamSX3( "NN8_MOEDA" )[3]	    , TamSX3( "NN8_MOEDA" )[1]	, TamSX3( "NN8_MOEDA" )[2]	, PesqPict("NN8","NN8_MOEDA ") 	},;
			       {STR0016, "NN8_TXMOED" , TamSX3( "NN8_TXMOED" )[3]	, TamSX3( "NN8_TXMOED" )[1]	, TamSX3( "NN8_TXMOED" )[2]	, PesqPict("NN8","NN8_TXMOED") 	},;
			       {STR0017, "NN8_TIPAGL" , "C",3, , "@!"	},; //"Qtd. Take-Up"
				   {STR0018, "NN8_DATINI" , TamSX3( "NN8_DATINI" )[3]	, TamSX3( "NN8_DATINI" )[1]	, TamSX3( "NN8_DATINI" )[2]	, PesqPict("NN8","NN8_DATINI") 	},;
			       {STR0019, "NN8_DATFIN" , TamSX3( "NN8_DATFIN" )[3]	, TamSX3( "NN8_DATFIN" )[1]	, TamSX3( "NN8_DATFIN" )[2]	, PesqPict("NN8","NN8_DATFIN") 	},;
			       {STR0020, "NN8_CODCTR" , TamSX3( "NN8_CODCTR" )[3]	, TamSX3( "NN8_CODCTR" )[1]	, TamSX3( "NN8_CODCTR" )[2]	, PesqPict("NN8","NN8_CODCTR") 	}}	//"Qtd. Take-Up"
	
	Processa({|| _cTabFix := MontaTabel(aCpsBrwFix, {{"", "NN8_CODCTR+NN8_ITEMFX"}})}, STR0021)

	//chama o modelo - criar o dados
	fLoadDados()
	
	//verifica se tem dados 
	DbSelectArea((_cTabFix))
	DbGoTop()
	If !DbSeek((_cTabFix)->NN8_CODCTR+(_cTabFix)->NN8_ITEMFX)
		Help( , , STR0001, , STR0022, 1, 0 )
		return .t.
	endif
	
	//tamanho da tela principal
	oSize := FWDefSize():New(.t.) //considerar o enchoice
	oSize:AddObject('DLG',100,100,.T.,.T.)
	oSize:SetWindowSize(aCoors)
	oSize:lProp 	:= .T.
	oSize:aMargins := {0,0,0,0}
	oSize:Process()

	oDlg := TDialog():New(  oSize:aWindSize[1], oSize:aWindSize[2], oSize:aWindSize[3], oSize:aWindSize[4], STR0023, , , , , CLR_BLACK, CLR_WHITE, , , .t. )

	oPnl1:= tPanel():New(oSize:aPosObj[1,1],oSize:aPosObj[1,2],,oDlg,,,,,,oSize:aPosObj[1,4],oSize:aPosObj[1,3] - 30 /*enchoice bar*/)

	// Instancia o layer
	oFWL := FWLayer():New()

	// Inicia o Layer
	oFWL:init( oPnl1, .F. )

	// Cria as divisões horizontais
	oFWL:addLine('TOP'    , 100 , .F.)
	oFWL:addCollumn( 'LEFT-T'  ,100, .F., 'TOP' )

	//cria as janelas
	oFWL:addWindow( 'LEFT-T' , 'Wnd1', STR0024,  100 /*tamanho*/, .F., .T.,, 'TOP' )

	// Recupera os Paineis das divisões do Layer
	oPnlWnd1:= oFWL:getWinPanel( 'LEFT-T' , 'Wnd1', 'TOP' )

	/****************************COMPONENTES À FIXAR ****************/
	_oBrowse1 := FWMBrowse():New()
    _oBrowse1:SetAlias(_cTabFix)
    _oBrowse1:DisableDetails()
    _oBrowse1:SetMenuDef( "" )
    _oBrowse1:DisableReport(.T.)
    _oBrowse1:SetProfileID("OGX720NN8")
    
     //marcação de itens
	_oBrowse1:AddMarkColumns( { ||Iif( !Empty( (_cTabFix)->MARK = "1" ),"LBOK","LBNO" ) },{ || OGX720DB(), OGX720UP(_oBrowse1, .f.),  _oBrowse1:SetFocus(), _oBrowse1:GoColumn(1)  }, { || OGX720HD() , OGX720UP(_oBrowse1, .t.),  _oBrowse1:SetFocus()  } )
    
    For nCont := 2 to Len(aCpsBrwFix)
        _oBrowse1:AddColumn( {aCpsBrwFix[nCont][1]  , &("{||"+aCpsBrwFix[nCont][2]+"}") ,aCpsBrwFix[nCont][3],aCpsBrwFix[nCont][6]} )
    Next nCont

    _oBrowse1:Activate(oPnlWnd1)

    //cria os botões adicionais
    Aadd( aButtons, {STR0023, {|| OGX720AGLU()},STR0023, STR0023 , {|| .T.}} )

	oDlg:Activate( , , , .t., , , EnchoiceBar(oDlg, , {||  oDlg:End() } /*Fechar*/,,@aButtons,,,.f.,.f.,.f.,.f.,.f.) )

	RestArea(aArea)

return .f.

/** {Protheus.doc} SetDataBlc
Função que monta as Temp-Tables da Rotina
@param:     Nil
@return:    boolean - True ou False
@author:    Equipe Agroindustria
@since:     24/07/2017
@Uso:       OGX720 - Consulta de Blocos/Fardos
*/
Static Function MontaTabel(aCpsBrow, aIdxTab)
    Local nCont 	:= 0
    Local cTabela	:= ''
	Local aStrTab 	:= {}	//Estrutura da tabela
	Local oArqTemp	:= Nil	//Objeto retorno da tabela

    //-- Busca no aCpsBrow as propriedades para criar as colunas
    For nCont := 1 to Len(aCpsBrow)
        aADD(aStrTab,{aCpsBrow[nCont][2], aCpsBrow[nCont][3], aCpsBrow[nCont][4], aCpsBrow[nCont][5] })
    Next nCont
   	//-- Tabela temporaria de pendencias
   	cTabela  := GetNextAlias()
   	//-- A função AGRCRTPTB está no fonte AGRUTIL01 - Funções Genericas
    oArqTemp := AGRCRTPTB(cTabela, {aStrTab, aIdxTab})
Return cTabela


/*{Protheus.doc} fLoadDados
Obtem os dados das fixações de componente e preço
@author jean.schulze
@since 27/09/2017
@version undefined
@param _aCompnent, , descricao
@type function
*/
Static Function fLoadDados(_aCompnent)
	Local aArea			:= GetArea()
	Local cAliasNN8 	:= GetNextAlias()
	
	DbSelectArea(_cTabFix)
	ZAP
	
	BeginSql Alias cAliasNN8

		SELECT NN8.*
	  	  FROM %Table:NN8% NN8
		WHERE NN8.%notDel%
		  AND NN8.NN8_FILIAL = %exp:_cFilOrg%
		  AND NN8.NN8_CODCTR = %exp:_cCodCtr%
		 // AND NN8.NN8_CODCAD = %exp:_cCodCad%
		  AND NN8.NN8_QTDFIX > NN8.NN8_QTDENT
		  AND NN8.NN8_AGLUTI = "" 		  

	EndSQL

	DbselectArea( cAliasNN8 )
	DbGoTop()
	while ( cAliasNN8 )->( !Eof() )

		Reclock(_cTabFix, .T.)					
			(_cTabFix)->NN8_TIPAGL  := iif(( cAliasNN8 )->NN8_TIPAGL <> "1", STR0025, STR0026) 
			(_cTabFix)->NN8_CODCTR  := ( cAliasNN8 )->NN8_CODCTR 
			(_cTabFix)->NN8_ITEMFX  := ( cAliasNN8 )->NN8_ITEMFX
			(_cTabFix)->NN8_CODNGC  := ( cAliasNN8 )->NN8_CODNGC
			(_cTabFix)->NN8_VERSAO  := ( cAliasNN8 )->NN8_VERSAO
			(_cTabFix)->NN8_CODCAD  := ( cAliasNN8 )->NN8_CODCAD
			(_cTabFix)->NN8_VALUNI  := ( cAliasNN8 )->NN8_VALUNI
			(_cTabFix)->NN8_MOEDA   := ( cAliasNN8 )->NN8_MOEDA
			(_cTabFix)->NN8_TXMOED  := ( cAliasNN8 )->NN8_TXMOED 
			(_cTabFix)->NN8_VALTOT  := ( cAliasNN8 )->NN8_VALTOT 
			(_cTabFix)->NN8_DATA    :=  StoD(( cAliasNN8 )->NN8_DATA)
			(_cTabFix)->NN8_DATINI  :=  StoD(( cAliasNN8 )->NN8_DATINI)
			(_cTabFix)->NN8_DATFIN  :=  StoD(( cAliasNN8 )->NN8_DATFIN)
			(_cTabFix)->NN8_QTDFIX  := ( cAliasNN8 )->NN8_QTDFIX 
			(_cTabFix)->NN8_QTDENT  := ( cAliasNN8 )->NN8_QTDENT
			(_cTabFix)->SALDO       := (_cTabFix)->NN8_QTDFIX -  (_cTabFix)->NN8_QTDENT
	 	MsUnlock()

		( cAliasNN8 )->( dbSkip() )
	Enddo

	( cAliasNN8 )->( dbCloseArea() )

Return( .t. )


/*{Protheus.doc} OGX720DB
Marcação de itens por Double Click
@author jean.schulze
@since 11/08/2017
@version undefined
@type function
*/
static function OGX720DB(oBrwObj, cBrwName)

	if RecLock((_cTabFix),.F.)	.and. !empty((_cTabFix)->NN8_ITEMFX) //tratamento de excessao - sempre posicionado
		(_cTabFix)->MARK = IIF((_cTabFix)->MARK  == "1", "", "1")
		MsUnlock()
	endif
	
return

/*{Protheus.doc} OGX720HD
Marcação de itens no Header do Browse
@author jean.schulze
@since 11/08/2017
@version undefined
@type function
*/
Static Function OGX720HD()
	Local cOperDat := ""
	
	DbSelectArea((_cTabFix))
	DbGoTop()
	If DbSeek((_cTabFix)->NN8_CODCTR+(_cTabFix)->NN8_ITEMFX)
		cOperDat := IIF((_cTabFix)->MARK  == "1", "", "1")
		While !(_cTabFix)->(Eof())

			If RecLock((_cTabFix),.f.)
				(_cTabFix)->MARK = cOperDat
				MsUnlock()
			EndIf

			(_cTabFix)->( dbSkip() )
		enddo
	endif

return

/*{Protheus.doc} OGX720UP
Função de Update do Browse
@author jean.schulze
@since 11/08/2017
@version undefined
@param objBrowser, object, descricao
@param lUpdAll, logical, descricao
@type function
*/
static function OGX720UP(objBrowser, lUpdAll) //tratamento de refresh
	Local nLineAt := 0

	Default lUpdAll := .t.

	if lUpdAll
		objBrowser:UpdateBrowse() //reconstroi tudo
	else
		objBrowser:LineRefresh() //só refaz a linha
	endif
	objBrowser:GoColumn(1)
return .t.

/*{Protheus.doc} OGX720AGLU
Realiza a aglutinação de Preços
@author jean.schulze
@since 13/11/2017
@version 1.0
@return ${return}, ${return_description}
@type function
*/
function OGX720AGLU()
	Local lRetorno := .t.
	Local aListFix := {}
	Local aNewsFix := {}
	Local nQtd     := 0
	Local lOpcao   := .f.
	Local oDlg2    := nil
	Local dDate    := dDataBase
	Local nSeqfix  := 0
	Local nX       := 0
	Local cUMCtr   := Posicione("NJR",1,_cFilOrg+_cCodCtr , "NJR_UM1PRO")
	Local cUMPrc   := Posicione("NJR",1,_cFilOrg+_cCodCtr , "NJR_UMPRC")
	
	Private nValorNN8   := 0
	
	//monta a média ponderada X quantidade
	DbSelectArea((_cTabFix))
	DbGoTop()
	If DbSeek((_cTabFix)->NN8_CODCTR+(_cTabFix)->NN8_ITEMFX)
		While !(_cTabFix)->(Eof())

			If (_cTabFix)->MARK == "1" //está marcado
				aAdd(aListFix, {(_cTabFix)->NN8_CODCTR, (_cTabFix)->NN8_ITEMFX, (_cTabFix)->NN8_CODCAD , (_cTabFix)->NN8_QTDFIX - (_cTabFix)->NN8_QTDENT  })
				nValorNN8   += (_cTabFix)->NN8_VALUNI * ((_cTabFix)->NN8_QTDFIX - (_cTabFix)->NN8_QTDENT)
				nQtd     += (_cTabFix)->NN8_QTDFIX - (_cTabFix)->NN8_QTDENT
				
				//monta os dados da nova fixação
				if (nPos := aScan(aNewsFix,{|x| allTrim(x[1]) == alltrim((_cTabFix)->NN8_CODCAD)})) > 0
					aNewsFix[nPos][2] += (_cTabFix)->NN8_QTDFIX - (_cTabFix)->NN8_QTDENT  //valor total
				else //uso de dupla cadencia
					Aadd(aNewsFix, {(_cTabFix)->NN8_CODCAD, (_cTabFix)->NN8_QTDFIX - (_cTabFix)->NN8_QTDENT, (_cTabFix)->NN8_MOEDA, (_cTabFix)->NN8_TXMOED, (_cTabFix)->NN8_DATINI, (_cTabFix)->NN8_DATFIN, "" })
				endif
				
			EndIf

			(_cTabFix)->( dbSkip() )
		enddo
	endif
	
	//verifica se há quantidade
	if len(aListFix) > 1		
		
		//gera a média ponderada
		nValorNN8 := nValorNN8 / nQtd
		
		//abre a tela para saber o dia e se será aplicado a reserva
		oDlg2	:= TDialog():New(200,406,350,750,STR0027,,,,,CLR_BLACK,CLR_WHITE,,,.t.) 
		oDlg2:lEscClose := .f.
			
		@ 038,008 SAY STR0028 PIXEL		
		@ 038,024 MSGET dDate OF oDlg2 PIXEL WHEN .t.
					
		@ 038,072 SAY STR0029 PIXEL 
		@ 038,096 MSGET nValorNN8 OF oDlg2 PIXEL WHEN .t. PICTURE PesqPict("NN8","NN8_VALUNI") VALID POSITIVO() .and. !VAZIO()
	
		ACTIVATE MSDIALOG oDlg2 ON INIT EnchoiceBar(oDlg2,{|| lOpcao := .T., oDlg2:End()},{|| lOpcao := .F.,oDlg2:End()}) CENTERED
		
		//gera o valor - pergunta se está ok
		if lOpcao .and. MsgYesNo(STR0030+alltrim(str(len(aListFix)))+STR0031) 
		
			BEGIN TRANSACTION
				
				nSeqfix := OGX700NN8S(_cFilOrg, _cCodCtr ) //reset sequencie
				
				dbSelectArea( "NN8" )
				dbSetOrder( 1 ) //Filial+CodCtr+Item
				
				//grava as novas fixações de preço
				For nX := 1 to Len(aNewsFix)
					
					nSeqfix++ //incremento no sequencie de dados
					
					RecLock( "NN8", .T. )
					    NN8->NN8_FILIAL := _cFilOrg
						NN8->NN8_CODCTR := _cCodCtr 
						NN8->NN8_CODCAD := aNewsFix[nX][1]
						NN8->NN8_ITEMFX := PadL(cValToChar(nSeqfix), TamSX3( "NN8_ITEMFX" )[1], "0") //sequencia usada na NN8
 						NN8->NN8_TIPOFX := "1" //fixo
						NN8->NN8_STATUS := "2" //fixo  
						NN8->NN8_DATA   := dDate 
						NN8->NN8_DATINI := aNewsFix[nX][5]
						NN8->NN8_DATFIN := aNewsFix[nX][6]
						NN8->NN8_QTDFIX := aNewsFix[nX][2]
						NN8->NN8_MOEDA 	:= aNewsFix[nX][3]
						NN8->NN8_TXMOED := aNewsFix[nX][4]
						NN8->NN8_TIPAGL := "1" //aglutinador
						
						//valor na moeda corrente
						NN8->NN8_VLRUNI := nValorNN8 //verifica a necessidade de conversao para estar no valor da unidade de medida de preço
						NN8->NN8_VLRTOT := Round( nValorNN8 * AGRX001( cUMCtr, cUMPrc, NN8->NN8_QTDFIX) ,2 )    
						
						//valor sem impostos em R$
						NN8->NN8_VLRLIQ := NN8->NN8_VLRUNI // verificar o tratamento a ser realizado no estudo dos impostos
						NN8->NN8_VLRLQT := NN8->NN8_VLRTOT 
												
						//valor em outra moeda
						if NN8->NN8_MOEDA  <> 1 
							
							If NN8->NN8_TXMOED  <= 0 //se a cotação não foi informada
								NN8->NN8_VALUNI := Round(xMoeda( NN8->NN8_VLRUNI, NN8->NN8_MOEDA , 1, dDate ,TamSX3("NN8_TXMOED")[2] ),TamSX3("NN8_VALUNI")[2] )  
							Else
								NN8->NN8_VALUNI  := Round(NN8->NN8_VLRUNI / NN8->NN8_TXMOED , TamSX3("NN8_VALUNI")[2] )
							EndIf
							
							//valor na unidade de medida de preço em dólar - converter
							NN8->NN8_VALTOT := Round( NN8->NN8_VALUNI * AGRX001( cUMCtr, cUMPrc, NN8->NN8_QTDFIX ) ,2 )   
							
							//sem imposots na outra moeda
							NN8->NN8_VALLIQ := NN8->NN8_VALUNI 
							NN8->NN8_VALLQT := NN8->NN8_VALTOT  //total da fixação sem impostos
						else //moeda corrente
							//valor na unidade de medida de preço em dólar - converter
							NN8->NN8_VALUNI := NN8->NN8_VLRUNI
							NN8->NN8_VALTOT := NN8->NN8_VLRTOT
							
							//sem imposots na outra moeda
							NN8->NN8_VALLIQ := NN8->NN8_VLRUNI 
							NN8->NN8_VALLQT := NN8->NN8_VLRTOT //total da fixação sem impostos
							
						endif					
						
						//guarda a sequencia utilizada
						aNewsFix[nX][7] := NN8->NN8_ITEMFX	
						
					NN8->(MsUnLock())
					
				next nx
				
				dbSelectArea( "NN8" )
				dbSetOrder( 1 ) //Filial+CodCtr+Item
				
				For nX := 1 to Len(aListFix)
					
					if lRetorno
					
						if NN8->(dbSeek(_cFilOrg + aListFix[nX][1] + aListFix[nX][2]))
							
							//valida se tem saldo ainda
							if NN8->NN8_QTDFIX - (NN8->NN8_QTDENT - NN8->NN8_QTDAGL) >=  aListFix[nX][4] .and. empty(NN8->NN8_AGLUTI)
								RecLock( "NN8", .F. )
								
								NN8->NN8_QTDAGL := aListFix[nX][4]
								NN8->NN8_QTDFIX -= aListFix[nX][4]
															              
								if (nPos := aScan(aNewsFix,{|x| allTrim(x[1]) == alltrim(NN8->NN8_CODCAD)})) > 0
									NN8->NN8_AGLUTI := aNewsFix[nPos][7]
								else //erro ao encontrar o parent
									lRetorno := .f.
								endif
								                
								NN8->(MsUnLock())
							else
								lRetorno := .f.
							endif
						else
							lRetorno := .f.
						endif
						
					endif				
					
				next nx				
				
				if !lRetorno
					DisarmTransaction()
					Help( , , STR0001, , STR0032, 1, 0 )
					lRetorno := .f.	
				else
					MsgInfo(STR0033, STR0034)
				endif
				
			END TRANSACTION
			
			//reload na tabela
			fLoadDados()	
			
		endif
			
	else
		Help( , , STR0001, , STR0035, 1, 0 )
		lRetorno := .f.	
	endif
	
	OGX720UP(_oBrowse1, .t.)
	
return lRetorno
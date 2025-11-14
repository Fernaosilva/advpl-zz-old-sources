#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXREGIAO.CH"

Static lIBGE 	:= AliasInDic("CC2")
Static cCodPLoc	:= FindSYACod()	//Código do país de instalação do Protheus 
Static lCliReg	:= BIXParInfo( PARM_CLIREG, "L", .F. )

//------------------------------------------------------------------
/*/{Protheus.doc} BIXRegiao
Extrator para a dimensão Regiao do Projeto Extrator TOTVS B.I.

@protected
@author  BI TEAM
@version P12
@since   23/07/2010
/*/
//-------------------------------------------------------------------
Function BIXRegiao( aParameter )
	BIXRegiao():BIXRegiao( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegiao
Visualiza as informações por Região Geográfica do país.

@author  BI TEAM
@version P12
@since   23/07/2010
/*/
//-------------------------------------------------------------------
Class BIXRegiao from BIXProcess
 	Method New() CONSTRUCTOR
	Method BIXRegiao() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
	Method BIXGroupBy() 
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New
Método construtor.

@author  Helio Leal
@version P12
@since   08/11/2016
/*/
//-------------------------------------------------------------------
Method New() class BIXRegiao
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Helio Leal
@version P12 
@since   08/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXRegiao
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Helio Leal
@version P12 
@since   08/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXRegiao
    Local aFields   := {}
    Local aIndexes 	:= {}

	aAdd( aFields, {"HJB_REGIAO" , "C", 32, 0, FK, if( lIBGE, "CC2", "SX5" )} )
	aAdd( aFields, {"HJB_REGGEO" , "C", 40, 0} )
	aAdd( aFields, {"HJB_ESTADO" , "C",  4, 0} )
	aAdd( aFields, {"HJB_CIDADE" , "C", 60, 0} )
	aAdd( aFields, {"HJB_PAIS"   , "C", 60, 0} )
	aAdd( aFields, {"HJB_MACDES" , "C", 40, 0} )
	aAdd( aFields, {"HJB_MACREG" , "C", 10, 0} )
	aAdd( aFields, {"HJB_NOMEUF" , "C", 50, 0} )

	aAdd( aIndexes, {"HJB_REGIAO"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegiao
Construtor do extrator para a dimensão Regiao do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P12
@since   23/07/2010
/*/
//-------------------------------------------------------------------
Method BIXRegiao( aParameter ) class BIXRegiao
	::BIXProcess( aParameter,, "HJB")
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P12
@since   05/08/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRegiao
	Local aArea 		:= GetArea()
	Local aPaisesSYA	:= LoadSYAReg()
	Local aMacroReg		:= BIXLoadMRInfo()
	Local aPaises		:= GetCountryList()
	Local nPos 			:= Ascan( aPaises, {|x| x[1] == cPaisLoc} )
	Local cPais 		:= Upper( aPaises[nPos][2] )
	Local nI			:= 0
	Local cRegiao		:= ""
	Local cCodPais		:= ""
	Local cCodMacro		:= ""
	Local cDescMacro	:= ""
	Local aNewReg		:= {}
	Local cEstAux		:= ""
	Local cPaisAux		:= ""
	Local cFilter		:= ""	

	//Retorna o código da país cadastrado na SYA
	cCodPais := BIXCodPais( cPais, aPaisesSYA )

	//Retorna as informações da macro região
	BIXFindMacroReg( cCodPais, aMacroReg, @cCodMacro, @cDescMacro )

	SX5->( DbSetOrder(1) )
	If SX5->( DbSeek(xFilial("SX5")+'12') )
		While SX5->(! EoF() ) .AND. SX5->X5_FILIAL == xFilial("SX5") .AND. SX5->X5_TABELA == '12'
			cRegiao := GetRegGeo( AllTrim( SX5->X5_CHAVE ) )

			(cAlias)->( DbAppend() )

			If lIBGE
				(cAlias)->CC2_EST 	:= SX5->X5_CHAVE
				(cAlias)->CC2_CODMUN := ""
			Else
				(cAlias)->X5_CHAVE	:= SX5->X5_CHAVE
			EndIf

			(cAlias)->HJB_REGGEO := cRegiao
			(cAlias)->HJB_MACREG := cCodMacro
			(cAlias)->HJB_MACDES := cDescMacro
			(cAlias)->HJB_CIDADE := LK_EMPTY
			(cAlias)->HJB_ESTADO := SX5->X5_CHAVE
			(cAlias)->HJB_PAIS 	 := cPais
			(cAlias)->HJB_NOMEUF := X5Descri()

			// Armazena as informações da Tabela de Municípios do IBGE, caso ela exista
			If lIBGE
				If CC2->( MSSeek( xFilial("CC2") + AllTrim( SX5->X5_CHAVE ) ) )
					While CC2->( !EoF() ) .And. CC2->CC2_FILIAL == xFilial("CC2") .And. Alltrim(CC2->CC2_EST) == Alltrim(SX5->X5_CHAVE)
						(cAlias)->( DbAppend() )

						// CHAVE UNICA
						(cAlias)->CC2_EST 	:= CC2->CC2_EST
						(cAlias)->CC2_CODMUN := CC2->CC2_CODMUN

						(cAlias)->HJB_REGGEO := cRegiao
						(cAlias)->HJB_MACREG := cCodMacro
						(cAlias)->HJB_MACDES := cDescMacro
						(cAlias)->HJB_CIDADE := CC2->CC2_MUN
						(cAlias)->HJB_ESTADO := CC2->CC2_EST
						(cAlias)->HJB_PAIS   := cPais
						(cAlias)->HJB_NOMEUF := X5Descri()

						CC2->( dbSkip() )
					End
				EndIf
				CC2->(DbCloseArea())
			EndIf

			SX5->( DbSkip() )
		EndDo
	EndIf

	For nI := 1 to len(aPaisesSYA)
		If FWNoAccent( AllTrim( cPais ) ) != FWNoAccent( AllTrim( aPaisesSYA[nI][2] ) )
			cCodMacro := ""
			cDescMacro := ""

			//Retorna as informações da macro região
			BIXFindMacroReg( aPaisesSYA[nI][1], aMacroReg, @cCodMacro, @cDescMacro )

			(cAlias)->( DbAppend() )

			//CHAVE UNICA
			If lIBGE
				(cAlias)->CC2_EST 	:= ""
				(cAlias)->CC2_CODMUN := aPaisesSYA[nI][1]
			Else
				(cAlias)->X5_CHAVE   := aPaisesSYA[nI][1]
			EndIf

			(cAlias)->HJB_REGGEO := STR0001 // 'Exterior'
			(cAlias)->HJB_MACREG := cCodMacro
			(cAlias)->HJB_MACDES := cDescMacro
			(cAlias)->HJB_CIDADE := LK_EMPTY
			(cAlias)->HJB_ESTADO := aPaisesSYA[nI][1]
			(cAlias)->HJB_PAIS 	 := aPaisesSYA[nI][2]
			(cAlias)->HJB_NOMEUF := 'EX'
		EndIf
	Next

	
	If lCliReg
		SA1->( DbSetOrder(1) )
		SYA->( DbSetOrder(1) )
		
		//===============================================================================
		// Filtra os clientes com informação de estado e país preechidos.
		//===============================================================================
		cFilter := " A1_FILIAL == '" + xFilial("SA1") + "' .AND. !EMPTY(A1_EST) .AND. !EMPTY(A1_PAIS)"
		SA1->( DBSetFilter ( {|| &cFilter}, cFilter) )
			
		SA1->(DbGotop())
		
		//===============================================================================
		// Percorre o cadastro de cliente para armazenar os estados de outros países
		//===============================================================================		
		While SA1->( !EOF() ) 
			cEstAux	:= ""
			cPaisAux	:= ""

			//===============================================================================
			// Valida os registros que não sejam do país da instalação e 
			// estado igual a 'EX'
			//===============================================================================
			If (cCodPLoc !=  Upper(Alltrim(SA1->A1_PAIS)) .And. Upper(Alltrim(SA1->A1_EST)) != 'EX')
				//===============================================================================
				// Pesquisa no array de controle para verificar se o registro  
				// já foi inserido
				//===============================================================================
				If Ascan(aNewReg, {|x| x[1] == Upper(Alltrim(SA1->A1_PAIS)) .And. x[2] == Upper(Alltrim(SA1->A1_EST))} ) == 0
					//===============================================================================
					// Recupera a descrição do país correspondente
					//===============================================================================
					If SYA->( DbSeek(xFilial("SYA")+Upper(Alltrim(SA1->A1_PAIS))) )
						cPaisAux := SYA->YA_DESCR
					EndIf
					
					//===============================================================================
					// Recupera a descrição do estado correspondente		
					//===============================================================================
					If SX5->( DbSeek(xFilial("SX5")+'12'+Upper(Alltrim(SA1->A1_EST))) )
						cEstAux := X5Descri()
					EndIf
					
					//===============================================================================
					// Se o registro for válido
					//===============================================================================
					If !Empty(cEstAux) .And. !Empty(cPaisAux)
						//===============================================================================
						// Controla os itens inseridos para não haver duplicidade.		
						//===============================================================================
						Aadd(aNewReg, { Upper(Alltrim(SA1->A1_PAIS)),Upper(Alltrim(SA1->A1_EST)) } ) 
	
						//===============================================================================
						// Adiciona o registro na dimensão
						//===============================================================================
						(cAlias)->( DbAppend() )
						
						(cAlias)->CC2_EST 	:= Upper(Alltrim(SA1->A1_EST))
						(cAlias)->CC2_CODMUN := Upper(Alltrim(SA1->A1_PAIS))
						
						(cAlias)->HJB_REGGEO := STR0001 // 'Exterior'
						(cAlias)->HJB_CIDADE := LK_EMPTY
						(cAlias)->HJB_ESTADO := Upper(Alltrim(SA1->A1_EST))
						(cAlias)->HJB_PAIS 	 := cPaisAux
						(cAlias)->HJB_NOMEUF := cEstAux
					EndIf
				Endif
			EndIf
			SA1->( dbSkip() )
		End

		SA1->(DBClearFilter())
		SA1->(DbCloseArea())
		SYA->(DbCloseArea())
	EndIf
	restArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGroupBy
Identifica os campos que serão utilizados para consolidação de dados.  
           
@Return aGroup, array, Array no formato { [ENTITY], { [CAMPO CHAVE], [CAMPO ORIGEM] } }  

@author  Valdiney V GOMES
@version P12 
@since   16/03/2016
/*/
//------------------------------------------------------------------- 
Method BIXGroupBy() class BIXRegiao
	Local aFields := {}

	aAdd( aFields, {} )

	If ( lIBGE )
		aAdd( aFields, { "HJB_REGIAO", "CC2_EST+CC2_CODMUN", STR0002 } ) //"Região Geográfica"
	Else
		aAdd( aFields, { "HJB_REGIAO", "HJB_ESTADO+HJB_CIDADE", STR0002 } ) //"Região Geográfica"
	EndIf
Return { "HJB", aFields }

//-------------------------------------------------------------------
/*/{Protheus.doc} GetRegGeo
Função que retorna a região geográfica conforme o país que está
sendo utilizado.
@param cEstado		Estado para definição da região geográfica.

@protected
@author  Marcia Junko
@version P12
@since   14/11/2013
@return String contendo a descrição da região geográfica
/*/
//-------------------------------------------------------------------
Static Function GetRegGeo( cEstado )
	Local cRet := ""

	If cPaisLoc == "BRA" //Brasil
		Do Case
			Case cEstado $ "DF/GO/MS/MT"
				cRet := 'CENTRO-OESTE'
			Case cEstado $ "AL/BA/CE/MA/PB/PE/PI/RN/SE"
		       cRet := 'NORDESTE'
			Case cEstado $ "AC/AM/AP/PA/RO/RR/TO"
				cRet := 'NORTE'
			Case cEstado $ "ES/MG/SP/RJ"
				cRet := 'SUDESTE'
			Case cEstado $ "PR/RS/SC"
				cRet := 'SUL'
			Otherwise
				cRet := LK_DESC_EMPTY // 'INDEFINIDO'
		EndCase
	ElseIf cPaisLoc == "ARG" //Argentina
		Do Case
			Case cEstado $ "ME/SJ/SL"
				cRet := 'CUYO'
			Case cEstado $ "CF/DF"
		       cRet := 'METROPOLITANA'
			Case cEstado $ "BA"
				cRet := 'BUENOS AIRES'
			Case cEstado $ "CH/CR/FO/MI"
				cRet := 'NORDESTE'
			Case cEstado $ "CA/JU/LR/AS/SE/TU"
				cRet := 'NOROESTE'
			Case cEstado $ "CO/ER/LP/SF"
				cRet := 'PAMPEANA'
			Case cEstado $ "CB/NE/RN/SC/TF"
				cRet := 'PATAGÔNICA'
			Otherwise
				cRet := LK_DESC_EMPTY // 'INDEFINIDO'
		EndCase
	ElseIf cPaisLoc == "CHI" //Chile
		Do Case
			Case cEstado $ "01/02/15"
				cRet := 'NORTE GRANDE'
			Case cEstado $ "03/04"
		       cRet := 'NORTE CHICO'
			Case cEstado $ "05/06/07/08/13/RM"
				cRet := 'CENTRAL'
			Case cEstado $ "09/10/14"
				cRet := 'SUR'
			Case cEstado $ "11/12"
				cRet := 'AUSTRAL'
			Otherwise
				cRet := LK_DESC_EMPTY // 'INDEFINIDO'
		EndCase
	ElseIf cPaisLoc == "COL" //Colômbia
		Do Case
			Case cEstado $ "91/18/94/95/86/97"
				cRet := 'AMAZÔNIA'
			Case cEstado $ "05/11/15/17/25/41/54/63/66/68/73"
		       cRet := 'ANDINA'
			Case cEstado $ "08/13/20/23/47/70/44"
				cRet := 'CARIBE'
			Case cEstado $ "27/76/52/19"
				cRet := 'PACÍFICO'
			Case cEstado $ "50/81/99/85"
				cRet := 'ORINOQUIA'
			Case cEstado $ "88"
				cRet := 'INSULAR'
			Otherwise
				cRet := LK_DESC_EMPTY // 'INDEFINIDO'
		EndCase
	ElseIf cPaisLoc == "MEX" //México
		Do Case
			Case cEstado $ "COAH/NL/TAMP"
				cRet := 'NORESTE'
			Case cEstado $ "BC/BCS/SON/SIN/CHIH/DGO"
		       cRet := 'NOROESTE'
			Case cEstado $ "NAY/JAL/COL/MICH"
				cRet := 'OCCIDENTE'
			Case cEstado $ "PUE/VER/TLAX/HGO"
				cRet := 'ORIENTE'
			Case cEstado $ "AGS/GTO/QRO/SLP/ZAC"
				cRet := 'CENTRONORTE'
			Case cEstado $ "MOR/MEX/DF"
				cRet := 'CENTROSUR'
			Case cEstado $ "TAB/CAMP/QROO/YUC"
				cRet := 'SURESTE'
			Case cEstado $ "GRO/OAX/CHIS"
				cRet := 'SUROESTE'
			Otherwise
				cRet := LK_DESC_EMPTY // 'INDEFINIDO'
		EndCase
	EndIf
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadSYAReg
Função que carrega a relação de países cadastrados na SYA

@protected
@author  Marcia Junko
@version P12
@since   14/11/2013
@return Vetor com a relação de países cadastrados na SYA
/*/
//-------------------------------------------------------------------
Function LoadSYAReg()
	Local cQuery	:= ""
	Local cRetAlias := GetNextAlias()
	Local aPaises	:= {}

	cQuery := "SELECT YA_CODGI, YA_DESCR FROM " + RetSqlName("SYA") + " WHERE YA_FILIAL = '" + ;
		xFilial("SYA") + "' and D_E_L_E_T_ = ' ' ORDER BY YA_DESCR"

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cRetAlias, .T., .F.)

	While (cRetAlias)->(!Eof())
		AAdd(aPaises, {(cRetAlias)->YA_CODGI, (cRetAlias)->YA_DESCR })

		(cRetAlias)->(DbSkip())
	End

	(cRetAlias)->(DBCloseArea())
Return aPaises

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCodPais
Função que pesquisa o código do país cadastrado na tabela SYA atraves
da sua descrição.
@param cPais		Descrição do país a ser pesquisado.
@param aPaisList	Vetor contendo os países cadastrados na SYA

@author  Marcia Junko
@version P12
@since   14/11/2013
@return  cCodPais	Código do país
/*/
//-------------------------------------------------------------------
Static function BIXCodPais( cPais, aPaisList )
	Local aArea 	:= getArea()
	Local cCodPais	:= ""
	Local nPos		:= 0

	nPos := Ascan(aPaisList, {|x| Alltrim(x[2]) == FWNoAccent( Upper( AllTrim( cPais ))) })

	If nPos == 0
		Return ""
	EndIf

	cCodPais := aPaisList[nPos][1]
Return cCodPais

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFindMacroReg
Função para retornar as informações da macro região, caso tenha sido
definida
@param cPais		Código do país utilizado na macro região.
@param aMacroReg	Vetor com as macro regiões cadastradas na HQF
@param cCod			Código da macro região
@param cDesc		Descrição da macro região

@author  Marcia Junko
@version P12
@since   14/11/2013
@return  Nil
/*/
//-------------------------------------------------------------------
Static Function BIXFindMacroReg( cPais, aMacroReg, cCod, cDesc )
	Local aArea		:= getArea()
	Local cCodPais	:= ""
	Local nPos		:= 0

	Default cCod	:= ""
	Default cDesc	:= ""

	If Empty(aMacroReg)
		Return
	EndIf

	nPos := Ascan( aMacroReg, {|x| Alltrim(cPais) $ x[3]})

	If nPos > 0
		cCod := aMacroReg[nPos][1]
		cDesc := aMacroReg[nPos][2]
	EndIf

	restArea( aArea )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FindSYACod
Função que pesquisa o código do país de instalação na relação de 
países cadastrados na SYA

@protected
@author  Marcia Junko
@version P12
@since   29/04/2014
@return Codigo do país de instalação do Protheus
/*/
//-------------------------------------------------------------------
Function FindSYACod()
	Local aPaises	:= GetCountryList()		//lista de países para instalação do Protheus
	Local nPos 		:= 0					//Posição do país no array
	Local cPais 	:= ""					//Descrição do país
	Local nOrdSYA	:= 1
	
	DbSelectArea("SYA")
	nOrdSYA := SYA->(IndexOrd())
	DbSetOrder(2) 		//YA_FILIAL+YA_DESCR
	
	If (nPos := Ascan( aPaises, {|x| x[1] == cPaisLoc} ) ) > 0 
		cPais := Upper( FWNoAccent( aPaises[nPos][2] ) )
	
		If SYA->( MSSeek( xFilial("SYA") + cPais ) )
			SYA->(DbSetOrder(nOrdSYA))
			Return SYA->YA_CODGI
		EndIf
	EndIf

	SYA->(DbSetOrder(nOrdSYA))
Return ""


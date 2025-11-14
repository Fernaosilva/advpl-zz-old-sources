#include "BIXDefs.ch" 
#include "bixregiao.ch"

Static lUseCC2 	:= AliasInDic("CC2")
Static lCliReg	:= BIXGetParam( PARM_CLIREG, "L", .F. )
Static cCodPLoc	:= FindSYACod()	//Código do país de instalação do Protheus

//------------------------------------------------------------------
/*/{Protheus.doc} BIXRegiao
Extrator para a dimensão Regiao do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   23/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXRegiao(aParam)
	
	// processa a tabela de Regiao
	BIXRegiao():BIXRegiao(aParam)
	                                            
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegiao
Classe do extrator para a dimensão Regiao do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   23/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXRegiao from BIXProcess
	
	method BIXRegiao() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegiao
Construtor do extrator para a dimensão Regiao do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   23/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXRegiao(aParam) class BIXRegiao
	Local aFKs := {}

	If lUseCC2
		aAdd( aFKs, {"HJB_REGIAO", "CC2"} )
	Else
		aAdd( aFKs, {"HJB_REGIAO", "SX5"} )
	EndIf
	
	::BIXProcess(aParam, aFKs, "HJB")
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   05/08/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRegiao
	Local aArea 		:= GetArea()
	Local aPaisesSYA	:= LoadSYAReg()
	Local aPaises		:= GetCountryList()
	Local nPos 		:= Ascan( aPaises, {|x| x[1] == cPaisLoc} )
	Local cPais 		:= Upper( aPaises[nPos][2] )
	Local nI			:= 0
	Local cRegiao		:= ""
	Local aNewReg		:= {}
	Local cEstAux		:= ""
	Local cPaisAux	:= ""
	Local cFilter		:= ""
	
	SX5->( DbSetOrder(1) )
	If SX5->( DbSeek(xFilial("SX5")+'12') )
		While SX5->(! EoF() ) .AND. SX5->X5_FILIAL == xFilial("SX5") .AND. SX5->X5_TABELA == '12'
			cRegiao := GetRegGeo( AllTrim( SX5->X5_CHAVE ) )
		
			(cAlias)->( DbAppend() )
			
			//CHAVE UNICA 
			If lUseCC2
				(cAlias)->CC2_EST 	:= SX5->X5_CHAVE
				(cAlias)->CC2_CODMUN := ""
			Else
				(cAlias)->X5_CHAVE	:= SX5->X5_CHAVE
			EndIf

			(cAlias)->HJB_REGGEO 	:= cRegiao
			(cAlias)->HJB_CIDADE 	:= LK_EMPTY
			(cAlias)->HJB_ESTADO	:= SX5->X5_CHAVE
			(cAlias)->HJB_PAIS 		:= cPais
			(cAlias)->HJB_NOMEUF	:= X5Descri()

			// Armazena as informações da Tabela de Municípios do IBGE, caso ela exista
			If lUseCC2
				If CC2->( MSSeek( xFilial("CC2") + AllTrim( SX5->X5_CHAVE ) ) )
					While CC2->( !EoF() ) .And. CC2->CC2_FILIAL == xFilial("CC2") .And. Alltrim(CC2->CC2_EST) == Alltrim(SX5->X5_CHAVE)
						(cAlias)->( DbAppend() )

						// CHAVE UNICA
						(cAlias)->CC2_EST 	:= CC2->CC2_EST
						(cAlias)->CC2_CODMUN := CC2->CC2_CODMUN

						(cAlias)->HJB_REGGEO := cRegiao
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
			(cAlias)->( DbAppend() )
			
			//CHAVE UNICA
			If lUseCC2
				(cAlias)->CC2_EST 	:= ""
				(cAlias)->CC2_CODMUN := aPaisesSYA[nI][1]
			Else
				(cAlias)->X5_CHAVE   := aPaisesSYA[nI][1]
			EndIf
			
			(cAlias)->HJB_REGGEO := STR0001 // 'Exterior'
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
			cEstAux		:= ""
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
/*/{Protheus.doc} GetRegGeo
Função que retorna a região geográfica conforme o país que está
sendo utilizado.
@param cEstado		Estado para definição da região geográfica.

@protected
@author  Marcia Junko
@version P11
@since   15/01/2014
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
/*/{Protheus.doc} BIXVldRegiao
Função que valida o relacionamento da região (estado, cidade e país).
@param cAlias 		Alias em que as informações serão baseadas.
@param cAliasFato 	Alias da fato
@param cEstado		Informação do estado para pesquisa.
@param cCodMun		Informação da cidade para pesquisa.
@param cPais		Informação do país para pesquisa.
@param cAliasTmp	Alias caso utilize informações da query para pesquisa.


@protected
@author  Marcia Junko
@version P11
@since   15/01/2014
@return Vetor com as validações a serem feitas para a região
/*/
//-------------------------------------------------------------------
Function BIXVldRegiao( cAlias, cAliasFato, cEstado, cCodMun, cPais, cAliasTmp )
	Local aArea 		:= GetArea()
	Local aVldReg		:= {}
	Local aVldCC2		:= {}
	Local aVldSX5		:= {}
	Local aVldSYA		:= {}
	Local aCpoVldSX5	:= {}
	Local aCpoVldSYA	:= {}
	Local cPrefixo	:= PrefixoCpo(cAlias)
	Local lFindCli	:= (cAlias == "SA1" .And. lCliReg)
	Local lFindPais	:= .F.
	Local lFindEst	:= .F.

	Default cEstado 	:= ""
	Default cCodMun 	:= ""
	Default cPais		:= ""
	Default cAliasTmp	:= cAlias
	
	// Define os vetores de validação
	If lUseCC2
		aCpoVldSX5:= {"CC2_EST"}
		aCpoVldSYA:= {"CC2_CODMUN"}
	Else
		aCpoVldSX5:= {cAliasFato+"_REGIAO"}
		aCpoVldSYA:= {cAliasFato+"_REGIAO"}
	EndIf
			
	If cAlias != "SRA"
		aAdd(aVldCC2, { "CC2", 1, {cAliasTmp + "->" + cPrefixo + "_EST", cAliasTmp + "->" + cPrefixo + "_COD_MUN"} , ID_MSGREGEO , {"CC2_EST", "CC2_CODMUN"} , .T. } ) // Dimensão Região
		aAdd(aVldSX5, { "SX5", 1, {"'12'", cAliasTmp + "->" + cPrefixo + "_EST"}, ID_MSGREGEO , aCpoVldSX5, .T. } ) // Dimensão Região
		aAdd(aVldSYA, { "SYA", 1, {cAliasTmp + "->" + cPrefixo + "_PAIS"}, ID_MSGREGEO , aCpoVldSYA, .T. } ) // Dimensão Região		
	Else 
		aAdd(aVldCC2, { "CC2", 1, {cAliasTmp + "->" + cPrefixo + "_NATURAL"}, ID_MSGREGEO , aCpoVldSX5 , .T. } ) // Dimensão Região
		aAdd(aVldSX5, { "SX5", 1, {"'12'", cAliasTmp + "->" + cPrefixo + "_NATURAL"} , ID_MSGREGEO , aCpoVldSX5, .T. } ) // Dimensão Região
	EndIf 

	// Se utilizar a CC2, pesquisa pelo município
	If lUseCC2 
	 	If CC2->( MSSeek( xFilial("CC2") + cEstado + cCodMun ))
	 		Return aVldCC2
	 	EndIf
 	EndIf
	
	If lFindCli
		If (!Empty(cPais) .And. (cPais != cCodPLoc .And. SYA->( MSSeek( xFilial("SYA") + cPais )))) 
			aAdd(aVldReg, { "SYA", 1, {cAliasTmp + "->" + cPrefixo + "_PAIS"}, ID_MSGREGEO , aCpoVldSYA, .T. } ) // Dimensão Região
			lFindPais := .T.
		EndIf
		
		If (cEstado != 'EX' .And. SX5->( MSSeek( xFilial("SX5") + '12' + cEstado )))
			aAdd(aVldReg, { "SX5", 1, {"'12'", cAliasTmp + "->" + cPrefixo + "_EST"}, ID_MSGREGEO , aCpoVldSX5, .T. } ) // Dimensão Região
			lFindEst := .T.
		EndIf
		
		If !lFindPais .And. !lFindEst
			aVldSX5[1][6] := .F. 
			Return aVldSX5
		EndIf
	// Se não utilizar a CC2 ou não encontrar referêcia, pesquisa pelo estado
	Elseif (cEstado != 'EX' .And. SX5->( MSSeek( xFilial("SX5") + '12' + cEstado )))
 		Return aVldSX5
 	// Se não utilizar a CC2, não encontrar referêcia e o país do registro for diferente do país de instalação, pesquisa pelo país
 	ElseIf (cPais != cCodPLoc .And. SYA->( MSSeek( xFilial("SYA") + cPais )))
 		Return aVldSYA
 	Else // Se não encontrar referêcia em nenhuma das opções acima, assume a falha na pesquisa por estado
		aVldSX5[1][6] := .F. 
		Return aVldSX5
	Endif
Return aVldReg


//-------------------------------------------------------------------
/*/{Protheus.doc} LoadSYAReg
Função que carrega a relação de países cadastrados na SYA

@protected
@author  Marcia Junko
@version P11
@since   15/01/2014
@return Vetor com a relação de países cadastrados na SYA
/*/
//-------------------------------------------------------------------
Function LoadSYAReg()
	Local cQuery	:= ""
	Local cRetAlias := GetNextAlias()
	Local aPaises	:= {}

	cQuery := "SELECT YA_CODGI, YA_DESCR FROM " + RetSqlName("SYA") + " " + ; 
		"WHERE YA_FILIAL = '" + xFilial("SYA") + "' and D_E_L_E_T_ = ' ' " + ;
		"ORDER BY YA_DESCR"

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cRetAlias, .T., .F.)

	While (cRetAlias)->(!Eof())
		AAdd(aPaises, {(cRetAlias)->YA_CODGI, (cRetAlias)->YA_DESCR })

		(cRetAlias)->(DbSkip())
	End

	(cRetAlias)->(DBCloseArea())
Return aPaises

//-------------------------------------------------------------------
/*/{Protheus.doc} FindSYACod
Função que pesquisa o código do país de instalação na relação de 
países cadastrados na SYA

@protected
@author  Marcia Junko
@version P11
@since   25/04/2014
@return Codigo do país de instalação do Protheus
/*/
//-------------------------------------------------------------------
Static Function FindSYACod()
	Local aPaises	:= GetCountryList()		//lista de países para instalação do Protheus
	Local nPos 		:= 0					//Posição do país no array
	Local cPais 	:= ""					//Descrição do país
	Local nOrdSYA	:= 1
	
	DbSelectArea("SYA")
	nOrdSYA := SYA->(IndexOrd())
	SYA->(DbSetOrder(2)) 		//YA_FILIAL+YA_DESCR
	
	If (nPos := Ascan( aPaises, {|x| x[1] == cPaisLoc} ) ) > 0 
		cPais := Upper( FWNoAccent( aPaises[nPos][2] ) )
	
		If SYA->( MSSeek( xFilial("SYA") + cPais ) )
			SYA->(DbSetOrder(nOrdSYA))
			Return SYA->YA_CODGI
		EndIf
	EndIf
	
	SYA->(DbSetOrder(nOrdSYA))
Return ""
#include 'protheus.ch'
#include 'parmtype.ch'
#Include 'FWBrowse.ch'
#Include 'OGC040.ch'
#DEFINE CRLF CHR(13)+CHR(10)

Static __cTabBlc	:= "" //Tabela Temporária de Blocos
Static __cTabFar	:= "" //Tabela Temporária de Fardos

/*{Protheus.doc} OGC040
Consulta de Fardos e Blocos do Contrato
@author jean.schulze
@since 26/05/2017
@version undefined
@param pcCodCtr, , descricao
@type function
*/
function OGC040(pcCodCtr)
	Local aCoors      := FWGetDialogSize( oMainWnd )
	Local oSize       := {}
	Local oFWL        := ""
	Local cAliasDXD   := GetNextAlias()
	Local cAliasDXI   := GetNextAlias()
	Local oDlg		  := Nil
	Local aFilBrowBlc := {}
	Local aFilBrowFar := {}
	Local nCont       := 0
	Local nOpcX       := 0
	Local aButtons    := {}

	Private _cCodCtr        := pcCodCtr //contrato selecionado
	Private __aFixacaoSelec := {}       //Array com dados da Fixação NN8
	Private __nVlrBaseFix := 0        //Valor unitário da Fixação    
	Private __lFixacao    := .F.
    	Private __aBlocosFix := {} //fardos que serão calculados
	//----- Proteção para chamadas atraves do Menu
	//- Realizada a proteção para MERGE com MAIN
	If Empty(pcCodCtr)
		Help('',1,"AGRNOEXISTFUN") //"Função não disponível para Menu.
		Return()
	EndIf
	//------------------------------------------------------------------

	//campos blocos
	aCpsBrowBlc := {{STR0026 , "MARK"    	, "C" ,  1, , "@!"},; //control utilização
					{STR0017 , "DXP_STATUS"	, TamSX3( "DXP_STATUS" )[3]	, TamSX3( "DXP_STATUS" )[1]	, TamSX3( "DXP_STATUS" )[2]	, PesqPict("DXP","DXP_STATUS") 	},; //"Qtd. Take-Up"
					{STR0043 , "TMP_QTDFAR" , "N" ,  4, , "@" },; //Qtd. Fardo
					{STR0050 , "TMP_MSG"    , "M" , 20, , "@" },; //Mensagem
					{STR0001 , "DXP_ITECAD"	, TamSX3( "DXP_ITECAD" )[3]	, TamSX3( "DXP_ITECAD" )[1]	, TamSX3( "DXP_ITECAD" )[2]	, PesqPict("DXP","DXP_ITECAD") 	},;
					{STR0002 , "DXD_FILIAL"	, TamSX3( "DXD_FILIAL" )[3]	, TamSX3( "DXD_FILIAL" )[1]	, TamSX3( "DXD_FILIAL" )[2]	, PesqPict("DXD","DXD_FILIAL") 	},;	//"Reserva"
			        {STR0003 , "DXD_CODIGO"	, TamSX3( "DXD_CODIGO" )[3]	, TamSX3( "DXD_CODIGO" )[1]	, TamSX3( "DXD_CODIGO" )[2]	, PesqPict("DXD","DXD_CODIGO") 	},;	//"Reserva"
			        {STR0011 , "DXP_CODIGO"	, TamSX3( "DXP_CODIGO" )[3]	, TamSX3( "DXP_CODIGO" )[1]	, TamSX3( "DXP_CODIGO" )[2]	, PesqPict("DXP","DXP_CODIGO") 	},;
					{STR0004 , "DXD_CLACOM"	, TamSX3( "DXD_CLACOM" )[3]	, TamSX3( "DXD_CLACOM" )[1]	, TamSX3( "DXD_CLACOM" )[2]	, PesqPict("DXD","DXD_CLACOM") 	},;	//"Reserva"
					{STR0005 , "DXD_SAFRA"	, TamSX3( "DXD_SAFRA" )[3]	, TamSX3( "DXD_SAFRA" )[1]	, TamSX3( "DXD_SAFRA" )[2]	, PesqPict("DXD","DXD_SAFRA") 	},; //"Qtd. Take-Up"
					{STR0014 , "NJR_VLRBAS"	, TamSX3( "NJR_VLRBAS" )[3]	, TamSX3( "NJR_VLRBAS" )[1]	, TamSX3( "NJR_VLRBAS" )[2]	, PesqPict("NJR","NJR_VLRBAS") 	},; //"Qtd. Take-Up"
					{STR0020 , "DXI_VADFOL"	, TamSX3( "DXI_VADFOL" )[3]	, TamSX3( "DXI_VADFOL" )[1]	, TamSX3( "DXI_VADFOL" )[2]	, PesqPict("DXI","DXI_VADFOL") 	},; //agio folha
					{STR0021 , "DXI_VADCOR"	, TamSX3( "DXI_VADCOR" )[3]	, TamSX3( "DXI_VADCOR" )[1]	, TamSX3( "DXI_VADCOR" )[2]	, PesqPict("DXI","DXI_VADCOR") 	},; //agio cor
					{STR0022 , "DXI_VADHVI"	, TamSX3( "DXI_VADHVI" )[3]	, TamSX3( "DXI_VADHVI" )[1]	, TamSX3( "DXI_VADHVI" )[2]	, PesqPict("DXI","DXI_VADHVI") 	},; //agio hvi
					{STR0023 , "DXI_VADOUT" , TamSX3( "DXI_VADOUT" )[3]	, TamSX3( "DXI_VADOUT" )[1]	, TamSX3( "DXI_VADOUT" )[2]	, PesqPict("DXI","DXI_VADOUT") 	},; //agio outros
					{STR0015 , "DXI_VADTOT"	, TamSX3( "DXI_VADTOT" )[3]	, TamSX3( "DXI_VADTOT" )[1]	, TamSX3( "DXI_VADTOT" )[2]	, PesqPict("DXI","DXI_VADTOT") 	},; //agio total
					{STR0016 , "DXI_VLCAGD"	, TamSX3( "DXI_VLCAGD" )[3]	, TamSX3( "DXI_VLCAGD" )[1]	, TamSX3( "DXI_VLCAGD" )[2]	, PesqPict("DXI","DXI_VLCAGD") 	},; //valor com ágio/deságio
					{STR0007 , "TMP_PSLIQU"	, TamSX3( "NJR_QTDINI" )[3]	, TamSX3( "NJR_QTDINI" )[1]	, TamSX3( "NJR_QTDINI" )[2]	, PesqPict("NJR","NJR_QTDINI") 	},;	//"Reserva"
					{STR0024 , "TMP_VLRTOT"	, TamSX3( "NJR_VLRTOT" )[3]	, TamSX3( "NJR_VLRTOT" )[1]	, TamSX3( "NJR_VLRTOT" )[2]	, PesqPict("NJR","NJR_VLRTOT") 	}}  //ValorBase
	//campos Fardos
	aCpsBrowFar := {{STR0026 , "MARK"	    , "C",  1,  , "@!"},;           //control utilização
					{STR0027 , "DXP_RECNO"  , "N", 18, 0, "@ 9999999999"},; //recno reserva
					{STR0028 , "DXI_RECNO"  , "N", 18, 0, "@ 9999999999"},; //recno fardo
					{STR0050 , "TMP_MSG"    , "M", 20,  , "@" },;           //Mensagem
					{STR0017 , "DXP_STATUS"	, TamSX3( "DXP_STATUS" )[3]	, TamSX3( "DXP_STATUS" )[1]	, TamSX3( "DXP_STATUS" )[2]	, PesqPict("DXP","DXP_STATUS") 	},; //"Qtd. Take-Up"
					{STR0001 , "DXP_ITECAD"	, TamSX3( "DXP_ITECAD" )[3]	, TamSX3( "DXP_ITECAD" )[1]	, TamSX3( "DXP_ITECAD" )[2]	, PesqPict("DXP","DXP_ITECAD") 	},;
					{STR0002 , "DXI_FILIAL"	, TamSX3( "DXI_FILIAL" )[3]	, TamSX3( "DXI_FILIAL" )[1]	, TamSX3( "DXI_FILIAL" )[2]	, PesqPict("DXI","DXI_FILIAL") 	},;	//"Reserva"
			        {STR0006 , "DXI_CODIGO"	, TamSX3( "DXI_CODIGO" )[3]	, TamSX3( "DXI_CODIGO" )[1]	, TamSX3( "DXI_CODIGO" )[2]	, PesqPict("DXI","DXI_CODIGO") 	},;	//"Reserva"
			        {STR0003 , "DXI_BLOCO"	, TamSX3( "DXI_BLOCO" )[3]	, TamSX3( "DXI_BLOCO" )[1]	, TamSX3( "DXI_BLOCO" )[2]	, PesqPict("DXI","DXI_BLOCO") 	},;	//"Reserva"
			        {STR0011 , "DXP_CODIGO"	, TamSX3( "DXP_CODIGO" )[3]	, TamSX3( "DXP_CODIGO" )[1]	, TamSX3( "DXP_CODIGO" )[2]	, PesqPict("DXP","DXP_CODIGO") 	},;
					{STR0004 , "DXI_CLACOM"	, TamSX3( "DXI_CLACOM" )[3]	, TamSX3( "DXI_CLACOM" )[1]	, TamSX3( "DXI_CLACOM" )[2]	, PesqPict("DXI","DXI_CLACOM") 	},;	//"Reserva"
			        {STR0005 , "DXI_SAFRA"	, TamSX3( "DXI_SAFRA" )[3]	, TamSX3( "DXI_SAFRA" )[1]	, TamSX3( "DXI_SAFRA" )[2]	, PesqPict("DXI","DXI_SAFRA") 	},;
			        {STR0007 , "DXI_PSLIQU"	, TamSX3( "DXI_PSLIQU" )[3]	, TamSX3( "DXI_PSLIQU" )[1]	, TamSX3( "DXI_PSLIQU" )[2]	, PesqPict("DXI","DXI_PSLIQU") 	},;	//"Reserva"
			        {STR0016 , "DXI_VLCAGD"	, TamSX3( "DXI_VLCAGD" )[3]	, TamSX3( "DXI_VLCAGD" )[1]	, TamSX3( "DXI_VLCAGD" )[2]	, PesqPict("DXI","DXI_VLCAGD") 	},; //agio total
					{STR0025 , "TMP_VLRTOT"	, TamSX3( "NJR_VLRTOT" )[3]	, TamSX3( "NJR_VLRTOT" )[1]	, TamSX3( "NJR_VLRTOT" )[2]	, PesqPict("NJR","NJR_VLRTOT") 	}}	//"Qtd. Take-Up"

	Processa({|| __cTabBlc := MontaTabel(aCpsBrowBlc, {{"", "DXD_FILIAL+DXD_SAFRA+DXD_CODIGO"}})},STR0018)
	Processa({|| __cTabFar := MontaTabel(aCpsBrowFar, {{"", "DXI_FILIAL+DXI_SAFRA+DXI_BLOCO+DXP_CODIGO+DXI_CODIGO"}})},STR0018)

	Processa({|| fGetDados()},STR0019)

	//tamanho da tela principal
	oSize := FWDefSize():New(.t.) //considerar o enchoice
	oSize:AddObject('DLG',100,100,.T.,.T.)
	oSize:SetWindowSize(aCoors)
	oSize:lProp 	:= .T.
	oSize:aMargins := {0,0,0,0}
	oSize:Process()

	oDlg := TDialog():New(  oSize:aWindSize[1], oSize:aWindSize[2], oSize:aWindSize[3], oSize:aWindSize[4], STR0008, , , , , CLR_BLACK, CLR_WHITE, , , .t. ) //Consulta Blocos e Fardos

	oPnl1:= tPanel():New(oSize:aPosObj[1,1],oSize:aPosObj[1,2],,oDlg,,,,,,oSize:aPosObj[1,4],oSize:aPosObj[1,3] - 30 /*enchoice bar*/)

	// Instancia o layer
	oFWL := FWLayer():New()

	// Inicia o Layer
	oFWL:init( oPnl1, .F. )

	// Cria as divisões horizontais
	oFWL:addLine( 'MASTER'   , 100 , .F.)
	oFWL:addCollumn( 'LEFT' ,50,.F., 'MASTER' )
	oFWL:addCollumn( 'RIGHT' , 50,.F., 'MASTER' )

	oFWL:setColSplit ( 'LEFT', 1,  'MASTER' )
	oFWL:setColSplit ( 'RIGHT', 2,  'MASTER' )

	//cria as janelas
	oFWL:addWindow( 'LEFT' , 'Wnd1', STR0009,  100 /*tamanho*/, .F., .T.,, 'MASTER' )
	oFWL:addWindow( 'RIGHT', 'Wnd2', STR0010,  100 /*tamanho*/, .F., .T.,, 'MASTER' )

	// Recupera os Paineis das divisões do Layer
	oPnlWnd1:= oFWL:getWinPanel( 'LEFT' , 'Wnd1', 'MASTER' )
	oPnlWnd2:= oFWL:getWinPanel( 'RIGHT', 'Wnd2', 'MASTER' )


	/****************** BLOCOS ********************************/
	//adicionando os widgets de tela
	oBrowse1 := FWMBrowse():New()
    oBrowse1:SetAlias(__cTabBlc)
    oBrowse1:DisableDetails()
    oBrowse1:SetMenuDef( "" )
    oBrowse1:DisableReport(.T.)
    oBrowse1:DisableSeek(.T.)
    oBrowse1:SetProfileID("OGC040BLC")
    oBrowse1:SetDoubleClick({|| OGC040HIAG("brw1")})

    //marcação de itens
	oBrowse1:AddMarkColumns( { ||Iif( !Empty( (__cTabBlc)->MARK = "1" ),"LBOK","LBNO" ) },{ || OGC040DB(oBrowse1, "B"), OGC040UP(oBrowse1, .f.), OGC040UP(oBrowse2),  oBrowse1:SetFocus(), oBrowse1:GoColumn(1)  }, { || OGC040HD(oBrowse1, "B") , OGC040UP(oBrowse1), OGC040UP(oBrowse2), oBrowse1:SetFocus()  } )

    //legenda
    oBrowse1:AddLegend( "DXP_STATUS == '1'", "GREEN", STR0012) 	//"Aguardando Take-Up"
	oBrowse1:AddLegend( "DXP_STATUS == '2'", "GRAY" , STR0013) 	//"Take-Up Efetuado"

    For nCont := 5  to Len(aCpsBrowBlc) //desconsiderar MARK, STATUS, QTD_FARDO, MENSAGEM
        if nCont >= 11  //campos de valores alinhados à direita
        	oBrowse1:AddColumn( {aCpsBrowBlc[nCont][1]  , &("{||"+aCpsBrowBlc[nCont][2]+"}") ,aCpsBrowBlc[nCont][3],aCpsBrowBlc[nCont][6],2,aCpsBrowBlc[nCont][4],aCpsBrowBlc[nCont][5],.f.} )
        Else
        	oBrowse1:AddColumn( {aCpsBrowBlc[nCont][1]  , &("{||"+aCpsBrowBlc[nCont][2]+"}") ,aCpsBrowBlc[nCont][3],aCpsBrowBlc[nCont][6],1,aCpsBrowBlc[nCont][4],aCpsBrowBlc[nCont][5],.f.} )
        EndIf
        aADD(aFilBrowBlc,  {aCpsBrowBlc[nCont][2], aCpsBrowBlc[nCont][1], aCpsBrowBlc[nCont][3], aCpsBrowBlc[nCont][4], aCpsBrowBlc[nCont][5], aCpsBrowBlc[nCont][6] } )
    Next nCont

    oBrowse1:SetFieldFilter(aFilBrowBlc)
    oBrowse1:bGotFocus := {|tGrid| OGC004FOC(tGrid)}
    oBrowse1:Activate(oPnlWnd1)


	/****************** FARDOS ********************************/
	oBrowse2 := FWMBrowse():New()
    oBrowse2:DisableReport(.T.)
    oBrowse2:DisableDetails()
    oBrowse2:SetAlias(__cTabFar)
    oBrowse2:SetMenuDef( "" )
    oBrowse2:DisableReport(.T.)
    oBrowse2:DisableSeek(.T.)
    oBrowse2:SetProfileID("OGC040FAR")
    oBrowse2:SetDoubleClick({|| OGC040HIAG("brw2")})

    //marcação de itens
	oBrowse2:AddMarkColumns( { ||Iif( !Empty( (__cTabFar)->MARK = "1" ),"LBOK","LBNO" ) },{ || OGC040DB(oBrowse2, "F"), OGC040UP(oBrowse2, .f.), oBrowse2:SetFocus(), oBrowse2:GoColumn(1)  }, { || OGC040HD(oBrowse2,"F") , OGC040UP(oBrowse2), oBrowse2:SetFocus()  } )

    //legenda
    oBrowse2:AddLegend( "DXP_STATUS == '1'", "GREEN", STR0012) 	//"Aguardando Take-Up"
	oBrowse2:AddLegend( "DXP_STATUS == '2'", "GRAY" , STR0013) 	//"Take-Up Efetuado"

    For nCont := 6  to Len(aCpsBrowFar) //desconsiderar Mark, Status, Recno Reserva,  Recno Fardo e Mensagem
    	If nCont >= 13 //valores alinhados a direita
    		oBrowse2:AddColumn( {aCpsBrowFar[nCont][1]  , &("{||"+aCpsBrowFar[nCont][2]+"}") ,aCpsBrowFar[nCont][3],aCpsBrowFar[nCont][6],2,aCpsBrowFar[nCont][4],aCpsBrowFar[nCont][5],.f.} )
    	Else
    		oBrowse2:AddColumn( {aCpsBrowFar[nCont][1]  , &("{||"+aCpsBrowFar[nCont][2]+"}") ,aCpsBrowFar[nCont][3],aCpsBrowFar[nCont][6],1,aCpsBrowFar[nCont][4],aCpsBrowFar[nCont][5],.f.} )
    	EndIf
        aADD(aFilBrowFar, {aCpsBrowFar[nCont][2], aCpsBrowFar[nCont][1], aCpsBrowFar[nCont][3], aCpsBrowFar[nCont][4], aCpsBrowFar[nCont][5], aCpsBrowFar[nCont][6]})
    Next nCont

    oBrowse2:SetFieldFilter(aFilBrowFar)
    oBrowse2:bGotFocus := {|tGrid| OGC004FOC(tGrid)}
    oBrowse2:Activate(oPnlWnd2)

    //cria os botões adicionais
    Aadd( aButtons, {STR0029, {|| OGC040REMF()}, STR0029, STR0029 , {|| .T.}} )
    Aadd( aButtons, {STR0029, {|| OGC040CIMP()}, 'Simular Impostos', 'Simular Impostos' , {|| .T.}} )

	oDlg:Activate( , , , .t., , , EnchoiceBar(oDlg, , {||  oDlg:End() } /*Fechar*/,,@aButtons,,,.f.,.f.,.f.,.f.,.f.) )


return

/*{Protheus.doc} fGetDados
Popula blocos e Fardos
@author jean.schulze
@since 26/05/2017
@version undefined
@type function
*/
static function fGetDados
	Local cAliasDXD	 := GetNextAlias()
	Local cFiltro    := ""
	Local aDadosCtr  := {}
	Local abloco     := {} //dados do bloco
	Local nVlrBase   := 0
	Local nFix       := 0
	Local nX         := 0

	//--Deleta tudo da temporaria para realizar nova busca de blocos
	DbSelectArea((__cTabBlc))
	DbGoTop()
	If DbSeek((__cTabBlc)->DXD_FILIAL+(__cTabBlc)->DXD_SAFRA+(__cTabBlc)->DXD_CODIGO)
		While !(__cTabBlc)->(Eof())

			If RecLock((__cTabBlc),.f.)
				(__cTabBlc)->(DbDelete())
				(__cTabBlc)->(MsUnlock())
			EndIf
			(__cTabBlc)->( dbSkip() )
		EndDo
	EndIF

	//--Deleta tudo da temporaria para realizar nova busca de fardos
	DbSelectArea((__cTabFar))
	DbGoTop()
	If DbSeek((__cTabFar)->DXI_FILIAL+(__cTabFar)->DXI_SAFRA+(__cTabFar)->DXI_BLOCO+(__cTabFar)->DXP_CODIGO+(__cTabFar)->DXI_CODIGO)
		While !(__cTabFar)->(Eof())

			If RecLock((__cTabFar),.f.)
				(__cTabFar)->(DbDelete())
				(__cTabFar)->(MsUnlock())
			EndIf
			(__cTabFar)->( dbSkip() )
		EndDo
	EndIF

	if !empty(_cCodCtr)
		cFiltro += "AND DXP.DXP_CODCTP = '"+_cCodCtr+" ' "//não precisamos trazer o NJR para o JOIN
		aDadosCtr := OGX016CTR(FWxFilial("NJR"), _cCodCtr) //já busca os dados do contrato
	endif

	cFiltro := "%" + cFiltro + "%"

	//monta a query de busca
	BeginSql Alias cAliasDXD

		SELECT DXD.DXD_FILIAL, DXD.DXD_CODIGO, DXD.DXD_CLACOM, DXD.DXD_SAFRA, DXP_ITECAD, DXP_FILIAL, DXP_CODIGO, DXP_STATUS, NJR_FILIAL, NJR_CODCTR, NJR_UM1PRO, NJR_UMPRC, NJR_VLRBAS, SUM(DXI_PSLIQU) PSLIQU, DXP.R_E_C_N_O_  DXPRECNO
		  FROM %Table:DXD% DXD
		  INNER JOIN %Table:DXI% DXI ON DXI.DXI_FILIAL = DXD.DXD_FILIAL
		                             AND DXI.DXI_SAFRA = DXD.DXD_SAFRA
		                             AND DXI.DXI_BLOCO = DXD.DXD_CODIGO
		                             AND DXI.%notDel%
		  INNER JOIN %Table:DXQ% DXQ ON DXQ.DXQ_BLOCO   = DXD.DXD_CODIGO
					 	             AND DXQ.%notDel%
						             AND DXQ.DXQ_FILORG = DXD.DXD_FILIAL
							         AND DXQ.DXQ_CODRES = DXI.DXI_CODRES
		  INNER JOIN %Table:DXP% DXP ON DXP.DXP_CODIGO  = DXQ.DXQ_CODRES
				 	                 AND DXP.%notDel%
						             AND DXP.DXP_FILIAL = DXQ.DXQ_FILIAL
		  INNER JOIN %Table:NJR% NJR ON NJR.NJR_CODCTR = DXP.DXP_CODCTP
		  							 AND NJR.%notDel%
	    				             AND NJR.NJR_FILIAL = DXP.DXP_FILIAL
	    WHERE DXD.%notDel%
		      %exp:cFiltro%
		GROUP BY DXD.DXD_FILIAL, DXD.DXD_CODIGO, DXD.DXD_CLACOM, DXD.DXD_SAFRA, DXP_ITECAD, DXP_FILIAL, DXP_CODIGO, DXP_STATUS, NJR_FILIAL, NJR_CODCTR, NJR_VLRBAS, NJR_UM1PRO, NJR_UMPRC, DXP.R_E_C_N_O_
		ORDER BY DXD.DXD_CODIGO

	EndSQL

	//apropriação de dados
	DbselectArea( cAliasDXD )
	DbGoTop()
	While ( cAliasDXD )->( !Eof() )

		//ágio e deságio por bloco -  OGX016RES - consultar a estrutura
		if !empty(aDadosCtr)
			abloco := OGX016((cAliasDXD)->NJR_FILIAL, (cAliasDXD)->NJR_CODCTR, (cAliasDXD)->DXP_CODIGO, (cAliasDXD)->DXD_SAFRA, (cAliasDXD)->DXD_CODIGO, aDadosCtr)
		else //busca conforme o contrato
			abloco := OGX016((cAliasDXD)->NJR_FILIAL, (cAliasDXD)->NJR_CODCTR, (cAliasDXD)->DXP_CODIGO, (cAliasDXD)->DXD_SAFRA, (cAliasDXD)->DXD_CODIGO)
		endif

		RecLock((__cTabBlc),.T.)

			(__cTabBlc)->DXP_ITECAD	:= (cAliasDXD)->DXP_ITECAD
			(__cTabBlc)->DXP_STATUS	:= (cAliasDXD)->DXP_STATUS
			(__cTabBlc)->DXD_FILIAL	:= (cAliasDXD)->DXD_FILIAL
			(__cTabBlc)->DXD_CODIGO := (cAliasDXD)->DXD_CODIGO
			(__cTabBlc)->DXP_CODIGO	:= (cAliasDXD)->DXP_CODIGO
			(__cTabBlc)->DXD_CLACOM	:= (cAliasDXD)->DXD_CLACOM
			(__cTabBlc)->DXD_SAFRA	:= (cAliasDXD)->DXD_SAFRA
			
			nVlrBase := (cAliasDXD)->NJR_VLRBAS

			nFix := aScan(__aBlocosFix,{|x| allTrim(x[1]) == alltrim( (cAliasDXD)->(DXD_FILIAL+DXD_SAFRA+DXD_CODIGO) ) }  )
			if (__lFixacao) .AND. (nFix > 0)
				nVlrBase := __nVlrBaseFix
			endif
			(__cTabBlc)->NJR_VLRBAS	:= nVlrBase
			(__cTabBlc)->TMP_PSLIQU	:= (cAliasDXD)->PSLIQU

			//trata retorno
			if valtype(abloco) == "A" //retornou um array
				(__cTabBlc)->DXI_VADTOT	:= abloco[1][6] //valor total
				(__cTabBlc)->DXI_VADFOL	:= abloco[1][8][1] //valor folha
				(__cTabBlc)->DXI_VADCOR	:= abloco[1][8][2] //valor cor
				(__cTabBlc)->DXI_VADHVI	:= abloco[1][8][3] //valor HVI
				(__cTabBlc)->DXI_VADOUT	:= abloco[1][8][4] //valor Outros
				(__cTabBlc)->TMP_QTDFAR := len(abloco[1][1])  //qtd. fardos
				(__cTabBlc)->TMP_MSG    := abloco[1][7]  //mensagem
			endif

			(__cTabBlc)->DXI_VLCAGD	:= (__cTabBlc)->NJR_VLRBAS + (__cTabBlc)->DXI_VADTOT
			(__cTabBlc)->TMP_VLRTOT	:= AGRX001((cAliasDXD)->NJR_UM1PRO, (cAliasDXD)->NJR_UMPRC,(__cTabBlc)->TMP_PSLIQU)* (__cTabBlc)->DXI_VLCAGD
			If nFix > 0
			   __nVlrBaseFix := (__cTabBlc)->DXI_VLCAGD
			EndIf

		MsUnlock()

		/*Busca os dados dos fardos*/
		fGetQryDXI(cAliasDXD, iif(valtype(abloco) == "A", abloco[1][1] /*Listagem de fardos*/, {} ) ) //popula a temp-table de fardos

		(cAliasDXD)->(dbSkip())
	EndDo

	(cAliasDXD)->(dbCloseArea())

return .t.

/*{Protheus.doc} fGetQryDXI
Popula os fardos do bloco
@author jean.schulze
@since 26/05/2017
@version undefined
@type function
*/
static function fGetQryDXI(cAliasDXD, aFardos)
	Local cAliasDXI	 := GetNextAlias()
	Local cFiltroDXI := ""
	Local nVlrAgiDes := 0
	Local nPos       := 0
	Local cMsg       := ""
	Local nFix       := 0
	Local nX         := 0

	cFiltroDXI := "AND DXI.DXI_FILIAL = '"+(cAliasDXD)->DXD_FILIAL+"' "
	cFiltroDXI += "AND DXI.DXI_SAFRA  = '"+(cAliasDXD)->DXD_SAFRA+"' "
	cFiltroDXI += "AND DXI.DXI_BLOCO  = '"+(cAliasDXD)->DXD_CODIGO+"' "
	cFiltroDXI += "AND DXI.DXI_CODRES = '"+(cAliasDXD)->DXP_CODIGO+"' "

	cFiltroDXI := "%" + cFiltroDXI + "%"

	//monta a query de busca
	BeginSql Alias cAliasDXI

		SELECT DXI.DXI_FILIAL, DXI.DXI_CODIGO, DXI.DXI_BLOCO, DXI.DXI_PSLIQU, DXI.DXI_CLACOM, DXI.DXI_SAFRA, DXI.DXI_ETIQ,  DXI.R_E_C_N_O_ DXIRECNO
		  FROM %Table:DXI% DXI
		WHERE DXI.%notDel%
		      %exp:cFiltroDXI%
		ORDER BY DXI.DXI_FILIAL, DXI.DXI_SAFRA, DXI.DXI_BLOCO, DXI.DXI_CODIGO

	EndSQL

	//apropriação de dados
	DbselectArea( cAliasDXI )
	DbGoTop()
	While ( cAliasDXI )->( !Eof() )

		//tratamento para o ágio e deságio
		nVlrAgiDes := 0
		cMsg       := ""

		if !empty(aFardos)
			if (nPos := aScan(aFardos,{|x| allTrim(x[2]+x[3]) == alltrim((cAliasDXI)->DXI_SAFRA+(cAliasDXI)->DXI_ETIQ) })) > 0
				nVlrAgiDes := aFardos[nPos][7] //valor total
			endif

			if (nPos := aScan(aFardos,{|x| allTrim(x[4]) == alltrim((cAliasDXI)->DXI_CODIGO) })) > 0
				cMsg := aFardos[nPos][8] //mensagem
			endif
		endif

		RecLock((__cTabFar),.T.)

			(__cTabFar)->DXP_ITECAD	:= (cAliasDXD)->DXP_ITECAD
			(__cTabFar)->DXP_STATUS	:= (cAliasDXD)->DXP_STATUS
			(__cTabFar)->DXI_FILIAL	:= (cAliasDXI)->DXI_FILIAL
			(__cTabFar)->DXI_CODIGO	:= (cAliasDXI)->DXI_CODIGO
			(__cTabFar)->DXI_BLOCO  := (cAliasDXI)->DXI_BLOCO
			(__cTabFar)->DXP_CODIGO	:= (cAliasDXD)->DXP_CODIGO
			(__cTabFar)->DXI_PSLIQU	:= (cAliasDXI)->DXI_PSLIQU
			(__cTabFar)->DXI_CLACOM	:= (cAliasDXI)->DXI_CLACOM
			(__cTabFar)->DXI_SAFRA	:= (cAliasDXI)->DXI_SAFRA
			(__cTabFar)->DXP_RECNO	:= (cAliasDXD)->DXPRECNO
			(__cTabFar)->DXI_RECNO	:= (cAliasDXI)->DXIRECNO
			
			nVlrBase := (cAliasDXD)->NJR_VLRBAS

			nFix := aScan(__aBlocosFix,{|x| allTrim(x[1]) == alltrim( (cAliasDXD)->(DXD_FILIAL+DXD_SAFRA+DXD_CODIGO) ) }  )
			if (__lFixacao) .AND. (nFix > 0)
				nVlrBase := __nVlrBaseFix
			endif
			
			(__cTabBlc)->NJR_VLRBAS	:= nVlrBase
			(__cTabBlc)->TMP_PSLIQU	:= (cAliasDXD)->PSLIQU			

			(__cTabFar)->DXI_VLCAGD	:= nVlrBase + nVlrAgiDes
			(__cTabFar)->TMP_VLRTOT	:= AGRX001((cAliasDXD)->NJR_UM1PRO, (cAliasDXD)->NJR_UMPRC,(__cTabFar)->DXI_PSLIQU	) * (__cTabFar)->DXI_VLCAGD
            (__cTabFar)->TMP_MSG    := allTrim(cMsg)

		MsUnlock()

		(cAliasDXI)->(dbSkip())
	EndDo

	(cAliasDXI)->(dbCloseArea())

return

/*{Protheus.doc} OGC040DB
Marcação de itens por Double Click
@author jean.schulze
@since 11/08/2017
@version undefined
@param oBrwObj, object, descricao
@param cBrwName, characters, descricao
@type function
*/
static function OGC040DB(oBrwObj, cBrwName)
	Local cOperDat := ""

	Do Case
	case cBrwName == "B"	//blocos

		if RecLock((__cTabBlc),.F.)	.and. !empty((__cTabBlc)->DXD_CODIGO) //tratamento de excessao - sempre posicionado
			(__cTabBlc)->MARK = IIF((__cTabBlc)->MARK  == "1", "", "1")
			MsUnlock()
		endif

		/*Update for fardos*/
		DbSelectArea((__cTabFar))
		DbGoTop()
		If DbSeek((__cTabBlc)->DXD_FILIAL+(__cTabBlc)->DXD_SAFRA+(__cTabBlc)->DXD_CODIGO+(__cTabFar)->DXP_CODIGO)
			cOperDat := (__cTabBlc)->MARK
			While !(__cTabFar)->(Eof()) .and. (__cTabBlc)->DXD_CODIGO == (__cTabFar)->DXI_BLOCO

				If RecLock((__cTabFar),.f.)
					(__cTabFar)->MARK = cOperDat
					MsUnlock()
				EndIf

				(__cTabFar)->( dbSkip() )
			enddo
		endif

	case cBrwName == "F"   	//fardos

		if RecLock((__cTabFar),.F.)	.and. !empty((__cTabFar)->DXI_CODIGO) //tratamento de excessao - sempre posicionado
			(__cTabFar)->MARK = IIF((__cTabFar)->MARK  == "1", "", "1")
			MsUnlock()
		endif

	endCase
return

/*{Protheus.doc} OGC040HD
Marcação de itens no Header do Browse
@author jean.schulze
@since 11/08/2017
@version undefined
@param objBrowser, object, descricao
@param cBrwName, characters, descricao
@type function
*/
Static Function OGC040HD(objBrowser, cBrwName)
	Local cOperDat := 0

	Do Case
	case cBrwName == "B"	//blocos

		DbSelectArea((__cTabBlc))
		DbGoTop()
		If DbSeek((__cTabBlc)->DXD_FILIAL+(__cTabBlc)->DXD_SAFRA+(__cTabBlc)->DXD_CODIGO)
			cOperDat := IIF((__cTabBlc)->MARK  == "1", "", "1")
			While !(__cTabBlc)->(Eof())
				If RecLock((__cTabBlc),.f.)
					(__cTabBlc)->MARK = cOperDat
					MsUnlock()
				EndIf
				(__cTabBlc)->( dbSkip() )
			enddo
		endif

		/*Update for fardos*/
		DbSelectArea((__cTabFar))
		DbGoTop()
		If DbSeek((__cTabFar)->DXI_FILIAL+(__cTabFar)->DXI_SAFRA+(__cTabFar)->DXI_BLOCO+(__cTabFar)->DXP_CODIGO+(__cTabFar)->DXI_CODIGO)
			cOperDat := IIF((__cTabFar)->MARK  == "1", "", "1")
			While !(__cTabFar)->(Eof())

				If RecLock((__cTabFar),.f.)
					(__cTabFar)->MARK = cOperDat
					MsUnlock()
				EndIf

				(__cTabFar)->( dbSkip() )
			enddo
		endif

	case cBrwName == "F"  	//fardos

		DbSelectArea((__cTabFar))
		DbGoTop()
		If DbSeek((__cTabFar)->DXI_FILIAL+(__cTabFar)->DXI_SAFRA+(__cTabFar)->DXI_BLOCO+(__cTabFar)->DXP_CODIGO+(__cTabFar)->DXI_CODIGO)
			cOperDat := IIF((__cTabFar)->MARK  == "1", "", "1")
			While !(__cTabFar)->(Eof())

				If RecLock((__cTabFar),.f.)
					(__cTabFar)->MARK = cOperDat
					MsUnlock()
				EndIf

				(__cTabFar)->( dbSkip() )
			enddo
		endif

	endCase

return

/*{Protheus.doc} OGC040UP
Função de Update do Browse
@author jean.schulze
@since 11/08/2017
@version undefined
@param objBrowser, object, descricao
@param lUpdAll, logical, descricao
@type function
*/
static function OGC040UP(objBrowser, lUpdAll) //tratamento de refresh
	Local nLineAt := 0

	Default lUpdAll := .t.

	if lUpdAll
		objBrowser:UpdateBrowse() //reconstroi tudo
	else
		objBrowser:LineRefresh() //só refaz a linha
	endif
	objBrowser:GoColumn(1)
return .t.

/*{Protheus.doc} OGC040REMF
Remoção de fardos dos blocos
@author jean.schulze
@since 11/08/2017
@version undefined
@type function
*/
Static Function OGC040REMF()
	Local aFardos := {} //fardos que serão desvinculados
	Local cMotivo := ""
	local nPos    := 0
	Local nQtdFar := 0
	Local lRet    := .t.

	DbSelectArea((__cTabFar))
	DbGoTop()
	If DbSeek((__cTabFar)->DXI_FILIAL+(__cTabFar)->DXI_SAFRA+(__cTabFar)->DXI_BLOCO+(__cTabFar)->DXP_CODIGO+(__cTabFar)->DXI_CODIGO)
		While !(__cTabFar)->(Eof())
			if (__cTabFar)->MARK == "1" //selecionado

			 	if  (nPos := aScan(aFardos,{|x| allTrim(x[1]) == alltrim((__cTabFar)->DXP_RECNO) })) > 0
			 		aADD(aFardos[nPos][2], (__cTabFar)->DXI_RECNO ) //Quebra por reserva
			 	else
			 		aADD(aFardos, { (__cTabFar)->DXP_RECNO,  { (__cTabFar)->DXI_RECNO } }) //recno de reserva e fardo
			 	endif
			 	nQtdFar ++
			endif
			(__cTabFar)->( dbSkip() )
		EndDo
	EndIF

	if nQtdFar > 0
		//questiona se quer de fato aplica a remoção dos fardos
		if !empty(cMotivo := AGR720HIS(STR0030 , STR0031 + "("+alltrim(str(nQtdFar))+")"))
			//cMotivo
			lRet := OGC040RFAR(aFardos, cMotivo, _cCodCtr)

			if lRet

				//processo deu certo MsgInfo
				MsgInfo ( STR0033, STR0034)

				//refaz a consulta
				Processa({|| fGetDados()},STR0019)

			else
				//Houve um erro durante a retirada dos fardos.
				Help('',1,"OGC040REM3")
			endif

		else
			//para remover os fardos vinculados é necessário informar um motivo
			Help('',1,"OGC040REM2")
		endif
	else
		//informe os fardos a serem removidos do contrato
		Help('',1,"OGC040REM1")
	endif

	//ATUALIZA OS BROWSER
	OGC040UP(oBrowse1)
	OGC040UP(oBrowse2)

return .t.

/*{Protheus.doc} OGC040RFAR
Desvinculação de fardos.
@author jean.schulze
@since 11/08/2017
@version undefined
@param aFardos, array, descricao
@param cMotivo, characters, descricao
@type function
*/
Function OGC040RFAR(aFardos, cMotivo, cKeyCtr)
	Local nX       := 0
	Local nI       := 0
	Local cHistRes := ""
	Local cHistCtr := ""
	Local cIteRes  := ""
	Local cCodRes  := ""
	Local lRet     := .t.

	Default  cKeyCtr := "" //chave de busca do contrato

	//valida as notas (romaneio confirmado -  fase 2)
	//verifica a consistencia conforme os dados passados

	BEGIN TRANSACTION

		 cHistCtr += STR0040 + cKeyCtr + CHR(13)+CHR(10)

		 For nX := 1 to Len(aFardos)

		 	if lRet //trata a transação
			 	//select reservas
			 	if (Select("DXP") == 0)
					DbSelectArea("DXP")
				endif

			 	DXP->(dbGoto(aFardos[nX][1]))

				If !DXP->(EOF()) .and. !DXP->(BOF())
					//reset
					cHistRes := STR0035 + CHR(13)+CHR(10)
					cHistRes += STR0036 + cMotivo + CHR(13)+CHR(10)
					cHistRes += STR0037 + CHR(13)+CHR(10)

					//histórico contrato
					cHistCtr += STR0041 + DXP->DXP_CODIGO + CHR(13)+CHR(10)
					if !empty(DXP->DXP_DATTKP) .and.  !empty(DXP->DXP_HORTKP)
					   cHistCtr += STR0042 + DToC(DXP->DXP_DATTKP) + " " + DXP->DXP_HORTKP + CHR(13)+CHR(10)
					endif
					cHistCtr += STR0036 + cMotivo + CHR(13)+CHR(10)
					cHistCtr += STR0037 + CHR(13)+CHR(10)

					for nI := 1 to Len( aFardos[nX][2] )

						if lRet //trata a transação

							if (Select("DXI") == 0)
								DbSelectArea("DXI")
							endif

						 	DXI->(dbGoto(aFardos[nX][2][nI]))

						 	//se não está no final, nem no começo do arquivo
						 	If !DXI->(EOF()) .and. !DXI->(BOF())

						 		//libera o uso e monta a mensagem
						 		cHistRes += STR0038 + DXI->DXI_ETIQ + ", " + STR0039 + DXI->DXI_BLOCO + CHR(13)+CHR(10)
						 		cHistCtr += STR0038 + DXI->DXI_ETIQ + ", " + STR0039 + DXI->DXI_BLOCO + CHR(13)+CHR(10)

						 		//guarda a relaçao
						 		cIteRes := DXI->DXI_ITERES
						 		cCodRes := DXI->DXI_CODRES

								//Remove os fardos da Reserva na tabela de fardos vinculados a regra BCI
				                		OGC080EXET( DXI->DXI_SAFRA, DXI->DXI_ETIQ )

						 		//reset valor
					 		  	RecLock( "DXI", .F. )
									DXI->DXI_CODRES := ""
									DXI->DXI_ITERES := ""
								DXI->(MsUnLock())

								//diminui a quantidade na DXQ
								if (Select("DXQ") == 0)
									DbSelectArea("DXQ")
								endif

								DXQ->(DbSetOrder(1))
								If DXQ->(DbSeek(DXP->DXP_FILIAL+cCodRes+cIteRes))
									RecLock( "DXQ", .F. )
										DXQ->DXQ_QUANT  := DXQ->DXQ_QUANT  - 1
										DXQ->DXQ_PSLIQU := DXQ->DXQ_PSLIQU - DXI->DXI_PSLIQU
										DXQ->DXQ_PSBRUT := DXQ->DXQ_PSBRUT - DXI->DXI_PSBRUT
									DXQ->(MsUnLock())
								else
									//faz tudo ou nao faz nada
									DisarmTransaction()
									lRet := .f.
								endif
						 	else
						 		//faz tudo ou nao faz nada
						 		DisarmTransaction()
						 		lRet := .f.
						 	endif
					 	endif


					next nI

				    //grava o histórico
				    AGRGRAVAHIS(,,,,{"DXP",DXP->DXP_FILIAL+DXP->DXP_CODIGO,"4",cHistRes})

				    cHistCtr += CHR(13)+CHR(10)
				else
				   //faz tudo ou nao faz nada
				   DisarmTransaction()
				   lRet := .f.
				endif

			 endif

		 next nx

		 if lRet .and. !empty(cKeyCtr) //grava no histórico no contrato
		 	AGRGRAVAHIS(,,,,{"NJR",FWxFilial("NJR")+cKeyCtr,"4",cHistCtr})
		 endif


	END TRANSACTION

return lRet

/** {Protheus.doc} SetDataBlc
Função que monta as Temp-Tables da Rotina
@param:     aCpsBrow - Estrutura da tabela
            aIdxTab - Campos do índices
@return:    String - Nome do Alias criado para a tabela temporária
@author:    Equipe Agro
@since:     17/11/2017
@Uso:       OGC040 - Consulta de Blocos/Fardos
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

/** {Protheus.doc} OGC040HIAG()
Função para mostrar as informações de histórico de ágio/deságio no doubleclick
@param:     Nil
@return:    boolean - True ou False
@author:    Niara Caetano
@since:     16/08/2017
@Uso:       OGC040 - Consulta de Blocos/Fardos
*/
Static Function OGC040HIAG(cbrowse)
    Local nPos    := 0
    Local cHist   := ''
    Local lRet    := .T.

	if cbrowse == "brw1"

	    If allTrim((__cTabBlc)->TMP_MSG) != ''

	    	cHist := UPPER(STR0051) + " " + _cCodCtr + CRLF   //"SIMULAÇÃO DO CONTRATO NR."

	    	cHist += ".............................................." + CRLF
	    	cHist += STR0003 + ": " + (__cTabBlc)->DXD_CODIGO + CRLF                       //"Bloco"
	    	cHist += STR0007 + ": " + allTrim(str((__cTabBlc)->TMP_PSLIQU)) + CRLF         //"Peso líquido"
	    	cHist += STR0043 + ": " + allTrim(str((__cTabBlc)->TMP_QTDFAR)) + CRLF         //"Qtd. Fardos"
	    	cHist += STR0044 + ": " + allTrim(Str((__cTabBlc)->DXI_VADTOT)) + CRLF  + CRLF //"Valor ágio/deságio"
	    	cHist += STR0053 + ": " + CRLF + CRLF  + allTrim((__cTabBlc)->TMP_MSG)         //"Extrato de processamento"

	    	Aviso(UPPER(STR0052),cHist,{},3)	  //Extrato processamento ágio/deságio

	    EndIf

	ElseIf cbrowse == "brw2"

		If allTrim((__cTabFar)->TMP_MSG) != ''

			cHist := UPPER(STR0051) + " " + _cCodCtr + CRLF   //"SIMULAÇÃO DO CONTRATO NR."

			cHist += ".............................................." + CRLF
			cHist += STR0003 + ": " + (__cTabFar)->DXI_BLOCO  + CRLF                      //"Bloco"
			cHist += STR0006 + ": " + (__cTabFar)->DXI_CODIGO + CRLF                      //"Fardo"
			cHist += STR0007 + ": " + allTrim(str((__cTabFar)->DXI_PSLIQU)) + CRLF        //"Peso líquido"
			cHist += STR0054 + ": " + allTrim(Str((__cTabFar)->DXI_VLCAGD)) + CRLF + CRLF //"Valor total com ágio/deságio"
			cHist += STR0053 + ": " + CRLF + CRLF  + allTrim((__cTabFar)->TMP_MSG)        //"Extrato de processamento"

			Aviso(UPPER(STR0052),cHist,{},3)	  //Extrato processamento ágio/deságio

		EndIf
	EndIf

Return lRet


/*/{Protheus.doc} OGC004FOC
//Posiciona na primeira coluna dos browsers.
@author marcelo.ferrari
@since 21/11/2017
@version 1.0
@return ${return}, ${return_description}
@param tGrid, , descricao
@type function
/*/
Static Function OGC004FOC(tGrid)
	tGrid:GoColumn(1)
Return


/*{Protheus.doc} OGC040CIMP
  Simula o cálculo de impostos para os Blocos/Fardos de uma fixação
@param:     Nil
@return:    boolean - True ou False
@author: Marcelo Ferrari
@since: 17/11/2017
@version: undefined
@type: function
@Uso:       OGC040 - Consulta de Blocos/Fardos
*/
Static Function OGC040CIMP()
	Local cArea := GetArea()
	Local lRet    := .t.
	Local cMotivo := ""
	Local nB        := 0
	Local nI        := 0
	Local nJ        := 0
	local nPos      := 0
	Local nIB       := 0
	Local nQtdFar   := 0
	Local cMsg      := ""
	Local cCliFor   := ""
    Local cLoja     := ""
    Local cProd     := ""
    Local cTES      := ""
    Local cTipoPed  := ""
    Local cTipocli  := "C"
    Local cNaturez  := ""
    Local nMoedaD   := ""
	Local aItens    := Nil
	Local aImpostos := Array(2)
	Local cAliasTmp := ""
	Local cAliasCF  := ""
	Local nPctBase  := 0
	Local nVrUni    := 0
    Local nVlrMerc  := 0
    Local nValorBase  := 0 
    Local nVlrImposto := 0
    Local cCodComp    := ""
    Local aImpBloco := {}
    Local cVlBase   := ""
    Local cVlAliq   := ""
    Local cVlTotI   := ""
    Local cQuery    := ""
    Local cOperac   := ""
    Local cVlrUnit  := 0
    Local cVlrTot   := 0
	Local nVlrTot_Imp := 0
	Local nVlrUnit_Imp := 0
	Local nSomaImp  := 0
	
	cAliasTmp := GetSqlAll("SELECT NNY_ENTDES, NNY_LOJDES, NJR.NJR_TESEST, NJR_CODPRO, NJR_OPEFIS, NJR_MOEDA, NJR_UM1PRO, NJR_UMPRC " + ;
                           " FROM " + RetSqlName("NJR")+" NJR " + ;
                           " INNER JOIN " + RetSqlName("NNY") + " NNY ON NNY.NNY_FILIAL = '" + fwxFilial("NNY") + "' " + ;
                                                                " AND NNY_CODCTR = NJR_CODCTR " + ; 
                                                                " AND NNY.D_E_L_E_T_ <> '*' " + ;    
                           "WHERE NJR_FILIAL = '" + fwxFilial("NJR") + "' " + ;
                           " AND NJR.NJR_CODCTR = '" + _cCodCtr + "' " + ;
                           " AND NJR.D_E_L_E_T_ <> '*'" )

    cAliasCF := GetSqlAll("SELECT NJ0_CODCLI, NJ0_LOJCLI FROM " + RetSqlName("NJ0")+ " NJ0 " + ;
                           "WHERE NJ0_FILIAL = '" + fwxFilial("NJ0")+ "' " + ;  
                           "AND NJ0_CODENT = '" + (cAliasTmp)->NNY_ENTDES + "' " + ;
                           "AND NJ0_LOJENT = '" + (cAliasTmp)->NNY_LOJDES + "'" )
    
	cCliFor   := (cAliasCF)->NJ0_CODCLI
    cLoja     := (cAliasCF)->NJ0_LOJCLI
    DbCloseArea((cAliasCF))

    cProd     := (cAliasTmp)->NJR_CODPRO
    cTES      := (cAliasTmp)->NJR_TESEST
    cTipoPed  := ""
    cTipocli  := "C"
    cNaturez  := GetDataSql("SELECT NN7_NATURE FROM " + RetSqlName("NN7") + " NN7 WHERE NN7_FILIAL = '"+ fwXFilial("NN7") + "' AND NN7_CODCTR = '" + _cCodCtr + "' AND D_E_L_E_T_ <> '*'" )
    nMoedaD   := (cAliasTmp)->NJR_MOEDA
	aItens  := {{"", 1000, 1000}}
    unMedida := (cAliasTmp)->NJR_UM1PRO
    unPreco  := (cAliasTmp)->NJR_UMPRC	
	DbCloseArea( (cAliasTmp) )
	
	__aBlocosFix := {}
	//Monta o Array __aBlocosFix para serem Calculados com o valor da Fixaçao e dos impostos
	If Select((__cTabBlc)) = 0
	   DbSelectArea((__cTabBlc))
	EndIf
	(__cTabBlc)->(DbGoTop())
	While !(__cTabBlc)->(Eof())
       IF (__cTabBlc)->MARK == "1" //selecionado
          
          (__cTabFar)->(DbGoTop())
          If (__cTabFar)->(DbSeek( AllTrim((__cTabBlc)->(DXD_FILIAL+DXD_SAFRA+DXD_CODIGO)) ))
             While !(__cTabFar)->(Eof()) 
                //selecionado
                if (__cTabFar)->MARK == "1" .AND. ;
                   AllTrim((__cTabFar)->(DXI_FILIAL+DXI_SAFRA+DXI_BLOCO)) ==  AllTrim((__cTabBlc)->(DXD_FILIAL+DXD_SAFRA+DXD_CODIGO))
                   
                   nPos := aScan(__aBlocosFix, {|x| AllTrim(x[1]) == AllTrim((__cTabBlc)->(DXD_FILIAL+DXD_SAFRA+DXD_CODIGO)) } )
                   If nPos = 0
		  	          aADD(__aBlocosFix, { (__cTabBlc)->(DXD_FILIAL+DXD_SAFRA+DXD_CODIGO), ;
		  	                               (__cTabFar)->DXI_PSLIQU , ; //Peso Liquido do Fardo
		  	                               (__cTabBlc)->DXI_VLCAGD } ) //Valor original
		  	       Else
		  	          __aBlocosFix[nPos][2] := __aBlocosFix[nPos][2]  + (__cTabFar)->DXI_PSLIQU 
		  	       Endif
		  	       nQtdFar++
		  	    endif
		  	    (__cTabFar)->( dbSkip() ) 
             EndDo
          Endif
       ENDIF
       (__cTabBlc)->( dbSkip() )
    EndDo
	if nQtdFar > 0
       Private __aFixacaoSelec := {}

       //Verifica se existe fixação para calcular os Blocos e Fardos
       __nVlrBaseFix := SelecFixa(_cCodCtr)  // --> Esta funcao retorna os valores da NN8 na variável __aFixacaoSelec
       /*
       __aFixacaoSelec := {(_cAliasBrw)->NN8_FILIAL, ; 
                          (_cAliasBrw)->NN8_CODCTR, ;
                          (_cAliasBrw)->NN8_CODCAD, ;
                          (_cAliasBrw)->NN8_CODNGC, ;
                          (_cAliasBrw)->NN8_VERSAO, ;
                          (_cAliasBrw)->NN8_ITEMFX, ;
                          (_cAliasBrw)->NN8_QTDFIX, ;
                          (_cAliasBrw)->NN8_VLRUNI, ;
                          (_cAliasBrw)->NN8_VLRTOT, ;
                          (_cAliasBrw)->NN8_RECNO }
      */

      __lFixacao := __nVlrBaseFix != 0
      
      If !__lFixacao .OR. Empty(__aFixacaoSelec) 
		 //informe os fardos a serem removidos do contrato
		 //Help('',1,"OGC040REM1")
		 Help('Não foi encontrada uma fixação para este contrato.',1 )
		 Return .F.      
      EndIf
      
      
      //************************************************************************************
      //************************************************************************************
      // Com o valor da Fixação definido, então recalcula os Blocos/fardos usando o novo valor
         Processa({|| fGetDados()},STR0019)
      //************************************************************************************
      //************************************************************************************
	  
      //Atualiza no Array __aBlocosFix o array  aImpostos retornado pela funcao OGX020 para serem recalculados 
      If Select((__cTabBlc)) = 0
         DbSelectArea((__cTabBlc))
      EndIf
      (__cTabBlc)->(DbGoTop()) 
	  cMsg := "     SIMULAÇÃO DOS IMPOSTOS PARA COMPOSICAO     " + CRLF
	  cMsg += "            DO VALOR DO BLOCO                   " + CRLF
	  cMsg += "================================================" + CRLF
	  cMsg += "Cliente/Fornecedor....: " + cCliFor + CRLF
	  cMsg += "Loja..................: " + cLoja + CRLF
	  cMsg += "Entrada/Saída.........: " + "S" + CRLF
	  cMsg += "Tipo Pedido...........: " + cTipoPed + CRLF
	  cMsg += "Tipo Cliente..........: " + cTipocli + CRLF
	  cMsg += "Natureza..............: " + cNaturez + CRLF
	  cMsg += "Moeda.................: " + ALLTRIM(STR(nMoedaD)) + CRLF
      cMsg += "Produto...............: " + cProd + CRLF
      cMsg += "TES...................: " + cTES + CRLF

      While !(__cTabBlc)->(Eof())
         nPos := aScan(__aBlocosFix, {|x| AllTrim(x[1]) == AllTrim((__cTabBlc)->(DXD_FILIAL+DXD_SAFRA+DXD_CODIGO)) } )
         If nPos > 0			    
            //Identificação do Bloco
            
            //Verificar se para o Bloco atual já foi calculado os impostos genérico
            nPosB := aScan(__aBlocosFix, {|x| AllTrim((__cTabBlc)->(DXD_FILIAL+DXD_SAFRA)) $ AllTrim(x[1]) } ) 
            If ( nPosB > 0 ) .AND. (Len(__aBlocosFix[nPosB]) < 6)
               aImpostos := { {}, 0 }
               cFilAtu := cFilAnt //Grava a Filial corrente
               cFilant := (__cTabBlc)->DXD_FILIAL
	           aImpostos[1] := OGX020( "S", cCliFor, cLoja, cProd, cTES, @aItens /*{{"",nQtd, nVrUni}}*/, cTipoPed, cTipocli, cNaturez, nMoedaD, "", .F., "" )
	           cFilAnt := cFilAtu
		       //Calcula o percentual base/redução para os impostos
		       nSomaImp  := 0
		       For nB := 1 to len(aImpostos[1])
		          nPctBase := aImpostos[1][nB][3] * 100 / aItens[1][4]
		          aAdd(aImpostos[1][nB], aItens[1][4])   //[7] Valor da Mercadoria em moeda corrente - Adicionado em OGX020
		          aAdd(aImpostos[1][nB], nPctBase )      //[8] Percentual da base - Redução
		          nSomaImp := nSomaImp + ( (aImpostos[1][nB][8]/100)*(aImpostos[1][nB][4]/100) )
		       Next nB
		       aImpostos[2] := nSomaImp
	        Else
	           aImpostos := __aBlocosFix[nPosB][6]
	        EndIf

            //Buscar os dados do contrato
            nCab := 0
            cMsg += CRLF + "Filial / Safra / Bloco..: " + (__cTabBlc)->DXD_FILIAL + " / " + (__cTabBlc)->DXD_SAFRA + " / " + (__cTabBlc)->DXD_CODIGO + CRLF

            //************************************************************************************
            //Atualiza o valor do Bloco de acordo com a nova fixação + Ágio/Deságio
            __aBlocosFix[nPos][3] := (__cTabBlc)->DXI_VLCAGD  //[3] Valor do Bloco: Valor Fixado+Ágio/Deságio
            //************************************************************************************  
            
            //Coloca o valor unitário na moeda corrente
            nVrUni :=  __aBlocosFix[nPos][3]
            If !Empty(nMoedaD) .AND. (nMoedaD != 1 ) 
			   nVrUni :=  xMoeda(nVrUni, 1, nMoedaD, Date())
			EndIf
            
            //trazer para unidade de medida de preço
	        if unMedida <> unPreco
		       nVrUni := A410Arred(nVrUni * AGRX001(unMedida, unPreco,1), 'C6_PRUNIT')
		    Else
		       nVrUni := A410Arred(nVrUni, 'C6_PRUNIT')
	        endif

            //Calcula o valor da Mercadoria (Dados do Bloco)
            nVlrMerc := nVrUni * __aBlocosFix[nPos][2] 
            aADD(__aBlocosFix[nPos], nVrUni)    //[4] Valor unitário na moeda corrente 
            aADD(__aBlocosFix[nPos], nVlrMerc)  //[5] Valor total da mercadoria (Bloco)
            aADD(__aBlocosFix[nPos], aImpostos) //[6] Array Impostos do cálculo pelo qtde 1000 e valor 1000

	        //***** Buscar os impostos que estão relacionados ao componente da fixação ******
            //Encontrar qual o componente de Resultado está sendo utilizado na FIXAÇÃO selecionada
            cCodComp := GetDataSql("SELECT N7C_CODCOM " + ; 
                                   " FROM " + RetSqlName("N7C") + " N7C " + ;
                                   " WHERE N7C_FILIAL = '" + fwxFilial("N7C") + "' " + ; 
                                   " AND N7C_CODNGC = '" + __aFixacaoSelec[4] + "' " + ;
                                   " AND N7C_VERSAO = " + __aFixacaoSelec[5] + " " + ;
                                   " AND N7C_CODCAD = '" + __aFixacaoSelec[3] + "' " + ;
                                   " AND N7C_TPCALC = 'R'" )
            
            aADD(__aBlocosFix[nPos], cCodComp)    //[7] Componente
            
            //Busca os dados dos componentes de tributos relacionados ao componente de resultado da FIXAÇÃO
            cQuery := "SELECT NK7_DESCRI, NK7_TRIBUT, N88_IMPREL, N7C_APLICA " + ;
                             ",N7C_CODNGC,N7C_VERSAO,N7C_CODCAD " + ;
                             ",N7C_TPCALC ,N7C_CODCOM,N7C_MOEDA,N7C_MOEDCO,N7C_UMCOM,N7C_PAUTA " + ;
                             ",N7C_UMPRC,N7C_VLRUN1,N7C_UMPROD,N7C_VLRUN2,N7C_ORDEM,N7C_REGRA " + ;
                             ",N7C_ITEMCO,N7C_APLICA " + ;
                      "FROM " + RetSqlName("N7C") + " N7C " + ; 
                      " LEFT JOIN " + RetSqlName("NK7") + " NK7 ON NK7_FILIAL = '" + fwxFilial("NK7") + "' " + ;
                                                           "AND NK7_CODCOM = N7C_CODCOM " + ;
                      							           "AND NK7.D_E_L_E_T_ <> '*' " + ;
                                      "LEFT JOIN " + RetSqlName("N88") + " N88 ON N88_FILIAL = '" + fwxFilial("N88") + "' " + ;
                      				                       "AND N88_CODIGO = NK7_TRIBUT " + ;
                      									   "AND NK7.D_E_L_E_T_ <> '*' " + ;
                      "WHERE N7C_FILIAL = '" + fwxFilial("N7C") + "' " + ;
                      " AND N7C_CODNGC = '" + __aFixacaoSelec[4] + "' " + ;
                      " AND N7C_VERSAO = " + __aFixacaoSelec[5] + " " + ;
                      " AND N7C_CODCAD = '" + __aFixacaoSelec[3] + "' " + ;
                      " AND N7C_TPCALC = 'T' " + ; //componente de tributo
                      " AND N7C_APLICA = 0 " + ;
                      " AND N7C.D_E_L_E_T_ <> '*' " + ;
                      " ORDER BY N7C_ORDEM "
      	    If Select((cAliasTmp)) > 0
      	       DbCloseArea((cAliasTmp))
      	    EndIf
      	    cAliasTmp := GetSqlAll(cQuery)
            aImpBloco := {{},0}  //Array que vai guardar dados do Bloco calculado
            nIB          := 0
            nVlrUnit_Imp := 0
            nVlrTot_Imp := 0
            While !(cAliasTmp)->(Eof())
               For nI := 1 to Len(aImpostos[1])
                  If aImpostos[1][nI][1] $ (cAliasTmp)->N88_IMPREL    //Se o Imposto retornado estiver contido na lista de impostos                   
                     aAdd(aImpBloco[1],  aClone(aImpostos[1][nI]))
                     nIB := Len(aImpBloco[1])
                     //Percentual de redução da base
                     //                               
                     nValorTotal := __aBlocosFix[nPos][5] / (1 - aImpostos[2] )
                     nValorBase  := nValorTotal * aImpostos[1][nI][8] / 100 
                     aImpBloco[1][nIB][3] := nValorBase
                     
                     nVlrImposto := nValorBase * aImpostos[1][nI][4] / 100            // Valor do imposto
                     aImpBloco[1][nIB][5] := nVlrImposto

                     aImpBloco[1][nIB][7] := __aBlocosFix[nPos][5]         //Valor da Mercadoria sem redução
                     
                     //Valor Unitário do imposto. Ex: Vlr do ICMS / Quantidade
                     nVlrUnit_Imp := nVlrImposto / __aBlocosFix[nPos][2]
                     aAdd(aImpBloco[1][nIB], nVlrUnit_Imp)
                     nVlrTot_Imp  := nVlrTot_Imp + nVlrUnit_Imp 
                  EndIf  
               Next nI
               (cAliasTmp)->( dbSkip() )
            EndDo
            aImpBloco[2] := aImpostos[2]
            
            //[8]Valor unitário da Fixação + A/D na moeda corrente acrescido dos impostos conforme o componente de resultado
            //aAdd(__aBlocosFix[nPos], __aBlocosFix[nPos][4] + nVlrTot_Imp )
            aAdd(__aBlocosFix[nPos], A410Arred(__aBlocosFix[nPos][4] + nVlrTot_Imp ), "C6_PRUNIT") 
            // [9]Guarda o array aImpBloco com os cálculos específicos do Bloco
            aAdd(__aBlocosFix[nPos], aImpBloco )
            
            If nIB == 0
               Alert('Não foram encontradas informações suficientes para o cálculo' )
               Return .F.
            EndIf
            
            cMsg += "Qtde.....................: " + ALLTRIM(STR(__aBlocosFix[nPos][2] )) + CRLF
            cMsg += "Vlr. Unit. Fixacao.......: " + ALLTRIM(STR(__aBlocosFix[nPos][3] )) + " (" + unPreco  + ")"  + CRLF
            cMsg += "Vlr. Unit. Fixacao.......: " + ALLTRIM(STR(__aBlocosFix[nPos][4] )) + " (" + unMedida + ")"  + CRLF
            //cMsg += "Total Fixação............: " + ALLTRIM(STR(__aBlocosFix[nPos][8] )) + " (" + Moeda corrente + ")"  + CRLF
            cVlrUnit := A410Arred(__aBlocosFix[nPos][8], "C6_PRUNIT")
            cVlrTot  := A410ARRED( __aBlocosFix[nPos][2] * __aBlocosFix[nPos][8], 'C6_PRUNIT' )
            cMsg += "Vlr. Unit.Faturar........: " + ALLTRIM(STR( cVlrUnit )) + " (" + unMedida + ")"  + CRLF
            cMsg += "Total a Faturar..........: " + ALLTRIM(STR( cVlrTot ) ) + CRLF
            
            nIB  := 0
            nCab := 0
            For nIB := 1 to len(__aBlocosFix[nPos][9][1])
               cVlBase := STR(A410Arred( __aBlocosFix[nPos][9][1][nIB][3] , "C6_VALOR"))
               cVlAliq := STR(A410Arred( __aBlocosFix[nPos][9][1][nIB][4] , "C6_VALOR"))
               cVlTotI := STR(A410Arred( __aBlocosFix[nPos][9][1][nIB][5] , "C6_VALOR")) 
               
               If nCab = 0
                  cMsg += "-------------------------------------------------------------------------------------" + CRLF
                  cMsg += "COD.......IMPOSTO....................BASE..............ALIQUOTA.......VALOR IMPOSTO.." + CRLF
                  cMsg += "-------------------------------------------------------------------------------------" + CRLF
                  nCab := 1
               endif            
               cMsg += __aBlocosFix[nPos][9][1][nIB][1] + Replicate(' ', 10 - Len(__aBlocosFix[nPos][9][1][nIB][1]) ) + ;
                       __aBlocosFix[nPos][9][1][nIB][2] + Replicate(' ', 27 - Len(__aBlocosFix[nPos][9][1][nIB][2]) ) + ;
                       Replicate(' ', 15 - Len(ALLTRIM(cVlBase ) )) + ALLTRIM(cVlBase) + ;
                       Replicate(' ', 10 - Len(ALLTRIM(cVlAliq ) )) + ALLTRIM(cVlAliq) + ;
                       Replicate(' ', 20 - Len(ALLTRIM(cVlTotI ) )) + ALLTRIM(cVlTotI) + CRLF
            Next nIB
         EndIF
         
         (__cTabBlc)->( dbSkip() )
      EndDo
      
      AutoGrLog(cMsg)
	  MostraErro()
	  
	  //OGC040PED( __aBlocosFix )
	  RestArea(cArea)
 	else
		//informe os fardos a serem removidos do contrato
		//Help('',1,"OGC040REM1")
		Alert('Nenhum fardo ou bloco foram selecionados' )
	endif

	//ATUALIZA OS BROWSER
	OGC040UP(oBrowse1)
	OGC040UP(oBrowse2)

return .t.


Static Function SelecFixa(cCodCtr)
   Local cQuery  := ""
   Local nQtdFix := 0
   Local nVlrBaseFix := 0
   //Verifica se existe Fixação para o contrato. Se existir mais de uma, abre caixa de seleção
   //Caso contrário, assume o valor base como o valor da fixação do item
    
   nQtdFix :=  GetDataSql("SELECT Count(*) qtde FROM " + RetSqlName("NN8") + " NN8 " + ;
                           "WHERE NN8_FILIAL = '" + fwxFilial("NN8") + "' " + ;
                           " AND NN8_CODCTR = '" + cCodCtr + "' " + ;
                           " AND NN8.NN8_TIPOFX = 1 " + ;
                           " AND NN8.NN8_QTDFIX > 0 " + ;
                           " AND D_E_L_E_T_ <> '*' " )

   If Empty(nQtdFix)
      nQtdFix := 0
   EndIf 
    
   If nQtdFix > 1
      //Executa a tela para selecionar uma fixação
	  __aFixacaoSelec := {}
	  OGC004CFIX("", _cCodCtr, "",.T., {"Selecionar a Fixação", "Fechar", "Selecionar", "Visualizar"} )
       /* 
       __aFixacaoSelec := {(_cAliasBrw)->NN8_FILIAL, ; 
                           (_cAliasBrw)->NN8_CODCTR, ;
                           (_cAliasBrw)->NN8_CODCAD, ;
                           (_cAliasBrw)->NN8_CODNGC, ;
                           (_cAliasBrw)->NN8_VERSAO, ;
                           (_cAliasBrw)->NN8_ITEMFX, ;
                           (_cAliasBrw)->NN8_QTDFIX, ;
                           (_cAliasBrw)->NN8_VLRUNI, ;
                           (_cAliasBrw)->NN8_VLRTOT, ;
                           (_cAliasBrw)->NN8_RECNO }
      */	   
      nVlrBaseFix := 0
      If !Empty(__aFixacaoSelec)
         nVlrBaseFix := __aFixacaoSelec[8]
      EndIf
   ElseIf nQtdFix = 1
      //Carrega os dados da fixação na variável aFixacao
      cQuery := "SELECT NN8_FILIAL, NN8_CODCTR, NN8_CODCAD, " + ; 
                      " NN8_CODNGC, NN8_VERSAO,  NN8_ITEMFX, " + ;
                      " NN8_DATA, NN8_QTDFIX, NN8_VLRUNI, NN8_VLRTOT, " + ;
 	                 " NNY_QTDINT, NN8.R_E_C_N_O_ NN8_RECNO, NN8_MOEDA " + ;
                "FROM " + RetSqlName("NN8") + " NN8 " + ; 
                " INNER JOIN " + RetSqlName("NNY") + " NNY ON NNY.NNY_FILIAL = '" + fwxFilial("NNY") + "' " + ;
                                                        " AND NN8.NN8_CODCTR = NNY_CODCTR " + ;
                                                        " AND NN8.NN8_CODCAD = NNY.NNY_ITEM " + ;
                                                        " AND NNY.D_E_L_E_T_ <> '*' " + ;
                "WHERE 1=1 " + ;
                "AND NN8.NN8_FILIAL = '" + fwxFilial("NN8") + "' " + ;
                "AND NN8.NN8_CODCTR = '" + cCodCtr + "' " + ;
                "AND NN8.NN8_TIPOFX = 1 " + ;
                " AND NN8.NN8_QTDFIX > 0 " + ;
                "AND NN8.D_E_L_E_T_ <> '*' "
                
      cAliasTmp := GetSqlAll(cQuery)
 
      nVlrBaseFix := 0
      While !(cAliasTmp)->(Eof())
         __aFixacaoSelec := {(cAliasTmp)->NN8_FILIAL, ; 
                             (cAliasTmp)->NN8_CODCTR, ;
                             (cAliasTmp)->NN8_CODCAD, ;
                             (cAliasTmp)->NN8_CODNGC, ;
                             (cAliasTmp)->NN8_VERSAO, ;
                             (cAliasTmp)->NN8_ITEMFX, ;
                             (cAliasTmp)->NN8_QTDFIX, ;
                             (cAliasTmp)->NN8_VLRUNI, ;
                             (cAliasTmp)->NN8_VLRTOT, ;
                             (cAliasTmp)->NN8_RECNO }
         nVlrBaseFix := __aFixacaoSelec[8]
         (cAliasTmp)->(DbSkip())
      EndDo
   Else
      __aFixacaoSelec := {}
      nVlrBaseFix := 0
   EndIF 

Return nVlrBaseFix

/*
+=================================================================+
| Programa  : OGC040PED                                           |
| Descrição : Geração do pedido de venda                          |
| Autor     : Marcelo Ferrari                               |
| Data      : 17/11/2017                                             |
+=================================================================+
*/
Function OGC040PED( aBlocosFix )
	Local aArea	  		:= GetArea()
	Local lRet 			:= .T.
	Local nOpPed 		:= 3
	Local aPedido		:= {{},{}}
	Local nX            := 0
	Local nY            := 0
	Local nTot          := 0 
    Local lValid        := .T.
	Local cAliasTmp     := ""
    Local aFiliais      := {}
    
	Private lMsErroAuto	:= .F.
	Private lMSHelpAuto := .T.
	Private aCab		:= {}
	Private aItens 		:= {}
	
/*
	For nX := 1 to len(aBlocosFix)
	   nf := aScan(aFiliais, {|x| AllTrim(x[1]) == AllTrim(aBlocosFix[nX]) } )
	   If nF = 0
	      aAdd(aFiliais ,aBlocosFix[nX]) 
	   Else
	   
	   Endif
	Next nX
*/	
	nModulo := 5
	
	Begin Transaction
	    cAliasCTR := GetSqlAll("SELECT NNY_ENTDES, NNY_LOJDES, NJR.NJR_TESEST, NJR_CODPRO, NJR_OPEFIS, NJR_MOEDA, " + ;
	                           " NJR_UM1PRO, NJR_UMPRC, NJR_TPFRET" + ;
                               " FROM " + RetSqlName("NJR")+" NJR " + ;
                               " INNER JOIN " + RetSqlName("NNY") + " NNY ON NNY.NNY_FILIAL = '" + fwxFilial("NNY") + "' " + ;
                                                                    " AND NNY_CODCTR = NJR_CODCTR " + ; 
                                                                    " AND NNY.D_E_L_E_T_ <> '*' " + ;    
                               "WHERE NJR_FILIAL = '" + fwxFilial("NJR") + "' " + ;
                               " AND NJR.NJR_CODCTR = '" + _cCodCtr + "' " + ;
                               " AND NJR.D_E_L_E_T_ <> '*'" )
        
        cAliasTmp := GetSqlAll("SELECT NJ0_CODCLI, NJ0_LOJCLI FROM " + RetSqlName("NJ0")+ " NJ0 " + ;
                               "WHERE NJ0_FILIAL = '" + fwxFilial("NJ0")+ "' " + ;  
                               "AND NJ0_CODENT = '" + (cAliasCTR)->NNY_ENTDES + "' " + ;
                               "AND NJ0_LOJENT = '" + (cAliasCTR)->NNY_LOJDES + "'" )
        
	    cCliFor   := (cAliasTmp)->NJ0_CODCLI
        cLoja     := (cAliasTmp)->NJ0_LOJCLI
        DbCloseArea((cAliasTmp))
        
        cProd     := (cAliasCTR)->NJR_CODPRO
        cTES      := (cAliasCTR)->NJR_TESEST
        cTipoPed  := ""
        cTipocli  := "C"
        cNaturez  := GetDataSql("SELECT NN7_NATURE FROM " + RetSqlName("NN7") + " NN7 WHERE NN7_FILIAL = '"+ fwXFilial("NN7") + "' AND NN7_CODCTR = '" + _cCodCtr + "' AND D_E_L_E_T_ <> '*'" )
        nMoedaD   := (cAliasCTR)->NJR_MOEDA
		
		aAdd(aPedido[1],{"C5_TIPO"   ,"N"                       ,Nil})
		aAdd(aPedido[1],{"C5_CLIENTE", cCliFor                  ,Nil})
		aAdd(aPedido[1],{"C5_LOJACLI", cLoja                    ,Nil})
		aAdd(aPedido[1],{"C5_CLIENT" , cCliFor                  ,Nil})
		aAdd(aPedido[1],{"C5_LOJAENT", cLoja                    ,Nil})
		aAdd(aPedido[1],{"C5_CONDPAG", SuperGetMV("MV_EEC0044")	,Nil})//ver parametro condicao padrao
		//aAdd(aPedido[1],{"C5_CODSAF" , FWFLDGET("NKT_CODSAF")    ,Nil})
		aAdd(aPedido[1],{"C5_MDCONTR" , _cCodCtr    ,Nil})  //Guarda o código do contrato para buscar o pedido no final
		aAdd(aPedido[1],{"C5_MOEDA"   , nMoedaD     ,Nil})
		aAdd(aPedido[1],{"C5_TPFRETE" , (cAliasCTR)->NJR_TPFRET    ,Nil}) 
		aAdd(aPedido[1],{"C5_FRETE"   , 0    ,Nil})   //Valor do Frete
		aAdd(aPedido[1],{"C5_SEGURO"  , 0    ,Nil})
		aAdd(aPedido[1],{"C5_DESPESA" , 0    ,Nil})
		aAdd(aPedido[1],{"C5_FRETAUT" , 0    ,Nil})
		aAdd(aPedido[1],{"C5_TPCARGA" , 2    ,Nil})  //Tipo de Carga - padrao 2
		aAdd(aPedido[1],{"C5_TIPLIB"  , 1    ,Nil})  //Padrao 1

		If ExistSX3("C5_NATUREZ") 
			If X3Uso(posicione("SX3",2,"C5_NATUREZ","X3_USADO"))
				aAdd(aPedido[1],{"C5_NATUREZ" , cNaturez , Nil})
			EndIf
		EndIf

		For nX := 1 to Len(aBlocosFix)
			aPedido[2]	:= {}
			aAdd(aPedido[2], {"C6_ITEM"	   , STRZERO(nX, 2)     ,Nil})
			aAdd(aPedido[2], {"C6_PRODUTO" , cProd	            ,Nil})
			aAdd(aPedido[2], {"C6_QTDVEN"  , aBlocosFix[nX][2]	,Nil})
			aAdd(aPedido[2], {"C6_PRUNIT"  , aBlocosFix[nX][2]  ,Nil})
			aAdd(aPedido[2], {"C6_TES"     , cTes		        ,Nil})
			aAdd(aPedido[2], {"C6_LOCAL"   , '99'               ,Nil})
			aAdd(aItens, aPedido[2])
		Next nX

		If lRet
			If ! Empty(aItens)			
				RestArea(aArea)
				MsAguarde({||MSExecAuto({ | a, b, c, d | Mata410( a, b, c, d ) }, aPedido[1], aItens, nOpPed, .T./*lSimulacao*/ )},"Aguarde...","Gerando pedido de vendas...") //STR0052 , STR0053 
			EndIf
	
			If lMsErroAuto .OR. Empty(aItens) .OR. !lRet
				RollBackSx8()
				DisarmTransaction()
				MostraErro()
				lRet := .F.
			Else
				ConfirmSx8()
				cRecNo := GetDataSql("SELECT R_E_C_N_O_ FROM " + RetSqlName("SC5") + " SC5 WHERE C5_FILIAL = '" + fwxFilial("SC5") + "' AND C5_MDCONTR = '" + _cCodCtr + "'" )
				A410Visual( "SC5", cRecNo, 2 )	// Visualização do Pedido de Vendas 	   
				
				A410Deleta( "SC5", cRecNo, 2 )
				//AGRGRAVAHIS(,,,,{"NKT", FWxFilial("NKT") + FWFLDGET("NKT_TRCNUM"), IIF(nOpPed == 4, "A", IIF( nOpPed == 5, "E", "I" )), STR0051 + " - " + SC5->C5_NUM}) //STR0051 "Pedido de Venda"
			EndIf
		EndIf	
	End Transaction
	
	nModulo := 67
	RestArea(aArea)
Return lRet




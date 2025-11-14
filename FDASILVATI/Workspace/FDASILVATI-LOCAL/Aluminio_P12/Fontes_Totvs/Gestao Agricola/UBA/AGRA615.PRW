#INCLUDE "AGRA615.ch"
#INCLUDE "PROTHEUS.ch"
#INCLUDE "FWMBROWSE.ch"
#INCLUDE "FWMVCDEF.ch"

Static nRendMax := 100 // Rendimento maximo de algodão em pluma por fardao

/** ------------------------------------------------------------------------------------------
{Protheus.doc} AGRA615
Rotina de Beneficiamento de Algodão

@author: Aécio Gomes
@since: 15/03/2012
@Uso: SIGAAGR(UBA)
------------------------------------------------------------------------------------------ **/
Function AGRA615( )
	Local aCoors		:= FWGetDialogSize( oMainWnd )
	Local bKeyF12		:= SetKey( VK_F12, { || (aPerBal := AGRX003E( .T., 'AGRA615001' ), A615INITVAR() ) } )
	Local cRendimento	:= STR0001 + chr(13) + chr(10) + '0,00%' //"Rendimento"
	Local lEtiq			:= .T.
	Local nTam			:= 0
	Local nColAnt 		:= 0
	Local oFntAB32		:= Nil
	Local oDlg			:= Nil
	Local oFont19n 		:= TFont():New( "Arial" , , 19, , .T., , , , , .F. )
	
	Local oSize,  oSize1,   oSize2,   oSize3
	Local oSay01, oSay02,   oSay03,   oSay04,   oSay05,    oSay06,  oSay07, oSay08, oSay09, oSay10
	Local oSay11, oSay12,   oSay13,   oSay14,   oSay15,    oSay16 , oSay17, oSay21, oSay22
	Local oFWL,   oPnlWnd1, oPnlWnd2, oPnlWnd3, oWnd2Pnl1, oWnd2Pnl2
	Local oBut1,  oBut2,    oBut3

	Private aPerBal		:= AGRX003E( .F., 'AGRA615001' )
	Private oPnlRend, oBrowse

	//Gets dos totalizadores
	Private nTotFdi 	:= 0, nTotBrut:= 0, nTotLiqu := 0
	Private oGTotFdi, oGTotBrut, oGTotLiqu

	//Gets da tela de Dados do Fardão
	Private oGSafra, oGProdutor, oGLJPro, oGNmPdtor, oGCodFaz, oGNomeFaz, oGCodVar, oGDescVar, oGCodFda, oGPsLiqu, oGCodTur, oGDtBenef, oGCodUNB
	Private cSafra		:= (CriaVar('NN1_ANO',.F.)+CriaVar('NN1_SEQ',.F.))
	Private cProdutor	:= CriaVar('DX8_CODIGO'	, .F.)
	Private cLjPro		:= CriaVar('DX8_LOJA'	, .F.)
	Private cNmPdtor	:= CriaVar('DX8_NOME'	, .F.)
	Private cCodFaz		:= CriaVar('NN2_CODIGO'	, .F.)
	Private cNomeFaz	:= CriaVar('NN2_NOME' 	, .F.)
	Private cCodVar		:= CriaVar('NNV_CODIGO' , .F.)
	Private cDescVar	:= CriaVar('NNV_DESCRI' , .F.)
	Private cCodFda		:= CriaVar('DXL_CODIGO' , .F.)
	Private nPsLiqu		:= CriaVar('DXL_PSLIQU' , .F.)
	Private cCodTur		:= CriaVar('H7_CODIGO'	, .F.)
	Private DtBenef		:= CriaVar('DXL_DTBEN'	, .F.)
	Private cUNB        := A655GETUNB( )  
	Private cCodUNB     := CriaVar('DXL_CODUNB' , .F.)
	
	//Gets da tela de lançamento da produção
	Private oCFdiTip, oGCodCnj, oGPrensa, oGCodEtq, oGCodFdi, oGFdiPBr, oGFdiPLq
	Private lCostelado	:= .F.
	Private cCodCnj		:= CriaVar('DXI_CODCNJ'	, .F.)
	Private cPrensa		:= CriaVar('DXI_PRENSA'	, .F.)
	Private cCodEtq		:= CriaVar('DXI_ETIQ'  	, .F.)
	Private cCodFdi		:= CriaVar('DXI_CODIGO'	, .F.)
	Private nFdiPBr		:= CriaVar('DXI_PSBRUT'	, .F.)
	Private nFdiPLq		:= CriaVar('DXI_PSLIQU'	, .F.)

	// Ajusta Perguntas
	
	If .NOT.(IsV12("12")) //-- Somente para versão 11 --//
	
	    AjustaSX1()
	
	EndIf
	// Inicializador de Variaveis
	A615INITVAR()

	//Apresenta tela de pergunte caso nao tenha nenhuma balança configurada para o usuário
	If Empty(MV_PAR01)
		aPerBal := AGRX003E( .T., 'AGRA615001' )
	
		// Inicializador de Variaveis
		A615INITVAR()
	EndIf

	oFntAB32 	:= TFont():New( 'Arial Black', , -32, .T. )

	//- Coordenadas da area total da Dialog
	oSize := FWDefSize():New(.T.)
	oSize:AddObject('DLG',100,100,.T.,.T.)
	oSize:SetWindowSize(aCoors)
	oSize:lProp 	:= .T.
	oSize:aMargins := {3,3,3,3}
	oSize:Process()

	DEFINE MSDIALOG oDlg FROM oSize:aWindSize[1],oSize:aWindSize[2] TO oSize:aWindSize[3],oSize:aWindSize[4] TITLE STR0002 OF oMainWnd PIXEL //"Beneficiamento de Algodão Em Caroço"
	// Desabilita o fechamento da tela através da tela ESC.
	oDlg:lEscClose := .F.

	// Instancia o layer
	oFWL := FWLayer():New()

	// Inicia o Layer
	oFWL:init( oDlg, .F. )
	
	// Cria uma linha unica para o Layer
	oFWL:addLine( 'TOTAL', 100 , .F.)

	// Cria colunas 
	oFWL:addCollumn( 'ESQ', 70, .F., 'TOTAL' )
	oFWL:addCollumn( 'DIR', 30, .F., 'TOTAL' )
	
	// Adiciona janelas no Layer
	oFWL:addWindow( 'ESQ' , 'Wnd1', STR0003	,  25, .F., .T.,, 'TOTAL' ) //"Dados do Fardão"
	oFWL:addWindow( 'ESQ' , 'Wnd2', STR0004	,  75, .F., .T.,, 'TOTAL' ) //"Monitor da Produção"
	oFWL:addWindow( 'DIR' , 'Wnd3', STR0005	,  75, .F., .T.,, 'TOTAL' ) //"Lançamento da Produção"
	oFWL:addWindow( 'DIR' , 'Wnd4', STR0006	,  25, .F., .T.,, 'TOTAL' ) //"Monitor de Rendimento"

	// Recupera os Paineis das divisões do Layer
	oPnlWnd1:= oFWL:getWinPanel( 'ESQ', 'Wnd1', 'TOTAL' )
	oPnlWnd2:= oFWL:getWinPanel( 'ESQ', 'Wnd2', 'TOTAL' )
	oPnlWnd3:= oFWL:getWinPanel( 'DIR', 'Wnd3', 'TOTAL' )
	oPnlWnd4:= oFWL:getWinPanel( 'DIR', 'Wnd4', 'TOTAL' )

	//- Recupera coordenadas da area superior da linha e coluna a esquerda do container
	oSize1 := FWDefSize():New(.F.)
	oSize1:AddObject('SUPER',100,100,.T.,.T.)
	oSize1:SetWindowSize({0,0,oPnlWnd1:NHEIGHT,oPnlWnd1:NWIDTH})
	oSize1:lProp 	:= .T.
	oSize1:aMargins := {3,3,3,3}
	oSize1:Process()
	
	//- Recupera coordenadas da area Inferior da linha e coluna a esquerda do container
	oSize2 := FWDefSize():New(.F.)
	oSize2:AddObject('MONITOR',90,90,.T.,.T.)
	oSize2:AddObject('RODAPE',10,10,.T.,.T.)
	oSize2:SetWindowSize({0,0,oPnlWnd2:NHEIGHT,oPnlWnd2:NWIDTH})
	oSize2:lProp 	:= .T.
	oSize2:aMargins := {0,0,0,0}
	oSize2:Process()
                       
	// Painel para monitor de fardos beneficiados
	@ oSize2:aPosObj[1,1],oSize2:aPosObj[1,2] MSPANEL oWnd2Pnl1 OF oPnlWnd2 SIZE oSize2:aPosObj[1,4],oSize2:aPosObj[1,3]

	//- Recupera coordenadas da area superior da linha e coluna a direita do container
	oSize3 := FWDefSize():New(.F.)
	oSize3:AddObject('SUPER',100,100,.T.,.T.)
	oSize3:SetWindowSize({0,0,oPnlWnd3:NHEIGHT,oPnlWnd3:NWIDTH})
	oSize3:lProp 	:= .T.
	oSize3:aMargins := {3,3,3,3}
	oSize3:Process()

	//Label
	@ 0, 0 TO oSize3:aPosObj[1,3], oSize3:aPosObj[1,4] OF oPnlWnd3 PIXEL
	@ 0, 0 TO oPnlWnd4:NWIDTH, oPnlWnd4:NHEIGHT OF oPnlWnd4 PIXEL
        
	// Enchoice
	aTam := {{},{}}
	AADD(aTam[1],TamSX3('NN1_ANO')[1]+TamSX3('NN1_SEQ')[1])
	AADD(aTam[1],TamSX3('DX8_CODIGO')[1])
	AADD(aTam[1],TamSX3('DX8_LOJA')[1])
	AADD(aTam[1],TamSX3('DX8_NOME')[1])
	AADD(aTam[1],TamSX3('NN2_CODIGO')[1])
	AADD(aTam[1],TamSX3('NN2_NOME')[1])
	AADD(aTam[2],TamSX3('NNV_CODIGO')[1])
	AADD(aTam[2],TamSX3('NNV_DESCRI')[1])
	AADD(aTam[2],TamSX3('DXL_CODUNB')[1])
	AADD(aTam[2],TamSX3('DXL_CODIGO')[1])
	AADD(aTam[2],TamSX3('DXL_PSLIQU')[1])
	AADD(aTam[2],TamSX3('H7_CODIGO')[1])
	AADD(aTam[2],TamSX3('DXL_DTBEN')[1])
	
	
	aPos := {{},{}}
	AADD(aPos[1],0)
	AADD(aPos[1],aTail(aPos[1])+aTam[1,1]+5)
	AADD(aPos[1],aTail(aPos[1])+aTam[1,2]+5)
	AADD(aPos[1],aTail(aPos[1])+aTam[1,3]+5)
	AADD(aPos[1],aTail(aPos[1])+aTam[1,4]+3)
	AADD(aPos[1],aTail(aPos[1])+aTam[1,5]+5)
	AADD(aPos[1],aTail(aPos[1])+aTam[1,6]+3)
	AADD(aPos[2],0)
	AADD(aPos[2],aTail(aPos[2])+aTam[2,1]+5)
	AADD(aPos[2],aTail(aPos[2])+aTam[2,2]+3)
	AADD(aPos[2],aTail(aPos[1])+aTam[2,3]+5)
	AADD(aPos[2],aTail(aPos[2])+aTam[2,4]+3)
	AADD(aPos[2],aTail(aPos[2])+aTam[2,5]+3)
	AADD(aPos[2],aTail(aPos[2])+aTam[2,6]+3)
	AADD(aPos[2],aTail(aPos[2])+aTam[2,7]+20)
	
	aPosGet := MsObjGetPos(oSize:aWindSize[4], 315, aPos)
	aTamGet := MsObjGetPos(oSize:aWindSize[4], 315, aTam)
	
	oSay01     := TSay():New( oSize1:aPosObj[1,1], oSize1:aPosObj[1,2], {|| OemToAnsi(STR0007) } , oPnlWnd1, , , .f., .f., .f., .t., , , Len(STR0007)*4, 009 ) //"Safra"###"Safra"
	oGSafra	   := TGet():New( oSize1:aPosObj[1,1]+8, oSize1:aPosObj[1,2], bSetGet( cSafra ), oPnlWnd1, aTamGet[1,1], 009, '@!' ,{|| A165VldSF() },,,,,, .t.,,, {|| .T.},,,;
		          {||  ClearGet({'cProdutor','cLjpro','cNmPdtor','cCodFaz','cNomeFaz','cCodVar','cDescVar','cCodFda','nPsLiqu'}) },,, 'NN1')
	
	oSay02     := TSay():New( oSize1:aPosObj[1,1], aPosGet[1,2], {|| OemToAnsi(STR0008) } , oPnlWnd1, , , .f., .f., .f., .t., , , Len(STR0008)*4, 009 ) //"Produtor"###"Produtor"
	oGProdutor := TGet():New( oSize1:aPosObj[1,1]+8, aPosGet[1,2], bSetGet( cProdutor ), oPnlWnd1, aTamGet[1,2], 009, PesqPict('DX8','DX8_CODIGO'),{|| A615VPDTOR()},,,,,, .t.,,, {|| .T.},,,;
		          {|| ClearGet({'cLjPro','cNmPdtor','cCodFaz','cNomeFaz','cCodVar','cDescVar','cCodFda','nPsLiqu'}) },,, 'DX8' )
	
	oSay03     := TSay():New( oSize1:aPosObj[1,1], aPosGet[1,3], {|| OemToAnsi(STR0009) } ,oPnlWnd1, , , .f., .f., .f., .t.,,, Len(STR0009)*4, 009 ) //"Loja"###"Loja"
	oGLJPro    := TGet():New( oSize1:aPosObj[1,1]+8, aPosGet[1,3], bSetGet( cLjPro ),oPnlWnd1, aTamGet[1,3], 009, PesqPict('DX8','DX8_LOJA'),{|| A615VPDTOR()},,,,,, .t.,,, {|| .T.},,,;
		          {|| ClearGet({'cNmPdtor','cCodVar','cDescVar','cCodFda','nPsLiqu'}) })

	oSay04     := TSay():New( oSize1:aPosObj[1,1], aPosGet[1,4], {|| OemToAnsi(STR0010) } ,oPnlWnd1, , , .f., .f., .f., .t., , , Len(STR0010)*4, 009 ) //"Nome do Produtor"###"Nome do Produtor"
	oGNmPdtor  := TGet():New( oSize1:aPosObj[1,1]+8,aPosGet[1,4], bSetGet( cNmPdtor ),oPnlWnd1, aTamGet[1,4], 009, PesqPict('DX8','DX8_NOME'),,,,,,, .t.,,, {|| .f.} )
	
	oSay05     := TSay():New( oSize1:aPosObj[1,1], aPosGet[1,5], {|| OemToAnsi(STR0011) } ,oPnlWnd1, , , .f., .f., .f., .t.,,, Len(STR0011)*4, 009 ) //"Fazenda"###"Fazenda"
	oGCodFaz   := TGet():New( oSize1:aPosObj[1,1]+8, aPosGet[1,5], bSetGet( cCodFaz ),oPnlWnd1, aTamGet[1,5], 009, PesqPict('NN2','NN2_CODIGO'),{||A165VldFaz()},,,,,, .t.,,, {|| .T.},,,;
		          {|| ClearGet({'cNomeFaz','cCodVar','cDescVar','cCodFda','nPsLiqu'}) },,, 'NN2BEN' )

	oSay06     := TSay():New( oSize1:aPosObj[1,1], aPosGet[1,6], {|| OemToAnsi(STR0012) } ,oPnlWnd1, , , .f., .f., .f., .t.,,, Len(STR0012)*4, 009 ) //"Nome da Fazenda"###"Nome da Fazenda"
	oGNomeFaz  := TGet():New( oSize1:aPosObj[1,1]+8,aPosGet[1,6], bSetGet( cNomeFaz ),oPnlWnd1, aTamGet[1,6], 009, PesqPict('NN2','DX2_NOME'),,,,,,, .t.,,, {|| .f.} )
	
	oSay07     := TSay():New( oSize1:aPosObj[1,1]+20, oSize1:aPosObj[1,2], {|| OemToAnsi( STR0013) } ,oPnlWnd1, , , .f., .f., .f., .t., , , nTam, 009 ) //"Variedade"
	oGCodVar   := TGet():New( oSize1:aPosObj[1,1]+28, oSize1:aPosObj[1,2], bSetGet( cCodVar ),oPnlWnd1, aTamGet[2,1], 009, PesqPict('NNV','NNV_CODIGO'),{ || A165VldVar()} ,,,,,, .t.,,, {|| .t.},,,;
		          {|| ClearGet({'cDescVar','cCodFda','nPsLiqu'}) },,, 'NNV' )
	
	oSay08 	   := TSay():New( oSize1:aPosObj[1,1]+20, aPosGet[2,2], {|| OemToAnsi(STR0014) } ,oPnlWnd1, , , .f., .f., .f., .t., , , nTam, 009 ) //"Descrição"
	oGDescVar  := TGet():New( oSize1:aPosObj[1,1]+28, aPosGet[2,2], bSetGet( cDescVar ),oPnlWnd1, aTamGet[2,2], 009, PesqPict('NNV','NNV_DESCRI'),,,,,,, .t.,,, {|| .f.} )
	
	If Empty(cUNB)
		oSay22     := TSay():New( oSize1:aPosObj[1,1]+20, aPosGet[2,3], {|| OemToAnsi( STR0056) } ,oPnlWnd1,,, .f., .f., .f., .t., , , Len(STR0056)*4, 009 ) //"DataBenef"###"DataBenef"
		oGDtBenef  := TGet():New( oSize1:aPosObj[1,1]+28, aPosGet[2,3], bSetGet( cCodUNB ),oPnlWnd1, aTamGet[2,3]+10, 009, PesqPict('DXL','DXL_CODUNB'), { || A165CodUNB() },,,,,, .t.,,, {|| .t.},,,,,, 'DX3' )
	Else
		cCodUNB := cUNB
	Endif
	
	oSay09     := TSay():New( oSize1:aPosObj[1,1]+20, aPosGet[2,3]+30, {|| OemToAnsi( STR0015) } , oPnlWnd1,,, .f., .f., .f., .t., , , nTam,009) //"Fardao"
	oGCodFda   := TGet():New( oSize1:aPosObj[1,1]+28, aPosGet[2,3]+30, bSetGet( cCodFda ), oPnlWnd1, aTamGet[2,4], 009, PesqPict('DXL','DXL_CODIGO'), {|| A165CodFda() },,,,,, .t., , , {|| .t.},,,;
		          {|| ClearGet({'nPsLiqu'}) },,, 'DXLBEN')
	
	oSay10     := TSay():New( oSize1:aPosObj[1,1]+20, aPosGet[2,3]+65, {|| OemToAnsi( STR0016) } , oPnlWnd1,,, .f., .f., .f., .t., , , nTam, 009 ) //"Peso Liquido"
	oGPsLiqu   := TGet():New( oSize1:aPosObj[1,1]+28, aPosGet[2,3]+65, bSetGet( nPsLiqu ), oPnlWnd1, aTamGet[2,5], 009, PesqPict('DXL','DXL_PSLIQU'),,,,,,, .t.,,, {|| .f.},,,,,,,,,,,,.T.)
	
	oSay11     := TSay():New( oSize1:aPosObj[1,1]+20, aPosGet[2,3]+140, {|| OemToAnsi( STR0017) } ,oPnlWnd1,,, .f., .f., .f., .t., , , Len(STR0017)*4, 009 ) //"Turno"###"Turno"
	oGCodTur   := TGet():New( oSize1:aPosObj[1,1]+28, aPosGet[2,3]+140, bSetGet( cCodTur ),oPnlWnd1, aTamGet[2,6], 009, PesqPict('SH7','H7_CODIGO'), { || A165CodTur() },,,,,, .t.,,, {|| .t.},,,,,, 'SH7' )
	
	oSay21     := TSay():New( oSize1:aPosObj[1,1]+20, aPosGet[2,3]+180, {|| OemToAnsi( STR0052) } ,oPnlWnd1,,, .f., .f., .f., .t., , , Len(STR0052)*4, 009 ) //"DataBenef"###"DataBenef"
	oGDtBenef  := TGet():New( oSize1:aPosObj[1,1]+28, aPosGet[2,3]+180, bSetGet( dtBenef ),oPnlWnd1, aTamGet[2,7]+10, 009, PesqPict('DXL','DXL_DTBEN'), { || A165DtBen() },,,,,, .t.,,, {|| .t.},,,,,,  )
	
	
	//Cria o Browse na parte esquerda inferior da janela
	oBrowse := FWMBrowse():New()
	oBrowse:SetDescription( STR0018 ) //"Fardos Beneficiados"
	oBrowse:SetOwner( oWnd2Pnl1 )
	oBrowse:SetAlias('DXI')
	oBrowse:SetOnlyFields({'DXI_DATA','DXI_HORA','DXI_ETIQ','DXI_CODIGO','DXI_CODCNJ','DXI_PSBRUT','DXI_PSLIQU','DXI_CODTUR','DXI_COSTEL','DXI_PRENSA'})
	oBrowse:DisableDetail()
	oBrowse:SetSeek (.F.)
	oBrowse:SetWalkThru(.F.)
	oBrowse:SetAmbiente(.F.)
	oBrowse:AddButton("Sair",{||oDlg:End()},,,,,,'10')
	oBrowse:SetFilterDefault("DXI_FILIAL=='" + xFilial("DXI") + "' .AND.DXI_FARDAO=='" + cCodFda + "' .AND.DXI_SAFRA=='" + cSafra + "' .AND.DXI_PRDTOR=='" + cProdutor + "' .AND.DXI_LJPRO=='" + cLjPro + "' .AND.DXI_FAZ=='" + cCodFaz + "'")
	oBrowse:Activate()
 
	// Divisão para totalizadores
	aTam := {{}}
	AADD(aTam[1],4)
	AADD(aTam[1],TamSX3('DXL_PSLIQU')[1])
	aTamGet := MsObjGetPos(oSize:aWindSize[4]*0.30, 315*0.30, aTam)
		                                   
	oSay18		:= TSay():New(oSize2:aPosObj[2,1], nColAnt := (oSize2:aPosObj[2,2]+3), {|| OemToAnsi( 'Fardos' ) } ,oPnlWnd2, , , .f., .f., .f., .t., , , Len(STR0020)*4, 010 ) //"Total Fardos"
	oGTotFdi	:= TGet():New(oSize2:aPosObj[2,1]+7, nColAnt, bSetGet( nTotFdi ),oPnlWnd2, nTam := aTamGet[1,1], 010, '@E 9999', { || .T.},,,,,, .t.,,, {|| .f.},,,,,,,,,,,,.T.)

	oSay19		:= TSay():New(oSize2:aPosObj[2,1], nColAnt := (nColAnt+nTam+8), {|| OemToAnsi( STR0021 ) } ,oPnlWnd2, , , .f., .f., .f., .t., , , Len(STR0021)*4, 010 ) //"Total Bruto"###"Total Bruto"
	oGTotBrut	:= TGet():New(oSize2:aPosObj[2,1]+7, nColAnt, bSetGet( nTotBrut ),oPnlWnd2, nTam := aTamGet[1,2], 010, PesqPict('DXL','DXL_PSLIQU'), { || .T.},,,,,, .t.,,, {|| .f.},,,,,,,,,,,,.T.)

	oSay20		:= TSay():New(oSize2:aPosObj[2,1], nColAnt := (nColAnt+nTam+8), {|| OemToAnsi( STR0022 ) } ,oPnlWnd2, , , .f., .f., .f., .t., , , Len(STR0022)*4, 010 ) //"Total Liquido"###"Total Liquido"
	oGTotLiqu	:= TGet():New(oSize2:aPosObj[2,1]+7, nColAnt, bSetGet( nTotLiqu ),oPnlWnd2, nTam := aTamGet[1,2], 010, PesqPict('DXL','DXL_PSLIQU'), { || .T.},,,,,, .t.,,, {|| .f.},,,,,,,,,,,,.T.)
	
	// Divisão Lateral para lançamento dos fardos beneficiados.
	aTam := {{}}
	AADD(aTam[1],TamSX3('DXI_CODCNJ')[1])
	AADD(aTam[1],TamSX3('DXI_PRENSA')[1])
	AADD(aTam[1],TamSX3('DXI_ETIQ')[1])
	AADD(aTam[1],TamSX3('DXI_CODIGO')[1]*2)
	AADD(aTam[1],TamSX3('DXI_PSBRUT')[1]*2)
	AADD(aTam[1],TamSX3('DXI_PSLIQU')[1]*2)
	
	aTamGet 	:= MsObjGetPos(oSize:aWindSize[4]*0.30, 315*0.30, aTam)
	
	oCFdiTip	:= TCheckBox():New( oSize3:aPosObj[1,1], oSize3:aPosObj[1,2], OemToAnsi( STR0023 ), { || lCostelado },oPnlWnd3, 100, 215,, {|| lCostelado := IIf( lCostelado, .f., .t. ) },,,,,, .T.,,, ) //"Costelado"
	
	oSay12		:= TSay():New(oSize3:aPosObj[1,1]+13, oSize3:aPosObj[1,2], {|| OemToAnsi( STR0024 ) } ,oPnlWnd3, , , .f., .f., .f., .t., , , Len(STR0024)*4, 010 ) //"Conjunto"###"Conjunto"
	oGCodCnj	:= TGet():New(oSize3:aPosObj[1,1]+20, oSize3:aPosObj[1,2], bSetGet( cCodCnj ),oPnlWnd3, 030, 010, PesqPict('DXI','DXI_CODCNJ'), { || A615ValCnj() },,,,,, .t.,,, {|| A615WHEN()},,,,,, 'DXE')
	
	oSay13		:= TSay():New(oSize3:aPosObj[1,1]+35, oSize3:aPosObj[1,2], {|| OemToAnsi( STR0025 ) } ,oPnlWnd3, , , .f., .f., .f., .t., , , Len(STR0025)*4, 010 ) //"Prensa"###"Prensa"
	oGPrensa	:= TGet():New(oSize3:aPosObj[1,1]+42, oSize3:aPosObj[1,2], bSetGet( cPrensa ),oPnlWnd3, aTamGet[1,2], 010, PesqPict('DXI','DXI_PRENSA'), { || .T.},,,,,, .t.,,, {|| .f.})
	
	oSay16		:= TSay():New(oSize3:aPosObj[1,1]+57, oSize3:aPosObj[1,2], {|| OemToAnsi( STR0028 ) } ,oPnlWnd3, , , .f., .f., .f., .t., , , Len(STR0028 )*4, 010) //"Peso Bruto"###"Peso Bruto"
	oGFdiPBr	:= TGet():New(oSize3:aPosObj[1,1]+64, oSize3:aPosObj[1,2], bSetGet( nFdiPBr ),oPnlWnd3, aTamGet[1,5], 010, PesqPict('DXI','DXI_PSLIQU'), { || .T. },,,oFont19n,,, .t.,,, {|| A615WHEN() .And. aPerBal[ 3 ] },,,{|| A615PsBrt()},,,,,,,,,.T.)
	
	oSay17		:= TSay():New(oSize3:aPosObj[1,1]+79, oSize3:aPosObj[1,2], {|| OemToAnsi( STR0016 ) } ,oPnlWnd3, , , .f., .f., .f., .t., , , Len(STR0016)*4, 010 ) //"Peso Liquido"###"Peso Liquido"
	oGFdiPLq	:= TGet():New(oSize3:aPosObj[1,1]+86, oSize3:aPosObj[1,2], bSetGet( nFdiPLq ),oPnlWnd3, aTamGet[1,6], 010, PesqPict('DXI','DXI_PSLIQU'), { || .T.},,,oFont19n,,, .t.,,, {|| .f.},,,,,,,,,,,,.T.)
	
	oSay14		:= TSay():New(oSize3:aPosObj[1,1]+101, oSize3:aPosObj[1,2], {|| OemToAnsi( STR0026 ) } , oPnlWnd3, , , .f., .f., .f., .t., , , Len(STR0026)*4, 010 ) //"Etiqueta"###"Etiqueta"
	oGCodEtq	:= TGet():New(oSize3:aPosObj[1,1]+108, oSize3:aPosObj[1,2], bSetGet( cCodEtq ),oPnlWnd3, aTamGet[1,3], 010, PesqPict('DXI','DXI_ETIQ'), { || A615CodEti(cCodEtq, lEtiq:=.T., @oBut1) },,,,,, .t.,,, {|| A615WHEN()} )
	
	oSay15		:= TSay():New(oSize3:aPosObj[1,1]+123, oSize3:aPosObj[1,2], {|| OemToAnsi( STR0027 ) } ,oPnlWnd3, , , .f., .f., .f., .t., , , Len(STR0027)*4, 010 ) //"Fardo"###"Fardo"
	oGCodFdi	:= TGet():New(oSize3:aPosObj[1,1]+130, oSize3:aPosObj[1,2], bSetGet( cCodFdi ),oPnlWnd3, aTamGet[1,4], 010, PesqPict('DXI','DXI_CODIGO'), { || A615CodEti(cCodFdi, lEtiq:=.F., @oBut1) },,,oFont19n,,, .t.,,, {|| A615WHEN()} )

	//Botões		
	oBut1 	:= TButton():New( oSize3:aPosObj[1,1]+150, oSize3:aPosObj[1,2]		, OemToAnsi( STR0029 )	,oPnlWnd3, { || A615Salvar(lEtiq) }, 035, 015,,, .f., .t., .f., , .f.,,, .f. ) //"Salvar"
	oBut2 	:= TButton():New( oSize3:aPosObj[1,1]+150, oSize3:aPosObj[1,2]+40	, OemToAnsi( STR0030 )	,oPnlWnd3, { || A615Limpar(lEtiq) }, 035, 015,,, .f., .t., .f., , .f.,,, .f. ) //"Limpar"
	oBut3 	:= TButton():New( oSize3:aPosObj[1,1]+150, oSize3:aPosObj[1,2]+80	, OemToAnsi( STR0031),oPnlWnd3, { || A615Encer() }, 035, 015,,, .f., .t., .f., , .f.,,, .f. ) //"Encerrar"
	
	// Painel de Rendimento do Fardão
	oPnlRend		:= TPanel():New(0,0,cRendimento,oPnlWnd4,oFntAB32,.T.,,CLR_BLACK,CLR_GREEN,130,60)
	oPnlRend:align	:= CONTROL_ALIGN_ALLCLIENT

	ACTIVATE MSDIALOG oDlg CENTERED

	SetKey( VK_F12, bKeyF12 )

Return( Nil )

/** ------------------------------------------------------------------------------------------
{Protheus.doc} ModelDef
Retorna Modelo de dados da rotina

@param: Nil
@author: TOTVS
@since: 15/03/2012
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function ModelDef()
	Local nX
	Local oStruct 	:= FWFormStruct( 1, 'DXI' )
	
	Local aStruct    := aClone(oStruct:AFIELDS)
	Local oModel 	   := MPFormModel():New( "AGRA615", , ,{| oModel | GrvModelo( oModel ) } )
	
	For nX := 1 To Len(aStruct)
		//---------------------------------------------------	
		// Retira obrigatoriedade de preenchimento dos campos
		//---------------------------------------------------
		oStruct:SetProperty(aStruct[nX,3] , MODEL_FIELD_OBRIGAT , .F.)

		//-------------------------------
		// Remove os campos da estrutura 
		//-------------------------------
		If !(Alltrim(aStruct[nX,3]) $ 'DXI_ETIQ|DXI_CODIGO|DXI_CODUNB|DXI_FARDAO|DXI_CODCNJ|DXI_DATA|DXI_HORA|DXI_PSBRUT|DXI_PSLIQU|DXI_COSTEL')
			oStruct:RemoveField(aStruct[nX,3])
		EndIf
	Next

//-------------------
// Instancia o model
//-------------------
//oModel:= MPFormModel():New( 'AGRA615' )
	oModel:SetDescription( STR0032  ) //"Beneficiamento"

//----------------------
// Adiciona um gatilho 
//----------------------
	oStruct:AddTrigger( "DXI_PSBRUT", "DXI_PSLIQU", { || .T. }, { | x | A615PSLIQU( x ) } )


//--------------------------------
// Adiciona a estrutura do modelo
//--------------------------------
	oModel:AddFields( 'DXIMASTER', Nil, oStruct)
	oModel:GetModel('DXIMASTER'):SetDescription( STR0018  ) //"Fardos Beneficiados"

//------------------------------------------------------
// Seta modo de edição para os campos do modelo de dados
//------------------------------------------------------
	oStruct:SetProperty( '*' , MODEL_FIELD_WHEN ,FwBuildFeature( STRUCT_FEATURE_WHEN, 'INCLUI' ))
	oStruct:SetProperty( 'DXI_COSTEL' , MODEL_FIELD_WHEN ,FwBuildFeature( STRUCT_FEATURE_WHEN, '.T.' ))  	//Costelado
	oStruct:SetProperty( 'DXI_PSBRUT' , MODEL_FIELD_WHEN ,FwBuildFeature( STRUCT_FEATURE_WHEN, '.T.' ))  	//Peso Bruto
	oStruct:SetProperty( 'DXI_PSLIQU' , MODEL_FIELD_WHEN ,FwBuildFeature( STRUCT_FEATURE_WHEN, '.T.' ))	//Peso Liquido

//---------------------
// Seta chave primaria
//---------------------
	oModel:SetPrimaryKey( { 'DXI_FILIAL','DXI_SAFRA','DXI_ETIQ' } )

Return( oModel )

/** {Protheus.doc} GrvModelo

@param: 	oModel - Modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Bruna Rocio
@since: 	30/07/2015
*/
Static Function GrvModelo( oModel )
	Local lRetorno	 := .t.
	Local aAreaAtu	 := GetArea()
	Local nOperation := oModel:GetOperation()
			
	If nOperation == MODEL_OPERATION_DELETE
		//Quando fardo deletado busca o primeiro fardo para atualizar a data de beneficiamento do fardao				
		nrecno := recno()
		//Verifica data de produção Dia -1
		If RecLock( 'DXL', .F. )
			if AGRIFDBSEEK("DXI", DXL->DXL_CODIGO,2,.F.)
				aMatriz:= AGRBUSREGIS("DXI","DXI_FILIAL+DXI_FARDAO",2,.F.,.F.,"DXI_FILIAL= xFilial('DXI').and.  DXI_FARDAO = cCodFda",	{{"DXI_DATA"},{"DXI_HORA"},{'DXI_CODTUR'}},'recno() <>  nrecno ',,"M",)
				aFardos := aclone(aMatriz[2])
				if (Len(aFardos) > 0 )
					aFardos:= ASort( aFardos, , , { | x, y | dtos(x[ 1 ]) + x[ 2 ] < dtos(y[ 1 ]) + y[ 2 ]})
					cMenoDATA:= aFardos[1,1]
					cMenoHora:= aFardos[1,2]
					cCodTur:= aFardos[1,3]
					vVetRet := ARGULTMDHCALE(cMenoDATA,cCodTur)
					cHoraIT := vVetRet[2]
					
					DXL->DXL_DTBEN  := If(cMenoHora < cHoraIT,(cMenoDATA -1),cMenoDATA)
					DXL->DXL_CODTUR 	:= cCodTur
				else
					DXL->DXL_DTBEN  := ctod("")
					DXL->DXL_CODTUR := ""
					DXL->DXL_CODCNJ := ""        //Conjunto
					DXL->DXL_RDMTO  := 0         //Rendimento
					If lRet := ApMsgYesNo(STR0055)
						DXL->DXL_STATUS := "3"    //Disponível
					Endif	
				endif
			endif
		endif
	endif
	
   	FWFormCommit(oModel)
	
	RestArea( aAreaAtu )
Return (lRetorno)	

/** ------------------------------------------------------------------------------------------
{Protheus.doc} ViewDef
Retorna Modelo de interface da rotina

@param: Nil
@author: TOTVS
@since: 15/03/2012
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function ViewDef()
	Local nX
	Local oView    := Nil
	Local oStruct  := FWFormStruct( 2, 'DXI' )
	Local oModel   := FWLoadModel( 'AGRA615' )
	Local aStruct  := aClone(oStruct:AFIELDS)

	For nX := 1 To Len(aStruct)
		If !(Alltrim(aStruct[nX,1]) $ 'DXI_ETIQ|DXI_CODIGO|DXI_FARDAO|DXI_CODCNJ|DXI_DATA|DXI_HORA|DXI_PSBRUT|DXI_PSLIQU|DXI_COSTEL')
			oStruct:RemoveField(aStruct[nX,1])
		EndIf
	Next

	//--------------------
	// Instancia a View
	//--------------------
	oView := FWFormView():New()

	//------------------------
	// Seta o modelo de dados
	//------------------------
	oView:SetModel( oModel )

	//--------------------------------------------------------------------------
	// Metodo que seta um Code-block para ser avaliado apos o OK padrao do View       
	//--------------------------------------------------------------------------
	oView:SetAfterOkButton( {|| A615AtuBrw() } )

	//-------------------------------------------
	// Adiciona a estrutura dos campos no modelo
	//-------------------------------------------
	oView:AddField( 'VIEW_DXI', oStruct, 'DXIMASTER')

	//---------------------
	// Cria box horizontal
	//---------------------
	oView:CreateHorizontalBox( 'TOTAL'  , 100 )

	//------------
	// Seta Owner
	//------------
	oView:SetOwnerView( 'VIEW_DXI', 'TOTAL'   )

Return( oView )

/** ------------------------------------------------------------------------------------------
{Protheus.doc} MenuDef
Menu padrão da rotina

@param: Nil
@author: TOTVS
@since: 15/03/2012
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function MenuDef()
	Local aRotina := {}
	ADD OPTION aRotina Title STR0033 Action 'VIEWDEF.AGRA615' OPERATION 4 ACCESS 0
	ADD OPTION aRotina Title STR0034 Action 'VIEWDEF.AGRA615' OPERATION 5 ACCESS 0
	ADD OPTION aRotina Title "Reimprimir Etiquetas"  Action 'A615Print' OPERATION 8 ACCESS 0
Return( aRotina )

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A615INITVAR
Inicializador de Variaveis

@param: Nil
@author: TOTVS
@since: 28/03/2013
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Function A615INITVAR()
	Local aArea := GetArea()

	ClearGet({'cNmPdtor','cNomeFaz'})

	Pergunte('AGRA615001', .F.)
	

	If !Empty(MV_PAR02)
		cSafra		:= MV_PAR02 // Safra
	EndIf
	If !Empty(MV_PAR03)
		cProdutor	:= MV_PAR03 // Produtor
	EndIf
	If !Empty(MV_PAR04)
		cLjPro		:= MV_PAR04 // Loja
	EndIf
	If !Empty(MV_PAR05)
		cCodFaz		:= MV_PAR05 // Fazenda
	EndIf

	DtBenef := dDatabase
	DX8->(dbSetOrder(1))
	If DX8->(dbSeek(xFilial('DX8')+cProdutor+cLjPro))
		cNmPdtor := DX8->DX8_NOME
		NN2->(dbSetOrder(3))
		If NN2->(dbSeek(xFilial('NN2')+DX8->(DX8_CODIGO+DX8_LOJA)+cCodFaz))
			cNomeFaz :=  NN2->NN2_NOME
		EndIf
	EndIf

	RestArea(aArea)
Return

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A165VldSF
Validação da Safra

@param: Nil
@author: TOTVS
@since: 27/03/2013
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A165VldSF()
	Local lRet := .T.

	NN1->(dbSetOrder(1))
	If !NN1->(DbSeek(xFilial('NN1')+cSafra))
		lRet := .F.
		Help('',1,'REGNOIS',,,1)
	EndIf

Return(lRet)

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A615VPDTOR
Validação do Produtor

@param: Nil
@author: TOTVS
@since: 27/03/2013
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A615VPDTOR()
	Local aArea := GetArea()
	Local lRet  := .T.

	If !DX8->(DbSeek(xFilial('DX8')+cProdutor+If(!Empty(cLjPro),cLjPro,'')))
		lRet := .F.
		Help('',1,'REGNOIS',,,1)
	EndIf

	If lRet .And. !Empty(cLjPro)
		cLjPro		:= DX8->DX8_LOJA
		cNmPdtor	:= DX8->DX8_NOME
	EndIf

	RestArea(aArea)
Return(lRet)

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A165VldFaz
Validação da Fazenda

@param: Nil
@author: TOTVS
@since: 27/03/2013
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A165VldFaz()
	Local aArea 	:= GetArea()
	Local lRet 		:= .T.

	If !Empty(cCodFaz)
		dbSelectArea('NN2')
		dbSetOrder(3)

		If dbSeek(xFilial('NN2')+cProdutor+cLjPro+cCodFaz)
			cNomeFaz := NN2->NN2_NOME
		Else
			Help('',1,'REGNOIS')
			lRet := .F.
		EndIf
	EndIf

	RestArea(aArea)
Return(lRet)

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A165VldVar
Validação da Variedade

@param: Nil
@author: TOTVS
@since: 27/03/2013
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A165VldVar()
	Local aArea 	:= GetArea()
	Local lRet 		:= .T.
	
	If !Empty(cCodVar)
		NN1->(dbSetOrder(1))
		NN1->(dbSeek(xFilial('NN1')+cSafra))
	
		dbSelectArea('NNV')
		dbSetOrder(1)
	
		If !ExistCPO('NNV',PADR(NN1->NN1_CODPRO,TamSX3('B1_COD')[1],' ')+PADR(cCodVar,TamSX3('NNV_CODIGO')[1],' '),1)
			lRet := .F.
		EndIf
   	
		If lRet
			cDescVar := NNV->NNV_DESCRI
		EndIf
	EndIf

	Restarea(aArea)
Return(lRet)

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A165CodFda
Validação do Fardao

@param: Nil
@author: Aécio Gomes
@since: 15/03/2012
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A165CodFda()
	Local aAreaAtu	:= GetArea()
	Local lRet		:= .T.
	Local lEmpty	:= .F.
	Local nRedCnj	:= Posicione('DXE',1,xFilial('DXE')+cCodCnj,'DXE_RDMAX')
	Local cQuery    := GetNextAlias()

	nPsLiqu		:= 0

	If Empty(cCodFda)
		lEmpty	:= .T.
	EndIf

	If !lEmpty
		dbSelectArea( 'DXL' )
		dbSetOrder(1) //Filial+Codigo+safra+Produtor+fazenda
		If dbSeek( xFilial( 'DXL')+cCodFda+cSafra+cProdutor+cLjPro+cCodFaz)
			If DXL->DXL_STATUS == '5'
		
				If lRet := ApMsgYesNo( STR0035 ) //"Este fardão já foi beneficiado, deseja reabriar o beneficiamento?"
					Reclock('DXL', .F.)
					DXL->DXL_STATUS:= '4'
					MsUnlock()
				EndIf
			
			EndIf
						
			If lRet .And. DXL->DXL_STATUS $ '2|3|4'  //2=EmRomaneio ou 3=Disponivel ou 4=Em beneficamento
				if DXL->DXL_PSLIQU > 0
					nPsLiqu 	:= DXL->DXL_PSLIQU
					nRendMax	:= nRedCnj //Rendimento Máximo Definido no Conjunto
					dbSelectArea( 'DXL' )
				else
					lRet := .F.
					Help('', 1, OemToAnsi( STR0036 ), , OemToAnsi( STR0051  ), 1 ) //"Atenção"###"Peso liquido inválido"
				endif
			Else
				lRet := .F.
				Help('', 1, OemToAnsi( STR0036 ), , OemToAnsi( STR0037 ), 1 ) //"Atenção"###"Somente fardões com status de [3=Disponivel ou 4=Em beneficamento] podem ser beneficiados"				
			EndIf
	
			If DXL->DXL_CODUNB <> cUNB //Unidade de Beneficiamento do Fardao e Selecionada
				lRet := .F.
				Help('', 1, OemToAnsi( STR0036 ), , OemToAnsi( STR0058  ), 1 ) //"Atenção"###"Fardão informado inválido para a Unidade de Beneficiamento selecionada"
			Endif
		Else
			lRet := .F.
			Help('',1,'REGNOIS',,,1)
		EndIf
	EndIf

//-------------------------------------------------------------------------------------------------
// Quando nao localizado percentual maximo de redimento no fardão e no conjunto assume padrão 100%;
// somente para não apresentar legenda na cor amarela ou vermelha para o usuário
//-------------------------------------------------------------------------------------------------
	If nRendMax <= 0
		nRendMax := 100
	EndIf

	If lRet
		A615AtuBrw()
	EndIf
	
	If !Empty(cCodFda) .and.;			
	   !Empty(cCodTur) .and.;		
	   !Empty(cCodUNB) .and.;    
	   !Empty(cCodCnj)
		oGFdiPBr:SetFocus() 	
	Else
		oGCodCnj:SetFocus()
	Endif
		 
	RestArea(aAreaAtu)	
Return( lRet )

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A165CodUNB
Validação da Unidade de Beneficiamento

@param: Nil
@author: Bruna Rocio
@since: 23/09/2015
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A165CodUNB()
	Local lRet		:= .T.
	Local aAreaAtu	:= GetArea()
	
	cUNB := cCodUNB

	If Empty(cCodUNB)
		lRet := .F.
		Help('', 1, OemToAnsi( STR0038 ), , OemToAnsi( STR0057 ), 1 ) //"Atenção!"###"Conjunto da etiqueta inválido ou não encontrado no sistema!!!"
	Endif
		
	dbSelectArea( 'DX3' )
	dbSetOrder( 1 )
	If !dbSeek( xFilial( 'DX3' ) + cCodUNB )
		lRet := .F.
		Help('',1,'REGNOIS',,,1)
	EndIf

	//Trecho utilizado para validar a Unidade de Beneficiamento. Especificamente quando usuário altera o campo cCodUNB em tela
	//Incluir SXB XB_ALIAS=DXE XB_TIPO=6  XB_CONTEM para que a consulta padrão de conjuntos abra com a Unidade correta
	If !Empty(cCodCnj)
		dbSelectArea('DXE')
		dbSetOrder(1)
		If dbSeek(xFilial('DXE')+cCodCnj)
			If DXE->DXE_UBA <> cCodUNB
				lCostelado	:= .F. 	
				cCodCnj		:= space(TamSX3('DXI_CODCNJ')[1])
				cPrensa		:= space(TamSX3('DXI_PRENSA')[1])
				cCodEtq		:= space(TamSX3('DXI_ETIQ')[1])
				cCodFdi		:= space(TamSX3('DXI_CODIGO')[1])
				nFdiPBr		:= space(TamSX3('DXI_PSBRUT')[1])
				nFdiPLq		:= space(TamSX3('DXI_PSLIQU')[1])
				nPsLiqu		:= 0
				dtBenef		:= dDatabase
				A615WHEN()
			EndIf
		EndIf
	EndIf

	RestArea( aAreaAtu )
Return( lRet )


/** ------------------------------------------------------------------------------------------
{Protheus.doc} A165CodTur
Validação do Turno

@param: Nil
@author: Ricardo Tomasi
@since: 15/03/2012
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A165CodTur()
	Local lRet			:= .T.
	Local aAreaAtu	:= GetArea()

	dbSelectArea( 'SH7' )
	dbSetOrder( 1 )
	If !Empty(cCodTur) .And. !dbSeek( xFilial( 'SH7' ) + cCodTur )
		lRet := .F.
		Help('',1,'REGNOIS',,,1)
	EndIf

	RestArea( aAreaAtu )
Return( lRet )

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A165DtBen
Validação do Turno

@param: Nil
@author: Bruna Rocio
@since: 08/07/2015
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A165DtBen()
	Local lRet			:= .T.
	Local aAreaAtu	:= GetArea()

	If DtBenef != dDataBase

		If !MsgYesNo(OemToAnsi(STR0053),OemToAnsi(STR0036))//""###"Atenção"
				
			lRet := .F.
		Endif
		If lRet
			oGCodCnj:SetFocus()
		Endif
	Else 	
		oGCodCnj:SetFocus()
	EndIf

	RestArea( aAreaAtu )
Return( lRet )

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A615ValCnj
Validação do conjunto

@param: Nil
@author: TOTVS
@since: 27/03/2013
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A615ValCnj()
	Local lRet 		:= .T.
	Local aArea 	:= GetArea()

	Static cProdBN   := ''
	Static nPercFixo := 0 // Total de redimento fixo do percentual de separação

	nRendMax := Posicione('DXE',1,xFilial('DXE')+cCodCnj,'DXE_RDMAX')
	
	dbSelectArea('DXE')
	dbSetOrder(1)

	If lRet .And. !ExistCPO('DXE',PADR(cCodCnj,TamSX3('DXE_CODIGO')[1],' '))
		lRet := .F.
	EndIf

	If lRet
		cPrensa  := SubStr(DXE->DXE_CODSAI,13,1)
		cProdBN  := DXE->DXE_CODPRO //Produto algodão em pluma com arame e tela

		DXC->(dbSetOrder(3)) //Conjunto+pluma
		If DXC->(dbSeek(xFilial('DXC')+DXE->DXE_CODIGO+'1'))
			nRendMax := If(nRendMax == 100, (A615AtuBrw(.F.,.T.),DXC->DXC_PERC), nRendMax)
		EndIf
	EndIf

	If lRet
				
		If ExistBlock( 'AGR615PS' )
			nFdiPBr := ExecBlock( 'AGR615PS', .f., .f. )
		Else
			AGRX003A( @nFdiPBr, .f., aPerBal)					
		EndIf
						
		//Quando pesagem manual posiciona no peso bruto, caso contrario, posiciona no botão salvar
		If aPerBal[ 3 ]
			oGFdiPBr:SetFocus()
		Else
			nFdiPLq := nFdiPBr - DXE->( DXE_PSBAL )
			oGFdiPLq:Refresh()
			
			//Seta foco na etiqueta
			oGCodEtq:SetFocus()
		EndIf								
		oGFdiPBr:Refresh()		
	Else
		cPrensa	:= Space(1)
	EndIf

	//Trecho utilizado para validar a Unidade de Beneficiamento do conjunto
	If !Empty(cCodCnj)
		dbSelectArea('DXE')
		dbSetOrder(1)
		If dbSeek(xFilial('DXE')+cCodCnj)
			If DXE->DXE_UBA <> cCodUNB
				cCodCnj := ""
				lRet := .F.
				Help('', 1, OemToAnsi( STR0036 ), , OemToAnsi( STR0061  ), 1 ) //"Atenção"###"conjunto informado inválido para a Unidade de Beneficiamento selecionada"
			EndIf
		EndIf
	EndIf


	ClearGet({'cCodEtq', 'cCodFdi','nFdiPBr','nFdiPLq'})


	RestArea(aArea)
Return(lRet)

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A615CodEti
Validação da Etiqueta

@param: cEtiqueta - código da etiqueta
@param: lEtiq - Indica se é validação da etiqueta ou do numero do fardo
@author: Aécio Gomes
@since: 27/03/2013
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A615CodEti(cEtiqueta, lEtiq, oBut1)
	Local aArea		:= GetArea()
	Local aAreaDXE	:= DXE->(GetArea())
	Local cFardinho	:= ''
	Local cCodSAI	:= ''
	Local cDigito	:= ''
	Local lRet	 	:= .T.
	Local lEmpty	:= .F.
	Local nPsTara 	:= 0
	Local nTamEtiq	:= TamSX3('DXI_ETIQ')[1]
	Local nTamFdi   := TamSX3('DXI_CODIGO')[1]
	Local cQry		:= ''
	Local cAliasQry	:= ''

	dbSelectArea('DXE')
	dbSetOrder(1)
	If dbSeek(xFilial('DXE')+cCodCnj)
		nPsTara	 := DXE->DXE_PSBAL
		
		If DXE->DXE_CODSAI <> AllTrim(Substr(cEtiqueta,1,13)) .And. !Empty(cEtiqueta) .And. lEtiq
			dbSelectArea('DXE')
			dbSetOrder(2)
			If dbSeek(xFilial('DXE')+AllTrim(Substr(cEtiqueta,1,13)))
				cCodCnj := DXE->DXE_CODIGO
				cPrensa := SubStr(DXE->DXE_CODSAI,13,1)
				oGCodCnj:Refresh()
			Endif
		Endif	
	ElseIf !Empty(cEtiqueta)
		If lEtiq
			dbSelectArea('DXE')
			dbSetOrder(2)
			If dbSeek(xFilial('DXE')+AllTrim(Substr(cEtiqueta,1,13)))
				cCodCnj := DXE->DXE_CODIGO
				cPrensa := SubStr(DXE->DXE_CODSAI,13,1)
				oGCodCnj:Refresh()
			Endif	
		Else
			lRet := .F.
			Help('', 1, OemToAnsi( STR0038 ), , OemToAnsi( STR0039 ), 1 ) //"Atenção!"###"Conjunto da etiqueta inválido ou não encontrado no sistema!!!"
		Endif	
	EndIf

	If Empty(cEtiqueta)
		lEmpty 	:= .T.
		cCodFdi := Space(nTamFdi)
		cCodEtq := Space(nTamEtiq)
	EndIf

	If lRet .And. !lEmpty
	
	//----------------------------------------
	// Valida o dígito verificar da Etiqueta 
	//----------------------------------------
		If !lEtiq
			cEtiqueta := PADL(Alltrim(cEtiqueta),6,'0')
			cEtiqueta := DXE->DXE_CODSAI+Alltrim(cEtiqueta)
			cEtiqueta += SAIDigito(cEtiqueta)
	
		Else
			cDigito := SAIDigito(SubStr(cEtiqueta,1,19))
			If DXE->DXE_CODSAI <> SubStr(cEtiqueta,0,13)
				lRet := .F.
				Help('', 1, OemToAnsi( STR0036 ), , OemToAnsi( STR0040 ), 1 ) //"Atenção"###"Etiqueta inválida"
			EndIf
	
			If lRet .And. cDigito <> SubStr(cEtiqueta,20,1)
				lRet := .F.
				Help('', 1, OemToAnsi( STR0036 ), , OemToAnsi( STR0040 ), 1 ) //"Atenção"###"Etiqueta inválida"
			EndIf
		EndIf
	 
		If lRet
			cCodEtq := cEtiqueta
		EndIf
	
		If lRet

			cAliasQry := GetNextAlias()
			cQry := "SELECT DXI_SAFRA,DXI_ETIQ"
			cQry += " FROM "+ RetSqlName("DXI") + " DXI"
			cQry += " WHERE	DXI.DXI_FILIAL 	= '"+xFilial("DXI")+"'"
			cQry += " AND DXI.DXI_SAFRA 	= '"+cSafra+"'"
			cQry += " AND DXI.DXI_ETIQ 		= '"+cCodEtq+"'"
			cQry += " AND DXI.D_E_L_E_T_	= '' "
			
			cQry := ChangeQuery( cQry )
			dbUseArea( .T., 'TOPCONN', TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	    
			If !(cAliasQry)->(Eof())
				lRet := .F.
				Help('', 1, OemToAnsi( STR0036 ), , OemToAnsi( STR0041 ), 1 ) //"Atenção"###"Ja existe etiqueta cadastrada com esta numeração!!!"
			Endif
	
			If lRet
				cCodSAI:= Substr( cCodEtq, 1, TamSX3('DXE_CODSAI')[1] )
				cFardinho := Substr( cCodEtq, TamSX3('DXE_CODSAI')[1]+1, nTamFdi )
			EndIf
	
			If lRet
				cCodFdi := cFardinho
				oGCodFdi:Refresh()
				If ExistBlock( 'AGR615PS' )
					nFdiPBr := ExecBlock( 'AGR615PS', .f., .f. )
				Else
					AGRX003A( @nFdiPBr, .f., aPerBal)					
				EndIf
						
				//Quando pesagem manual posiciona no peso bruto, caso contrario, posiciona no botão salvar
				If aPerBal[ 3 ]
					oGFdiPBr:SetFocus()
				Else
					nFdiPLq := nFdiPBr - DXE->( DXE_PSBAL )
					oGFdiPLq:Refresh()
					oBut1:SetFocus()
				EndIf
				
				oGFdiPBr:Refresh()
				
			EndIf
			(cAliasQry)->(DbCloseArea())
		EndIf
	EndIf

	RestArea(aArea)
	RestArea(aAreaDXE)
Return( lRet )

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A615PsBrt
Validação do peso bruto e atualização do peso líquido do fardo

@param: lGrava - Indica se valida o peso para gravação dos dados
@author: Aécio Gomes
@since: 27/03/2013
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A615PsBrt(lGrava)
	Local aArea := GetArea()
	Local lRet 	:= .T.
	Default lGrava := .F.

	dbSelectArea('DXE')
	dbSetOrder(1)
	If dbSeek(xFilial('DXE')+cCodCnj)
		If lGrava
			If lRet .And. DXE->DXE_PSMAX < nFdiPBr
				lRet := .F.
				Help('', 1, OemToAnsi( STR0042 ), , OemToAnsi( STR0043 ), 1 ) //"Peso Maximo"###"O peso da fardo maior que o máximo estabelecido para este conjunto!"
			EndIf
		
			If lRet .And. DXE->DXE_PSMIN > nFdiPBr
				lRet := .F.
				Help('', 1, OemToAnsi( STR0044 ), , OemToAnsi( STR0045 ), 1 ) //"Peso Minimo"###"O peso da fardo é menor que o minimo estabelecido para este conjunto!"
			EndIf
		Else
			nFdiPLq := nFdiPBr - DXE->( DXE_PSBAL )
			oGFdiPLq:Refresh()
			oGCodFdi:SetFocus()
		EndIf
	Else
		lRet := .F.
		Help('', 1, OemToAnsi( STR0036 ), , STR0046, 1 ) //"Atenção"###"Conjunto inválido ou nao localizado!"
	EndIf

	RestArea(aArea)
Return(lRet)

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A615AtuBrw
Atualiza Browser de monitor da produção e o Painel de Rendimento

@param: lAtuMonit - Atualiza o monitor da produção 
@param: lAtuPanel - Atualiza o paninel de rendimento
@author: Aécio Gomes
@since: 27/03/2013
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A615AtuBrw(lAtuMonit, lAtuPanel)
	Local aArea 	:= GetArea()
	Local nPerRen	:= A615REND()
	Local nPerAux := (nRendMax - (nRendMax*10/100))

	Default lAtuMonit := .T.
	Default lAtuPanel := .T.

	If lAtuMonit
		oBrowse:SetFilterDefault("DXI_FILIAL=='" + xFilial("DXI") + "' .AND.DXI_FARDAO=='" + cCodFda + "' .AND.DXI_SAFRA=='" + cSafra + "' .AND.DXI_PRDTOR=='" + cProdutor + "' .AND.DXI_LJPRO=='" + cLjPro + "' .AND.DXI_FAZ=='" + cCodFaz + "'")
		oBrowse:Refresh(.T.)
	EndIf

//------------------------------------------------------------------------------
// Calcula 10% do rendimento máximo para mudança de cor do painel de rendimento
//------------------------------------------------------------------------------
	If lAtuPanel
		oPnlRend:cTitle := STR0001 + chr( 13 ) + chr( 10 ) + Transform( nPerRen, '@E 999.99' ) + '%' //"Rendimento"
	
		If nPerRen >= nPerAux .And. nPerRen < nRendMax
			oPnlRend:nClrPane := CLR_YELLOW
		ElseIf nPerRen >= nRendMax
			oPnlRend:nClrPane := CLR_HRED
		Else
			oPnlRend:nClrPane := CLR_GREEN
		EndIf
		oPnlRend:Refresh()
	EndIf

	RestArea(aArea)
Return(.T.)

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A615REND
Retorna o percentual total de redimento de algodão em pluma do fardao

@param: Nil
@author: Aécio Gomes
@since: 16/04/2012
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A615REND()
	Local nPerRen   := 0
	Local cQry      := ''
	Local cAliasQry := GetNextAlias()

	cAliasQry := GetNextAlias()
	cQry := "SELECT COUNT(DXI_ETIQ) AS QTDFDI, SUM(DXI_PSBRUT) AS TOTPSBRUT, SUM(DXI_PSLIQU) AS TOTPSLIQU"
	cQry += " FROM "+ RetSqlName("DXI") + " DXI"
	cQry += " WHERE	DXI.DXI_FILIAL = '"+xFilial("DXI")+"'"
	cQry += " AND DXI.DXI_FARDAO	= '"+cCodFda+"'"
	cQry += " AND DXI.DXI_SAFRA 	= '"+cSafra+"'"
	cQry += " AND DXI.DXI_PRDTOR 	= '"+cProdutor+"'"
	cQry += " AND DXI.DXI_LJPRO		= '"+cLjPro+"'"
	cQry += " AND DXI.DXI_FAZ 		= '"+cCodFaz+"'"
	cQry += " AND DXI.D_E_L_E_T_	= '' "
	
	cQry := ChangeQuery( cQry )
	dbUseArea( .T., 'TOPCONN', TcGenQry( , , cQry ), cAliasQry, .F., .T. )

	nPerRen := Round( ( TOTPSLIQU / nPsLiqu ) * 100, 2 )

	nTotFdi 	:= QTDFDI
	nTotBrut	:= TOTPSBRUT
	nTotLiqu 	:= TOTPSLIQU

	//Fecha arquivo temporario
	(cAliasQry)->(DbCloseArea())

Return(nPerRen)

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A615Salvar
Grava os dados da etiqueta na tabela

@param: lEtiq - Indica se seta o foco da digitação na etiqueta ou no fardo
@author: Ricardo Tomasi
@since: 15/03/2012
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A615Salvar(lEtiq, oBut1)
	Local aArea 	:= GetArea()
	Local nTotRend  := 0
	Local lRet		:= .T.

	lRet := A615PsBrt(.T.)
	
	If !lRet
		If aPerBal[ 3 ] //Pesagem Manual
			oGFdiPBr:SetFocus()					
		Else
			If lEtiq				
				oGCodEtq:SetFocus()
			Else
				oGCodFdi:SetFocus()
			EndIf
		Endif
	Endif

	If lRet.And. Empty(cCodEtq)
		lRet := .F.
	EndIf

	If lRet .And. nFdiPLq <= 0
		lRet := .F.
	EndIf
	
	Begin Transaction
		If lRet
			dbSelectArea( 'DXL' )
			dbSetOrder(1)// Filial+Codigo+safra+Produtor+Fazenda
			If dbSeek( xFilial( 'DXL' )+cCodFda+cSafra+cProdutor+cLjPro+cCodfaz)
				dbSelectArea( 'DXI' )
				If RecLock( 'DXI', .T. )
					DXI_FILIAL	:= xFilial( 'DXI' )
					DXI_ETIQ	:= cCodEtq
					DXI_CODIGO	:= cCodFdi
					DXI_FARDAO	:= cCodFda
					DXI_COSTEL	:= IIf( lCostelado, '2', '1' )
					DXI_CODCNJ	:= cCodCnj
					DXI_PRENSA	:= cPrensa
					DXI_CODPRO	:= cProdBN
					DXI_CODVAR	:= DXL->DXL_CODVAR
					DXI_CODTUR	:= cCodTur
					DXI_SAFRA	:= cSafra
					DXI_PRDTOR	:= cProdutor
					DXI_LJPRO	:= cLjPro
					DXI_FAZ	    := cCodFaz
					DXI_DATA	:= DtBenef
					DXI_HORA	:= Substr( Time(), 1, 5 )
					DXI_PSBRUT	:= nFdiPBr
					DXI_PSLIQU	:= nFdiPLq
					DXI_CODUNB  := cCodUNB
					DXI_CODUSU	:= RetCodUsr()
					MsUnLock()
				EndIf
					
				
				If aPerBal[ 3 ] //Pesagem Manual
					If lEtiq
						ClearGet({'cCodFdi'})
						oGFdiPBr:SetFocus()
					Else
						cCodFdi := Soma1(cCodFdi)
						oGFdiPBr:SetFocus()
					EndIf					
				Else
					If lEtiq
						ClearGet({'cCodFdi'})
						oGCodEtq:SetFocus()
					Else
						cCodFdi := Soma1(cCodFdi)
						oGCodFdi:SetFocus()
					EndIf
				Endif
						
				ClearGet({'cCodEtq','nFdiPBr','nFdiPLq'})
		
				If mv_par06 == 1
					A615Print()
				ElseIf mv_par06 == 3
					If MsgYesNo("Deseja imprimir a Etiqueta de Pesagem para esse fardinho?", "Etiqueta de Pesagem")//"Deseja imprimir a Etiqueta de Pesagem para esse fardinho?", "Etiqueta de Pesagem"
						A615Print()
					EndIf
				EndIf
		
				// Busca o percentual total de rendimento de algodao em pluma do fardão 
				nTotRend := A615REND()
				
				/*************************************************/
				/* Ponto de entrada para que com base nas infos  */
				/* do fardinho a gravação possa prosseguir ou    */
				/* ser interrompida                              */
				/*************************************************/
				If ExistBlock("AG615SAVE")
					lRet := ExecBlock("AG615SAVE", .F., .F., { {cCodEtq, cCodFdi, cCodFda, cCodCnj, cProdBN,;
					                                           cSafra, cProdutor, cLjPro, cCodFaz, cCodUNB,; 
					                                           nFdiPBr, nFdiPLq} })
				Endif
												
				//Verifica data de produção Dia -1
				If lRet .And. RecLock( 'DXL', .F. )
					if AGRIFDBSEEK("DXI", cCodFda,2,.F.)
						aMatriz:= AGRBUSREGIS("DXI","DXI_FILIAL+DXI_FARDAO",2,.F.,.F.,"DXI_FILIAL= xFilial('DXI').and.  DXI_FARDAO = cCodFda",	{{"DXI_DATA"},{"DXI_HORA"}},,,"M",)
						aFardos := aclone(aMatriz[2])
						aFardos:= ASort( aFardos, , , { | x, y | dtos(x[ 1 ]) + x[ 2 ] < dtos(y[ 1 ]) + y[ 2 ]})
						cMenoDATA:= aFardos[1,1]
						cMenoHora:= aFardos[1,2]
						vVetRet := ARGULTMDHCALE(DXI->DXI_DATA,cCodTur)
						cHoraIT := vVetRet[2]
								
						DXL->DXL_DTBEN := If(cMenoHora < cHoraIT,(cMenoDATA -1),cMenoDATA)
						DXL->DXL_CODTUR 	:= cCodTur
						
						If Empty(DXL->DXL_CODCNJ)
						 	DXL->DXL_CODCNJ := cCodCnj
						 endif
						 
					endif
				
					If nTotRend >= nRendMax .And. MSGYESNO(STR0048, FunName()) //"O fardão atingiu o percentual máximo de redimento, Deseja iniciar um novo fardão? "
						DXL->DXL_RDMTO 	:= nTotRend
						DXL->DXL_STATUS := '5' 		// Status 5=Beneficiado
						ClearGet({'cCodFda','nPsLiqu','cCodEtq','cCodFdi'})
						oGCodFda:SetFocus()
					Else
						If DXL->DXL_STATUS <> '4' 
							DXL->DXL_STATUS := '4' 		// Status 4=Em Beneficiamento
							If !Empty(cCodCnj)
								DXL->DXL_CODCNJ := cCodCnj	// Atualiza o codigo do conjunto
							Endif	
						EndIf
					EndIf
																			
				EndIf
			Else
				lRet := .F.
				Help('', 1, STR0036 , , STR0049, 1 ) //"Atenção"###"Código do fardão invalido ou não localizado!"
			EndIf
		EndIf

		If !lRet
			DisarmTransaction()
		EndIf

	End Transaction

	//-------------------------------------
	// Atualiza o browse do Beneficiamento
	//-------------------------------------
	A615AtuBrw()

	RestArea(aArea)
Return(Nil)

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A615Limpar
Limpa o conteúdo dos Gets de Etiqueta e Fardo, Peso Bruto e Peso Líquido

@param: lEtiq - Indica se seta o foco da digitação na etiqueta ou no fardo
@author: Aécio Gomes
@since: 15/03/2012
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A615Limpar(lEtiq)

	ClearGet({'cCodEtq','cCodFdi','nFdiPBr','nFdiPLq'})

	If lEtiq
		oGCodEtq:SetFocus()
	Else
		oGCodFdi:SetFocus()
	EndIf

Return(Nil)

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A615Encer
Encerramento manual do beneficiamento

@param: Nil
@author: Aécio Gomes
@since: 03/04/2013
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A615Encer()
	Local aArea  := GetArea()
	Local lRet   := .T.
	Local nRDMIN := Posicione('DXE',1,FwxFilial('DXE')+cCodCnj,'DXE_RDMIN')

	dbSelectArea('DXI')
	dbSetOrder(2)
	If !(dbSeek(xFilial('DXI')+cCodFda))
		Help('', 1, OemToAnsi( STR0036 ), , STR0060, 1 ) //"Atenção"###"Conjunto inválido ou nao localizado!"
		Return
	Endif

	dbSelectArea('DXL')
	dbSetOrder(1)
	lRet := dbSeek(xFilial( 'DXL' )+cCodFda+cSafra+cProdutor+cLjPro+cCodfaz)

	If lRet
		// Busca o percentual total de rendimento de algodao em pluma do fardão 
		nTotRend := A615REND()
		
		If nRDMIN > nTotRend
			If ApMsgYesNo( STR0059) //"Fardão não atingiu o rendimento mínimo estipulado. Deseja encerrar mesmo assim?"
				Reclock('DXL', .F.)
				DXL->DXL_RDMTO 	:= nTotRend
				DXL->DXL_STATUS := '5' // Status 5=Beneficiado
				ClearGet({'cCodFda','nPsLiqu','cCodEtq','cCodFdi'})
				oGCodFda:SetFocus()
				MsUnlock()
			Endif
		ElseIf ApMsgYesNo( STR0050) //"Deseja Encerrar o beneficiamento deste fardão?"
			Reclock('DXL', .F.)
			DXL->DXL_RDMTO 	:= nTotRend
			DXL->DXL_STATUS := '5' 		// Status 5=Beneficiado
			ClearGet({'cCodFda','nPsLiqu','cCodEtq','cCodFdi'})
			oGCodFda:SetFocus()
			MsUnlock()
		EndIf
	EndIf

	A615AtuBrw(.T., .T.)
	oBrowse:SetFilterDefault("DXI_FILIAL=='" + xFilial("DXI") + "' .AND.DXI_FARDAO=='" + cCodFda + "' .AND.DXI_SAFRA=='" + cSafra + "' .AND.DXI_PRDTOR=='" + cProdutor + "' .AND.DXI_LJPRO=='" + cLjPro + "' .AND.DXI_FAZ=='" + cCodFaz + "'")
	oBrowse:Refresh()
	RestArea(aArea)
Return(Nil)
	
/** ------------------------------------------------------------------------------------------
{Protheus.doc} A615WHEN
Valida permissão de edição do campo

@param: Nil
@author: Aécio Gomes
@since: 27/03/2013
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function A615WHEN()
	Local lRet := .T.

	If lRet .And. Empty(cCodTur)
		lRet := .F.
	EndIf

Return(lRet)

/** --------------------------------------------------------------------------------------------------
{Protheus.doc} SAIDigito
Retorna digito verificador da etiqueta do Fardo conforme padrão 
SAI(Sistema Abrapa de identificação)

@param: cEtiqueta - Número da Etiqueta
@author: Aécio Gomes
@since: 27/03/2013
@Uso: GENERICO

//---------------------------------------------------------------------------------------------------
//³Estrutura da Etiqueta de codigo de barras:                                                       ³
//³A. O tipo de código na classificação da GS1 Brasil que informa aos leitores óticos a composição  ³
//³de 20 dígitos do código de barras (2 primeiros dígitos);                                         ³
//³B. O dígito de extensão que identifica se a algodoeira é matriz ou filial (1 dígito);            ³
//³C. O prefixo GS1 Brasil da Algodoeira /matriz (9 dígitos);                                       ³
//³D. O número da prensa que produziu o fardo (1 dígito);                                           ³
//³E. O serial de identificação do fardo (6 dígitos);                                               ³
//³F. O dígito verificador (1 dígito), calculado de acordo com a fórmula do tipo de código de barras³
//³EAN/128.                                                                                         ³
//---------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------ **/
Function SAIDigito( cEtiqueta )
	Local cCodAux   := ''
	Local nX        := 0
	Local nMult 	  := 3
	Local nSoma 	  := 0
	Local nDigito   := 0

	cEtiqueta:= PADL(AllTrim(cEtiqueta),19,'0')
	cCodAux := cEtiqueta

//-------------------------------------------------------------------------------
//Faz o calculo alternando entre a base 3 e 1 e iniciando da direita pela base 3
//-------------------------------------------------------------------------------
	For nX:=1 To Len(cEtiqueta)
		nSoma 	 += Int(Val(SubStr(cEtiqueta,Len(cCodAux),1))) * nMult
		cCodAux := PADR(cEtiqueta,Len(cCodAux)-1)
		nMult 	 := If(nMult == 3, 1, 3)
	Next nX

//-----------------------------
// Retorna o resto da divisão
//-----------------------------
	nResto := Int(nSoma % 10)

	nDigito := If(nResto > 0, 10 - nResto, nDigito)

Return(Str(nDigito, 1))

/** ------------------------------------------------------------------------------------------
{Protheus.doc} ClearGet
Limpa o conteúdo das variáveis PRIVATES passadas por array

@param: aGet - Variáveis de escopo PRIVATE
@author: Aécio Gomes
@since: 27/03/2013
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Static Function ClearGet(aGet)
	Local nX 		:= 0
	Local xConteudo := Nil

	For nX := 1 To Len(aGet)
		xConteudo := &(aGet[nX])
		If !Empty(xConteudo)
		
			If ValType(xConteudo) == 'C'
				&(aGet[nX]) := Space( len(xConteudo) )
			ElseIf ValType(xConteudo) == 'N'
				&(aGet[nX]) := 0
			EndIf
		End	
	Next
Return(Nil)

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A615Print
Efetua a impressão das etiquetas dos fardos

@author: Leonardo Quintania
@since: 20/07/2013
@Uso: AGRA615
------------------------------------------------------------------------------------------ **/
Function A615Print()
	Local nLin	   := 0
	Local nCol     := 0
	Local oEtiq    := Nil
	Local oFont8n := TFont():New( "Arial" , , 10, , .T., , , , , .F. )
	Local oFont18n := TFont():New( "Arial" , , 18, , .T., , , , , .F. )
	Local cCodPro  := ""
	Local cCodFaz  := ""

	cCodPro := AllTrim( Posicione( "DX8", 1, xFilial("DX8") + DXL->(DXL_PRDTOR+DXL_LJPRO), "DX8_NOME" ) ) //Produtor
	cCodFaz := AllTrim( Posicione( "NN2", 3, xFilial("NN2") + DXL->(DXL_PRDTOR+DXL_LJPRO+DXL_FAZ), "NN2_NOME" ) ) //Fazenda
	cCodEst	:= AllTrim( Posicione( "DX8", 1, xFilial("DX8") + DXL->(DXL_PRDTOR+DXL_LJPRO), "DX8_EST" ) )	  //Estado
	cCodMun	:= AllTrim( Posicione( "DX8", 1, xFilial("DX8") + DXL->(DXL_PRDTOR+DXL_LJPRO), "DX8_COD_MU" ) ) //Codigo Municipio
	cDescMun:= AllTrim(Posicione("CC2",1,xFilial("CC2") + cCodEst + cCodMun ,"CC2_MUN")) //Descricao Municipio

	cDescMun:= cDescMun + " -  " + cCodEst

	nPixGeral	:=FWCalcFieldSize( "C", 180  	   , , , , "Arial", 10, .T., .F., .F. )
	nPixPro	:=FWCalcFieldSize( "C", Len(cCodPro) , , , , "Arial", 10, .T., .F., .F. )
	nPixFaz	:=FWCalcFieldSize( "C", Len(cCodFaz) , , , , "Arial", 10, .T., .F., .F. )
	nPixMun	:=FWCalcFieldSize( "C", Len(cDescMun), , , , "Arial", 10, .T., .F., .F. )

	oEtiq := TMSPrinter():New()
	if mv_par06 == 3
		oEtiq:Setup()
	 endif
	 
	 If oEtiq:IsPrinterActive()	
		nCol := (nPixGeral-nPixPro)/2
		nLin := 10
		oEtiq:Say(nLin,nCol,cCodPro,oFont8n,nPixGeral,,,2)
	
		nCol := (nPixGeral-nPixFaz)/2
		nLin += 30
		oEtiq:Say(nLin,nCol,cCodFaz,oFont8n,nPixGeral,,,2)

		nCol := (nPixGeral-nPixMun)/2
		nLin += 30
		oEtiq:Say(nLin,nCol,cDescMun,oFont8n,nPixGeral,,,2)

		nCol += 100
		nLin += 90
		oEtiq:Say( nLin, nCol, Transform( DXI->( DXI_PSLIQU ), PesqPict( "DXI", "DXI_PSLIQU" ) ) + " Kg", oFont18n)
		oEtiq:EndPage()
		oEtiq:Print()
	else 
		 oEtiq:Setup()
	EndIf

	oEtiq:End()
Return(Nil)

/** {Protheus.doc} AjustaSX1
Ajusta dicionário de perguntas.
@param: 	Nil
@author: 	Fernando Pereira Leite
@since: 	25/03/2014
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX1()
	Local aPerg := {	;
		{"Balança ?"			,'C',TamSX3("DX6_CODBAL")[1]						,0,,'DX6'	,'G',,'.AGRA61500101.',,,,,,,'@!'},;
		{"Safra ?"				,'C',TamSX3("NN1_ANO")[1]+TamSX3("NN1_SEQ")[1]	,0,,'NN1'	,'G',,'.AGRA61500102.',,,,,,,'@!'},;
		{"Produtor ?"			,'C',TamSX3("DX8_CODIGO")[1]						,0,,'DX8'	,'G',,'.AGRA61500103.',,,,,,,'@!'},;
		{"Loja ?"				,'C',TamSX3("DX8_LOJA")[1]							,0,,''		,'G',,'.AGRA61500104.',,,,,,,'@!'},;
		{"Fazenda ?"			,'C',TamSX3("NN2_CODIGO")[1]						,0,,'NN2'	,'G',,'.AGRA61500105.',,,,,,,'@!'},;
		{"Imprime Etiqueta ?",'C',1													,0,,''		,'C',,'.AGRA61500106.',,'Sim','Nao','Pergunte',,,'@!'}}		

	AGRCRIASX1('AGRA615001',Aperg)
Return()

/** ------------------------------------------------------------------------------------------
{Protheus.doc} A615PSLIQU
Retorna Peso Liquido 

@param: 	Nil
@author: 	TOTVS
@since: 	15/03/2012
@Uso: 		AGRA615
------------------------------------------------------------------------------------------ **/
Function A615PSLIQU( )
	Local aAreaAtu 	:= GetArea()
	Local oModel 	:= FwModelActive()
	Local oDXI 		:= oModel:GetModel("DXIMASTER")
	Local nPsLiqu	:= 0

	dbSelectArea('DXE')
	dbSetOrder(1)
	If dbSeek(xFilial('DXE')+DXI->DXI_CODCNJ)
	
		nPsLiqu := Round( ( M->DXI_PSBRUT - DXE->( DXE_PSBAL )  ), TamSX3( "DXI_PSLIQU" )[2] )
		
		oDXI:SetValue( "DXI_PSLIQU", nPsLiqu)
	EndIf	
	
	RestArea(aAreaAtu)
Return( nPsLiqu )
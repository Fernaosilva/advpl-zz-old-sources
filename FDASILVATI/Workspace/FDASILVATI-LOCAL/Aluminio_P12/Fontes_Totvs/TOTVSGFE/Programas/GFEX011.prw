#Include "PROTHEUS.CH"
//--------------------------------------------------------------
/*/{Protheus.doc} GFEX101
Simulação basica de Calculo de frete
                                                                
@return xRet Return Description
@author  -                                               
@since 22/02/2012                                                   
/*/
//--------------------------------------------------------------
Main Function GFEX011()
	Local oGet1,oGet2,oGet3,oGet4,oGet5,oGet6,oGet7,oGet8,oGet9,oGet10,oGet11,oGet12,oGet13,oGet14
	Local oCombo
	Local oGroup1,oGroup2
	Local oSay1,oSay2,oSay3,oSay4,oSay5,oSay6,oSay7,oSay8,oSay9,oSay10
	Local cDesTpOp
	Local cDesClFr
	Local cDesRem
	Local cDesTpVc
	Local cDsDest
	Local aCampos
	Local lClearEnv := .F.
	Local oSize
	Local aPosEnch
	Local aCombo := {"1=Sim","2=Não"}
	Private cTpOp 
	Private nVlFrt
	Private cCdClFr 
	Private nPsReal
	Private nVolume 
	Private cCodRem
	Private cCodDes
	Private cCdTpVc
	Private oDlg,oListbox,cAlias
	Private oMsgBar   
	Private cSitTab 
	Private nDistan
	
	// Abertura de ambiente só pode ser executada se o programa não for acessado pelo GFE/Protheus
	If Select("SM0") <= 0 
	    MyOpenSm0(.T.)
		
		dbSelectArea( "SM0" )
		dbGoTop()
		
		RpcSetType( 3 )
		RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
		lClearEnv := .T.	
	EndIf
	
	aCampos := {{"CDTRP"  ,"C",14,0},;
				{"DSTRP"  ,"C",50,0},;
				{"VLCALC" ,"N",15,2},;
				{"DTPRE"  ,"D",8,0}}     
 
	cAlias := GFECriaTab({aCampos,{"CDTRP"}})  
	
	dbSelectArea(cAlias)
	ZAP
	
    cTpOp 	 := PADR(AllTrim(GetMv("MV_TPOPEMB")), TamSX3("GWN_CDTPOP")[1]) 
	cCdClFr  := PADR(AllTrim(GetMv("MV_CDCLFR")), TamSX3("GWN_CDCLFR")[1])
	cCdTpVc  := SPACE(TamSX3("GWU_CDTPVC")[1]) 
	nVlFrt   := 0
	nPsReal  := 0
	nVolume  := 0
	nDistan  := 0
	cCodRem  := SPACE(TamSX3("GU3_CDEMIT")[1]) 
	cCodDes  := SPACE(TamSX3("GW1_CDDEST")[1])
	cDesClFr := AllTrim(POSICIONE("GUB",1,xFilial("GUB")+cCdClFr,"GUB_DSCLFR"))
	cDesTpOp := AllTrim(POSICIONE("GV4",1,xFilial("GV4")+cTpOp  ,"GV4_DSTPOP"))
	
	oSize := FWDefSize():New(.T.)
	oSize:AddObject( "ENCHOICE", 100, 60, .T., .T. ) // Adiciona enchoice
	oSize:SetWindowSize({000, 000, 665, 700})
	oSize:lLateral     := .F.  // Calculo vertical	
	oSize:Process() //executa os calculos
	
	aPosEnch := {oSize:GetDimension("ENCHOICE","LININI"),;
                 oSize:GetDimension("ENCHOICE","COLINI"),;
                 oSize:GetDimension("ENCHOICE","LINEND"),;
                 oSize:GetDimension("ENCHOICE","COLEND")}
	
	DEFINE MSDIALOG oDlg TITLE "Simulação de Frete" ;
							FROM oSize:aWindSize[1],oSize:aWindSize[2] ;
							TO oSize:aWindSize[3],oSize:aWindSize[4] ; 
							COLORS 0, 16777215 OF oMainWnd PIXEL
							
   	@ aPosEnch[1]+017, aPosEnch[2]+020 SAY oSay1 PROMPT "Tipo Operação" 		  SIZE 050, 010 OF oDlg COLORS 0, 16777215 PIXEL
   	@ aPosEnch[1]+042, aPosEnch[2]+020 SAY oSay2 PROMPT "Classificação Frete" 	  SIZE 050, 010 OF oDlg COLORS 0, 16777215 PIXEL
   	@ aPosEnch[1]+068, aPosEnch[2]+020 SAY oSay8 PROMPT "Tipo de Veículo"         SIZE 050, 010 OF oDlg COLORS 0, 16777215 PIXEL 
   	@ aPosEnch[1]+093, aPosEnch[2]+020 SAY oSay3 PROMPT "Valor Total Carga" 	  SIZE 057, 010 OF oDlg COLORS 0, 16777215 PIXEL
   	@ aPosEnch[1]+093, aPosEnch[2]+087 SAY oSay4 PROMPT "Peso Total Carga (Kg)"   SIZE 078, 010 OF oDlg COLORS 0, 16777215 PIXEL
   	@ aPosEnch[1]+093, aPosEnch[2]+145 SAY oSay7 PROMPT "Volume Total Carga (m³)" SIZE 078, 010 OF oDlg COLORS 0, 16777215 PIXEL
   	@ aPosEnch[1]+093, aPosEnch[2]+220 SAY oSay10 PROMPT "Percurso (Km)" 		  SIZE 078, 010 OF oDlg COLORS 0, 16777215 PIXEL
   	@ aPosEnch[1]+117, aPosEnch[2]+020 SAY oSay6 PROMPT "Cod. Remetente" 		  SIZE 057, 010 OF oDlg COLORS 0, 16777215 PIXEL 
   	@ aPosEnch[1]+142, aPosEnch[2]+020 SAY oSay5 PROMPT "Cod. Destinatário"       SIZE 057, 010 OF oDlg COLORS 0, 16777215 PIXEL
   	@ aPosEnch[1]+167, aPosEnch[2]+020 SAY oSay9 PROMPT "Considera Negociação?"   SIZE 065, 010 OF oDlg COLORS 0, 16777215 PIXEL
  
   	@ aPosEnch[1]+027, aPosEnch[2]+020 MSGET oGet1  VAR cTpOp 		SIZE 045, 010 OF oDlg PICTURE "@!" COLORS 0, 16777215 F3 "GV4" Valid GFEX011Desc(1,cTpOp,@cDesTpOp) PIXEL hasbutton
   	@ aPosEnch[1]+027, aPosEnch[2]+070 MSGET oGet2  VAR cDesTpOp 	SIZE 156, 010 OF oDlg PICTURE "@!" COLORS 0, 16777215 READONLY PIXEL
   	@ aPosEnch[1]+052, aPosEnch[2]+020 MSGET oGet3  VAR cCdClFr 	SIZE 045, 010 OF oDlg PICTURE "@!" COLORS 0, 16777215 F3 "GUB" Valid GFEX011Desc(2,cCdClFr,@cDesClFr) PIXEL hasbutton
	@ aPosEnch[1]+052, aPosEnch[2]+070 MSGET oGet4  VAR cDesClFr 	SIZE 156, 010 OF oDlg PICTURE "@!" COLORS 0, 16777215 READONLY PIXEL 
	@ aPosEnch[1]+078, aPosEnch[2]+020 MSGET oGet12 VAR cCdTpVc 	SIZE 045, 010 OF oDlg PICTURE "@!" COLORS 0, 16777215 F3 "GV3" Valid GFEX011Desc(4,cCdTpVc,@cDesTpVc) PIXEL hasbutton
	@ aPosEnch[1]+078, aPosEnch[2]+070 MSGET oGet13 VAR cDesTpVc 	SIZE 156, 010 OF oDlg PICTURE "@!" COLORS 0, 16777215 READONLY PIXEL     
   	@ aPosEnch[1]+102, aPosEnch[2]+020 MSGET oGet5  VAR nVlFrt  	SIZE 055, 010 OF oDlg PICTURE PESQPICT("GW8", "GW8_VALOR") COLORS 0, 16777215 PIXEL hasbutton
   	@ aPosEnch[1]+102, aPosEnch[2]+087 MSGET oGet6  VAR nPsReal 	SIZE 055, 010 OF oDlg PICTURE PESQPICT("GW8", "GW8_PESOR") COLORS 0, 16777215 PIXEL hasbutton
   	@ aPosEnch[1]+102, aPosEnch[2]+145 MSGET oGet11 VAR nVolume 	SIZE 055, 010 OF oDlg PICTURE PESQPICT("GW8", "GW8_VOLUME") COLORS 0, 16777215 PIXEL hasbutton
   	@ aPosEnch[1]+102, aPosEnch[2]+220 MSGET oGet14 VAR nDistan 	SIZE 055, 010 OF oDlg PICTURE PESQPICT("GWN", "GWN_DISTAN") COLORS 0, 16777215 PIXEL hasbutton
   	@ aPosEnch[1]+127, aPosEnch[2]+020 MSGET oGet7  VAR cCodRem 	SIZE 060, 010 OF oDlg PICTURE "@!" COLORS 0, 16777215 F3 "GU3" Valid GFEX011Desc(3,cCodRem,@cDesRem) PIXEL hasbutton
   	@ aPosEnch[1]+127, aPosEnch[2]+087 MSGET oGet8  VAR cDesRem 	SIZE 155, 010 OF oDlg PICTURE "@!" COLORS 0, 16777215 READONLY PIXEL
   	@ aPosEnch[1]+152, aPosEnch[2]+020 MSGET oGet9  VAR cCodDes 	SIZE 060, 010 OF oDlg PICTURE "@!" COLORS 0, 16777215 F3 "GU3" Valid GFEX011Desc(3,cCodDes,@cDsDest)PIXEL hasbutton
   	@ aPosEnch[1]+152, aPosEnch[2]+087 MSGET oGet10 VAR cDsDest 	SIZE 155, 010 OF oDlg PICTURE "@!" COLORS 0, 16777215 READONLY PIXEL
    @ aPosEnch[1]+177, aPosEnch[2]+020 COMBOBOX oCombo VAR cSitTab ITEMS aCombo	SIZE 080, 010 OF oDlg  COLORS 0, 16777215 PIXEL 
    
	oMsgBar := TMsgBar():New(oDlg, "",.F.,.F.,.F.,.F., RGB(116,116,116),,,.F.)
    
	dbSelectArea(cAlias)
    
    @ aPosEnch[1]+197, aPosEnch[2]+020 LISTBOX oListbox FIELDS (cAlias)->CDTRP,(cAlias)->DSTRP,Transform((cAlias)->VLCALC,"@E 999,999,999.99"),(cAlias)->DTPRE ;
    			HEADER "Cod. Transp","Nome Transp","Frete Previsto","Prev Entrega" SIZE 308, 105 OF oDlg PIXEL ColSizes 50,150,50,50
	 
   	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(ODlg,{||RptStatus( {|| GFEX011SIM()}, "Aguarde...","Executando Simulação de Frete.", .T. )},{||ODlg:End()},,) CENTERED  
	
	GFEDelTab(cAlias)
	
	If lClearEnv
		RpcClearEnv()
	EndIf
Return

/*Valida e aplica o gatilho da descrição*/
Static Function GFEX011Desc(nOp,cCod,cDesc)
	Local lRet := .T.


	If nOp == 1 //Tipo de Operação 
		If !Empty(cCod)
			If GFEExistC("GV4",,cCod,"GV4->GV4_SIT=='1'")               
		   		cDesc := POSICIONE("GV4",1,xFilial("GV4")+cCod,"GV4_DSTPOP") 
		   	Else
	   			lRet := .F.
	   		EndIf
	   	Else
	   		cDesc := ''
	   	EndIf  
	ElseIf nOp == 2 // Classificação de Frete      
		If !Empty(cCod)
			If GFEExistC("GUB",,cCod,"GUB->GUB_SIT=='1'")
		   		cDesc := POSICIONE("GUB",1,xFilial("GUB")+cCod,"GUB_DSCLFR") 
	   		Else
	    		lRet := .F.
	   		EndIf 
	   	Else
	   		cDesc := ''
	   	EndIf  
	ElseIf nOp == 3  // Destinatario e remetente
		If GFEExistC("GU3",,cCod,"GU3->GU3_SIT=='1'")
	   		cDesc := POSICIONE("GU3",1,xFilial("GU3")+cCod,"GU3_NMEMIT")    
	 	Else
	   		lRet := .F.
	 	EndIf
    ElseIf nOp == 4  // Tipo de Veículo
    	If !Empty(cCod)
    		If GFEExistC("GV3",,cCod,"GV3->GV3_SIT=='1'")
		   		cDesc := POSICIONE("GV3",1,xFilial("GV3")+cCod,"GV3_DSTPVC")
		   	Else
		   		lRet := .F.
		 	EndIf
		Else
			cDesc := ""
    	EndIf
	EndIf
	
	If !lRet 
		oMsgBar:SetMsg("Não existe registro relacionado a este codigo. Informe um código que exista no cadastro.")
	Else
		oMsgBar:SetMsg("")
	EndIf
Return lRet  

/*Simula*/

Static Function GFEX011SIM()
	Local oModelSim 		:= FWLoadModel("GFEX010")
	Local oModelNeg  		:= oModelSim:GetModel("GFEX010_01")
	Local oModelAgr  		:= oModelSim:GetModel("DETAIL_01")  // oModel do grid "Agrupadores"
	Local oModelDC   		:= oModelSim:GetModel("DETAIL_02")  // oModel do grid "Doc Carga"
	Local oModelIt   		:= oModelSim:GetModel("DETAIL_03")  // oModel do grid "Item Carga"
	Local oModelTr   		:= oModelSim:GetModel("DETAIL_04")  // oModel do grid "Trechos"
	Local oModelInt  		:= oModelSim:GetModel("SIMULA")
	Local oModelCal1 		:= oModelSim:GetModel("DETAIL_05")
	Local oModelCal2 		:= oModelSim:GetModel("DETAIL_06")
	Local nCont, nRegua 	:= 0
	
	oModelSim:SetOperation(3)
	oModelSim:Activate() 
	
	SetRegua(nRegua)   
	
	dbSelectArea("GV5")
	dbSetOrder(3)
	dbSeek(xFilial("GV5")+"1")   
	
	oModelNeg:LoadValue('CONSNEG', cSitTab )
	IncRegua()
	//Agrupadores
		oModelAgr:LoadValue('GWN_NRROM' , "01" )
		oModelAgr:LoadValue('GWN_CDCLFR', cCdClFr)                                   
		oModelAgr:LoadValue('GWN_CDTPOP', cTpOp)
		oModelAgr:LoadValue('GWN_DOC'   , "ROMANEIO")
		oModelAgr:LoadValue('GWN_DISTAN', nDistan)         
	//Documento de Carga
		oModelDC:LoadValue('GW1_EMISDC', cCodRem)
		oModelDC:LoadValue('GW1_NRDC'  , "00001")
		oModelDC:LoadValue('GW1_CDTPDC', GV5->GV5_CDTPDC)
		oModelDC:LoadValue('GW1_CDREM' , cCodRem)
		oModelDC:LoadValue('GW1_CDDEST', cCodDes)
		oModelDC:LoadValue('GW1_TPFRET', "1")
		oModelDC:LoadValue('GW1_ICMSDC', "2")
		oModelDC:LoadValue('GW1_USO'   , "1")
		oModelDC:LoadValue('GW1_NRROM' , "01")
		oModelDC:LoadValue('GW1_QTUNI' , 1)   
	//Trechos
		oModelTr:LoadValue('GWU_EMISDC', cCodRem)
		oModelTr:LoadValue('GWU_NRDC'  , "00001")
		oModelTr:LoadValue('GWU_CDTPDC', GV5->GV5_CDTPDC)
		oModelTr:LoadValue('GWU_SEQ'   , "01")
		oModelTr:LoadValue('GWU_NRCIDD', POSICIONE("GU3",1,xFilial("GU3")+cCodDes,"GU3_NRCID"))
		oModelTr:LoadValue('GWU_CDTPVC', cCdTpVc)
	//Itens								
		oModelIt:LoadValue('GW8_EMISDC', cCodRem)
		oModelIt:LoadValue('GW8_NRDC'  , "00001")
		oModelIt:LoadValue('GW8_CDTPDC', GV5->GV5_CDTPDC)
		oModelIt:LoadValue('GW8_ITEM'  , "ItemA"  )
		oModelIt:LoadValue('GW8_DSITEM', "Item Generico")
		oModelIt:LoadValue('GW8_CDCLFR', cCdClFr)
		oModelIt:LoadValue('GW8_PESOR' , nPsReal)
		oModelIt:LoadValue('GW8_VALOR' , nVlFrt)
		oModelIt:LoadValue('GW8_VOLUME', nVolume)	
		oModelIt:LoadValue('GW8_TRIBP' , "1")
   	// Dispara a simulação
		oModelInt:SetValue("INTEGRA", "A")
	IncRegua()
	dbSelectArea(cAlias)
	ZAP
	
	If oModelCal1:GetQtdLine() > 1 .Or. !Empty( oModelCal1:GetValue('C1_NRCALC'  ,1) )
		For nCont := 1 to oModelCal1:GetQtdLine()
			oModelCal1:GoLine( nCont )   
			
			RecLock(cAlias,.T.)
			(cAlias)->CDTRP  := oModelCal2:GetValue('C2_CDEMIT'  ,1)  
			(cAlias)->DSTRP  := POSICIONE("GU3",1,xFilial("GU3")+oModelCal2:GetValue('C2_CDEMIT'  ,1 ),"GU3_NMEMIT")
			(cAlias)->VLCALC := oModelCal1:GetValue('C1_VALFRT'  ,nCont)
			(cAlias)->DTPRE  := oModelCal1:GetValue('C1_DTPREN'  ,nCont)
			MsUnlock(cAlias) 			
		Next nCont 
		dbSelectArea(cAlias)
		dbGoTop()        
		oListbox:Refresh()
	EndIf		
Return .T.

/**********************************/
Static Function MyOpenSM0(lShared)	
	Local lOpen := .F.
	Local nLoop := 0
	
	For nLoop := 1 To 20
		dbUseArea( .T., , "SIGAMAT.EMP", "SM0", lShared, .F. )
		If !Empty( Select( "SM0" ) )
			lOpen := .T.
			dbSetIndex( "SIGAMAT.IND" )
			Exit
		EndIf
		Sleep(500)
	Next nLoop
	
	If !lOpen
		MsgStop( "Não foi possível a abertura da tabela " + ;
		IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
	EndIf
Return lOpen 
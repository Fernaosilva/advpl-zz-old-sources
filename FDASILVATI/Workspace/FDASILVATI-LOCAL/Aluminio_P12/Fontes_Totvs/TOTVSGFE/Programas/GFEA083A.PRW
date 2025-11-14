#INCLUDE "GFEA083A.ch"

#INCLUDE "PROTHEUS.CH"
//#INCLUDE "GFEA050A.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA083A
                 
Cria o vinculo entre o Documento de Carga e um Romaneio, permite ao 
usuário selecionar os documentos de carga que vão fazer parte do romaneio.

@author Luiz Fernando Soares	
@since 17/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
                                      
Function GFEA083A(/*aDocCarga*/)

Local oDlg
Local nAlt := (GetScreenRes()[2]-183)
Local nLrg := (GetScreenRes()[1]-100)
Local cDSTRAN  

	Alert("Funcionalidade descontinuada, favor usar o registro de ocorrências.")
	Return 

aNewButton := {}

Private cCadastro := STR0001 //"Documentos de Carga" //"Documentos de Carga"
Private cMarca := GetMark()
private oListDoc
private aDocGrav := {} 
Private nqtdNFs := 0

Private _lChgDocs := .F.	// Indica se houve alteração nos documentos de carga do romaneio

aDocGrav := aDocCarga
aDocCalc := {}

//----------------------------------------------
// Criacao da tabela temporaria p/ Markbrowse  
//---------------------------------------------- 

aMKB :=    {{"OK"       ,"C",02,0},;
			{"SERIE"    ,"C",05,0},;
			{"NRDC"     ,"C",16,0},;
			{"TPDC"     ,"C",05,0},;
			{"CDEMIS"   ,"C",TAMSX3("GU3_CDEMIT")[1],0},;
			{"NMEMIS"   ,"C",30,0},;
			{"CDREM"    ,"C",TAMSX3("GU3_CDEMIT")[1],0},;
			{"NMREM"    ,"C",30,0},;
			{"CDDEST"   ,"C",TAMSX3("GU3_CDEMIT")[1],0},;
			{"NMDEST"   ,"C",30,0},;
			{"NRREG"    ,"C",06,0},;
			{"NRCID"    ,"C",TamSx3("GU3_NRCID")[1],0},;
			{"DTEMIS"   ,"D",08,0},;
			{"DTSAI"    ,"D",08,0}}

aCpMKB  := {{"OK"        ,NIL,"",""},;
			 {"SERIE"     ,NIL,STR0002,"@R"},; //"Serie" //"Serie"
    		 {"NRDC"      ,NIL,STR0003,"@!"},; //"Numero do Documento" //"Numero do Documento"
			 {"TPDC"      ,NIL,STR0004,"@!"},; //"Tipo Documento" //"Tipo Documento"
			 {"CDEMIS"    ,NIL,STR0005,"@!"},; //"Emissor do Documento" //"Emissor do Documento"
			 {"NMEMIS"    ,NIL,STR0006,""},; //"Nome do Emissor" //"Nome do Emissor"
			 {"CDREM"     ,NIL,STR0007,"@!"},; //"Remetente" //"Remetente"
			 {"NMREM"     ,NIL,"",""},;
			 {"CDDEST"    ,NIL,STR0008,"@!"},; //"Destinatário" //"Destinatário"
			 {"NMDEST"    ,NIL,"",""}}

cAliMKB := GFECriaTab({aMKB,{"TPDC+CDEMIS+SERIE+NRDC"}})

//----------------------------------------------
// Criacao da tabela temporaria p/ Markbrowse  
//----------------------------------------------
			
aMKB2 :=   {{"SERIE"    ,"C",05,0},;
			{"NRDC"     ,"C",16,0},;
			{"TPDC"     ,"C",05,0},;
			{"CDEMIS"   ,"C",TAMSX3("GU3_CDEMIT")[1],0},;
			{"NMEMIS"   ,"C",30,0},;
			{"CDREM"    ,"C",TAMSX3("GU3_CDEMIT")[1],0},;
			{"NMREM"    ,"C",30,0},;
			{"CDDEST"   ,"C",TAMSX3("GU3_CDEMIT")[1],0},;
			{"NMDEST"   ,"C",30,0},;
			{"NRREG"    ,"C",06,0},;
			{"NRCID"    ,"C",TamSx3("GU3_NRCID")[1],0},;
			{"DTEMIS"   ,"C",08,0},;
			{"DTSAI"    ,"C",08,0}}                                   

aCpMKB2  := {{"SERIE"     ,NIL,"Serie","@R"},; //"Serie"
    		 {"NRDC"      ,NIL,STR0003,"@!"},; //"Numero do Documento" //"Numero do Documento"
			 {"TPDC"      ,NIL,STR0004,"@!"},; //"Tipo Documento" //"Tipo Documento"
			 {"CDEMIS"    ,NIL,STR0005,"@!"},; //"Emissor do Documento" //"Emissor do Documento"
			 {"NMEMIS"    ,NIL,STR0006,""},; //"Nome do Emissor" //"Nome do Emissor"
			 {"CDREM"     ,NIL,STR0007,"@!"},; //"Remetente" //"Remetente"
			 {"NMREM"     ,NIL,"",""},;
			 {"CDDEST"    ,NIL,STR0008,"@!"},; //"Destinatário" //"Destinatário"
			 {"NMDEST"    ,NIL,"",""}}

cAliMKB2 := GFECriaTab({aMKB2,{"TPDC+CDEMIS+SERIE+NRDC"}}) 

CursorWait()

//--------------------------
// Montagem da tela        
//--------------------------
Define MsDialog oDlg Title cCadastro From 80,83 To nAlt,nLrg Of oMainWnd Color CLR_BLACK,RGB(225,225,225) Pixel
oDlg:lEscClose := .F.

//----- Painel superior da tela principal, com as informacoes do romaneio -----//
oPnlA := tPanel():New(00,00,,oDlg,,,,,,10,20,.F.,.F.)
	oPnlA:Align := CONTROL_ALIGN_TOP

//----- Splitter para permitir ao usuario movimentar os paineis dos browses -----//	
oSplitter := tSplitter():New( 0,0,oDLG,100,100,1 ) 
	oSplitter:Align := CONTROL_ALIGN_ALLCLIENT
    
	//----- Painel superior da tela, para o browse de documentos de cargas -----//
	oPanelB := TPanel():New(01,01,,oSplitter,,,,,,0,0,.F.,.T.)
		oPanelB:Align := CONTROL_ALIGN_TOP
		
			//----- Painel lateral do browse de documentos relacionados, para adicionar botoes -----//
		oPnlBtn1:=TPanel():New(00,00,,oPanelB,,,,,RGB(67,70,87),15,15,.F.,.F.)
			oPnlBtn1:Align := CONTROL_ALIGN_LEFT
	    
			    //------ Botao para adicionar relacionamento do Documento de carga com o romaneio -----//
			    			
				oBtnAdd  := TBtnBmp():NewBar("DOWN","DOWN",,,,{||GFE83ADOWN()},,oPnlBtn1,,,"",,,,,"")
				oBtnAdd:cToolTip := STR0009 //"Adicionar" //"Adicionar"
				oBtnAdd:Align    := CONTROL_ALIGN_TOP
				
				//------ Botao para Filtro do Documento de carga com o romaneio -----//			
				oBtnFiltro			:= TBtnBmp():NewBar("brw_filtro","brw_filtro",,,,{||GFE083FIL()},,oPnlBtn1,,,"",,,,,"")
				oBtnFiltro:cToolTip := STR0010 //"Filtrar" //"Filtrar"
				oBtnFiltro:Align    := CONTROL_ALIGN_TOP
		
		//----- Painel superior do browse de documentos de carga, para colocar o titulo -----//
		oPnlBtn:=TPanel():New(00,00,,oPanelB,,,,,RGB(67,70,87),12,12,.F.,.F.)
			oPnlBtn:Align := CONTROL_ALIGN_TOP
			oFont12B := TFont():New('Arial',,-12,,.T.)
    		@ 03,14  Say STR0011 Of oPnlBtn COLOR CLR_WHITE Pixel font oFont12B  //"Selecione Documentos de Carga " //"Selecione Documentos de Carga "
	//---------------- Fim do painel superior da tela ------------------//
	
	
	//----- Painel inferior da tela, para o browse de documentos relacionados -----//
	oPanelC := TPanel():New(01,01,,oSplitter,,,,,,0,0,.F.,.T.)
		oPanelC:Align := CONTROL_ALIGN_BOTTOM
		
		//----- Painel lateral do browse de documentos relacionados, para adicionar botoes -----//
		oPnlBtn2:=TPanel():New(00,00,,oPanelC,,,,,RGB(67,70,87),15,15,.F.,.F.)
			oPnlBtn2:Align := CONTROL_ALIGN_LEFT
	    
			    //------ Botao para excluir relacionamento do Documento de carga com o romaneio -----//			
				oBtnDel  := TBtnBmp():NewBar("UP","UP",,,,{||GFE83DELDC()},,oPnlBtn2,,,"",,,,,"")
				oBtnDel:cToolTip := STR0012 //"Excluir" //"Excluir"
				oBtnDel:Align    := CONTROL_ALIGN_TOP
				
				//------ Botao para visualizar Documento de carga  -----// 
				oBtnVis  := TBtnBmp():NewBar("bmpvisual","bmpvisual",,,,{||GFE083VIS()},,oPnlBtn2,,,"",,,,,"")
				oBtnVis:cToolTip := STR0013 //"Visualzar" //"Visualzar"
				oBtnVis:Align    := CONTROL_ALIGN_TOP
				
				//------ Botao para visualizar Trechos  -----// 
			//	oBtnTre  := TBtnBmp():NewBar("produto","produto",,,,{||GFE083TRE()},,oPnlBtn2,,,"",,,,,"")
			//	oBtnTre:cToolTip := "Trechos"
			//	oBtnTre:Align    := CONTROL_ALIGN_TOP
				
				//------ Botao para visualizar Trechos  -----// 
				//oBtnCalc		  := TBtnBmp():NewBar("preco","preco",,,,{||GFEA083CL()},,oPnlBtn2,,,"",,,,,"")
				//oBtnCalc:cToolTip := STR0014 //"Simular Calculo" //"Simular Calculo"
				//oBtnCalc:Align    := CONTROL_ALIGN_TOP
			
		//----- Painel superior do browse de documentos relacionados, para colocar o titulo -----//	
		oPnlBtn3:=TPanel():New(00,00,,oPanelC,,,,,RGB(67,70,87),12,12,.F.,.F.)
			oPnlBtn3:Align := CONTROL_ALIGN_TOP
			oFont12B := TFont():New('Arial',,-12,,.T.)
    		@ 03,14  Say STR0015 Of oPnlBtn3 COLOR CLR_WHITE Pixel font oFont12B 	 //"Documentos de Carga Relacionados " //"Documentos de Carga Relacionados "
	//--------------- Fim do painel inferior da tela principal-----------------------//

	// ----- Criacao dos fields referente ao romaneio no painel superior da tela principal -----//
	cDSTRAN := posicione("GU3",1,xFilial("GU3")+GWF->GWF_EMIREM,"GU3_NMEMIT")	
	@ 07,10  Say STR0016 Of oPnlA COLOR CLR_BLACK Pixel //"Filial: " //"Filial"
   	@ 05,25  MSGET GWF->GWF_FILIAL Picture "@!" Of oPnlA Valid ValidDic() When .F.   Pixel
   	  
	@ 07,40  Say STR0017 Of oPnlA COLOR CLR_BLACK Pixel  //"Nr Calculo:"
   	@ 05,70  MSGET GWF->GWF_NRCALC Picture "@!" Of oPnlA Valid ValidDic() When .F.   Pixel  			
	                                                                                         		
	@ 07,135 Say STR0018           Of oPnlA COLOR CLR_BLACK Pixel  //"Remetente:"
	@ 05,180 MSGET GWF->GWF_EMIREM  Picture "@!" Of oPnlA Valid ValidDic() When .F.   Pixel 			
	@ 05,225 MSGET cDSTRAN Picture "@!" Of oPnlA Valid ValidDic() When .F.   Pixel 			                                                                                                                                                                      
	//---------Fim da criacao dos fields ----------//
		
		//--1----- Seleciona a temp-table de Documentos de cargas que nao foram relacionados ao romaneio e cria o browse -----// 	
		dbSelectArea(cAliMKB)
		dbSetOrder(01)
		dbGoTop()
		oMark := MsSelect():New(cAliMKB,"OK",,aCpMKB,,@cMarca,{0,0,0,0},,,oPanelB)
		oMark:oBrowse:cToolTip := STR0001 //"Documentos de Carga" //"Documentos de Carga"
		oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		//--------------Fim 1 -- criado o browse---------------//
		//--2----- Seleciona a temp-table de Documentos de cargas que ja foram relacionados ao romaneio e cria o browse -----// 
		dbSelectArea(cAliMKB2)
		dbSetOrder(01)
		dbGoTop()
		@ 0,0 Listbox oListDoc Fields (cAliMKB2)->SERIE   ,;
		                              (cAliMKB2)->NRDC    ,;
									  (cAliMKB2)->TPDC    ,;
								      (cAliMKB2)->CDEMIS  ,;
				                      (cAliMKB2)->NMEMIS  ,;
				                      (cAliMKB2)->CDREM   ,;
									  (cAliMKB2)->NMREM   ,;
									  (cAliMKB2)->CDDEST  ,; 
									  (cAliMKB2)->NMDEST   ;			
				                      FieldSizes 10,09,30,05,10,10,30,10,30;
				                      Size 140,290 Pixel Of oPanelC   ;
				                      HEADERS STR0002         ,; //"Serie" //"Serie"
				                              STR0019        ,; //"Numero" //"Numero"
				                              STR0020     ,; //"Tipo Doc." //"Tipo Doc."
				                              STR0021       ,; //"Emissor" //"Emissor"
				                              STR0022  ,; //"Nome Emissor" //"Nome Emissor"
				                              STR0007     ,; //"Remetente" //"Remetente"
				                              STR0023          ,; //"Nome" //"Nome"
				                              STR0024      ,; //"Cod Dest" //"Cod Dest"
				                              STR0025    //"Destinatario" //"Destinatario"
				                                                                                        

		oListDoc:Align := CONTROL_ALIGN_ALLCLIENT
		//--------------Fim 2--------------------//
	
	//----- Processa os registros e carrega os browses -----//
	Processa({|lEnd| GFE083MKB()},STR0026,STR0027) //"Processando informações"###"Aguarde" //"Processando informações"###"Aguarde"
	CursorArrow()
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(ODlg,{||If(GFEA83AOK(),ODlg:End(),NIL)},;
		{||ODlg:End()},,aNewButton) CENTERED 

//------ Limpa as tabelas temporarias -----//
GFEDelTab(cAliMKB)
GFEDelTab(cAliMKB2)
//-----------------------------------------//

//Depois de limpar as temp-table é necessário selecionar uma tabela, para que não ocorra erros//
dbSelectArea("GWN")

Return (_lChgDocs)

//-------------------------------------------------------------------
/*/{Protheus.doc} GFE083MKB
Acrescenta os registros na tabela temporaria para que eles sejam exibidos na tela


@author Luiz Fernando Soares
@since 20/11/09
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function GFE083MKB()

local nX
	
	dbSelectArea(cAliMKB)
	ZAP
	
	dbSelectArea(cAliMKB2)
	ZAP
	
	if !empty(aDocGrav)  
	
		For nx := 1 To Len( aDocGrav ) 
			
			RecLock((cAliMKB2),.T.)
				(cAliMKB2)->TPDC   := aDocGrav[nX,4]
				(cAliMKB2)->CDEMIS := aDocGrav[nX,1]
				(cAliMKB2)->NMEMIS := aDocGrav[nX,9]
				(cAliMKB2)->SERIE  := aDocGrav[nX,2]
				(cAliMKB2)->NRDC   := aDocGrav[nX,3]
				(cAliMKB2)->CDREM  := aDocGrav[nX,5]
				(cAliMKB2)->NMREM  := aDocGrav[nX,6]
				(cAliMKB2)->CDDEST := aDocGrav[nX,7]
				(cAliMKB2)->NMDEST := aDocGrav[nX,8]
			MsUnLock(cAliMKB2)
		next 	   
	endif
	
	dbSelectArea("GWH")
	dbSetOrder(01)
	dbSeek(xFilial("GWH")+GWF->GWF_NRCALC)
	While !Eof()  .and.  GWH->GWH_NRCALC == GWF->GWF_NRCALC
	
		dbSelectArea("GW1")
		dbSetOrder(01)
		IF  dbSeek(xfilial("GW1") + GWH->GWH_CDTPDC + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC) 
			if !empty(GW1->GW1_DTSAI)
			    dbSelectArea(cAliMKB2)
			    dbSetOrder(01)
			    if !dbSeek(GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC)
					dbSelectArea(cAliMKB)
					
					RecLock((cAliMKB),.T.)
						(cAliMKB)->TPDC    	:= GW1->GW1_CDTPDC
						(cAliMKB)->CDEMIS   := GW1->GW1_EMISDC
						(cAliMKB)->NMEMIS   := posicione("GU3",1,xFilial("GU3")+GW1->GW1_EMISDC,"GU3_NMEMIT")
						(cAliMKB)->SERIE    := GW1->GW1_SERDC
						(cAliMKB)->NRDC     := GW1->GW1_NRDC
						(cAliMKB)->OK       := "" 
						(cAliMKB)->CDREM    := GW1->GW1_CDREM
						(cAliMKB)->NMREM    := posicione("GU3",1,xFilial("GU3")+GW1->GW1_CDREM,"GU3_NMEMIT")
						(cAliMKB)->CDDEST   := GW1->GW1_CDDEST
						(cAliMKB)->NMDEST   := posicione("GU3",1,xFilial("GU3")+GW1->GW1_CDDEST,"GU3_NMEMIT")
						(cAliMKB)->NRREG    := GW1->GW1_NRREG
						(cAliMKB)->NRCID    := if(empty(GW1->GW1_ENTNRC), posicione("GU3",1,xFilial("GU3")+(cAliMKB)->CDDEST,"GU3_NRCID"),GW1->GW1_ENTNRC) 
						(cAliMKB)->DTEMIS   := GW1->GW1_DTEMIS
						(cAliMKB)->DTSAI    := GW1->GW1_DTPSAI								
					MsUnLock(cAliMKB)
				endif
			endif									
		EndIf
		
		
		dbSelectArea("GWH")
		dbSkip()
			
	EndDo 
	
	dbSelectArea(cAliMKB)
	dbGoTOp()
	oMark:oBrowse:Refresh()
    
	dbSelectArea(cAliMKB2)
	dbGoTOp()
	oListDoc:Refresh()		

Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} GFE083MKB
Acrescenta os registros na tabela temporaria para que eles sejam exibidos na tela


@author Luiz Fernando Soares
@since 20/11/09
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function GFE083MKB2()
	
	Local lExit := .F.
	
	dbSelectArea(cAliMKB)
	ZAP	
	
	dbSelectArea("GWH")
	dbSetOrder(01)
	dbSeek(xFilial("GWH")+GWF->GWF_NRCALC)
	While !Eof()  .and.  GWH->GWH_NRCALC == GWF->GWF_NRCALC
	
		dbSelectArea("GW1")
		dbSetOrder(01)
		IF  dbSeek(xfilial("GW1") + GWH->GWH_CDTPDC + GWH->GWH_EMISDC + GWH->GWH_SERDC + GWH->GWH_NRDC)
			
			dbSelectArea(cAliMKB2)
			dbSetOrder(1)
			if !dbSeek(GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC)
				dbSelectArea(cAliMKB)				
				
				If !lExit
					If MV_PAR01 == 1
						
						If GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC == xFilial("GW1") + MV_PAR02 + MV_PAR03 + MV_PAR04 + MV_PAR05
							lExit := .T.
						EndIf
						
					Else
						
						dbSelectArea("GWN")
						dbSetOrder(1)
						If dbSeek(xFilial("GWN") + SubStr(MV_PAR05,1,TamSx3("GWN_NRROM")[1]))
							If GW1->GW1_NRROM != GWN->GWN_NRROM
								dbSelectArea("GWH")
								dbSkip()
								Loop
							EndIf
						EndIf	
						
					EndIf
				EndIf
				
				RecLock((cAliMKB),.T.)
					(cAliMKB)->TPDC  	:= GW1->GW1_CDTPDC
					(cAliMKB)->CDEMIS   := GW1->GW1_EMISDC
					(cAliMKB)->NMEMIS   := posicione("GU3",1,xFilial("GU3")+GW1->GW1_EMISDC,"GU3_NMEMIT")
					(cAliMKB)->SERIE    := GW1->GW1_SERDC
					(cAliMKB)->NRDC     := GW1->GW1_NRDC
					(cAliMKB)->OK       := "" 
					(cAliMKB)->CDREM    := GW1->GW1_CDREM
					(cAliMKB)->NMREM    := posicione("GU3",1,xFilial("GU3")+GW1->GW1_CDREM,"GU3_NMEMIT")
					(cAliMKB)->CDDEST   := GW1->GW1_CDDEST
					(cAliMKB)->NMDEST   := posicione("GU3",1,xFilial("GU3")+GW1->GW1_CDDEST,"GU3_NMEMIT")
					(cAliMKB)->NRREG    := GW1->GW1_NRREG
					(cAliMKB)->NRCID    := if(empty(GW1->GW1_ENTNRC), posicione("GU3",1,xFilial("GU3")+(cAliMKB)->CDDEST,"GU3_NRCID"),GW1->GW1_ENTNRC) 
					(cAliMKB)->DTEMIS   := GW1->GW1_DTEMIS
					(cAliMKB)->DTSAI    := GW1->GW1_DTPSAI								
				MsUnLock(cAliMKB)	
				
				If lExit
					Exit
				EndIf
				
			EndIf						
		EndIf		
		
		dbSelectArea("GWH")
		dbSkip()
			
	EndDo   

	dbSelectArea(cAliMKB)
	dbGoTOp()
	oMark:oBrowse:Refresh()
    
	dbSelectArea(cAliMKB2)
	dbGoTOp()
	oListDoc:Refresh()		

Return .T.  

function GFE83DELDC()

	RecLock((cAliMKB2),.F.)
		dbDelete()	
	MsUnLock(cAliMKB2)
	
	dbSelectArea(cAliMKB2)
	dbGoTOp()
	oListDoc:Refresh()
	
	Processa({|lEnd| GFE083MKB2()},STR0026,STR0027) //"Processando informações"###"Aguarde" //"Processando informações"###"Aguarde"

Return .T.

                                                                                              
//-------------------------------------------------------------------
/*/{Protheus.doc} GFE83ADOWN
Salva o número do Romaneio no Documento de Carga escolhido

@author Luiz Fernando Soares
@since 20/11/09
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFE83ADOWN()
        
Local lRet := .T. 
	                                                                     
dbSelectArea(cAliMKB)
dbSetOrder(01)
dbgotop()
While !Eof()	
	If IsMark('OK',cMarca)   
	
		if lRet	
			dbSelectArea("GW1")
			dbSetOrder(1)
			if dbSeek(xFilial("GW1") + (cAliMKB)->TPDC +(cAliMKB)->CDEMIS +(cAliMKB)->SERIE +(cAliMKB)->NRDC)
				         
				RecLock((cAliMKB2),.T.)
				(cAliMKB2)->TPDC  	 := GW1->GW1_CDTPDC
				(cAliMKB2)->CDEMIS  := GW1->GW1_EMISDC
				(cAliMKB2)->NMEMIS  := posicione("GU3",1,xFilial("GU3")+GW1->GW1_EMISDC,"GU3_NMEMIT")
				(cAliMKB2)->SERIE   := GW1->GW1_SERDC
				(cAliMKB2)->NRDC    := GW1->GW1_NRDC
				(cAliMKB2)->CDREM   := GW1->GW1_CDREM
				(cAliMKB2)->NMREM   := posicione("GU3",1,xFilial("GU3")+GW1->GW1_CDREM,"GU3_NMEMIT")
				(cAliMKB2)->CDDEST  := GW1->GW1_CDDEST
				(cAliMKB2)->NMDEST  := posicione("GU3",1,xFilial("GU3")+GW1->GW1_CDDEST,"GU3_NMEMIT")
				
				MsUnLock(cAliMKB2)
				
							
			endif
		endif
	EndIf
	dbSelectArea(cAliMKB)
	dbskip()
	
EndDo
	dbSelectArea(cAliMKB)
	ZAP
	Processa({|lEnd| GFE083MKB2()},STR0026,STR0027) //"Processando informações"###"Aguarde" //"Processando informações"###"Aguarde"
	
	dbSelectArea(cAliMKB2)
	dbGoTOp()
	oListDoc:Refresh()			
return (lREt)           


//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA83AOK
Salva o número do Romaneio no Documento de Carga escolhido

@author Luiz Fernando Soares
@since 20/11/09
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA83AOK()
        
dbSelectArea(cAliMKB2)
dbSetOrder(01)
dbgotop()
While !Eof()
	//ARRAY de Documentos de Carga
	aAdd(aDocCalc,{	(cAliMKB2)->CDEMIS,; //Emitente do Documento
	  (cAliMKB2)->SERIE,;  //Serie do Documento
	  (cAliMKB2)->NRDC,;   //Numero do Documento
	  (cAliMKB2)->TPDC,; //Tipo do Documento                     
	  (cAliMKB2)->CDREM,;  //Remetente do Documento
	  (cAliMKB2)->NMREM,; 
	  (cAliMKB2)->CDDEST,; //Destinatario do Documento
	  (cAliMKB2)->NMDEST,; 
	  (cAliMKB2)->NMEMIS})   
	dbSelectArea(cAliMKB2)
	dbSkip()    
	
EndDo
	
dbSelectArea(cAliMKB)
ZAP

dbSelectArea(cAliMKB2)
dbGoTOp()
oListDoc:Refresh()	
				
return .T.  


//-------------------------------------------------------------------
/*/{Protheus.doc} GFE083VIS
Permite a visualização do registro do browse

@author Luiz Fernando Soares
@since 30/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFE083VIS()
Local lRet := .T.
	dbSelectArea("GW1")
	dbSetOrder(1)
	if dbSeek(xFilial("GW1") + (cAliMKB2)->TPDC +(cAliMKB2)->CDEMIS +(cAliMKB2)->SERIE +(cAliMKB2)->NRDC)
		FWExecView("",'GFEA044',1,,{||.T.})
	endif
Return(lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GFE083TRE
Permite a visualização dos trechos dos documentos de carga

@author Luiz Fernando Soares
@since 30/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFE083TRE()
Local lRet := .T.
	dbSelectArea("GW1")
	dbSetOrder(1)
	if dbSeek(xFilial("GW1") + (cAliMKB2)->TPDC +(cAliMKB2)->CDEMIS +(cAliMKB2)->SERIE +(cAliMKB2)->NRDC)
		FWExecView("",'GFEA044',4,,{||.T.})
	endif
Return(lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GFE083FIL
Permite o filtro do browse superior

@author Luiz Fernando Soares
@since 30/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFE083FIL()

if Pergunte("GFEA083",.T.)
    
    //_cFiltro := " (cAliMKB)->SERIE  >= MV_PAR01 .And. (cAliMKB)->SERIE  <= MV_PAR02 .And. "
	//_cFiltro +=	" (cAliMKB)->NRDC   >= MV_PAR03 .And. (cAliMKB)->NRDC   <= MV_PAR04 .And. "
	//_cFiltro +=	" (cAliMKB)->NRREG  >= MV_PAR05 .And. (cAliMKB)->NRREG  <= MV_PAR06 .And. "
	//_cFiltro +=	" (cAliMKB)->NRCID  >= MV_PAR07 .And. (cAliMKB)->NRCID  <= MV_PAR08 .And. "
	//_cFiltro +=	" (cAliMKB)->CDDEST >= MV_PAR09 .And. (cAliMKB)->CDDEST <= MV_PAR10 .And. "
	//_cFiltro +=	" (cAliMKB)->TPDC   >= MV_PAR11 .And. (cAliMKB)->TPDC   <= MV_PAR12 .And. "
	//_cFiltro +=	" (cAliMKB)->DTSAI  >= " + If(Empty(MV_PAR13),"CToD('  /  /    ')","MV_PAR13") + " .And. (cAliMKB)->DTSAI  <= " + If(Empty(MV_PAR14),"CToD('  /  /    ')","MV_PAR14") + " .And. "
	//_cFiltro +=	" (cAliMKB)->DTEMIS >= " + If(Empty(MV_PAR15),"CToD('  /  /    ')","MV_PAR15") + " .And. (cAliMKB)->DTEMIS <= " + If(Empty(MV_PAR16),"CToD('  /  /    ')","MV_PAR16")

	GFE083MKB2()
				  				  
EndIf		

Return

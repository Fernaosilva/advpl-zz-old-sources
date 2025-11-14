#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "OMSXCPL7.CH"

Static aMarcados := {}
Static cViagens  := ""
Static cMSGLib   := STR0001 + chr(13) // "Não foi possível liberar a(s) seguinte(s) viagen(s)! "
Static cMSGGera  := STR0002 + chr(13) // "Não foi possível gerar a(s) seguinte(s) carga(s)! "
Static lMarcar   := .T.


Function OMSXCPL7()
    static oBrowse := FWMarkBrowse():New()
	Local aAreaAnt := GetArea()

	oBrowse:SetAlias("DK0")
	oBrowse:SetMenuDef("OMSXCPL7")
	
	oBrowse:SetDescription(STR0003) // "Monitor de Cargas"
	oBrowse:AddStatusColumns({||OMS7Status(DK0->DK0_CARGER,"CARGA")}, {||OMS7Legend("CARGA")})	
	oBrowse:AddStatusColumns({||OMS7Status(DK0->DK0_SITINT,"VIAGEM")}, {||OMS7Legend("VIAGEM")})
	oBrowse:SetFieldMark("DK0_MARK")
 	
 	oBrowse:SetCustomMarkRec({||OMSXSELECT()})
	oBrowse:SetAllMark({||OMSXMARK()})
	
	oBrowse:SetOnlyFields({;
	        'DK0_VIAGID',;
	        'DK0_VIAGID',;
	        'DK0_TRANSP',;
	        'DK0_IDCEST',;
	        'DK0_TIPVEI',;
	        'DK0_DESTIP',;
	        'DK0_PLACA',;
	        'DK0_ESTPLA',;
	        'DK0_DATINT',;
	        'DK0_HORINT',;
	        'DK0_CPLMSG',;
	        'DK0_CARGA';
    })
    
	oBrowse:Activate() 
	
	RESTAREA(aAreaAnt)                                    

Return(Nil)

Static Function Menudef()
	Local aRotina := {}
	ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.OMSXCPL7" OPERATION 2 ACCESS 0 // "Visualizar"
	ADD OPTION aRotina TITLE STR0005 ACTION "OMSXCPL7L"        OPERATION 2 ACCESS 0 // "Liberar Viagem" 
	ADD OPTION aRotina TITLE STR0007 ACTION "OMSXCPL7G"        OPERATION 2 ACCESS 0 // "Gera Carga"
	ADD OPTION aRotina TITLE STR0008 ACTION "OMSXMARK"         OPERATION 2 ACCESS 0 // "Marcar/Desmarcar Todos"
	ADD OPTION aRotina TITLE STR0010 ACTION "OMSVIATOD"        OPERATION 2 ACCESS 0 // "Exibe todas"
    ADD OPTION aRotina TITLE STR0015 ACTION "OMSAtualiza"      OPERATION 2 ACCESS 0 // "Atualiza Dados"
Return aRotina

Static Function ModelDef()
Local oModel
Local oStDK0  := FWFormStruct(1, 'DK0')
Local oStDK1  := FWFormStruct(1, 'DK1')

oModel := MPFormModel():New("OMSXCPL7", /*bPre*/, /* bPost*/, /*bACommit*/, /*bCancel*/)
oModel:AddFields("FIELDS_DK0", Nil, oStDK0,/*bPre*/,/*bPost*/,/*bLoad*/)
oModel:AddGrid( "GRID_DK1"	, "FIELDS_DK0"	, oStDK1, /*bLinePre*/, /*bLinePos*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

oModel:SetRelation( 'GRID_DK1', ;
					{{'DK1_FILIAL', 'xFilial("DK0")'},;
					{'DK1_REGID',   'DK0_REGID'},;
 					{'DK1_VIAGID',  'DK0_VIAGID'}},;
 					DK1->(IndexKey(1))  )
 						
oModel:SetPrimaryKey({"DK0_FILIAL","DK0_REGID", "DK0_VIAGID"})

Return oModel

Static Function ViewDef()
Local oModel    := FWLoadModel("OMSXCPL7")
Local oStDK0    := FWFormStruct(2, 'DK0')
Local oStDK1    := FWFormStruct(2, 'DK1')
Local oView     := FWFormView():New()

oStDK0:RemoveField("DK0_MARK")
oStDK1:RemoveField("DK1_VIAGID")
oView:SetModel(oModel)

oView:AddField('VIEW_DK0',oStDK0,'FIELDS_DK0')
oView:AddGrid('VIEW_DK1',oStDK1,'GRID_DK1')

oView:CreateHorizontalBox( "MASTER", 45)
oView:SetOwnerView("VIEW_DK0", "MASTER")

oView:CreateHorizontalBox( "DETAIL", 55)
oView:SetOwnerView("VIEW_DK1", "DETAIL")

oView:EnableTitleView( "VIEW_DK0", STR0016 ) //"Viagem CockPit Logístico"
oView:EnableTitleView( "VIEW_DK1", STR0017 ) //"Itens da Viagem"

Return oView 

/*/{Protheus.doc} OMSXCPL7G
Esta rotina tem como objetivo gerar a carga apartir de OMSA200 executado via MSExecAuto.
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param param
@return return, return_description
@example
(examples)
@see (links_or_references)
/*/
Function OMSXCPL7G(RegID, ViagID)
	Local aArea            := GetArea()
	Local cQuery           := ""
	Local aCab             := {}
	Local aItens           := {}
	Local aArrayMan        := {}
	Local cAls             := ""
	Local cAlsCLI          := ""
	Local cQrySA1          := ""
	Local cQueryCLI        := ""
	Local cQrySC6          := ""
	Local cSC6Alias        := ""
	Local cQrySC9          := ""
	Local cSC9Alias        := ""   
	Local cCodigo          := space(6)
	Local cCliente         := space(30)
	Local cLoja            := space(2)
	Local cCpoPeso         := IIf(Getmv("MV_PESOCAR") == "L","B1_PESO","B1_PESBRU")
	Local cNome            := space(40)
	Local cBairro          := space(30)
	Local cMun             := space(60)
	Local cEst             := space(2)
	Local cFilOri          := space(2) //(cAlias)->C9_FILIAL
	Local cFilCli          := space(2) //OsFilial("SA1",(cAlias)->C9_FILIAL)
	Local nPesoItem        := 0
	Local nVolItem         := 0
	Local nValorItem       := 0
	Local nQtdItem         := 0
	Local nPeso            := 0
	Local nPesoProd        := 0
	Local nCapVol          := 0
	Local nCapArm          := 0
	Local nVlCarga         := 0
	Local nSaveSx8         := GetSx8Len()
	Local lMarGera         := .T.          
	Local cMarca           
    
	Private lMsErroAuto    := .F.   
	
	Default RegID          := ""  
	Default ViagID         := ""
	
	If !(IsBlind())
	    lMarGera  := OMSSelec()
	    cMarca    := oBrowse:Mark()
	EndIf
    
    
	If !lMarGera .And. !IsBlind()
		MSGAlert(STR0011) // "Nenhum registro selecionado para a geração de carga!"
		Return .F.
	Else
		dbSelectArea("DK0")
	    
	    If !(IsBlind())   //GERAÇÃO VIA TELA
			DK0->( dbGoTop() )
	         
			While !DK0->( EOF() )
				If ! Empty(DK0->DK0_MARK) .And. (DK0->DK0_CARGER != "1") .And. (oBrowse:IsMark(cMarca)) 
				     
					cQuery := " SELECT SUM(DK1_QTD) as DK1_QTD, DK1_PEDIDO as DK1_PEDIDO "
					cQuery += "   FROM " + RetSqlName( "DK1" )
					cQuery += "  WHERE DK1_FILIAL='" + xFilial( "DK1" ) + "'"
					cQuery += "    AND DK1_REGID = '" + TRIM(DK0->DK0_REGID) + "'"
					cQuery += "    AND DK1_VIAGID = '" + TRIM(DK0->DK0_VIAGID) + "'"
					cQuery += "    AND D_E_L_E_T_ = ' ' GROUP BY DK1_PEDIDO "
				
					cQuery := ChangeQuery( cQuery ) 
				    
					cAls := GetNextAlias()
					
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAls, .F., .T.)
					
					nPeso := IIF( VAL(cVAlToChar((cAls)->DK1_QTD)) > 0, VAL(cVAlToChar((cAls)->DK1_QTD)), nPeso)
			    
					aCab := {;    
				              {"DAK_FILIAL", xFilial("DAK"),             Nil},;
								{"DAK_COD"   , GETSX8NUM("DAK","DAK_COD"), Nil},;//Campo com inicializador padrão para pegar GESX8NUM 
								{"DAK_SEQCAR", "01",                       Nil},;
								{"DAK_ROTEIR", "999999",                   Nil},;
								{"DAK_CAMINH", "",                         Nil},;	
								{"DAK_MOTORI", "",                         Nil},;	
								{"DAK_PESO"  , nPeso,                      Nil},;//Sera necessário somar o peso total dos itens do pedido e passar por uma varíavel
								{"DAK_DATA"  , DATE(),                     Nil},;
								{"DAK_HORA"  , TIME(),                     Nil},;
								{"DAK_JUNTOU", "Manual",                   Nil},;
								{"DAK_ACECAR", "2",                        Nil},;
								{"DAK_ACEVAS", "2",                        Nil},;
								{"DAK_ACEFIN", "2",                        Nil},;
								{"DAK_FLGUNI", "2",                        Nil},; //campo com inicializador padrão  - 2
								{"DAK_TRANSP", TRIM(DK0->DK0_TRANSP),      Nil},;
								{"DAK_VIAROT", TRIM(DK0->DK0_VIAGID),      Nil};
		                    }	           
		           
					while !(cAls)->(EOF())
		                
						cQueryCLI := " SELECT SC5.C5_CLIENTE as C5_CLIENTE, SC5.C5_LOJACLI as C5_LOJACLI, "
						cQueryCLI += " SC5.C5_CLIENT as C5_CLIENT, SC5.C5_PESOL as C5_PESOL "
						cQueryCLI += "   FROM " + RetSqlName( "SC5" ) + " SC5 "
						cQueryCLI += "  WHERE SC5.C5_FILIAL='" + xFilial( "SC5" ) + "'"
						cQueryCLI += "    AND SC5.C5_NUM = '" + TRIM((cAls)->DK1_PEDIDO) + "'"
						cQueryCLI += "    AND D_E_L_E_T_ = ' ' "
					
						cQueryCLI := ChangeQuery( cQueryCLI ) 
					    
						cAlsCLI := GetNextAlias()
						
						dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQueryCLI)), cAlsCLI, .F., .T.)
						
						cCodigo  := TRIM((cAlsCLI)->C5_CLIENT)
						cCliente := TRIM((cAlsCLI)->C5_CLIENTE)
						cLoja    := (cAlsCLI)->C5_LOJACLI
		                
						(cAlsCLI)->(dbCloseArea())
			       
						dbSelectArea("SA1")
						SA1->(DbSetOrder(1))
						If ( DbSeek(xFilial("SA1")+cCodigo))
							cNome   := SA1->(A1_NOME)
							cBairro := SA1->(A1_BAIRRO)
							cMun    := SA1->(A1_MUN)
							cFilCli := SA1->(A1_FILIAL)
							cEst    := SA1->(A1_EST)
						EndIf
						SA1->(dbCloseArea())
						
						cFilOri := xFilial( "SC5" )
						
						dbSelectArea("SC9")
						SC9->(DbSetOrder(1))
						If( DbSeek(xFilial("SC9") + TRIM((cAls)->DK1_PEDIDO)))
		
							nQtdItem += SC9->(C9_QTDLIB)
							nPeso    += (nPeso * SC9->(C9_QTDLIB))
							nCapVol  += (OsPrCapArm(cCodigo,SC9->(C9_FILIAL)) * SC9->(C9_QTDLIB))
							nVlCarga += A410Arred((SC9->(C9_QTDLIB) * SC9->(C9_PRCVEN)), "DAK_VALOR")
							
						EndIf
						
						SC9->(dbCloseArea())
						
						aadd(aArrayMan,{acab[2][2],; //Local cCarga      := GetSx8Num("DAK","DAK_COD")
							 "999999",;
							 "999999",;
							 "999999",;
							 (cAls)->DK1_PEDIDO,;
							 cCliente,;
							 cLoja,;
						     cNome,;
						     cBairro,;
						     cMun,;
						     cEst,;
						     cFilOri,;
						     cFilCli,;
						     nPeso,;
						     nCapVol,;
						     Nil,;
						     Nil,;
						     Nil,;
						     Nil,;
						     Nil,;
						     Nil,;
						     Nil,;
						     Nil,;
						     Nil,;
						     nVlCarga,;
						     nQtdItem;
						     })
			            
						(cAls)->(dbSkip())
					EndDo
		             
					(cAls)->(dbCloseArea())
		             
					If (Len(aCab) > 0) .And. (Len(aArrayMan) > 0) 
						MSExecAuto( { |x, y, z| OMSA200(x, y, z) }, aCab, aArrayMan, 3 )
					EndIf
					RecLock("DK0",.F.)
					DK0->DK0_MARK := ""
					MsUnLock()
					aSize(aCab,0)
					aSize(aArrayMan,0)
						
					While (GetSx8Len() > nSaveSx8 )
						ConfirmSx8()
					EndDo
					
				Else 
					If ! Empty(DK0->DK0_MARK) .And. (DK0->DK0_CARGER != "1") .And. (oBrowse:IsMark(cMarca)) 
						cViagens += RTRIM(DK0->DK0_VIAGID) + " " + Chr(13)
					EndIf   	  
				EndIf
					
				DK0->( dbSkip() )
			EndDo
			
			If ! Empty(cViagens)	
				MSGAlert(cMSGGera + cViagens)
				cViagens := ""
			EndIf
		
		Else // GERAÇÃO AUTOMATICA VIA JOB
			cQuery := " SELECT SUM(DK1_QTD) as DK1_QTD, DK1_PEDIDO as DK1_PEDIDO "
			cQuery += "   FROM " + RetSqlName( "DK1" )
			cQuery += "  WHERE DK1_FILIAL='" + xFilial( "DK1" ) + "'"
			cQuery += "    AND DK1_REGID = '" + RegID + "'"
			cQuery += "    AND DK1_VIAGID = '" + ViagID + "'"
			cQuery += "    AND D_E_L_E_T_ = ' ' GROUP BY DK1_PEDIDO "
		
			cQuery := ChangeQuery( cQuery ) 
		    
			cAls := GetNextAlias()
			
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAls, .F., .T.)
			
			nPeso := IIF( VAL(cVAlToChar((cAls)->DK1_QTD)) > 0, VAL(cVAlToChar((cAls)->DK1_QTD)), nPeso)
		
			aCab := {;    
		                {"DAK_FILIAL", xFilial("DAK"),             Nil},;
						{"DAK_COD"   , GETSX8NUM("DAK","DAK_COD"), Nil},;//Campo com inicializador padrão para pegar GESX8NUM 
						{"DAK_SEQCAR", "01",                       Nil},;
						{"DAK_ROTEIR", "999999",                   Nil},;
						{"DAK_CAMINH", "",                         Nil},;	
						{"DAK_MOTORI", "",                         Nil},;	
						{"DAK_PESO"  , nPeso,                      Nil},;//Sera necessário somar o peso total dos itens do pedido e passar por uma varíavel
						{"DAK_DATA"  , DATE(),                     Nil},;
						{"DAK_HORA"  , TIME(),                     Nil},;
						{"DAK_JUNTOU", "Manual",                   Nil},;
						{"DAK_ACECAR", "2",                        Nil},;
						{"DAK_ACEVAS", "2",                        Nil},;
						{"DAK_ACEFIN", "2",                        Nil},;
						{"DAK_FLGUNI", "2",                        Nil},; //campo com inicializador padrão  - 2
						{"DAK_TRANSP", TRIM(DK0->DK0_TRANSP),      Nil},;
						{"DAK_VIAROT", TRIM(DK0->DK0_VIAGID),      Nil};
		            }	           
		   
			while !(cAls)->(EOF())
		        
				cQueryCLI := " SELECT SC5.C5_CLIENTE as C5_CLIENTE, SC5.C5_LOJACLI as C5_LOJACLI, "
				cQueryCLI += " SC5.C5_CLIENT as C5_CLIENT, SC5.C5_PESOL as C5_PESOL "
				cQueryCLI += "   FROM " + RetSqlName( "SC5" ) + " SC5 "
				cQueryCLI += "  WHERE SC5.C5_FILIAL='" + xFilial( "SC5" ) + "'"
				cQueryCLI += "    AND SC5.C5_NUM = '" + TRIM((cAls)->DK1_PEDIDO) + "'"
				cQueryCLI += "    AND D_E_L_E_T_ = ' ' "
			
				cQueryCLI := ChangeQuery( cQueryCLI ) 
			    
				cAlsCLI := GetNextAlias()
				
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQueryCLI)), cAlsCLI, .F., .T.)
				
				cCodigo  := TRIM((cAlsCLI)->C5_CLIENT)
				cCliente := TRIM((cAlsCLI)->C5_CLIENTE)
				cLoja    := (cAlsCLI)->C5_LOJACLI
		        
				(cAlsCLI)->(dbCloseArea())
		   
				dbSelectArea("SA1")
				SA1->(DbSetOrder(1))
				If ( DbSeek(xFilial("SA1")+cCodigo))
					cNome   := SA1->(A1_NOME)
					cBairro := SA1->(A1_BAIRRO)
					cMun    := SA1->(A1_MUN)
					cFilCli := SA1->(A1_FILIAL)
					cEst    := SA1->(A1_EST)
				EndIf
				SA1->(dbCloseArea())
				
				cFilOri := xFilial( "SC5" )
				
				dbSelectArea("SC9")
				SC9->(DbSetOrder(1))
				If( DbSeek(xFilial("SC9") + TRIM((cAls)->DK1_PEDIDO)))
		
					nQtdItem += SC9->(C9_QTDLIB)
					nPeso    += (nPeso * SC9->(C9_QTDLIB))
					nCapVol  += (OsPrCapArm(cCodigo,SC9->(C9_FILIAL)) * SC9->(C9_QTDLIB))
					nVlCarga += A410Arred((SC9->(C9_QTDLIB) * SC9->(C9_PRCVEN)), "DAK_VALOR")
					
				EndIf
				
				SC9->(dbCloseArea())
				
				aadd(aArrayMan,{acab[2][2],; //Local cCarga      := GetSx8Num("DAK","DAK_COD")
					 "999999",;
					 "999999",;
					 "999999",;
					 (cAls)->DK1_PEDIDO,;
					 cCliente,;
					 cLoja,;
				     cNome,;
				     cBairro,;
				     cMun,;
				     cEst,;
				     cFilOri,;
				     cFilCli,;
				     nPeso,;
				     nCapVol,;
				     Nil,;
				     Nil,;
				     Nil,;
				     Nil,;
				     Nil,;
				     Nil,;
				     Nil,;
				     Nil,;
				     Nil,;
				     nVlCarga,;
				     nQtdItem;
				     })
		        
				(cAls)->(dbSkip())
			EndDo
		     
			(cAls)->(dbCloseArea())
		     
			If (Len(aCab) > 0) .And. (Len(aArrayMan) > 0) 
				MSExecAuto( { |x, y, z| OMSA200(x, y, z) }, aCab, aArrayMan, 3 )
				//OMSA200(aCab, aArrayMan, 3)
			EndIf
			RecLock("DK0",.F.)
			DK0->DK0_MARK := ""
			MsUnLock()
			aSize(aCab,0)
			aSize(aArrayMan,0)
		
			While (GetSx8Len() > nSaveSx8 )
				ConfirmSx8()
			EndDo
		EndIf
        DK0->( dbCloseArea() )
	EndIf
	
	RESTAREA(aArea)
	
Return(Nil)

/*/{Protheus.doc} OMSXCPL7L
Esta rotina executa algumas validaçoes tais como OMSXDOCS que verifica se existe documento de saída
e se tudo tiver OK a função OMSXCPLENVIA é chamada para efetuar a liberação da viagem
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param cRegId, cViagId
@return return, return_description
@example
(examples)
@see (links_or_references)
/*/
Function OMSXCPL7L(RegID, ViagID)
	Local aArea    := GetArea()
	Local lRet     := .T. 
	
	Local cMarca
	Local lMarca := .F.
	
	Default RegID  := ""
	Default ViagID := ""
	
	If IsBlind()
		dbSelectArea("DK0")
		If OMSXCPLENVIA("DK0",4,.F.,.F.)
			Reclock("DK0",.F.)
			DK0->DK0_SITINT  := "2"
			MsUnLock("DK0")
	    Else 
			RecLock("DK0",.F.)
			DK0->DK0_SITINT := "3"
			MsUnLock()
		EndIf
		DK0->( dbCloseArea() )
	Else
	    cMarca := oBrowse:Mark()
	    lMarca := OMSSelec()
	
		If !(lMarca)
			MSGAlert(STR0011) // "Nenhum registro selecionado para a geração de carga!"
			Return .F.
		Else
			dbSelectArea("DK0")
		
			DK0->( dbGoTop())
		    
			while !(DK0->(Eof()))
				If ! Empty(DK0->DK0_MARK) .And. (DK0->DK0_SITINT != "2") .And. oBrowse:IsMark(cMarca)						
					If OMSXCPLENVIA("DK0",4,.F.,.F.)
						Reclock("DK0",.F.)
						DK0->DK0_SITINT  := "2"
						DK0->DK0_MARK    := ""
						MsUnLock("DK0")
					Else
						cViagens += RTRIM(DK0->DK0_VIAGID) + " " + Chr(13)
					EndIf
				Else
					If ! Empty(DK0->DK0_MARK) .And. oBrowse:IsMark(cMarca) 
						cViagens += RTRIM(DK0->DK0_VIAGID) + " " + Chr(13)
					EndIf		
				EndIf
				
				DK0->( dbSkip() )
			EndDo
			
			DK0->( dbCloseArea() )
			
			If ! Empty(cViagens)
				MSGAlert(cMSGLib + cViagens)
				cViagens := ""
			EndIf
			
		EndIf
	EndIf
	
	RESTAREA(aArea)
	
Return lRet

/*/{Protheus.doc} OMS200Ped
Faz a consulta e retorna o numero de pedido 
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param cRegId, cViagId
@return return, return_description
@example
(examples)
@see (links_or_references)
/*/
Function OMS200Ped(cRegId, cViagId)
	Local aArea    := GetArea()
	Local cQuery  := ""
	Local cAlsDK1 := ""
	Local cPedido := ""
     
	cQuery := " SELECT DK1_PEDIDO "
	cQuery += "   FROM " + RetSqlName( "DK1" )
	cQuery += "  WHERE DK1_FILIAL='" + xFilial( "DK1" ) + "'"
	cQuery += "    AND DK1_REGID = '" + cRegId + "'"
	cQuery += "    AND DK1_VIAGID = '" + cViagId + "'"
	cQuery += "    AND D_E_L_E_T_ = ' '"
     
	cAlsDK1 := GetNextAlias()

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAlsDK1, .F., .T.)
    
	cPedido := TRIM((cAlsDK1)->DK1_PEDIDO)
     
	(cAlsDK1)->(dbCloseArea())
    
	RESTAREA(aArea)
Return cPedido

/*/{Protheus.doc} OMSXMARK
Esta rotina permite marcar e desmarcar todos os registros não liberados na tela 
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param param
@return return, return_description
@example
(examples)
@see (links_or_references)
/*/
Function OMSXMARK()
	Local cMark := oBrowse:Mark()
	Local aAreaDK0 := GetArea()
    DK0->(DbSetOrder(1))
	DK0->(DbGoTop())
	While !DK0->(Eof())
		If DK0->(MSseek(xFilial("DK0") + DK0->DK0_REGID + DK0->DK0_VIAGID))
		     If (DK0->DK0_SITINT != "5") .And. (DK0->DK0_SITINT != "6") 
			     If (DK0->DK0_SITINT != "2") .Or. (DK0->DK0_CARGER != "1")
			         RecLock("DK0",.F.)
					 DK0->DK0_MARK := If(lMarcar,cMark,"")
					 MsUnlock()
				 EndIf
			 EndIf
		EndIf
		DK0->(dbSkip())
	EndDo
	DK0->(dbCloseArea())
	RestArea(aAreaDK0)
	lMarcar := !lMarcar
Return(Nil)

/*/{Protheus.doc} OMSXSELECT
Esta rotina permite marcar e desmarcar todos os registros não liberados na tela 
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param param
@return return, return_description
@example
(examples)
@see (links_or_references)
/*/
Function OMSXSELECT()
    Local aAreaAnt := GetArea()
    Local cMark := oBrowse:Mark()
    DK0->(DbSetOrder(1))
	If DK0->(MSseek(xFilial("DK0") + DK0->DK0_REGID + DK0->DK0_VIAGID))
	     If (DK0->DK0_SITINT != "5") .And. (DK0->DK0_SITINT != "6") 
		     If (DK0->DK0_SITINT != "2") .Or. (DK0->DK0_CARGER != "1")
		         RecLock("DK0",.F.)
				 DK0->DK0_MARK := If(lMarcar,cMark,"")
				 MsUnlock()
			 EndIf
		 EndIf
	EndIf
	RESTAREA(aAreaAnt)
	lMarcar := !lMarcar
Return(Nil)
/*/{Protheus.doc} OMSXDOCS
Esta função verifica se ja foi gerado documento para a viagem passando como paramento a viagem e o pedido
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param cViagID, cPedido
@return T - Existe Doc Saída ou F - Não Existe Doc Saída
@example
(examples)
@see (links_or_references)
/*/
Function OMSXDOCS(cViagID, cPedido)
	Local aArea  := GetArea()
	Local lRet   := .F.
	Local cQuery := "" 
	Local cAls   := ""
    
	cQuery := " SELECT DISTINCT DAI_NFISCA FROM " + RetSqlName("DAI")
	cQuery += " INNER JOIN " + RetSqlName("DK1")
	cQuery += " ON DAI_PEDIDO    =  DK1_PEDIDO " 
	cQuery += " WHERE DK1_FILIAL =  '" + xFilial("DK1") + "' "
	cQuery += " AND  DK1_VIAGID  =  '" + cViagID + "' "
	cQuery += " AND  DK1_PEDIDO  =  '" + cPedido + "' "
	cQuery += " AND  DAI_NFISCA  <> ' ' "
	cQuery := ChangeQuery( cQuery ) 

	cAls := GetNextAlias()

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAls, .F., .T.)
    
	If !(Empty( (cAls)->DAI_NFISCA ))
		lRet := .T.
	EndIf
    
	(cAls)->(dbCloseArea()) 
	RESTAREA(aArea)
Return lRet

/*/{Protheus.doc} OMSCARGER
Esta função verifica se ja foi gerada a carga
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param cViagID
@return T - Carga Gerada ou F - Carga não gerada
@example
(examples)
@see (links_or_references)
/*/
Function OMSCARGER(cViagID)
	Local aArea  := GetArea()
	Local lRet   := .F.
	Local cQuery := "" 
	Local cAls   := ""
    
	cQuery := " SELECT DISTINCT DK0_CARGER FROM " + RetSqlName("DK0")
	cQuery += " WHERE DK0_FILIAL =  '" + xFilial("DK0") + "' "
	cQuery += " AND  DK0_VIAGID  =  '" + cViagID + "' "
	cQuery += " AND  D_E_L_E_T_  = ' ' "
	cQuery := ChangeQuery( cQuery ) 

	cAls := GetNextAlias()

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAls, .F., .T.)
    
	If((cAls)->(DK0_CARGER) == "1")
		lRet := .T.
	EndIf
    
	(cAls)->(dbCloseArea()) 
	RESTAREA(aArea)
Return lRet
/*/{Protheus.doc} OMSVIATOD
Esta função exibe todos os registros na tela  
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param lRetorno
@return 
@example
(examples)
@see (links_or_references)
/*/
Function OMSVIATOD()
	oBrowse:SetFilterDefault( "DK0_CARGER=='1' .Or. DK0_CARGER=='2' .Or. DK0_CARGER=='3' " )
Return(Nil)

/*/{Protheus.doc} OMSSelec
Esta função verifica se pelo menos um registro esta selecionado  
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param lRetorno
@return T - Existe registro selecionado ou F - Nenhum registro selecionado
@example
(examples)
@see (links_or_references)
/*/
Function OMSSelec()
	Local aArea       := GetArea() 
	Local lRetorno    := .F.
	Local cMarca      := oBrowse:Mark()
   
	dbSelectArea("DK0")
	DK0->( dbGoTop() )

	While !(DK0->( EOF() ))
           
		If (oBrowse:IsMark(cMarca))
			lRetorno := .T.
		EndIf
		
		DK0->( dbSkip() ) 	
	EndDo
		
	DK0->(dbCloseArea())
	RESTAREA(aArea)
Return lRetorno
/*/{Protheus.doc} OMSAtualiza
Esta função atualiza os dados da grid
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param 
@return 
@example
(examples)
@see (links_or_references)
/*/
Function OMSAtualiza()
    oBrowse:Refresh(.T.)
    oBrowse:GoBottom(.T.)
Return(Nil)
/*/{Protheus.doc} OMS7Legend
Esta função tem como objetivo, construir a legenda para os campos carga e a viagem.
@author Mohamed S B Djalo
@since 02/01/2017
@version version
@param  cTipo
@return 
@example
(examples)
@see (links_or_references)
/*/
Static Function OMS7Legend(cTipo)

Local oLegend  :=  FWLegend():New()

	If cTipo == "CARGA"
	    oLegend:Add("","BR_VERMELHO",  STR0012 ) // "Carga Gerada"
	    oLegend:Add("","BR_AMARELO",   STR0013 ) // "Carga não gerada"
	ElseIf cTipo == "VIAGEM"
	    oLegend:Add("","BR_BRANCO",    STR0018 ) // "Recebida"
		oLegend:Add("","BR_CINZA",     STR0019 ) // "Aguardando liberação"
		oLegend:Add("","BR_VERDE",     STR0014 ) // "Viagem Liberada"
		oLegend:Add("","BR_VERMELHO",  STR0020 ) // "Falha liberação"
		oLegend:Add("","BR_MARROM",    STR0021 ) // "Reprogramada"
		oLegend:Add("","BR_PRETO",     STR0022 ) // "Cancelada"
		oLegend:Add("","BR_AMARELO",   STR0023 ) // "Rejeitada"
	EndIf
	
	oLegend:Activate()
	oLegend:View()
	oLegend:DeActivate()
	
Return

/*/{Protheus.doc} OMS7Status
Função retorna as cores conforme o status do registro para tanto para carga e tanto para a viagem
@author Mohamed S B Djalo
@since 02/01/2017
@version version
@param cStatus, cTipo
@return cStatus
@example
(examples)
@see (links_or_references)
/*/
Static Function OMS7Status(cStatus, cTipo)
	If cTipo == "CARGA"
		If (cStatus=="1")
			cStatus := 'BR_VERMELHO'
		ElseIf (cStatus=="2")
			cStatus := 'BR_AMARELO' 
		EndIf
	ElseIf cTipo == "VIAGEM" 
		If (cStatus=="0")
	       cStatus := 'BR_BRANCO'
	    ElseIf (cStatus=="1")
	       cStatus := 'BR_CINZA' 
	    ElseIf (cStatus=="2")
	       cStatus := 'BR_VERDE' 
	    ElseIf (cStatus=="3")
	       cStatus := 'BR_VERMELHO' 
	    ElseIf (cStatus=="4")
	       cStatus := 'BR_MARROM' 
	    ElseIf (cStatus=="5")
	       cStatus := 'BR_PRETO' 
	    ElseIf (cStatus=="6")
	       cStatus := 'BR_AMARELO' 
	    End
	EndIf  
	
Return cStatus	
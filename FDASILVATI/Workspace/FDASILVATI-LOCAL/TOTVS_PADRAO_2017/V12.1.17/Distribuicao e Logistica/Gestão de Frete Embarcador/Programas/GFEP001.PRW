#INCLUDE "PROTHEUS.CH" 

//-----------------------------------------------------
/*/	Altera Informações de frete do romaneio e nota fiscal do SIGAGFE
@author João Leonardo Schmidt
@version 12.1.20
@since 27/02/2018
/*/
//------------------------------------------------------
Function AtuInfoFrt(nRecSF2,aCampos)
	Local cF2_CDTPDC := ""
	Local cEmisDc 	 := ""
	Local aArray 	 := {}
	Local oModel 
	Local nI
	Local lNumProp	 := SuperGetMv("MV_EMITMP",.F.,'0') == "1" .And. SuperGetMv("MV_INTGFE2",.F.,"2") == "1"
	Local lIntGFE	 := SuperGetMv("MV_INTGFE",,.F.)
	Local lIntGFEDir := SuperGetMv("MV_INTGFE2",,"2")
	
	If lIntGFE == .F. .And. lIntGFEDir == "1"
		Return {.T.,""}
	EndIf
	
	If !Empty(aCampos[1][3]) .And. lNumProp 
		cTransp 	  := Posicione("GU3",13,xFilial("GU3")+aCampos[1][3],"GU3_CDEMIT")
		aCampos[1][3] := cTransp
	Else
		cTransp 	  := Posicione("SA4",1,xFilial("SA4")+aCampos[1][3],"A4_CGC")
		aCampos[1][3] := cTransp
	EndIf
	
	If Empty(cTransp)
		Return {.F.,"Transportador não está integrado com o Gestão de Frete Embarcador. Você deve realizar a integração antes de continuar a alteração."}
	EndIf
		  		
	GU8->(dbSetOrder(1))
	If !Empty(aCampos[2][4]) .And. !GU8->(dbSeek(xFilial("GU8")+aCampos[2][4]))
		Return {.F.,"Veículo não está integrado com o Gestão de Frete Embarcador. Você deve realizar a integração antes de continuar a alteração."}
	EndIf
			
	SF2->(dbGoTo(nRecSF2))
		
	Aadd(aArray, AllTrim(SF2->F2_DOC)     + Space( TamSx3("GW1_CDTPDC")[1] -(Len( AllTrim(SF2->F2_DOC))) ) )
	Aadd(aArray, AllTrim(SF2->F2_SERIE)   + Space( TamSx3("GW1_SERDC")[1]  -(Len( AllTrim(SF2->F2_SERIE))) ) )
	Aadd(aArray, AllTrim(SF2->F2_CLIENTE) + Space( TamSx3("F2_CLIENTE")[1] -(Len( AllTrim(SF2->F2_CLIENTE))) ) )
	Aadd(aArray, AllTrim(SF2->F2_LOJA)    + Space( TamSx3("F2_LOJA")[1]    -(Len( AllTrim(SF2->F2_LOJA))) ) )
	Aadd(aArray, AllTrim(SF2->F2_TIPO)    + Space( TamSx3("F2_TIPO")[1]    -(Len( AllTrim(SF2->F2_TIPO))) ) )
	
	cF2_CDTPDC := Posicione("SX5",1,xFilial("SX5")+"MQ"+AllTrim(aArray[5])+"S","X5_DESCRI")
	
	If Empty(cF2_CDTPDC)
		cF2_CDTPDC := Posicione("SX5",1,xFilial("SX5")+"MQ"+AllTrim(aArray[5]),"X5_DESCRI")
	EndIf
	
	cF2_CDTPDC 	:= AllTrim(cF2_CDTPDC) + Space( TamSx3("GW1_CDTPDC")[1] -(Len( AllTrim(cF2_CDTPDC))) )
	cEmisDc 	:= OMSM011COD(,,,.T.,xFilial("SF2"))
	
	GW1->( dbSetOrder(1) )
	GW1->( dbSeek( xFilial("GW1") + cF2_CDTPDC + cEmisDc + aArray[2] + aArray[1] ) )
	If !GW1->( Eof() ) .And. GW1->GW1_FILIAL 		  == xFilial("GW1");
					   .And. AllTrim(GW1->GW1_CDTPDC) == AllTrim(cF2_CDTPDC);
					   .And. AllTrim(GW1->GW1_EMISDC) == AllTrim(cEmisDc);
					   .And. AllTrim(GW1->GW1_SERDC)  == AllTrim(aArray[2]);
					   .And. AllTrim(GW1->GW1_NRDC)   == AllTrim(aArray[1])
		
		If !Empty(GW1->GW1_NRROM)
			GWN->(dbSetOrder(1))
			If GWN->(dbSeek(GW1->GW1_FILIAL + GW1->GW1_NRROM))
				oModel := FWLoadModel("GFEA050")
				oModel:SetOperation( 4 )
				If oModel:Activate()			
					For nI := 1 To Len(aCampos)
						If aCampos[nI][1] == 1
							oModel:LoadValue('GFEA050_GWN', aCampos[nI][2], aCampos[nI][3] )
						Else
							If oModel:SetValue('GFEA050_GWN', aCampos[nI][2], aCampos[nI][3] ) == .F.
								Return {.F.,oModel:GetErrorMessage()[6]}
							EndIf							
						EndIf
					Next nI
			
					If oModel:VldData() .And. oModel:GetModel("GFEA050_GWN"):VldData()
						oModel:CommitData()
					Else
						Return {.F.,oModel:GetErrorMessage()[6]}
					EndIf
			
					oModel:Deactivate()
				Else
					Return {.F.,oModel:GetErrorMessage()[6]}
				EndIf		
			EndIf			
		Else
			GWU->(dbSetOrder(1))
			If GWU->(dbSeek(GW1->GW1_FILIAL + GW1->GW1_CDTPDC + GW1->GW1_EMISDC + GW1->GW1_SERDC + GW1->GW1_NRDC + "01" ))
		  		RecLock("GWU",.F.)
		  			GWU->GWU_CDTRP 	:= aCampos[1][3]
		  			GWU->GWU_CDTPVC := aCampos[2][3]
		 		GWU->(MsUnlock())		
			EndIf
		EndIf
	EndIf
	
Return {.T.,""}
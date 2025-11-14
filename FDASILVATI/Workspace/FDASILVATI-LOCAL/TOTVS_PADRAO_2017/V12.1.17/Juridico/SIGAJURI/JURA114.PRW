#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "PARMTYPE.CH"  
#INCLUDE "JURA114.CH"  

//-------------------------------------------------------------------
/*/{Protheus.doc} JA063GETCP
Função utilizada para retornar o valor encontrado no Array

@author Felipe Bonvicini Conti
@since 02/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA114GETCP(aDados, cCampo)
Local nQtd := LEN(aDados)
Local xValor
Local nI     
               
Static c114LastCpo                
               
	c114LastCpo := cCampo

	For nI := 1 to nQtd
		
		If aDados[nI][1] == cCampo
			
			Do Case
				Case aDados[nI][2] == NIL
					xValor := CriaVar(aDados[nI][1], .F.)
					
				Case ValType(aDados[nI][2]) == "C"
					xValor := AllTrim(aDados[nI][2])
					
				OtherWise
					xValor := aDados[nI][2]
					
			EndCase
			Exit
			
		EndIf
		
	Next
	
Return xValor      

//-------------------------------------------------------------------
/*/{Protheus.doc} JA114GetCustom(aDados)
Função utilizada para retornar array com campos customizados
@author Clovis Eduardo Teixeira
@since 02/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA114GetCustom(aDados)
Local aRet := {}
Local nI

	For nI := 1 to Len(aDados)  
	
	  if "custom" $ aDados[nI][1]
	  	aAdd(aRet, {aDados[nI][1], aDados[nI][2]} )
	  Endif
	
	Next    
	
Return aRet	
  
//-------------------------------------------------------------------
/*/{Protheus.doc} JA114IADES(aDados)
Rotina de atualizacao do cadastro de Despesa
@author Clóvis Eduardo Teixeira
@since 20/07/2012
@version P10
/*/
//-------------------------------------------------------------------
Function JA114Desp(aDados)
Local oModel     
Local cMovimento   := JA114GETCP(aDados,"movimentacao") 
Local idEnvio      := JA114GETCP(aDados,"id_envio")
Local cIdRotina    := "2"   
Local aRet         := {}   
Local aCustom      := {}
Local cCampoFormat := ""
Local lRet         := .T.  
Local lMesage      := .F.
Local cCod         := ""
Local nOper
Local aArea
Local aAreaNT3 
Local nI  

  Do Case
  	Case cMovimento == "1"
      nOper := 3
    Case cMovimento == "2"
      nOper := 4
    Case cMovimento == "3"
      nOper := 5
    Otherwise
      lRet := .F.
      aRet := {.F., "", c114LastCpo + STR0001, cIdRotina, cCod, idEnvio, cMovimento} //" - Tipo de Movimentacao invalido."     
  EndCase

  if lRet
  
	  aArea    := GetArea()      
	  aAreaNT3 := NT3->(GetArea())
	
		oModel := FWLoadModel("JURA099")
		oModel:SetOperation( nOper )   
		
		if (nOper == 3) .Or. (nOper == 4)
	
			if nOper == 4  
				NT3->(dbSetOrder(2))
				if !NT3->(dbSeek(xFilial('NT3') + JA114GETCP(aDados,"id_protheus")))
				  lRet := .F. 
				  aRet := {.F., JA114GETCP(aDados,"id_protheus"), c114LastCpo + STR0002,  cIdRotina, cCod, idEnvio, cMovimento} //Registro nao localizado
				  lMesage := .T.
				Endif  
			Endif 
						
			oModel:Activate()
		
			if nOper == 3
			  NSZ->(dbSetOrder(1))
			  
				if !NSZ->(dbSeek(xFilial('NSZ') + JA114GETCP(aDados,"codigo_processo_protheus")))
				  lRet := .F. 
				  aRet := {.F., JA114GETCP(aDados,"codigo_processo_protheus"), c114LastCpo + STR0005,  cIdRotina, cCod, idEnvio, cMovimento} //Registro nao localizado			  
				  lMesage := .T.				  
			  Else 
				  lRet := oModel:SetValue("NT3MASTER", "NT3_COD", GetSxEnum("NT3","NT3_COD")) 
				  IIF( lRet, lRet := oModel:SetValue("NT3MASTER","NT3_CAJURI", JA114GETCP(aDados,"codigo_processo_protheus")), )
				  IIF( lRet, cCod := FwFldGet("NT3_COD"), )
				Endif 
			Endif   
		
			IIF( lRet, lRet := oModel:SetValue("NT3MASTER","NT3_CTPDES", JA114GETCP(aDados,"tipo_despesa")), )
			IIF( lRet, lRet := oModel:SetValue("NT3MASTER","NT3_DATA",   StoD(JA114GETCP(aDados,"data_despesa"))), )
			IIF( lRet, lRet := oModel:SetValue("NT3MASTER","NT3_CMOEDA", JA114GETCP(aDados,"codigo_moeda")), )
			IIF( lRet, lRet := oModel:SetValue("NT3MASTER","NT3_VALOR",  Val(Replace(JA114GETCP(aDados,"valor"),",","."))), )	
			IIF( lRet, lRet := oModel:SetValue("NT3MASTER","NT3_DESC",   Decode64(JA114GETCP(aDados,"observacao"))), )	
			IIF( lRet, lRet := oModel:SetValue("NT3MASTER","NT3_CNATUT", JA114GETCP(aDados,"natureza")), )
			IIF( lRet, lRet := oModel:SetValue("NT3MASTER","NT3_CTIPOT", JA114GETCP(aDados,"tipo_natureza")), )
			IIF( lRet, lRet := oModel:SetValue("NT3MASTER","NT3_CFORNT", JA114GETCP(aDados,"codigo_fornecedor")), )
			IIF( lRet, lRet := oModel:SetValue("NT3MASTER","NT3_LFORNT", JA114GETCP(aDados,"loja_fornecedor")), )
			IIF( lRet, lRet := oModel:SetValue("NT3MASTER","NT3_CONDPG", JA114GETCP(aDados,"cond_pagamento")), )		
			IIF( lRet, lRet := oModel:SetValue("NT3MASTER","NT3_PRODUT", JA114GETCP(aDados,"codigo_produto")), ) 
			
			If lRet			
				aCustom := JA114GetCustom(aDados) 
				
				IF Len(aCustom) > 0
					For nI := 1 To Len( aCustom ) 
						cCampoFormat := Upper(AllTrim(StrTran(aCustom[nI][1],"custom_","")))
					  If !Empty(aCustom[nI][2]) .And. JurExistSX3(cCampoFormat)
			  			IIF( lRet, lRet := oModel:SetValue("NT3MASTER", cCampoFormat, aCustom[nI][2]), )
			  		Else
			  		  lRet    := .F.
			  		  aRet    := {.F., cCod, c114LastCpo + STR0003, cIdRotina, cCod, idEnvio, cMovimento} //" - Campo customizado
			  		  lMesage := .T.	
			  		Endif	
					Next nI
				Endif
			Endif	
	
			If lRet .And. oModel:VldData() .And. oModel:CommitData()
				aRet := {.T., cCod, "",  cIdRotina, cCod, idEnvio, cMovimento}
			Else 
			  if !lMesage
					aRet := {.F., cCod, c114LastCpo + STR0004 + JA114GetErr(oModel, cCod),  cIdRotina, cCod, idEnvio, cMovimento}
				Endif	
			Endif
			
			oModel:DeActivate()
		
		Endif
		
		if nOper == 5
			aRet := JA114Del(oModel, JA114GETCP(aDados,"id_protheus"), "NT3", 2, cIdRotina, cCod, idEnvio, cMovimento)
		Endif
			 
  Endif   
   
	RestArea( aAreaNT3 )	
	RestArea( aArea )

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA114Garan(aDados)
Rotina de atualizacao do cadastro de Garantia
@author Clóvis Eduardo Teixeira
@since 20/07/2012
@version P10
/*/
//-------------------------------------------------------------------
Function JA114Garan(aDados)   
Local oModel
Local cMovimento   := JA114GETCP(aDados,"movimentacao")   
Local idEnvio      := JA114GETCP(aDados,"id_envio")
Local cIdRotina    := "3"
Local aRet         := {}   
Local lRet         := .T.  
Local lMesage      := .F.
Local cCod         := "" 
Local aCustom      := {}
Local cCampoFormat := ""
Local nOper
Local aArea
Local aAreaNT2           
Local nI

  Do Case
  	Case cMovimento == "1"
      nOper := 3
    Case cMovimento == "2"
      nOper := 4
    Case cMovimento == "3"
      nOper := 5
    Otherwise
      lRet := .F.
      aRet := {.F., "", c114LastCpo + STR0001,  cIdRotina, cCod, idEnvio, cMovimento} //" - Tipo de Movimentacao invalido."   
  EndCase 

  if lRet
  
	  aArea    := GetArea()      
	  aAreaNT2 := NT2->(GetArea())
	
		oModel := FWLoadModel("JURA098")
		oModel:SetOperation( nOper )   
		
		if (nOper == 3) .Or. (nOper == 4)
	
			if nOper == 4  
				NT2->(dbSetOrder(2))
				if !NT2->(dbSeek(xFilial('NT2') + JA114GETCP(aDados,"id_protheus")))
				  lRet := .F. 
				  aRet := {.F., JA114GETCP(aDados,"id_protheus"), c114LastCpo + STR0002,  cIdRotina, cCod, idEnvio, cMovimento} //Registro nao localizado
				  lMesage := .T.
				Endif  
			Endif 
			
			oModel:Activate()
		
			if nOper == 3   
			        
			  NSZ->(dbSetOrder(1))
			  
				if !NSZ->(dbSeek(xFilial('NSZ') + JA114GETCP(aDados,"codigo_processo_protheus")))
				  lRet := .F. 
				  aRet := {.F., JA114GETCP(aDados,"codigo_processo_protheus"), c114LastCpo + STR0005,  cIdRotina, cCod, idEnvio, cMovimento} //Registro nao localizado			  
				  lMesage := .T.				  
			  Else 
				  lRet := oModel:SetValue("NT2MASTER", "NT2_COD", GetSxEnum("NT2","NT2_COD")) 
				  IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_CAJURI", JA114GETCP(aDados,"codigo_processo_protheus")), )
				  IIF( lRet, cCod := FwFldGet("NT2_COD"),)
				Endif 
			Endif   			
						
			IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_CTPGAR", JA114GETCP(aDados,"tipo_garantia")),)
			IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_CCOMON", JA114GETCP(aDados,"cod_forma_correcao")),)
			IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_MOVFIN", JA114GETCP(aDados,"movimento_financeiro")),)			
			IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_DATA",   StoD(JA114GETCP(aDados,"data_garantia"))),) 
			IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_CMOEDA", JA114GETCP(aDados,"codigo_moeda")),)			
			IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_DTJURO",  StoD(JA114GETCP(aDados,"data_juros"))),) 
      IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_PERMUL",  JA114GETCP(aDados,"percentual_multa")),)
			IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_VALOR",  Val(Replace(JA114GETCP(aDados,"valor"),",","."))),)						
			IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_DTMULT", StoD(JA114GETCP(aDados,"data_multa"))),)
			IIF( lRet, lRet := oModel:LoadValue("NT2MASTER","NT2_PRAZO",  JA114GETCP(aDados,"prazo")),)
			
			if !Empty(JA114GETCP(aDados,"vencimento")) .And. JA114GETCP(aDados,"prazo") == "1"	
				IIF( lRet, lRet := oModel:LoadValue("NT2MASTER","NT2_DTVENC", JA114GETCP(aDados,"vencimento")),)
			Endif
				
			IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_CENVOL", JA114GETCP(aDados,"cod_envolvido")),) 
			
			if !Empty(JA114GETCP(aDados,"cod_garantia"))			
				IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_CGARAN", JA114GETCP(aDados,"cod_garantia")),) 
			Endif 
			
			if FwFldGet("NT2_MOVFIN") == '2' .And. !Empty(Val(Replace(JA114GETCP(aDados,"CPMF"),",",".")))			
				IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_CPMF",   Val(Replace(JA114GETCP(aDados,"cpmf"),",","."))),)
			Endif	
			
			if FwFldGet("NT2_MOVFIN") == '2' .And. !Empty(Val(Replace(JA114GETCP(aDados,"Juros"),",",".")))
				IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_JUROS",  Val(Replace(JA114GETCP(aDados,"juros"),",","."))),) 
			Endif
			
			if FwFldGet("NT2_MOVFIN") == '2' .And. !Empty(Val(Replace(JA114GETCP(aDados,"IR"),",",".")))				
				IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_IR",     Val(Replace(JA114GETCP(aDados,"ir"),",","."))),)
			Endif
			
			if FwFldGet("NT2_MOVFIN") == '2' .And. !Empty(Val(Replace(JA114GETCP(aDados,"Tarifa_Bancaria"),",",".")))								
				IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_TEFBAN", Val(Replace(JA114GETCP(aDados,"tarifa_bancaria"),",","."))),)
			Endif
				
      IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_CNATUT", JA114GETCP(aDados,"natureza")),)
      IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_CTIPOT", JA114GETCP(aDados,"tipo_natureza")),)
      IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_CFORNT", JA114GETCP(aDados,"codigo_fornecedor")),)
      IIF( lRet, lRet := oModel:SetValue("NT2MASTER","NT2_LFORNT", JA114GETCP(aDados,"loja_fornecedor")),) 
      
      IF lRet      
				aCustom := JA114GetCustom(aDados) 
				
				IF Len(aCustom) > 0
					For nI := 1 To Len( aCustom ) 
						cCampoFormat := Upper(AllTrim(StrTran(aCustom[nI][1],"custom_","")))
					  If !Empty(aCustom[nI][2]) .And. JurExistSX3(cCampoFormat)
			  			IIF( lRet, lRet := oModel:SetValue("NT2MASTER", cCampoFormat, aCustom[nI][2]), )
			  		Else
			  		  lRet    := .F.
			  		  aRet    := {.F., cCod, c114LastCpo + STR0003, cIdRotina, cCod, idEnvio, cMovimento} //"Campo customizado nao foi localizado
			  		  lMesage := .T.	
			  		Endif	
					Next nI
				Endif
			Endif	      
			
			If lRet .And. oModel:VldData() .And. oModel:CommitData()
				aRet := {.T., cCod, "",  cIdRotina, cCod, idEnvio, cMovimento}
			Else 
			  if !lMesage
					aRet := {.F., cCod, c114LastCpo + STR0004 + JA114GetErr(oModel, cCod),  cIdRotina, cCod, idEnvio, cMovimento}
				Endif	
			Endif
			
			oModel:DeActivate() 
		
		Endif
		
		if nOper == 5
      aRet := JA114Del(oModel, JA114GETCP(aDados,"id_protheus"), "NT2", 2, cIdRotina, cCod, idEnvio, cMovimento)
	  Endif	
		 
  Endif
	
	RestArea( aAreaNT2 )	
	RestArea( aArea )

Return aRet    

//-------------------------------------------------------------------
/*/{Protheus.doc} JA114Andam(aDados)
Rotina de atualizacao do cadastro de Andamentos
@author Clóvis Eduardo Teixeira
@since 20/07/2012
@version P10
/*/
//-------------------------------------------------------------------
Function JA114Andam(aDados)
Local oModel
Local cMovimento   := JA114GETCP(aDados,"movimentacao")
Local idEnvio      := JA114GETCP(aDados,"id_envio")  
Local cIdRotina    := "4"
Local aRet         := {}   
Local lRet         := .T.  
Local lMesage      := .F.
Local cCod         := "" 
Local aCustom      := {}
Local cCampoFormat := ""
Local nOper
Local aArea
Local aAreaNT4 
Local nI

  Do Case
  	Case cMovimento == "1"
      nOper := 3
    Case cMovimento == "2"
      nOper := 4
    Case cMovimento == "3"
      nOper := 5
    Otherwise
      lRet := .F.
      aRet := {.F., "", c114LastCpo + STR0001, cIdRotina, cCod, idEnvio, cMovimento} //" - Tipo de Movimentacao invalido." 
  EndCase

  if lRet
  
	  aArea    := GetArea()      
	  aAreaNT4 := NT4->(GetArea())
	
		oModel := FWLoadModel("JURA100")
		oModel:SetOperation( nOper )   
		
		if (nOper == 3) .Or. (nOper == 4)
	
			if nOper == 4  
				NT4->(dbSetOrder(1))
				if !NT4->(dbSeek(xFilial('NT4') + JA114GETCP(aDados,"id_protheus")))
				  lRet := .F. 
				  aRet := {.F., JA114GETCP(aDados,"id_protheus"), c114LastCpo + STR0002, cIdRotina, cCod, idEnvio, cMovimento} //Registro nao localizado  
				  lMesage := .T.
				Endif  
			Endif 
			
			oModel:Activate()

			if nOper == 3   
			        
			  NSZ->(dbSetOrder(1))
			  
				if !NSZ->(dbSeek(xFilial('NSZ') + JA114GETCP(aDados,"codigo_processo_protheus")))
				  lRet := .F. 
				  aRet := {.F., JA114GETCP(aDados,"codigo_processo_protheus"), c114LastCpo + STR0005,  cIdRotina, cCod, idEnvio, cMovimento} //Registro nao localizado			  
				  lMesage := .T.				  
			  Else 
			  	lRet := oModel:SetValue("NT4MASTER", "NT4_COD", GetSxEnum("NT4","NT4_COD")) 
			  	IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_CAJURI", JA114GETCP(aDados,"codigo_processo_protheus")), )
			  	IIF( lRet, cCod := FwFldGet("NT4_COD"),) 
			  Endif	
			Endif  
			
			IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_DTANDA", sTod(JA114GETCP(aDados,"data_andamento"))),)
			IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_DESC",   Decode64(JA114GETCP(aDados,"descricao"))),)
			IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_PCLIEN", JA114GETCP(aDados,"para_cliente")),)			
			IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_CFASE",  JA114GETCP(aDados,"cod_fase")),) 
			IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_CATO",   JA114GETCP(aDados,"cod_ato")),)			
			IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_CPERIT", JA114GETCP(aDados,"cod_perito")),) 
      IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_CASSIS", JA114GETCP(aDados,"cod_assistente")),)
      
      if lRet .And. JURA100JZ().AND.JA100WHJZ('NT4_CJZREL')    
				IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_CJZREL", JA114GETCP(aDados,"cod_juiz_relator")),)						
			Endif
			
			if lRet .And. JURA100JZ().AND.JA100WHJZ('NT4_CJZREV')                     	
				IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_CJZREV", JA114GETCP(aDados,"cod_juiz_revisor")),)
			endif
			
			if lRet .And. JURA100JZ().AND.JA100WHJZ('NT4_CJZVOG')
				IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_CJZVOG", JA114GETCP(aDados,"cod_juiz_vogal")),)
			Endif
			
			If lRet .And. !Empty(JA114GETCP(aDados,"codigo_follow_up"))	
				IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_CFWLP",  JA114GETCP(aDados,"codigo_follow_up")),)
			Endif	 
			
			IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_DTINCL", Date()),)			
			IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_USUINC", "Administrador  "),)						
			IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_DTALTE", Date()),)			
			IIF( lRet, lRet := oModel:SetValue("NT4MASTER","NT4_USUALT", "Administrador  "),)	   
			
			if lRet				
				aCustom := JA114GetCustom(aDados) 
				
				IF Len(aCustom) > 0
					For nI := 1 To Len( aCustom ) 
						cCampoFormat := Upper(AllTrim(StrTran(aCustom[nI][1],"custom_","")))
					  If !Empty(aCustom[nI][2]) .And. JurExistSX3(cCampoFormat)
			  			IIF( lRet, lRet := oModel:SetValue("NT4MASTER", cCampoFormat, aCustom[nI][2]), )
			  		Else
			  		  lRet    := .F.
			  			aRet    := {.F., cCod, c114LastCpo + STR0003, cIdRotina, cCod, idEnvio, cMovimento} //"Campo customizado nao foi localizado
			  		  lMesage := .T.	
			  		Endif	
					Next nI
				Endif
			Endif	      
						
			If lRet .And. oModel:VldData() .And. oModel:CommitData()
				aRet := {.T., cCod, "", cIdRotina, cCod, idEnvio, cMovimento}
			Else 
			  if !lMesage
					aRet := {.F., cCod, c114LastCpo + STR0004 + JA114GetErr(oModel, cCod),  cIdRotina, cCod, idEnvio, cMovimento}
				Endif	
			Endif
			
			oModel:DeActivate()  
		
		Endif
		
		if nOper == 5
      aRet := JA114Del(oModel, JA114GETCP(aDados,"id_protheus"), "NT4", 2, cIdRotina, cCod, idEnvio, cMovimento)
	  Endif	
		 
  Endif
	
	RestArea( aAreaNT4 )	
	RestArea( aArea )

Return aRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA114IAPro(aDados)
Rotina de atualizacao do cadastro de Garantia
@author Clóvis Eduardo Teixeira
@since 20/07/2012
@version P10
/*/
//-------------------------------------------------------------------
Function JA114Proc(aDados)
Local oModel  
Local oModelNUQ
Local oModelNT9
Local cMovimento   := JA114GETCP(aDados,"movimentacao")  
Local idEnvio      := JA114GETCP(aDados,"id_envio")  
Local cIdRotina    := "1"
Local aRet         := {}
Local aInst        := {}
Local aEnvol       := {}  
Local aCustom      := {}
Local cCampoFormat := ""
Local lRet         := .T.
Local lMesage      := .F.
Local cCod         := ""
Local nOper
Local aArea
Local aAreaNSZ
Local nI   
Local nJ  
Local nY

  Do Case
  	Case cMovimento == "1"
      nOper := 3
    Case cMovimento == "2"
      nOper := 4
    Case cMovimento == "3"
      nOper := 5
    Otherwise
      lRet := .F.
      aRet := {.F., , c114LastCpo + STR0001,  cIdRotina, cCod, idEnvio, cMovimento} //" - Tipo de Movimentacao invalido."
  EndCase
  
  if lRet

	  aArea      := GetArea()
	  aAreaNSZ   := NSZ->(GetArea())
	  
	  SetTipoAs(JA114GETCP(aDados,"cod_tipo_assunto_juridico"))
	
		oModel     := FWLoadModel("JURA095")
		oModelNUQ  := oModel:GetModel('NUQDETAIL')
		oModelNT9  := oModel:GetModel('NT9DETAIL')
		oModel:SetOperation( nOper )
		
		if (nOper == 3) .Or. (nOper == 4)
			if nOper == 4
				NSZ->(dbSetOrder(1))
				if !NSZ->(dbSeek(xFilial('NSZ') + JA114GETCP(aDados,"id_protheus")))
				  lRet := .F.
				  aRet := {.F., JA114GETCP(aDados,"id_protheus"), c114LastCpo + STR0002, cIdRotina, cCod, idEnvio, cMovimento} //Registro nao localizado
				  lMesage := .T.
				Endif
			Endif
			
			oModel:Activate()
		
			if nOper == 3
			  lRet := oModel:SetValue("NSZMASTER", "NSZ_COD", GetSxEnum("NSZ","NSZ_COD"))
			  IIF (lRet, cCod := FwFldGet("NSZ_COD"),)
			Endif
			                            
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_CCLIEN",  JA114GETCP(aDados,"cod_cliente_protheus")),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_LCLIEN",  JA114GETCP(aDados,"cod_loja_protheus")),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_NUMCAS",  JA114GETCP(aDados,"numero_caso")),)
			IIF( lRet, lRet := oModel:LoadValue("NSZMASTER","NSZ_TIPOAS", JA114GETCP(aDados,"cod_tipo_assunto_juridico")),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_DTINCL",  Date()),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_USUINC",  "Administrador  "),) 
			
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_CGRCLI", JA114GETCP(aDados,"cod_grupo_protheus")),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_CESCRI", JA114GETCP(aDados,"cod_escritorio_protheus")),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_CAREAJ", JA114GETCP(aDados,"cod_area_protheus")),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_CSUBAR", JA114GETCP(aDados,"cod_subarea_protheus")),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_SIGLA1", JA114GETCP(aDados,"sigla_socio")),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_SIGLA2", JA114GETCP(aDados,"sigla_advogado")),)
      IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_SIGLA3", JA114GETCP(aDados,"sigla_estagiario")),)
      
      if !Empty(JA114GETCP(aDados,"cod_processo_origem"))
				IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_CPRORI", JA114GETCP(aDados,"cod_processo_origem")),)
			Endif
				
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_DTENTR", Date()),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_CRITO",  JA114GETCP(aDados,"cod_rito_protheus")),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_COBJET", JA114GETCP(aDados,"cod_objeto_protheus")),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_DETALH", Decode64(JA114GETCP(aDados,"detalhamento_objeto"))),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_DTCONS", sTod(JA114GETCP(aDados,"data_constituicao"))),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_JUSTIF", Decode64(JA114GETCP(aDados,"justificativa_vlr_envolvido"))),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_CPROGN", JA114GETCP(aDados,"cod_prognostico_protheus")),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_DTCAUS", sTod(JA114GETCP(aDados,"data_valor_causa"))),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_CMOCAU", JA114GETCP(aDados,"cod_moeda_causa")),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_VLCAUS", Val(Replace(JA114GETCP(aDados,"valor_causa"),",","."))),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_DTENVO", sTod(JA114GETCP(aDados,"data_valor_envolvido"))),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_CMOENV", JA114GETCP(aDados,"cod_moeda_envolvido")),)
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_VLENVO", Val(Replace(JA114GETCP(aDados,"valor_envolvido"),",","."))),)
			
			If !Empty(JA114GETCP(aDados,"inestimavel"))  			
				IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_VLINES", JA114GETCP(aDados,"inestimavel")),)
			Endif
				                                           
			If JA114GETCP(aDados,"inestimavel") == "2"				
		 		IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_CFCORR", JA114GETCP(aDados,"forma_correcao")),)
				IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_DTPROV", sTod(JA114GETCP(aDados,"data_valor_provisao"))),)
				IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_VLPROV", Val(Replace(JA114GETCP(aDados,"valor_provisao"),",","."))),)
			Endif	
			                                                                                                          			
			IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_SITUAC", JA114GETCP(aDados,"cod_situacao_processo")),)
			
			If JA114GETCP(aDados,"cod_situacao_processo") = "2"
				IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_DTENCE", sTod(JA114GETCP(aDados,"data_encerramento"))),)
				IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_CMOFIN", JA114GETCP(aDados,"cod_moeda_encerramento")),)
				IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_VLFINA", Val(Replace(JA114GETCP(aDados,"valor_encerramento"),",","."))),)
				IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_CMOENC", JA114GETCP(aDados,"cod_motivo_encerramento")),)
				IIF( lRet, lRet := oModel:SetValue("NSZMASTER","NSZ_DETENC", Decode64(JA114GETCP(aDados,"detalhamento_encerramento"))),)  
			Endif	  
			
			If lRet 
				aCustom := JA114GetCustom(aDados) 
				
				IF Len(aCustom) > 0
					For nJ := 1 To Len( aCustom ) 
						cCampoFormat := Upper(AllTrim(StrTran(aCustom[nJ][1],"custom_","")))
					  If !Empty(aCustom[nJ][2]) .And. JurExistSX3(cCampoFormat) .And. SubStr(cCampoFormat,1,3) == "NSZ"
			  			IIF( lRet, lRet := oModel:SetValue("NSZMASTER", cCampoFormat, aCustom[nJ][2]), )
			  		Elseif PrefixoCpo(cCampoFormat) == "NSZ"
			  		  lRet    := .F.
			  		  aRet    := {.F., cCod, c114LastCpo + STR0003, cIdRotina, cCod, idEnvio, cMovimento} //"Campo customizado nao foi localizado
			  		  lMesage := .T.	
			  		Endif	
					Next nJ
				Endif   			
			Endif	          
			
			If lRet
				aInst := JA114GETCP(aDados,"instancia")
				If !Empty(aInst)
								             														
					For nI := 1 To Len(aInst)    
					
						if (nI > 1) .And. (nI > oModelNUQ:GetQtdLine())
					    oModelNUQ:AddLine()                        
					  Else
					    oModelNUQ:GoLine(nI)  
					  Endif         										
										  
					  IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_COD", GetSxEnum("NUQ","NUQ_COD")),)                              
						IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_INSATU", JA114GETCP(aInst[nI],"instancia_atual")),)
						IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_INSTAN", JA114GETCP(aInst[nI],"nivel_instancia")),)
						IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_NUMPRO", Decode64(JA114GETCP(aInst[nI],"numero_processo"))),)
						IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_CNATUR", JA114GETCP(aInst[nI],"codigo_natureza_protheus")),)
						IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_CTIPAC", JA114GETCP(aInst[nI],"codigo_acao_protheus")),)
						IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_CCOMAR", JA114GETCP(aInst[nI],"codigo_comarca_protheus")),)
						IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_CLOC2N", JA114GETCP(aInst[nI],"codigo_foro_protheus")),)
						IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_CLOC3N", JA114GETCP(aInst[nI],"codigo_vara_protheus")),)
						IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_CCORRE", JA114GETCP(aInst[nI],"codigo_correspondente")),)
						IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_LCORRE", JA114GETCP(aInst[nI],"loja_correspondente")),)
						IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_CADVOG", JA114GETCP(aInst[nI],"codigo_advogado")),)
						
						If !Empty(JA114GETCP(aInst[nI],"codigo_decisao"))						
							IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_CDECIS", JA114GETCP(aInst[nI],"codigo_decisao")),)
						Endif
							                                                                                                           
						If !Empty(JA114GETCP(aInst[nI],"data_decisao")) 	
							IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_DTDECI", sTod(JA114GETCP(aInst[nI],"data_decisao"))),)   
						Endif	
						 
						If !Empty(JA114GETCP(aInst[nI],"observacao"))						
							IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_OBSERV", Decode64(JA114GETCP(aInst[nI],"observacao"))),)
						Endif	
												
						IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_EXECUC", JA114GETCP(aInst[nI],"execucao")),)						
						IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_DTDECI", sTod(JA114GETCP(aInst[nI],"data_execucao"))),) 
						IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", "NUQ_DTDECI", sTod(JA114GETCP(aInst[nI],"data_distribuicao"))),) 
						
						if lRet
							aCustom := JA114GetCustom(aInst[nI]) 
						
							IF Len(aCustom) > 0
								For nJ := 1 To Len( aCustom ) 
									cCampoFormat := Upper(AllTrim(StrTran(aCustom[nJ][1],"custom_","")))
								  If !Empty(aCustom[nJ][2]) .And. JurExistSX3(cCampoFormat) .And. SubStr(cCampoFormat,1,3) == "NUQ"
						  			IIF( lRet, lRet := oModel:SetValue("NUQDETAIL", cCampoFormat, aCustom[nJ][2]), )
						  		Elseif PrefixoCpo(cCampoFormat) == "NUQ"
						  		  lRet    := .F. 
						  		  aRet    := {.F., cCod, c114LastCpo + STR0003, cIdRotina, cCod, idEnvio, cMovimento} //"Campo customizado nao foi localizado
						  		  lMesage := .T.	
						  		Endif	
								Next nJ
							Endif
						Endif	
					Next
					
					//Verificação caso  numero de linhas contidas no grid seja inferior ao numero enviado no XML
					//efetuando a deleção dos registros restantes
					If oModelNUQ:GetQtdLine() > Len(aInst)
						nY := 0			
				    For nY := Len(aInst) + 1 To oModelNUQ:GetQtdLine()
							oModelNUQ:GoLine(nY)
							If !oModelNUQ:IsDeleted()
								oModelNUQ:DeleteLine()
							EndIf				      				    
				    Next				
					Endif	
										
				EndIf
			Endif	
			
			If lRet
				aEnvol := JA114GETCP(aDados,"envolvido")
				If !Empty(aEnvol) 
																		
					For nI := 1 To Len(aEnvol)             										
					
					  if (nI > 1) .And. (nI > oModelNT9:GetQtdLine())
					    oModelNT9:AddLine()
					  Else
					    oModelNT9:GoLine(nI)  
					  Endif

					  IIF( lRet, lRet := oModel:LoadValue("NT9DETAIL", "NT9_COD", GetSxEnum("NT9","NT9_COD")),) 
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_TIPOCL", JA114GETCP(aEnvol[nI],"envolvido_cliente")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_PRINCI", JA114GETCP(aEnvol[nI],"envolvido_principal")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_TIPOEN", JA114GETCP(aEnvol[nI],"cod_polo_envolvido")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_CTPENV", JA114GETCP(aEnvol[nI],"cod_tipo_envolvimento")),)						
						
						If !Empty(JA114GETCP(aEnvol[nI],"cod_cliente_protheus"))
							IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_CEMPCL", JA114GETCP(aEnvol[nI],"cod_cliente_protheus")),) 
						Endif
						
						if !Empty(JA114GETCP(aEnvol[nI],"loja_cliente_protheus"))	
							IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_LOJACL", JA114GETCP(aEnvol[nI],"loja_cliente_protheus")),)
						Endif
						
						if !Empty(JA114GETCP(aEnvol[nI],"nome_envolvido"))
							IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_NOME", Decode64(JA114GETCP(aEnvol[nI],"nome_envolvido"))),)							
						Endif
							
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_TIPOP",  JA114GETCP(aEnvol[nI],"cod_tipo_pessoa")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_CGC",    JA114GETCP(aEnvol[nI],"cnpj_cpf")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_RESP",   JA114GETCP(aEnvol[nI],"responsavel_valor_envolvido")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_CADVPC", JA114GETCP(aEnvol[nI],"codigo_adv_parte_contraria")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_DDD", 		JA114GETCP(aEnvol[nI],"ddd")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_TELEFO", JA114GETCP(aEnvol[nI],"telefone")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_EMAIL", 	JA114GETCP(aEnvol[nI],"email_envio")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_OBSERV", Decode64(JA114GETCP(aEnvol[nI],"observacao"))),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_CCRGDP", JA114GETCP(aEnvol[nI],"cod_cargo_funcionario")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_CFUNDP", JA114GETCP(aEnvol[nI],"cod_funcao_funcionario")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_CLTDP", 	JA114GETCP(aEnvol[nI],"cod_local_trabalho_funcionario")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_CCRGDP", JA114GETCP(aEnvol[nI],"cod_cargo")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_CFUNCL", JA114GETCP(aEnvol[nI],"cod_funcao")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_CLOCTR", JA114GETCP(aEnvol[nI],"cod_local_trabalho")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_DDDCLI", JA114GETCP(aEnvol[nI],"ddd_cliente")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_TELECL", JA114GETCP(aEnvol[nI],"telefone_cliente")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_ENDECL", JA114GETCP(aEnvol[nI],"endereco_cliente")),)
						IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", "NT9_EMAICL", JA114GETCP(aEnvol[nI],"email_cliente")),)
						
						if lRet
							aCustom := JA114GetCustom(aEnvol[nI]) 
							
							IF Len(aCustom) > 0
								For nJ := 1 To Len( aCustom ) 
									cCampoFormat := Upper(AllTrim(StrTran(aCustom[nJ][1],"custom_","")))
								  If !Empty(aCustom[nJ][2]) .And. JurExistSX3(cCampoFormat) .And. SubStr(cCampoFormat,1,3) == "NT9"
						  			IIF( lRet, lRet := oModel:SetValue("NT9DETAIL", cCampoFormat, aCustom[nJ][2]), )
						  		Elseif PrefixoCpo(cCampoFormat) == "NT9"
						  		  lRet    := .F.    
						  		  aRet    := {.F., cCod, c114LastCpo + STR0003, cIdRotina, cCod, idEnvio, cMovimento} //"Campo customizado nao foi localizado
						  		  lMesage := .T.	
						  		Endif	
								Next nJ
							Endif 						
						Endif
						
					Next
					
					//Verificação caso  numero de linhas contidas no grid seja inferior ao numero enviado no XML
					//efetuando a deleção dos registros restantes
					If oModelNT9:GetQtdLine() > Len(aEnvol)	
						nY := 0								
				    For nY := Len(aEnvol) + 1 To oModelNT9:GetQtdLine()
							oModelNT9:GoLine(nY)
							If !oModelNT9:IsDeleted()
								oModelNT9:DeleteLine()
							EndIf				      				    
				    Next				
					Endif									
					
				EndIf
			Endif				
			
			If lRet 
			  if oModel:VldData() .And. oModel:CommitData()
					aRet := {.T., cCod, "", cIdRotina, cCod, idEnvio, cMovimento}
				Else	
					aRet := {.F., cCod, STR0004 + JA114GetErr(oModel, cCod),  cIdRotina, cCod, idEnvio, cMovimento}				
				Endif	
			Else 
			  if !lMesage
					aRet := {.F., cCod, c114LastCpo + STR0004 + JA114GetErr(oModel, cCod),  cIdRotina, cCod, idEnvio, cMovimento}
				Endif	
			Endif
			
			oModel:DeActivate()			  

		Endif
		
		if nOper == 5
      aRet := JA114Del(oModel, JA114GETCP(aDados,"id_protheus"), "NT4", 2, cIdRotina, cCod, idEnvio, cMovimento)
	  Endif	
		 
  Endif
	
	RestArea( aAreaNSZ )	
	RestArea( aArea )

Return aRet
           
//-------------------------------------------------------------------
/*/{Protheus.doc} JA114IAVal(aDados)
Rotina de atualizacao do cadastro de Garantia
@author Clóvis Eduardo Teixeira
@since 20/07/2012
@version P10
/*/
//-------------------------------------------------------------------
Function JA114Valores(aDados)
Local oModel
Local cMovimento   := JA114GETCP(aDados,"movimentacao")
Local idEnvio      := JA114GETCP(aDados,"id_envio")  
Local cIdRotina    := "6"
Local aRet         := {}                           
Local aCustom      := {} 
Local cCampoFormat := ""
Local lRet         := .T.  
Local lMesage      := .F.
Local cCod         := ""   
Local nI
Local nOper
Local aArea
Local aAreaNSY 

  Do Case
  	Case cMovimento == "1"
      nOper := 3
    Case cMovimento == "2"
      nOper := 4
    Case cMovimento == "3"
      nOper := 5
    Otherwise
      lRet := .F.
      aRet := {.F., , c114LastCpo + STR0001,  cIdRotina, cCod, idEnvio, cMovimento} //" - Tipo de Movimentacao invalido."    
  EndCase

  if lRet
  
	  aArea    := GetArea()      
	  aAreaNSY := NSY->(GetArea())
	
		oModel := FWLoadModel("JURA094")
		oModel:SetOperation( nOper )   
		
		if (nOper == 3) .Or. (nOper == 4)
	
			if nOper == 4  
				NSY->(dbSetOrder(2))
				if !NSY->(dbSeek(xFilial('NSY') + JA114GETCP(aDados,"id_protheus")))
				  lRet := .F. 
				  aRet := {.F., JA114GETCP(aDados,"id_protheus"), c114LastCpo + STR0002, cIdRotina, cCod, idEnvio, cMovimento} //Registro nao localizado 
				  lMesage := .T.
				Endif  
			Endif 
			
			oModel:Activate()
		
			if nOper == 3			
			  NSZ->(dbSetOrder(1))
			  
				if !NSZ->(dbSeek(xFilial('NSZ') + JA114GETCP(aDados,"codigo_processo_protheus")))
				  lRet := .F. 
				  aRet := {.F., JA114GETCP(aDados,"codigo_processo_protheus"), c114LastCpo + STR0005,  cIdRotina, cCod, idEnvio, cMovimento} //Registro nao localizado			  
				  lMesage := .T.				  
			  Else 
				  lRet := oModel:SetValue("NSYMASTER", "NSY_COD", GetSxEnum("NSY","NSY_COD")) 
				  IIF( lRet, lRet := oModel:LoadValue("NSYMASTER","NSY_CAJURI", JA114GETCP(aDados,"codigo_processo_protheus")), )
				  IIF( lRet, cCod := FwFldGet("NSY_COD"),)
				Endif 
			Endif  			   
			              
			//Pedido 
			IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CPEVLR", JA114GETCP(aDados,"codigo_pedido_protheus")),)
			IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CPROG",  JA114GETCP(aDados,"codigo_prognostico_protheus")),)
			IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CDECPE", JA114GETCP(aDados,"codigo_decisao_protheus")),)			
			IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CJUIZ",  JA114GETCP(aDados,"codigo_juiz_protheus")),) 
			IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CENVOL", JA114GETCP(aDados,"codigo_envolvido_protheus")),)			
			IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DESC",   Decode64(JA114GETCP(aDados,"descricao"))),) 
			
			//Valor Pedido
			if !Empty(JA114GETCP(aDados,"forma_correcao_pedido"))					
     		IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CCOMON", JA114GETCP(aDados,"forma_correcao_pedido")),)
     endif			
						
			if !Empty(JA114GETCP(aDados,"codigo_moeda"))
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOPED", JA114GETCP(aDados,"codigo_moeda")),)
     endif
     
     if !Empty(JA114GETCP(aDados,"data_pedido"))							
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_PEDATA", sTod(JA114GETCP(aDados,"data_pedido"))),)
			endif
			
     if !Empty(JA114GETCP(aDados,"valor_pedido"))												
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_PEVLR ", Val(Replace(JA114GETCP(aDados,"valor_pedido"),",","."))),)								
			endif							
     
     if !Empty(JA114GETCP(aDados,"data_juros_pedido"))         
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTJURO", sTod(JA114GETCP(aDados,"data_juros_pedido"))),)
			Endif
				
     if !Empty(JA114GETCP(aDados,"inestimavel_pedido"))				
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_PEINVL", JA114GETCP(aDados,"inestimavel_pedido")),)
			endif
			
     if !Empty(JA114GETCP(aDados,"codigo_moeda"))													
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOPED", JA114GETCP(aDados,"codigo_moeda")),)
			endif
						
     if !Empty(JA114GETCP(aDados,"soma_pedido"))							                                                                                                 
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_PESOMA", JA114GETCP(aDados,"soma_pedido")),)							     	
     	Endif
     	
     	If !Empty(JA114GETCP(aDados,"data_multa_pedido"))     		
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTMULT", sTod(JA114GETCP(aDados,"data_multa_pedido"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_PERMUL", JA114GETCP(aDados,"percentual_multa_pedido")),)
		  Endif											
			              
			//Multa Pedido									
			IF !Empty(JA114GETCP(aDados,"data_pedido_multa"))
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CFCMUL", JA114GETCP(aDados,"forma_correcao_pedido_multa")),)							
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTAMUL", Stod(JA114GETCP(aDados,"data_pedido_multa"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CFCMUL", Stod(JA114GETCP(aDados,"data_juros_multa"))),)			
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOEDU", JA114GETCP(aDados,"codigo_moeda_multa")),)			
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_VLRMUL", Val(Replace(JA114GETCP(aDados,"valor_pedido_multa"),",","."))),)
			Endif	
			
			//Juros Pedido		
			IF !Empty(JA114GETCP(aDados,"data_pedido_juros"))				
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_FCJURO", JA114GETCP(aDados,"forma_correcao_pedido_juros")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTJURJ", sTod(JA114GETCP(aDados,"data_pedido_juros"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTINJU", sTod(JA114GETCP(aDados,"data_juros_juros"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOEJU", JA114GETCP(aDados,"codigo_moeda_juros")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_VLRJUR", Val(Replace(JA114GETCP(aDados,"valor_pedido_juros"),",","."))),)
			Endif	
			
			//Valor de 1 Instancia
			if !Empty(JA114GETCP(aDados,"forma_correcao_1_instancia"))				
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CFCOR1", JA114GETCP(aDados,"forma_correcao_1_instancia")),)
			Endif				
			
			IF !Empty(JA114GETCP(aDados,"data_1_instancia"))												
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_V1DATA", sTod(JA114GETCP(aDados,"data_1_instancia"))),)
			Endif
			
			IF !Empty(JA114GETCP(aDados,"data_juros_1_instancia"))			
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTJUR1", sTod(JA114GETCP(aDados,"data_juros_1_instancia"))),)
			Endif
				
			IF !Empty(JA114GETCP(aDados,"codigo_moeda_1_instancia"))				
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOIN1", JA114GETCP(aDados,"codigo_moeda_1_instancia")),)
			Endif	
								
			IF !Empty(JA114GETCP(aDados,"valor_1_instancia"))									                                                                                                 
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_V1VLR",  Val(Replace(JA114GETCP(aDados,"valor_1_instancia"),",","."))),)
			Endif		
				
			If !Empty(JA114GETCP(aDados,"data_multa_1_instancia"))								
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTMUL1", sTod(JA114GETCP(aDados,"data_multa_1_instancia"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_PERMU1", JA114GETCP(aDados,"percentual_multa_1_instancia")),)
			Endif	
						
			If !Empty(JA114GETCP(aDados,"soma_1_instancia"))																					                                                                                                             
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_V1SOMA", JA114GETCP(aDados,"soma_1_instancia")),)
			Endif	
			
			if !Empty(JA114GETCP(aDados,"inestimavel_1_instancia"))	
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_V1INVL", JA114GETCP(aDados,"inestimavel_1_instancia")),)
			Endif
			
			//Multa 1 Instancia
			IF !Empty(JA114GETCP(aDados,"data_multa_multa_1_instancia"))			                  
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CFCMUL", JA114GETCP(aDados,"forma_correcao_multa_1_instancia")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTMUT1", sTod(JA114GETCP(aDados,"data_multa_multa_1_instancia"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTMUT1", sTod(JA114GETCP(aDados,"data_juros_multa_1_instancia"))),)			
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOEM1", JA114GETCP(aDados,"codigo_moeda_multa_1_instancia")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_VLRMU1", Val(Replace(JA114GETCP(aDados,"valor_multa_1_instancia"),",","."))),)
			Endif		
			
			//Juros 1 Instancia		
			IF !Empty(JA114GETCP(aDados,"data_juros_juros_1_instancia"))						
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_FCJUR1", JA114GETCP(aDados,"forma_correcao_juros_1_instancia")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTJU1",  sTod(JA114GETCP(aDados,"data_juros_1_instancia"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTINJ1", sTod(JA114GETCP(aDados,"data_juros_juros_1_instancia"))),)			
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOEJ1", JA114GETCP(aDados,"codigo_moeda_juros_1_instancia")),)			
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_VLRJU1", Val(Replace(JA114GETCP(aDados,"valor_juros_1_instancia"),",","."))),)
			Endif				
			
			//Valor de 2 Instancia
			If !Empty(JA114GETCP(aDados,"forma_correcao_2_instancia"))									                     
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CFCOR2", JA114GETCP(aDados,"forma_correcao_2_instancia")),)
			Endif
			
			If !Empty(JA114GETCP(aDados,"data_2_instancia"))										
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_V2DATA", sTod(JA114GETCP(aDados,"data_2_instancia"))),)
			Endif
				
			If !Empty(JA114GETCP(aDados,"data_juros_2_instancia"))				
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTJUR2", sTod(JA114GETCP(aDados,"data_juros_2_instancia"))),)
			Endif
				
			If !Empty(JA114GETCP(aDados,"codigo_moeda_2_instancia"))								
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOIN2", JA114GETCP(aDados,"codigo_moeda_2_instancia")),)
			Endif	
				
			If !Empty(JA114GETCP(aDados,"valor_2_instancia"))				
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_V2VLR", Val(Replace(JA114GETCP(aDados,"valor_2_instancia"),",","."))),)
			Endif						
				
			If !Empty(JA114GETCP(aDados,"data_multa_2_instancia"))										
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTMUL2", sTod(JA114GETCP(aDados,"data_multa_2_instancia"))),)			
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_PERMU2", JA114GETCP(aDados,"percentual_multa_2_instancia")),)
			Endif
				
			If !Empty(JA114GETCP(aDados,"soma_2_instancia"))																
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_V2SOMA", JA114GETCP(aDados,"soma_2_instancia")),)
			Endif

			If !Empty(JA114GETCP(aDados,"inestimavel_2_instancia"))								
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_V2INVL", JA114GETCP(aDados,"inestimavel_2_instancia")),)
			Endif									  			
			
			//Multa 2 Instancia	
			If !Empty(JA114GETCP(aDados,"data_multa_multa_2_instancia"))					
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CFMUL2", JA114GETCP(aDados,"forma_correcao_multa_2_instancia")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTMUT2", sTod(JA114GETCP(aDados,"data_multa_multa_2_instancia"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTINC2", sTod(JA114GETCP(aDados,"data_juros_multa_2_instancia"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOEM2", JA114GETCP(aDados,"codigo_moeda_multa_2_instancia")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_VLRMU2", Val(Replace(JA114GETCP(aDados,"valor_multa_2_instancia"),",","."))),)
			Endif		
						                                                                                                                  
			//Juros 2 Instancia
			If !Empty(JA114GETCP(aDados,"data_juros_2_instancia"))						
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_FCJUR2", JA114GETCP(aDados,"forma_correcao_juros_2_instancia")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTJU2", sTod(JA114GETCP(aDados,"data_juros_2_instancia"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTINJ2", sTod(JA114GETCP(aDados,"data_juros_juros_2_instancia"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOEJ2", JA114GETCP(aDados,"codigo_moeda_multa_2_instancia")),)			
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_VLRJU2", Val(Replace(JA114GETCP(aDados,"valor_juros_2_instancia"),",","."))),)
			Endif		
			
			//Valor Tribunal Superior
			If !Empty(JA114GETCP(aDados,"forma_correcao_trib_superior")) 
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CFCORT", JA114GETCP(aDados,"forma_correcao_trib_superior")),)
			Endif
			
			If !Empty(JA114GETCP(aDados,"data_trib_superior"))												
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_TRDATA", sTod(JA114GETCP(aDados,"data_trib_superior"))),)
			Endif	
			
			If !Empty(JA114GETCP(aDados,"data_trib_superior"))				
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTJURT", sTod(JA114GETCP(aDados,"data_juros_trib_superior"))),)
			Endif
			
			If !Empty(JA114GETCP(aDados,"codigo_moeda_trib_superior"))	
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOTRI", JA114GETCP(aDados,"codigo_moeda_trib_superior")),)
			Endif	
								
			If !Empty(JA114GETCP(aDados,"valor_trib_superior"))				
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_TRVLR",  Val(Replace(JA114GETCP(aDados,"valor_trib_superior"),",","."))),)
			Endif	
				
			If !Empty(JA114GETCP(aDados,"data_multa_trib_superior")) 																
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTMUTR", sTod(JA114GETCP(aDados,"data_multa_trib_superior"))),)			
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_PERMUT", JA114GETCP(aDados,"percentual_multa_trib_superior")),)
			Endif
				
			If !Empty(JA114GETCP(aDados,"soma_trib_superior"))				
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_TRSOMA", JA114GETCP(aDados,"soma_trib_superior")),)
			Endif
							
			If !Empty(JA114GETCP(aDados,"inestimavel_trib_superior"))							
					IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_TRINVL", JA114GETCP(aDados,"inestimavel_trib_superior")),)
			Endif													 
			
			//Multa Tribunal Superior
			If !Empty(JA114GETCP(aDados,"data_multa_multa_trib_superior"))						
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CFMULT", JA114GETCP(aDados,"forma_correcao_multa_trib_superior")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTMUTT", sTod(JA114GETCP(aDados,"data_multa_multa_trib_superior"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTINCT", sTod(JA114GETCP(aDados,"data_juros_multa_trib_superior"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOEMT", JA114GETCP(aDados,"codigo_moeda_multa_trib_superior")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_VLRMT",  Val(Replace(JA114GETCP(aDados,"valor_multa_trib_superior"),",","."))),)
			Endif		
						                                                                                                                  
			//Juros Tribunal Superior
			If !Empty(JA114GETCP(aDados,"data_juros_trib_superior"))						
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_FCJURT", JA114GETCP(aDados,"forma_correcao_juros_trib_superior")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTJUT",  sTod(JA114GETCP(aDados,"data_juros_trib_superior"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTINJT", sTod(JA114GETCP(aDados,"data_juros_juros_trib_superior"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOEJT", JA114GETCP(aDados,"codigo_moeda_juros_trib_superior")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_VLRJUT", Val(Replace(JA114GETCP(aDados,"valor_juros_trib_superior"),",","."))),)
			Endif	  
			
			//Valor Contigencia			
			If !Empty(JA114GETCP(aDados,"inestimavel_contigencia"))							
					IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_INECON", JA114GETCP(aDados,"inestimavel_contigencia")),)
			Else
					IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_INECON", '2'),)			  		
			Endif						
			
			If !Empty(JA114GETCP(aDados,"data_contigencia"))											
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTCONT", sTod(JA114GETCP(aDados,"data_contigencia"))),)
			Endif									
			
			If !Empty(JA114GETCP(aDados,"codigo_moeda_contigencia"))				
				IIF( lRet, lRet := oModel:LoadValue("NSYMASTER","NSY_CMOCON", JA114GETCP(aDados,"codigo_moeda_contigencia")),)
			Endif					
				
			If !Empty(JA114GETCP(aDados,"data_juros_contigencia"))				
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTJURC", JA114GETCP(aDados,"data_juros_contigencia")),)
			Endif	

			If !Empty(JA114GETCP(aDados,"valor_contigencia"))				
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_VLCONT", Val(Replace(JA114GETCP(aDados,"valor_contigencia"),",","."))),)				
			Endif						
									
			If !Empty(JA114GETCP(aDados,"data_multa_contigencia")) 							
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTMULC", sTod(JA114GETCP(aDados,"data_multa_contigencia"))),)
			Endif
			
			If !Empty(JA114GETCP(aDados,"percentual_multa_contigencia"))							
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_PERMUC", JA114GETCP(aDados,"percentual_multa_contigencia")),)
			Endif		
			
			If !Empty(JA114GETCP(aDados,"soma_contigencia"))						
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_SOMCON", JA114GETCP(aDados,"soma_contigencia")),)
			Endif
			
			If !Empty(JA114GETCP(aDados,"forma_correcao_contigencia"))
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CFCORC", JA114GETCP(aDados,"forma_correcao_contigencia")),)
			Endif			
			
			//Multa Contigencia
			If !Empty(JA114GETCP(aDados,"data_multa_multa_contigencia"))			
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CFMULC", JA114GETCP(aDados,"forma_correcao_multa_contigencia")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTMUTC", sTod(JA114GETCP(aDados,"data_multa_multa_contigencia"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTINCC", sTod(JA114GETCP(aDados,"data_juros_multa_contigencia"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOEMC", JA114GETCP(aDados,"codigo_moeda_multa_contigencia")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_VLRMUC", Val(Replace(JA114GETCP(aDados,"valor_multa_contigencia"),",","."))),)
			Endif		
						                                                                                                                  	
			//Juros Contigencia
			If !Empty(JA114GETCP(aDados,"data_juros_contigencia"))						
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_FCJURC", JA114GETCP(aDados,"forma_correcao_juros_contigencia")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTJUC",  sTod(JA114GETCP(aDados,"data_juros_contigencia"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_DTINJC", sTod(JA114GETCP(aDados,"data_juros_juros_trib_superior"))),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CMOEJC", JA114GETCP(aDados,"codigo_moeda_juros_contigencia")),)
				IIF( lRet, lRet := oModel:SetValue("NSYMASTER","NSY_CLRJUC", Val(Replace(JA114GETCP(aDados,"valor_juros_contigencia"),",","."))),)
			Endif				
			
			if lRet         
				aCustom := JA114GetCustom(aDados) 
				
				IF Len(aCustom) > 0
					For nI := 1 To Len( aCustom ) 
						cCampoFormat := Upper(AllTrim(StrTran(aCustom[nI][1],"custom_","")))
					  If !Empty(aCustom[nI][2]) .And. JurExistSX3(cCampoFormat)
			  			IIF( lRet, lRet := oModel:SetValue("NT2MASTER", cCampoFormat, aCustom[nI][2]), )
			  		Else
			  		  lRet    := .F.
			  		  aRet    := {.F., cCod, c114LastCpo + STR0003, cIdRotina, cCod, idEnvio, cMovimento} //"Campo customizado nao foi localizado
			  		  lMesage := .T.	
			  		Endif	
					Next nI
				Endif
			Endif	  
															
			If lRet .And. oModel:VldData() .And. oModel:CommitData()
				aRet := {.T., cCod, "", cIdRotina, cCod, idEnvio, cMovimento}
			Else 
			  if !lMesage
					aRet := {.F., cCod, c114LastCpo + STR0004 + JA114GetErr(oModel, cCod), cIdRotina, cCod, idEnvio, cMovimento}
				Endif	
			Endif
			
			oModel:DeActivate()  
		
		Endif
		
		if nOper == 5
      aRet := JA114Del(oModel, JA114GETCP(aDados,"id_protheus"), "NSY", 2, cIdRotina, cCod, idEnvio, cMovimento)
	  Endif	
		 
  Endif
	
	RestArea( aAreaNSY )	
	RestArea( aArea )
	
Return aRet     

//-------------------------------------------------------------------
/*/{Protheus.doc} JA114IAVal(aDados)
Rotina de atualizacao do cadastro de Garantia
@author Clóvis Eduardo Teixeira
@since 20/07/2012
@version P10
/*/
//-------------------------------------------------------------------
Function JA114Follow(aDados)
Local oModel  
Local oModelDetail 
Local cMovimento   := JA114GETCP(aDados,"movimentacao") 
Local idEnvio      := JA114GETCP(aDados,"id_envio")  
Local cIdRotina    := "5"
Local aRet         := {}  
Local aPart        := {}  
Local aCustom      := {} 
Local cCampoFormat := ""
Local lRet         := .T.  
Local lMesage      := .F.
Local cCod         := ""
Local nOper
Local aArea
Local aAreaNTA 
Local nI
Local nY

  Do Case
  	Case cMovimento == "1"
      nOper := 3
    Case cMovimento == "2"
      nOper := 4
    Case cMovimento == "3"
      nOper := 5
    Otherwise
      lRet := .F.
      aRet := {.F., , c114LastCpo + STR0001,  cIdRotina, cCod, idEnvio, cMovimento} //" - Tipo de Movimentacao invalido."  
  EndCase  
  
  if lRet
  
	  aArea    := GetArea()      
	  aAreaNTA := NTA->(GetArea())
	
		oModel       := FWLoadModel("JURA106") 
		oModelDetail := oModel:GetModel('NTEDETAIL')
		oModel:SetOperation( nOper )   
		
		if (nOper == 3) .Or. (nOper == 4)
	
			if nOper == 4  
				NTA->(dbSetOrder(1))
				if !NTA->(dbSeek(xFilial('NTA') + JA114GETCP(aDados,"id_protheus")))
				  lRet := .F. 
				  aRet := {.F., JA114GETCP(aDados,"id_protheus"), c114LastCpo + STR0002,  cIdRotina, cCod, idEnvio, cMovimento} //Registro nao localizado 
				  lMesage := .T.
				Endif  
			Endif 
			
			oModel:Activate()
		
			if nOper == 3			    			  
			  NSZ->(dbSetOrder(1))
			  
				if !NSZ->(dbSeek(xFilial('NSZ') + JA114GETCP(aDados,"codigo_processo_protheus")))
				  lRet := .F. 
				  aRet := {.F., JA114GETCP(aDados,"codigo_processo_protheus"), c114LastCpo + STR0005,  cIdRotina, cCod, idEnvio, cMovimento} //Registro nao localizado			  
					lMesage := .T.				  
			  Else			
					lRet := oModel:SetValue("NTAMASTER", "NTA_COD", GetSxEnum("NTA","NTA_COD"))			  
				  IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_CAJURI", JA114GETCP(aDados,"codigo_processo_protheus")), )
				  IIF( lRet, cCod := FwFldGet("NTA_COD"), )
				Endif  
			Endif 			
			                            
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_DTINC",  Date()),)			
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_USUINC", "Administrador  "),)						
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_DTALT", Date()),)			
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_USUALT", "Administrador  "),)			
			
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_CTIPO",  JA114GETCP(aDados,"tipo_follow_up")),)
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_DTFLWP", StoD(JA114GETCP(aDados,"data_follow_up"))),)
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_CRESUL", JA114GETCP(aDados,"cod_resultado")),)			
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_REAGEN", JA114GETCP(aDados,"reagendado")),) 
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_DTORIG", StoD(JA114GETCP(aDados,"data_original"))),)			
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_HORA",   JA114GETCP(aDados,"hora")),) 
      IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_DURACA", JA114GETCP(aDados,"duracao")),)
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_CPREPO", JA114GETCP(aDados,"cod_preposto")),)						
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_CADVCR", JA114GETCP(aDados,"cod_advogado")),)
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_CATO",   JA114GETCP(aDados,"cod_ato")),)
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_CFASE",  JA114GETCP(aDados,"cod_fase")),)  
			IIF( lRet, lRet := oModel:SetValue("NTAMASTER","NTA_DESC",  Decode64(JA114GETCP(aDados,"descricao"))),)   
			
			If lRet
				aCustom := JA114GetCustom(aDados) 
				
				IF Len(aCustom) > 0
					For nI := 1 To Len( aCustom ) 
						cCampoFormat := Upper(AllTrim(StrTran(aCustom[nI][1],"custom_","")))
					  If !Empty(aCustom[nI][2]) .And. JurExistSX3(cCampoFormat)
			  			IIF( lRet, lRet := oModel:SetValue("NTAMASTER", cCampoFormat, aCustom[nI][2]), )
			  		Elseif PrefixoCpo(cCampoFormat) == "NTA"
			  		  lRet    := .F.
			  		  aRet    := {.F., cCod, c114LastCpo + STR0003, cIdRotina, cCod, idEnvio, cMovimento} //"Campo customizado nao foi localizado
			  		  lMesage := .T.	
			  		Endif	
					Next nI
				Endif			
			Endif
				
			If lRet
				aPart := JA114GETCP(aDados,"participante")
				If !Empty(aPart)				
					For nI := 1 To Len(aPart)    					
					 if (nI > 1) .And. (nI > oModelDetail:GetQtdLine())
					   oModelDetail:AddLine()                        
					 Else
					   oModelDetail:GoLine(nI)  
					 Endif      				
					 			  
					 IIF( lRet, lRet := oModel:SetValue("NTEDETAIL","NTE_SIGLA",  JA114GETCP(aPart[nI],"sigla_part")),)
						
					 if lRet
						 aCustom := JA114GetCustom(aPart[nI]) 
							
					 	 IF Len(aCustom) > 0
					 	   For nI := 1 To Len( aCustom ) 
						     cCampoFormat := Upper(AllTrim(StrTran(aCustom[nI][1],"custom_","")))
							   If !Empty(aCustom[nI][2]) .And. JurExistSX3(cCampoFormat)
						  			IIF( lRet, lRet := oModel:SetValue("NTEDETAIL", cCampoFormat, aCustom[nI][2]), )
						  		Else
						  		  lRet    := .F.
						  		  aRet    := {.F., cCod, c114LastCpo + STR0003} //"Campo customizado nao foi localizado na base de dados."
						  		  lMesage := .T.	
						  		Endif	
								Next nI
						 Endif						 
					 Endif															
					Next					
			  EndIf	  
				
				//Verificação caso  numero de linhas contidas no grid seja inferior ao numero enviado no XML
				//efetuando a deleção dos registros restantes
				If oModelDetail:GetQtdLine() > Len(aPart)
					nY := 0					
					For nY := Len(aPart) + 1 To oModelDetail:GetQtdLine()
				  	oModelDetail:GoLine(nY)
						If !oModelDetail:IsDeleted()
					  	oModelDetail:DeleteLine()
						EndIf				      				    
			  	Next																														
				Endif
			Endif		
			
			If lRet .And. oModel:VldData() .And. oModel:CommitData()
				aRet := {.T., cCod, "",  cIdRotina, cCod, idEnvio, cMovimento}
			Else 
			  if !lMesage
					aRet := {.F., cCod, c114LastCpo + STR0004 + JA114GetErr(oModel, cCod),  cIdRotina, cCod, idEnvio, cMovimento}
				Endif	
			Endif
			
			oModel:DeActivate()		 

		Endif
		
		if nOper == 5
      aRet := JA114Del(oModel, JA114GETCP(aDados,"id_protheus"), "NT4", 2, cIdRotina, cCod, idEnvio, cMovimento)
	  Endif	
		 
  Endif
	
	RestArea( aAreaNTA )	
	RestArea( aArea )

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA114GetErr
Função utilizada para retornar o erro do Model
@author Felipe Bonvicini Conti
@since 01/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA114GetErr(oModel, cCod)
Local cRet := ""
	cRet += "Cod: " + cCod + " - Erro" + CRLF // "Cód: " e " - Erro"
	cRet += "Campo: " + oModel:AERRORMESSAGE[4] + CRLF + ; // "Campo: "
				  "Razao: " + oModel:AERRORMESSAGE[5] + CRLF + ;
				  CRLF + oModel:AERRORMESSAGE[6] + CRLF // "Razão: "
Return cRet
                        
//-------------------------------------------------------------------
/*/{Protheus.doc} JA114Del(oModel, cChave, cTabela, cIndex)
Função utilizada para deletar o caso
@author Felipe Bonvicini Conti
@since 30/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA114Del(oModel, cCod, cTabela, nIndex, idRotina, cCod, idEnvio, cMovimento)
Local aArea := GetArea()  
Local aRet  := {.F., cCod, "",  idRotina, cCod, idEnvio, cMovimento}
Local lRet  := .T.

	(cTabela)->(dbSetOrder(nIndex))
	If (cTabela)->(dbSeek(xFilial(cTabela) + cCod))
	
		oModel:SetOperation(5)
		oModel:Activate()
		lRet := oModel:CommitData()
		oModel:DeActivate()      
		
		If !lRet 
			aRet := {.F., cCod, c114LastCpo + STR0004 + JA114GetErr(oModel, cCod),  idRotina, cCod, idEnvio, cMovimento }
		Endif
		
	Else 
		aRet := {.F., cCod, cTabela + STR0002, idRotina, cCod, idEnvio, cMovimento }
	Endif
	
	RestArea(aArea)
	
Return aRet  
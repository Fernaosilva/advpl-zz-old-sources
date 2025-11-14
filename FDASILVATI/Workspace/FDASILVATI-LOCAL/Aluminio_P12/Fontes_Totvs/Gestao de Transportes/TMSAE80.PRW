#INCLUDE 'Protheus.ch'
#INCLUDE 'FWMVCDEF.ch'
#INCLUDE 'TOPConn.ch'
#INCLUDE 'TMSAE80.ch'
#INCLUDE "FWCOMMAND.CH"         

#DEFINE DIRXML  "XMLNFE\"
#DEFINE DIRALER "NEW\"
#DEFINE DIRLIDO "OLD\"
#DEFINE DIRERRO "ERR\" 

//----------------------------------------------------------
/*	 Integração Totvs Colaboração Notas Fiscais de Clientes
@author  	Leandro Paulino
@version 	P11 R1.7
@build		7.00.111010P
@since 		15/06/2012
@return 	Nil  														  	  */
//----------------------------------------------------------
Function TMSAE80(aParam)

Local aFiles 	:= {}
Local nX	 	:= 0
Local aProc  	:= {}
Local aErros 	:= {}
Local lNewColab	

Begin Sequence

	If Empty(aParam) .Or. ValType(aParam) != "A" .Or. Len(aParam) < 2
		Break
	EndIf	
	
	RpcSetType(3)
	If RpcSetEnv(aParam[1],aParam[2],,,"TMS","TMSAE80")    

		//-- Chamada do Schedule para o TOTVS Colaboração 2.0
		lNewColab     := Findfunction("ColUsaColab") .And. ColUsaColab('6')
		
		If lNewColab
			SchdTMSCol(aParam)
		Else

			If !ExistDir(DIRXML)     
				MakeDir(DIRXML)
				MakeDir(DIRXML +DIRALER)
				MakeDir(DIRXML +DIRLIDO)
				MakeDir(DIRXML +DIRERRO)
			EndIf
				
			//---------------------------------------------------------
			//³ Busca os documentos NF-e validados pela NEOGRID       ³
			//---------------------------------------------------------
		
			If ((!FindFunction("FWLSEnable") .Or. !FWLSEnable(TOTVS_COLAB_ONDEMAND)) .and. !FwEmpTeste())
				Conout(STR0005) //--Este ambiente não está licenciado para uso de TOTVS Colaboração.
			Else
				MT140ITSS()			
			EndIf	
		
			//---------------------------------------------------------
			//³ Processa importacao dos arquivos baixados		      ³
			//---------------------------------------------------------
			aFiles := Directory("\" +DIRXML +DIRALER +"*.xml")             
			For nX := 1 To Len(aFiles)
				
				If LockByName(aFiles[nX,1], .T., .F.)
					Conout("Leitura Arquivo: " + aFiles[nX,1])
					ImpXML_NFe(aFiles[nX,1],.T.,@aProc,@aErros,.T.)
					UnLockByName(aFiles[nX,1], .T., .F.)
				EndIf
				
			Next nX

		EndIf		
		
		//------------------------------------------------------------
		//³ Verifica a existencia de e-mails para o evento 052       ³
		////----------------------------------------------------------
		If !Empty(aErros)
			MEnviaMail("052",aErros)	
		EndIf
		
		//------------------------------------------------------------
		//³ Verifica a existencia de e-mails para o evento 053       ³
		//------------------------------------------------------------
		If !Empty(aProc)
			MEnviaMail("053",aProc)
		EndIf
		
		RpcClearEnv() 
	EndIf
End Sequence

aFiles := aSize(aFiles,0)
aFiles := Nil

Return Nil

//----------------------------------------------------------
/*	 Gravação das Notas Fiscais eletronicas nao importadas
{Protheus.doc} TMSAE85Grv
@author  	Leandro Paulino
@version 	P11 R1.7
@parametros cArquivo = Nome do Arquivo da NFe
				cChvNfe  = Numero da chave da NFe
				cDocto   = Numero da NFe
				cSerie   = Série da NFe
				cCGC  	= CNPJ do Remetente
				cMotivo  = Motivo da Não Integração da NFe
@build		7.00.111010P
@since 		15/06/2012
@return 	Nil										  	  				*/
//----------------------------------------------------------
Function TMSAE80Grv(cArquivo, cChvNfe, cNumDoc, cSerie, cCGCRem, cMotivo,cDetalhe)

Local cHoraBase  := StrTran(Left(Time(),5),':','')

Default cArquivo := ""
Default cChvNfe  := ""
Default cSerie	  := ""
Default cCGCRem  := ""
Default cMotivo  := ""
Default cDetalhe := ""

Begin Transaction
	DEV->(dbSetOrder(1))
	If !DEV->(dbSeek(xFilial("DEV")+cChvNfe))
		RecLock('DEV',.T.)	
		DEV->DEV_FILIAL := xFilial("DEV")
	 	DEV->DEV_ARQUIV := cArquivo
		DEV->DEV_NFEID	:= cChvNfe                
		DEV->DEV_DOC	:= cNumDoc  
		DEV->DEV_SERIE	:= cSerie
		DEV->DEV_CGCREM := cCGCRem
		DEV->DEV_MOTERR := cMotivo
		DEV->DEV_DETERR := cDetalhe
		DEV->DEV_STATUS := '1'	
		DEV->DEV_DATIMP := dDataBase
		DEV->DEV_HORIMP := cHoraBase
		MsUnLock('DEV')	
	Else
	 	RecLock('DEV',.F.)	
		DEV->DEV_STATUS := '1'		
		DEV->DEV_MOTERR := cMotivo
		DEV->DEV_DETERR := cDetalhe 
		DEV->DEV_DATIMP := dDataBase
		DEV->DEV_HORIMP := cHoraBase
		MsUnLock('DEV')	
	EndIf	
End Transaction 

Return Nil                             

//------------------------------------------------------------
/*	Monta Array e chama a ExecAuto de Cliente e NotaFiscal-EDi
{Protheus.doc} TMSAE85Inc
@author  	Leandro Paulino
@version 	P11 R1.7                                  

@param 		oXml		Objeto com o Parser do XML da NF do Cliente
@param		nTipo 	Tipo de Cliente que sera cadastrado:
							1 - Destinatário
							2 - Local de Entrega
							3 - EDI Nota Fiscal do Cliente
@param		aProdutos 1ªPosicao : Codigo Produtoo
							 2ªPosicao : Codigo Embalagem (Unidade de Medida)
							 3ªPosicao : Quantidade Volume (Quantidade Produto)
							 4ªPosicao : Valor do Produto
							 5ªPosicao : Unidade de medida utilizada no Produto
@param		cCFoP   	CFOP do Primeiro Produto 
@param		cMotivo 	Motivo do Erro na Importacao da NFe
@param		cSerie   Numero do Detalhe do Erro
@param		cProduto Detalhe do Erro na Importacao da NFe

@build		7.00.111010P
@since 		15/06/2012
@return 	Nil										  	  				*/
//----------------------------------------------------------
Function TMSAE80Inc(oXml,nTipo,aProdutos,cCFOP,cMotivo,nNumDet,cDetalhe,cSeqEnd)

Local aArea			:= GetArea()
Local nCount  		:= 0		
Local aHeadSA1		:= {}   
Local aHeadDUL 	:= {}                      
Local aHeadDE5 	:= {}    
Local cEndereco	:= ""
Local lRet			:= .T.
Local oXmlDes		:= Nil   
Local oXmlRem		:= Nil   
Local cCGCRem		:= ""
Local cCGCDes		:= ""
Local oAuxXML		:= Nil  
Local cCdrDes		:= ""      
Local cTpFrete 	:= ""
Local aColsDE5 	:= {}
Local aItemDE5		:= {}
Local nOpcx			:= 3                     
Local nX		   	:= 0
Local nTamProd 	:= 0
Local cCGCDev  	:= ""
Local cCliDev  	:= ""
Local cLojDev		:= ""                                   
Local aItContrat 	:= ''                         
Local cProGen		:= SuperGetMV('MV_PROGEN',.F.,"")
Local cCodPro		:= ''
Local cCodEmb 		:= ''
Local nQtdVol 		:= 0
Local nPosPro		:= 0					
Local nVlrPrd		:= 0
Local nPesoL        := 0
Local nPesoB        := 0     
Local aQtdVol		:= {}
Local dEmis			:= CtoD("//")
Local cPais			:= ""
Local cDDD			:= ""
Local cTel			:= ""

Private lAutoErrNoFile	:= .T.
Private lMsErroAuto		:= .F.

Default oXml 		:= Nil
Default nTipo 		:= 1
Default cCFOP 		:= ""
Default cMOtivo	:= ""
Default cDetalhe	:= ""                  
Default cSeqEnd	:= ""
Default nNumDet	:= 0
Default aProdutos := {}

If nTipo == 1                                      
	oXml 		:= XmlChildEx(oXml,"_DEST")	
	oAuxXml 	:= XmlChildEx(oXml,"_ENDERDEST")  
ElseIf nTipo == 2                         
	oAuxXml	:= XmlChildEx(oXml,"_EMIT")
	oXml		:= XmlChildEx(oXml,"_ENTREGA")
ElseIf nTipo == 3                       
	oAuxXml	:= XmlChildEx(oXml,"_INFNFE")
	oXmlRem	:= XmlChildEx(oAuxXml,"_EMIT")
	oXmlDes	:= XmlChildEx(oAuxXml,"_DEST")
EndIf	

If nTipo == 1
	If ValType(XmlChildEx(oAuxXml,"_CPAIS")) == "O"
		cPais := SubsTr(oAuxXml:_cPais:Text,1,3)
	EndIf
	
	
	If XmlChildEx(oXml,"_CNPJ") # Nil
		cCgcDes := oXml:_CNPJ:TEXT
	ElseIf XmlChildEx(oXml,"_CPF") # Nil
		cCgcDes := oXml:_CPF:TEXT
	EndIf
	
	If XmlChildEx(oXml,"_TELEFONE") # Nil
		cDDD := SubStr(oXml_TELEFONE:TEXT, 1, 3)
		cTel := SubStr(oXml_TELEFONE:TEXT, 4, Len( AllTrim( oXml_TELEFONE:TEXT ) ) )
	Else
		cDDD := "999"
		cTel := "99999999"
	EndIf

	cCdrDes := Posicione("DUY",6,xFilial("DUY")+oAuxXml:_UF:Text+SubsTr(oAuxXml:_cMun:Text,3,5),"DUY_GRPVEN")	
	
	Aadd(aHeadSA1,{"A1_NOME"	, oXml:_xNome:Text																	, Nil })
	Aadd(aHeadSA1,{"A1_PESSOA"	, If(XmlChildEx(oXml,"_CNPJ") # NIL,"J","F")									, Nil })   
	Aadd(aHeadSA1,{"A1_NREDUZ"  , SubStr(oXML:_xNome:Text,1,20) 												, Nil })
	Aadd(aHeadSA1,{"A1_END"  	, oAuxXml:_xLgr:Text + ", " + oAuxXml:_Nro:Text								, Nil })
	Aadd(aHeadSA1,{"A1_TIPO"  	, If(XmlChildEx(oXml,"_CNPJ") # NIL,"R","F")									, Nil })   
	Aadd(aHeadSA1,{"A1_EST"  	, oAuxXml:_UF:Text						 										, Nil })
	Aadd(aHeadSA1,{"A1_COD_MUN" , SubsTr(oAuxXml:_cMun:Text,3,5)			  									, Nil })
	Aadd(aHeadSA1,{"A1_MUN"  	, oAuxXml:_xMun:Text																, Nil })
	Aadd(aHeadSA1,{"A1_BAIRRO"  , oAuxXml:_xBairro:Text															, Nil })   
	Aadd(aHeadSA1,{"A1_CEP"  	, oAuxXml:_Cep:Text																, Nil })   
	Aadd(aHeadSA1,{"A1_DDD"  	, cDDD                          							  					, Nil })   			
	Aadd(aHeadSA1,{"A1_TEL"  	, cTel		                     							  					, Nil })   				                                                                                    		
	Aadd(aHeadSA1,{"A1_PAIS"  	, cPais							  												, Nil })   			
	Aadd(aHeadSA1,{"A1_CGC" 		, cCgcDes																			, Nil })
	Aadd(aHeadSA1,{"A1_INSCR"	, If(XmlChildEx(oXml,"_IE") # NIL, oXml:_IE:TEXT,"" )						, NIL })
	Aadd(aHeadSA1,{"A1_CDRDES" 	, cCdrDes	                     							  					, Nil })   				                                                                                    	
	
	VarInfo("aHeadSA1",aHeadSA1)
	
	Begin Transaction
		MSExecAuto({|x,y| MATA030(x,y)},aHeadSA1,3)
	End Transaction	

	If lMsErroAuto
		nNumDet 	+= 1
		cDetalhe += Str(nNumDet,1)+"º " + STR0001 //--Erro
		aErroAuto 	:= GetAutoGRLog()
		For nCount 	:= 1 To Len(aErroAuto)
			cDetalhe += StrTran(StrTran(aErroAuto[nCount],"<",""),"-","") + (" ")
		Next nCount	
		cDetalhe += Chr(13)+Chr(10)
		cMotivo := IIf (Empty(cMotivo),STR0002, STR0010)//--"Cliente Destinatário"//--Ocorreram erros na Importacao do XML.
		lRet := .F. 
	EndIf	

ElseIf nTipo == 2
	SA1->(dbSetOrder(3))
	If SA1->(dbSeek(xFilial("SA1")+If(XmlChildEx(oAuxXml,"_CNPJ") # NIL,oAuxXml:_CNPJ:TEXT,oAuxXml:_CPF:TEXT)))
		Aadd(aHeadDUL,{"DUL_CODCLI", SA1->A1_COD				 		 				, Nil })
		Aadd(aHeadDUL,{"DUL_LOJCLI", SA1->A1_LOJA						 				, Nil })
		Aadd(aHeadDUL,{"DUL_NOME" 	, SA1->A1_NOME    				 				, Nil })
		Aadd(aHeadDUL,{"DUL_END"	, oXml:_xLgr:Text + ', ' + oXMl:_nro:Text , Nil })
		Aadd(aHeadDUL,{"DUL_BAIRRO", oXml:_xBairro:Text								, Nil })   
		Aadd(aHeadDUL,{"DUL_MUN"	, oXml:_xMun:Text									, Nil })   
		Aadd(aHeadDUL,{"DUL_CODMUN", oXml:_cMun:Text									, Nil })   		
   
      Begin Transaction
			MSExecAuto({|x,y| TMSA450(x,y)},aHeadDUL,3)
		End Transaction
		
		If lMsErroAuto                    
			nNumDet 	+= 1
			cDetalhe += Str(nNumDet,1)+ "º " +STR0001//--"Erro: "
			aErroAuto := GetAutoGRLog()
			For nCount := 1 To Len(aErroAuto)
				cDetalhe += StrTran(StrTran(aErroAuto[nCount],"<",""),"-","") + (" ")
			Next nCount	
			cDetalhe += Chr(13)+Chr(10)                   			
			cMotivo := Iif(Empty(cMotivo), STR0003, STR0010)//--"Sequência de Endereço"//--Ocorreram erros na Importacao do XML.
			lRet := .F. 
		Else
			cSeqEnd := DUL->DUL_SEQEND
		EndIf	
		
	EndIf
ElseIf nTipo == 3

	If ExistBlock("TME80IMP")
		lRet := ExecBlock("TME80IMP",.F.,.F.,{oXML,aHeadDE5,nOpcx,aColsDE5, "1"})		
	EndIf
                                              
    If XmlChildEx(oXmlRem,"_CNPJ") # NIL                               
		cCgcRem := oXmlRem:_CNPJ:TEXT
	ElseIf XmlChildEx(oXmlRem,"_CPF") # NIL
		cCgcRem	:= oXmlRem:_CPF:TEXT	
	EndIf
	If XmlChildEx(oXmlDes,"_CNPJ") # NIL
		cCgcDes := oXmlDes:_CNPJ:TEXT
	ElseIf XmlChildEx(oXmlDes,"_CPF") # NIL
		cCgcDes :=oXmlDes:_CPF:TEXT	
	EndIf
	cDoc     := StrZero(Val(AllTrim(oAuxXml:_Ide:_nNF:Text)),TamSx3("F1_DOC")[1])
	cSerie   := AllTrim(oAuxXml:_Ide:_Serie:Text)
	cTpFrete	:= AllTrim(oAuxXml:_TRANSP:_modFrete:Text)
	cCGCDev  :=IIf(cTpFrete =='0' ,cCgcRem,If(cTpFrete=='1',cCgcDes,""))
	cCliDev  := Posicione('SA1',3,xFilial('SA1')+cCGCDev,'A1_COD')
	cLojDev 	:= SA1->A1_LOJA

	If ValType(XmlChildEx(oAuxXml:_Transp,"_VOL")) == "O"
		aQtdVol := {oAuxXml:_Transp:_Vol}
	ElseIf ValType(XmlChildEx(oAuxXml:_Transp,"_VOL")) == "A"
		aQtdVol := oAuxXml:_Transp:_Vol
	EndIf	
	
	For nX := 1 To Len(aQtdVol)
		If ValType(XmlChildEx(aQtdVol[nX],"_PESOB")) == "O"
			nPesoB += Val(aQtdVol[nX]:_PESOB:TEXT)
		EndIf
		If ValType(XmlChildEx(aQtdVol[nX],"_PESOL")) == "O"
			nPesoL += Val(aQtdVol[nX]:_PESOL:TEXT)
		EndIf
		If ValType(XmlChildEx(aQtdVol[nX],"_QVOL")) == "O"
			nQtdVol += Val(aQtdVol[nX]:_QVol:TEXT)
		EndIf
	Next nX
		
	//----------------------------------------------------------------------------------
	//³Pesquisa O Serviço e tipo de transporte contratado pelo Tomador do Serviço
	//----------------------------------------------------------------------------------	
	TMSPesqServ('DE5', cCliDev, cLojDev, ,	, @aItContrat, .F.,,.T.)   	
	If !Empty(@aItContrat)       
		cSerVic := aItContrat[1,3]
		cSerTms := Posicione ('DC5',1,xFilial('DC5')+aItContrat[1,3],'DC5_SERTMS')
		cTipTra := DC5->DC5_TIPTRA
	Else	
		nNumDet 	+= 1                                         
		cDetalhe += Str(nNumDet,1)+"º " + STR0001 //--Erro:
		cDetalhe += STR0009  + cCGCDev
		cMotivo  := IIf(Empty(cMotivo), STR0004,STR0010)//--""Gravacao EDI"//--Ocorreram erros na Importacao do XML.
		lRet 		:= .F.
	EndIf
	If ValType(XmlChildEx(oXML:_InfNfe:_Ide,"_DEMI")) == "O"
		dEmis := StoD(StrTran(AllTrim(oXML:_InfNfe:_Ide:_DEmi:Text),"-",""))
	ElseIf ValType(XmlChildEx(oXML:_InfNfe:_Ide,"_DHEMI")) == "O"
		dEmis := StoD(StrTran(Substr((oXML:_InfNfe:_Ide:_DhEmi:Text),1,10),"-",""))
	EndIf

	If lRet
		DE5->(DbSetOrder(1))
		If !DE5->(DbSeek(xFilial("DE5") + PadR(cCGCRem, Len(DE5->DE5_CGCREM)) + cDoc + cSerie ) )
			//-----------------------------------------
			//³Monta Array e chama ExecAuto do TMSAE55³
			//-----------------------------------------
			Aadd(aHeadDE5,{"DE5_CGCREM" 	,cCGCRem																								, Nil	}) //CGC Remetente
			Aadd(aHeadDE5,{"DE5_DTAEMB"	,dDataBase																							, Nil	})  //Data Embarque
			Aadd(aHeadDE5,{"DE5_CGCDES"	,cCGCDes																								, Nil })  //CGC Destinatário
			Aadd(aHeadDE5,{"DE5_CGCDEV"	,cCGCDev																								, Nil })  //CGC Devedor
			Aadd(aHeadDE5,{"DE5_TIPFRE"	,IIf(cTpFrete == "0","1"	 ,If(cTpFrete=='1',"2",""))								, Nil	})  //Tipo de Frete (1=CIF,2=FOB)
			Aadd(aHeadDE5,{"DE5_DOC"		,cDoc																									, Nil	})  //Numero da Nf-e
			Aadd(aHeadDE5,{"DE5_SERIE"	   ,cSerie													 											, Nil	})  //Serie da NF
			Aadd(aHeadDE5,{"DE5_EMINFC"	,dEmis						, Nil	})  //Emissão Nota Fiscal do Cliente
			Aadd(aHeadDE5,{"DE5_NFEID"		,Right(AllTrim(oXML:_InfNfe:_Id:Text),44)													, Nil	})  //CHAVE DA NF-E
			Aadd(aHeadDE5,{"DE5_CFOPNF"	,AllTrim(cCFOP)	 																				, Nil	})  //CFOP DO PRODUT*/
			Aadd(aHeadDE5,{"DE5_SEQEND"	,cSeqEnd																								, Nil})	 //Sequencia de Endereco
			Aadd(aHeadDE5,{"DE5_TIPTRA"	,cTipTra         																					, Nil})	 //Tipo de Transporte
			Aadd(aHeadDE5,{"DE5_SERTMS"	,cSerTms         																					, Nil})	 //Servico de Transporte
			Aadd(aHeadDE5,{"DE5_SERVIC"	,cSerVic         																					, Nil})	 //Servico de Transporte
		
			nTamProd := Len(aProdutos)
			
			If !SuperGetMV ('MV_PRDDIV',.F.,.F.) .And. nTamProd > 1	//--Se o MV_PRDDIV estiver ativo importa todos os produtos da NF-e, caso contrario importa apenas o primeiro Produto		
				aItemDE5 := {}                			
				Aadd( aItemDE5, {"DE5_CODPRO"	,cProgen																												, Nil	} )  //Produto   
				Aadd( aItemDE5, {"DE5_CODEMB"	,Posicione('SB1',1,xFilial('SB1')+cProgen,IIf (aProdutos[1,5] == '2','B1_SEGUM','B1_UM'))	, Nil	} )  //Embalagem do Primeiro Produto
				Aadd( aItemDE5, {"DE5_VALOR"	,Val(oXML:_InfNfe:_Total:_IcmsTot:_vNF:Text)															 	, Nil	} )  //Valor da NF-e
				Aadd( aItemDE5, {"DE5_QTDVOL"	,nQtdVol, Nil	} )  //Qtde de Volumes
				Aadd( aItemDE5, {"DE5_PESO"  	,Iif(nPesoB >= nPesoL, nPesoB, nPesoL), Nil	} )  //Peso - considera o maior 
				Aadd(aColsDE5,aClone(aItemDE5))
				
			Else //--Se o parametro estiver habilitado ou existir apenas um produto pega os dados de todos os produtos existentes no XML
				For nX := 1 To nTamProd
					aItemDE5 := {} 								
					If (Empty(aProdutos[nX,1]))
						cCodPro := cProGen
						cCodEmb := Posicione('SB1',1,xFilial('SB1')+cProgen,IIf (aProdutos[1,5] == '2','B1_SEGUM','B1_UM'))
						If Len(aProdutos) > 1
							nVlrPrd :=  Val(oXML:_InfNfe:_Det[nX]:_PROD:_vPROD:Text)
						Else
							nVlrPrd :=  Val(oXML:_InfNfe:_Det:_PROD:_vPROD:Text)
						EndIf
					Else
						cCodPro := aProdutos[nx,1]
						cCodEmb := aProdutos[nx,2]
						nVlrPrd := aProdutos[nx,4]
					EndIf
					nPosPro := Ascan(aColsDE5,{|x|Alltrim(x[1,2])==AllTrim(cCodPro)})				
					If nPosPro > 0
						aColsDE5[nPosPro,3,2] += nVlrPrd				
					Else	
						Aadd( aItemDE5, {"DE5_CODPRO"	,cCodPro, Nil} )  //Produto   
						Aadd( aItemDE5, {"DE5_CODEMB"	,cCodemb	, Nil} )  //Cod.Embalagem   
						Aadd( aItemDE5, {"DE5_VALOR"	,nVlrPrd , Nil} )  //Valor da NF-e
						If nX == 1  //Executa somente a primeira vez
							Aadd( aItemDE5, {"DE5_QTDVOL"	,nQtdVol , Nil} )  //Qtd Volumes
							Aadd( aItemDE5, {"DE5_PESO"		,Iif(nPesoB >= nPesoL, nPesoB, nPesoL) , Nil} )  //Peso - considera o maior
						EndIf	
						Aadd(aColsDE5,aClone(aItemDE5))                             
					EndIf	
					
				Next nX								
			
			EndIf							
			
			If ExistBlock("TME80IMP")
				lRet := ExecBlock("TME80IMP",.F.,.F.,{oXML,aHeadDE5,nOpcx,aColsDE5, "2"})				
			EndIf			
			
			If lRet			
				Begin Transaction					
					MSExecAuto({|x,y,z| TMSAE55(x,y,z)},aHeadDE5,nOpcx,aColsDE5)					
				End Transaction
			EndIf
				
			If lMsErroAuto
				nNumDet 	+= 1
				cDetalhe += Str(nNumDet,1)+"º " + STR0001 //--Erro:
				aErroAuto := GetAutoGRLog()
				For nCount := 1 To Len(aErroAuto)
					cDetalhe += StrTran(StrTran(aErroAuto[nCount],"<",""),"-","") + (" ")
				Next nCount         		
				cMotivo  := IIf(Empty(cMotivo), STR0004,STR0010)//--""Gravacao EDI"//--Ocorreram erros na Importacao do XML.
				lRet := .F. 
			EndIf
		Else
			lRet := .F.
			cMotivo  := "NF JA IMPORTADA: " + cCGCRem +"/"+ cDoc +"-"+ cSerie
			Conout( "NF JA IMPORTADA: " + cCGCRem +"/"+ cDoc +"-"+ cSerie)
		EndIf
	EndIf
EndIf	

aHeadSA1	:= aSize(aHeadSA1, 0)
aHeadSA1	:= Nil
aHeadDUL 	:= aSize(aHeadDUL, 0)
aHeadDUL 	:= Nil
aHeadDE5 	:= aSize(aHeadDE5, 0)
aHeadDE5 	:= Nil
aColsDE5 	:= aSize(aColsDE5, 0)
aColsDE5 	:= Nil
aItemDE5	:= aSize(aItemDE5, 0)
aItemDE5	:= Nil
aQtdVol		:= aSize(aQtdVol, 0)
aQtdVol		:= Nil
aProdutos 	:= aSize(aProdutos, 0)
aProdutos 	:= Nil

oXml		:= Nil
oAuxXml		:= Nil
oXmlRem		:= Nil
oXmlDes		:= Nil

RestArea(aArea)
Return ( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |SchdTMSCol ºAutor  ³FABIO MARCHIORI SAMPº Data ³  08/12/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para ser schedulada e processar a importacao dos     º±±
±±º          ³ arquivos TOTVS Colaboracao 2.0                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aParam: array de parametros recebidos do schedule Protheus. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGATMS                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SchdTMSCol(aParam)
Local aProc		:= {}
Local aErros	:= {}
Local aXMLs		:= {}
Local aErroERP 	:= {}
Local aDocs		:= {"198"} //Recebimento NF-e do Transportador
Local nX		:= 1
Local nY		:= 1
Local lOk		:= .F.
Local oColab	:= NIL

For nX := 1 To Len(aDocs)    
	oColab 			:= ColaboracaoDocumentos():New()
	oColab:cQueue 	:= aDocs[nX]
	oColab:cModelo 	:= ""
	oColab:cTipoMov := '2'
	oColab:cFlag 	:= '0'
	oColab:cFilProc := cFilAnt
	
	oColab:buscaDocumentosFilial()
	
	If !Empty(oColab:aNomeArq)
		aXMLs := oColab:aNomeArq
				
		For nY := 1 To Len(aXMLs)
			oColab:cNomeArq := aXMLs[nY,1]
			oColab:cFlag := '0'
			oColab:Consultar()
			cXml := oColab:cXmlRet
			oColab:cNomeArq := aXMLs[nY,1]
           	lOk :=  ImpXML_NFe(aXMLs[nY,1],.T.,@aProc,@aErros,.T.,,,cXml,@aErroErp)     
			
			If lOk
				oColab:cFlag := '1'
			Else
				If !Empty(aErros)
					oColab:cFlag := '2'
				Else
					oColab:cFlag := '0'
				Endif
				If !Empty(aErroERP)
					oColab:cCodErrErp := aErroERP[1][2]
					oColab:gravaErroErp()
				Endif
			Endif
			oColab:FlegaDocumento()
		Next nY
	Endif
	
	//-- Dispara M-Messenger para erros (evento 052)
	If !Empty(aErros)
		MEnviaMail("052",aErros)
		aErros	:= {}
	EndIf
	
	//-- Dispara M-Messenger para docs disponiveis (evento 053)
	If !Empty(aProc)
		MEnviaMail("053",aProc)
		aProc	:= {}
	EndIf

	aXMLs 	:= {}
	oColab	:= NIL
Next nX

Return	 

#INCLUDE 'Protheus.ch'
#INCLUDE 'FWMVCDEF.ch'
#INCLUDE 'TOPConn.ch'
#INCLUDE 'TMSAE80.ch'
#INCLUDE "FWCOMMAND.CH"     
#INCLUDE "FILEIO.CH"    
Static lTMSItCt

//----------------------------------------------------------
/*	 Integração Totvs Colaboração Notas Fiscais de Clientes
@author  	Leandro Paulino
@version 	P11 R1.7
@build		7.00.111010P
@since 		15/06/2012
@return 	Nil														  	  */
//----------------------------------------------------------
Function TMSAE80(aParam,cParEmp,cParFil)

Local aFiles  	:= {}
Local nX	 		:= 0
Local aProc		:= {}
Local aErros		:= {}
Local lNewColab
Local nHandle		:= 0
Local nLength		:= 0
Local aFilDest	:= {"","","","",""}	// Variavel passada pela funcionalidade de solucao de conflitos COMXCOL
Local cXMLOri		:= ""
Local lConvAsc	:= FindFunction("ConvAsc")
Local lDE5    	:= .F.	

If IsSrvUnix()
	Private DIRXML    := "XMLNFE/"
	Private DIRALER   := "NEW/"
	Private DIRLIDO   := "OLD/"
	Private DIRERRO   := "ERR/" 
Else
	Private DIRXML    := "XMLNFE\"
	Private DIRALER   := "NEW\"
	Private DIRLIDO   := "OLD\"
	Private DIRERRO   := "ERR\" 
EndIf
Begin Sequence

	If !Empty(cParEmp) .And. !Empty(cParFil)
		aParam := {cParEmp,cParFil}
	ElseIf Empty(aParam) .Or. ValType(aParam) != "A" .Or. Len(aParam) < 2
		Break
	EndIf
	
	RpcSetType(3)
	If RpcSetEnv(aParam[1],aParam[2],,,"TMS","TMSAE80")    
		
		If ValType(lTMSItCt) == "U"
			lTMSItCt    := Iif(FindFunction("TmsUniNeg"),TmsUniNeg(),.F.)
		EndIf
		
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
				TmsLogMsg("WARN",STR0005) //--Este ambiente não está licenciado para uso de TOTVS Colaboração.
			EndIf	
		
			//---------------------------------------------------------
			//³ Processa importacao dos arquivos baixados		      ³
			//---------------------------------------------------------
			If IsSrvUnix()				
				aFiles := Directory("/" +DIRXML +DIRALER +"*.xml")				
				If !len(aFiles) >= 1
                 aFiles := Directory("/" +DIRXML +DIRALER +"*.XML")
				EndIf 
			Else
				aFiles := Directory("\" +DIRXML +DIRALER +"*.xml")             
			EndIf
			For nX := 1 To Len(aFiles)
				cXml := ""						
				If File(DIRXML + DIRALER +aFiles[nX,1]) .And. LockByName(aFiles[nX,1], .T., .F.)
					lDE5 := .T.
					nHandle := FOpen(DIRXML + DIRALER +aFiles[nX,1])
					nLength := FSeek(nHandle,0,FS_END)
					FSeek(nHandle,0)
					If nHandle > 0
						FRead(nHandle, cXMLOri, nLength)
						FClose(nHandle)
						
						If !Empty(cXMLOri)
							
							If SubStr(cXMLOri,1,1) != "<"
								nPosPesq := At("<",cXMLOri)
								cXMLOri  := SubStr(cXMLOri,nPosPesq,Len(cXMLOri))	// Remove caracteres estranhos antes da abertura da tag inicial do arquivo
							EndIf
							
							cXML := DecodeUTF8(cXMLOri)
							
							If Empty(cXML)
								cXML := cXMLOri
							EndIf
							
							If lConvAsc
								cXML := ConvAsc(cXML) //remove acentuação
							EndIf
							
							cXML := A140IRemASC(cXML)	//remove caracteres especiais não aceitos pelo encode
						
							cXML := EncodeUtf8(cXML)
							
							If Empty(cXML)
								cXML := cXMLOri
							EndIf
						EndIf 
					Endif					
				
					If !Empty(cXML) 
						TmsLogMsg(,"Leitura Arquivo: " + aFiles[nX,1])
						ImpXML_NFe(aFiles[nX,1],.T.,@aProc,@aErros,lDE5,,,cXml)			
						
						If !lNewColab .And. Len(aErros) > 0 
							//-- Move arquivo para pasta dos erros
							Copy File &(DIRXML+DIRALER+aFiles[nX,1]) To &(DIRXML+DIRERRO+aFiles[nX,1])
							FErase(DIRXML+DIRALER+aFiles[nX,1])													
						ElseIf !lNewColab .And. Len(aErros) == 0
							//-- Move arquivo para pasta dos processados	pelo SIGATMS
							Copy File &(DIRXML+DIRALER+aFiles[nX,1]) To &(DIRXML+DIRLIDO+aFiles[nX,1])
							FErase(DIRXML+DIRALER+aFiles[nX,1])							
						EndIf	
						UnLockByName(aFiles[nX,1], .T., .F.)		
					EndIf		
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

@param 		oAE80XML		Objeto com o Parser do XML da NF do Cliente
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
Function TMSAE80Inc(oAE80XML,nTipo,aProdutos,cCFOP,cMotivo,nNumDet,cDetalhe,cSeqEnd)

Local aArea		:= GetArea()
Local nCount  	:= 0		
Local aHeadSA1	:= {}   
Local aHeadDUL 	:= {}                      
Local aHeadDE5 	:= {}    
Local cEndereco	:= ""
Local lRet			:= .T.
Local oXmlDes		:= Nil   
Local oXmlRem		:= Nil 
Local oXmlExp       := Nil //-- Usado quando existir a tag <retirada>
Local oXmlRec       := Nil //-- Usado quando existir a tag <entrega>
Local cCGCRem		:= ""
Local cCGCDes		:= ""
Local cCGCExp       := "" //-- Expedidor
Local cCGCRec       := "" //-- Recebedor
Local oAuxXML		:= Nil  
Local oAE80XMLDes	:= Nil
Local cCdrDes		:= ""      
Local cTpFrete 	:= ""
Local aColsDE5 	:= {}
Local aItemDE5	:= {}
Local nOpcx		:= 3                     
Local nX		   	:= 0
Local nTamProd 	:= 0
Local cCGCDev  	:= ""
Local cCliDev  	:= ""
Local cLojDev		:= ""                                   
Local aItContrat 	:= ''                         
Local cProGen		:= SuperGetMV('MV_PROGEN',.F.,"")
Local cCodPro		:= ''
Local cCodEmb 	:= ''
Local nQtdVol 	:= 0
Local nPosPro		:= 0					
Local nVlrPrd		:= 0
Local nPesoL		:= 0
Local nPesoB		:= 0     
Local lRet			:= .T.
Local aQtdVol		:= {}
Local dEmis		:= CtoD("//")
Local cPais		:= ""
Local cDDD			:= ""
Local cTel			:= ""
Local aCli			:= {}
Local lINSCEDI		:= SuperGetMv( "MV_INSCEDI", .F., .F. ) .And. FindFunction("TMS75IEDI")	//-- Parametro da Importação do EDI pela Incrição estadual do Destinatario.
Local cDoc			:= ""
Local cSerie		:= "" 
Local lDE5PESLIQ := DE5->(ColumnPos("DE5_PESLIQ")) > 0

Private lAutoErrNoFile	:= .T.
Private lMsErroAuto		:= .F.
Private INCLUI := .T. //Variavel necesseria para o ExecAuto identificar que se trata de uma inclusao
Private ALTERA := .F. //Variavel necesseria para o ExecAuto identificar que se trata de uma inclusao

Default oAE80XML 		:= Nil
Default nTipo 	:= 1
Default cCFOP 	:= ""
Default cMOtivo	:= ""
Default cDetalhe	:= ""                  
Default cSeqEnd	:= ""
Default nNumDet	:= 0
Default aProdutos	:= {}


If nTipo == 1                                      
	oAE80XML 		:= XmlChildEx(oAE80XML,"_DEST")	
	oAuxXml 	:= XmlChildEx(oAE80XML,"_ENDERDEST")  
ElseIf nTipo == 2 	                        
	oAuxXml	:= XmlChildEx(oAE80XML,"_EMIT")
	oAE80XMLDes	:= XmlChildEx(oAE80XML,"_DEST")
	oAE80XML		:= XmlChildEx(oAE80XML,"_ENTREGA")		
ElseIf nTipo == 3                       
	oAuxXml	:= XmlChildEx(oAE80XML,"_INFNFE")
	oXmlRem	:= XmlChildEx(oAuxXml,"_EMIT")
	oXmlDes	:= XmlChildEx(oAuxXml,"_DEST")
    //-- Tags do Recebedor e Expedidor
    oXmlExp := XmlChildEx(oAuxXml,"_RETIRADA")
    oXmlRec := XmlChildEx(oAuxXml,"_ENTREGA")
EndIf	

If nTipo == 1
	If ValType(XmlChildEx(oAuxXml,"_CPAIS")) == "O"
		cPais := SubsTr(oAuxXml:_cPais:Text,1,3)
	EndIf
	
	
	If XmlChildEx(oAE80XML,"_CNPJ") # Nil
		cCgcDes := oAE80XML:_CNPJ:TEXT
	ElseIf XmlChildEx(oAE80XML,"_CPF") # Nil
		cCgcDes := oAE80XML:_CPF:TEXT
	EndIf
	
	If XmlChildEx(oAE80XML,"_TELEFONE") # Nil
		cDDD := SubStr(oAE80XML:_TELEFONE:TEXT, 1, 3)
		cTel := SubStr(oAE80XML:_TELEFONE:TEXT, 4, Len( AllTrim( oAE80XML:_TELEFONE:TEXT ) ) )
	Else
		cDDD := "999"
		cTel := "99999999"
	EndIf

	cCdrDes := Posicione("DUY",6,xFilial("DUY")+oAuxXml:_UF:Text+SubsTr(oAuxXml:_cMun:Text,3,5),"DUY_GRPVEN")	
	
	Aadd(aHeadSA1,{"A1_NOME"	, oAE80XML:_xNome:Text																	, Nil })
	Aadd(aHeadSA1,{"A1_PESSOA"	, If(XmlChildEx(oAE80XML,"_CNPJ") # NIL,"J","F")									, Nil })   
	Aadd(aHeadSA1,{"A1_NREDUZ"  , SubStr(oAE80XML:_xNome:Text,1,20) 												, Nil })
	Aadd(aHeadSA1,{"A1_END"  	, oAuxXml:_xLgr:Text + ", " + oAuxXml:_Nro:Text								, Nil })
	Aadd(aHeadSA1,{"A1_TIPO"  	, If(XmlChildEx(oAE80XML,"_CNPJ") # NIL,"R","F")									, Nil })   
	Aadd(aHeadSA1,{"A1_EST"  	, oAuxXml:_UF:Text						 										, Nil })
	Aadd(aHeadSA1,{"A1_COD_MUN" , SubsTr(oAuxXml:_cMun:Text,3,5)			  									, Nil })
	Aadd(aHeadSA1,{"A1_MUN"  	, oAuxXml:_xMun:Text																, Nil })
	Aadd(aHeadSA1,{"A1_BAIRRO"  , oAuxXml:_xBairro:Text															, Nil })   
	Aadd(aHeadSA1,{"A1_CEP"  	, oAuxXml:_Cep:Text																, Nil })   
	Aadd(aHeadSA1,{"A1_DDD"  	, cDDD                          							  					, Nil })   			
	Aadd(aHeadSA1,{"A1_TEL"  	, cTel		                     							  					, Nil })   				                                                                                    		
	Aadd(aHeadSA1,{"A1_PAIS"  	, cPais							  												, Nil })   			
	Aadd(aHeadSA1,{"A1_CGC" 		, cCgcDes																			, Nil })
	Aadd(aHeadSA1,{"A1_INSCR"	, If(XmlChildEx(oAE80XML,"_IE") # NIL, oAE80XML:_IE:TEXT,"" )						, NIL })
	Aadd(aHeadSA1,{"A1_CDRDES" 	, cCdrDes	                     							  					, Nil })   				                                                                                    	
	
	VarInfo("aHeadSA1",aHeadSA1)
	
	MSExecAuto({|x,y| MATA030(x,y)},aHeadSA1,3)
		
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
	If lINSCEDI .And. DE5->(ColumnPos('DE5_INSCRE')) > 0 .And. DE5->(ColumnPos('DE5_INSDES')) > 0 .And. DE5->(ColumnPos('DE5_INSDEV')) > 0 
		If SA1->(dbSeek(xFilial("SA1")+If(XmlChildEx(oAE80XMLDes,"_CNPJ") # NIL,oAE80XMLDes:_CNPJ:TEXT,oAE80XMLDes:_CPF:TEXT)))
			cCgcDes := oAE80XMLDes:_CNPJ:TEXT
			cIEDes  := oAE80XMLDes:_IE:TEXT
			aCli 	 := TMS75IEDI(cCgcDes,cIEDes )
			If !Empty(aCli)
				Aadd(aHeadDUL,{"DUL_CODCLI", aCli[1]	    			 		 				, Nil })
				Aadd(aHeadDUL,{"DUL_LOJCLI", aCli[2]						 			    	, Nil })
				Aadd(aHeadDUL,{"DUL_NOME" 	, SA1->A1_NOME    				 				, Nil })
				Aadd(aHeadDUL,{"DUL_END"	, oAE80XML:_xLgr:Text + ', ' + oAE80XML:_nro:Text 		, Nil })
				Aadd(aHeadDUL,{"DUL_BAIRRO", oAE80XML:_xBairro:Text								, Nil })   
				Aadd(aHeadDUL,{"DUL_MUN"	, oAE80XML:_xMun:Text										, Nil })
				Aadd(aHeadDUL,{"DUL_EST", oAE80XML:_UF:Text										, Nil })   
				Aadd(aHeadDUL,{"DUL_CODMUN", SubsTr(oAE80XML:_cMun:Text,3,5)					, Nil }) 

				//-- Atualiza o campo ref.ao redespacho já que passou a ser utilizado para o preenchimento do Recebedor na entrada de NF Cliente(TMSA050)
				If XmlChildEx(oAE80XML,"_CNPJ") <> NIL
					aCli := TMS75IEDI(oAE80XML:_CNPJ:TEXT)
					If !Empty(aCli)
						Aadd(aHeadDUL,{"DUL_CODRED",aCli[1]            ,NIL})
						Aadd(aHeadDUL,{"DUL_LOJRED",aCli[2]            ,NIL})
						Aadd(aHeadDUL,{"DUL_CGC"   ,oAE80XML:_CNPJ:TEXT,NIL})
					EndIf
				EndIf
				
				cCgcDes := ""
				cIEDes  := "" 
				aCli	 := aSize(aCli, 0)
			EndIf
		EndIf
	Else
		If SA1->(dbSeek(xFilial("SA1")+If(XmlChildEx(oAuxXml,"_CNPJ") # NIL,oAuxXml:_CNPJ:TEXT,oAuxXml:_CPF:TEXT)))
			Aadd(aHeadDUL,{"DUL_CODCLI", SA1->A1_COD				 		 				, Nil })
			Aadd(aHeadDUL,{"DUL_LOJCLI", SA1->A1_LOJA						 				, Nil })
			Aadd(aHeadDUL,{"DUL_NOME" 	, SA1->A1_NOME    				 				, Nil })
			Aadd(aHeadDUL,{"DUL_END"	, oAE80XML:_xLgr:Text + ', ' + oAE80XML:_nro:Text 		, Nil })
			Aadd(aHeadDUL,{"DUL_BAIRRO", oAE80XML:_xBairro:Text								, Nil })   
			Aadd(aHeadDUL,{"DUL_MUN"	, oAE80XML:_xMun:Text										, Nil })
			Aadd(aHeadDUL,{"DUL_EST", oAE80XML:_UF:Text										, Nil })   
			Aadd(aHeadDUL,{"DUL_CODMUN", SubsTr(oAE80XML:_cMun:Text,3,5)					, Nil })  
			//-- Atualiza o campo ref.ao redespacho já que passou a ser utilizado para o preenchimento do Recebedor na entrada de NF Cliente(TMSA050)
			If XmlChildEx(oAE80XML,"_CNPJ") <> NIL
				aCli := TMS75IEDI(oAE80XML:_CNPJ:TEXT)
				If !Empty(aCli)
					Aadd(aHeadDUL,{"DUL_CODRED",aCli[1]            ,NIL})
					Aadd(aHeadDUL,{"DUL_LOJRED",aCli[2]            ,NIL})
					Aadd(aHeadDUL,{"DUL_CGC"   ,oAE80XML:_CNPJ:TEXT,NIL})
				EndIf
			EndIf
		EndIf 		
    EndIf
    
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
	
ElseIf nTipo == 3

	If ExistBlock("TME80IMP")
		lRet := ExecBlock("TME80IMP",.F.,.F.,{oAE80XML,aHeadDE5,nOpcx,aColsDE5, "1"})				
	EndIf	
		
    If lINSCEDI .And. DE5->(ColumnPos('DE5_INSCRE')) > 0 .And. DE5->(ColumnPos('DE5_INSDES')) > 0 .And. DE5->(ColumnPos('DE5_INSDEV')) > 0 
	    
	    //--Busca CNPJ do remetente                                          
	    If XmlChildEx(oXmlRem,"_CNPJ") # NIL                               
			cCgcRem := oXmlRem:_CNPJ:TEXT
		ElseIf XmlChildEx(oXmlRem,"_CPF") # NIL
			cCgcRem	:= oXmlRem:_CPF:TEXT	
		EndIf

		//--Busca IE do remetente
		IF XmlChildEx(oXmlRem,"_IE") # NIL 
			cIERem  := oXmlRem:_IE:TEXT
		Else
			cIERem  := "ISENTO"
		EndIF
				
		//--Busca CNPJ do destinatario
		If XmlChildEx(oXmlDes,"_CNPJ") # NIL
			cCgcDes := oXmlDes:_CNPJ:TEXT
		ElseIf XmlChildEx(oXmlDes,"_CPF") # NIL
			cCgcDes :=oXmlDes:_CPF:TEXT
		EndIf	
		//--Busca IE do destinatario	
		IF XmlChildEx(oXmlDes,"_IE") # NIL 
			cIEDes  := oXmlDes:_IE:TEXT
		Else
			cIEDes  := "ISENTO"
		EndIF                    
		
		cDoc     := StrZero(Val(AllTrim(oAuxXml:_Ide:_nNF:Text)),TamSx3("F1_DOC")[1])
		cSerie   := AllTrim(oAuxXml:_Ide:_Serie:Text)
		
		//--Busca tipo de frete e define CNPJ e IE do devedor
		cTpFrete	:= AllTrim(oAuxXml:_TRANSP:_modFrete:Text)
		cCGCDev  :=IIf(cTpFrete =='0' ,cCgcRem,If(cTpFrete=='1',cCgcDes,""))
		cIEDev	 :=IIf(cTpFrete =='0' ,cIERem,If(cTpFrete=='1',cIEDes,""))
		
		//--Busca codigo e loja do devedor pelo CNPJ e IE
		dbSelectArea("SA1")
		SA1->(dbSetOrder(3))
		IF SA1->(dbSeek(xFilial("SA1")+cCGCDev))
			While !SA1->(EOF()) .AND. SA1->A1_CGC = cCGCDev
				IF SA1->A1_INSCR = cIEDev
					cCliDev  	:= SA1->A1_COD
					cLojDev 	:= SA1->A1_LOJA
				    Exit
				EndIF            
				SA1->(dbSkip())
			EndDO
		EndIF 
    Else  
    	//--Busca CNPJ do remetente                                          
	    If XmlChildEx(oXmlRem,"_CNPJ") # NIL                               
			cCgcRem := oXmlRem:_CNPJ:TEXT
		ElseIf XmlChildEx(oXmlRem,"_CPF") # NIL
			cCgcRem	:= oXmlRem:_CPF:TEXT	
		EndIf
		//--Busca CNPJ do destinatario
		If XmlChildEx(oXmlDes,"_CNPJ") # NIL
			cCgcDes := oXmlDes:_CNPJ:TEXT
		ElseIf XmlChildEx(oXmlDes,"_CPF") # NIL
			cCgcDes :=oXmlDes:_CPF:TEXT	
		EndIf
		cDoc     := StrZero(Val(AllTrim(oAuxXml:_Ide:_nNF:Text)),TamSx3("F1_DOC")[1])
		cSerie   := AllTrim(oAuxXml:_Ide:_Serie:Text)
		cTpFrete := AllTrim(oAuxXml:_TRANSP:_modFrete:Text)
		cCGCDev  := IIf(cTpFrete =='0' ,cCgcRem,If(cTpFrete=='1',cCgcDes,""))
		cCliDev  := Posicione('SA1',3,xFilial('SA1')+cCGCDev,'A1_COD')
		cLojDev  := SA1->A1_LOJA
	EndIf

    //-- Busca o CNPJ do Expedidor
    If ValType(oXMLEXP) <> "U"
        If XmlChildEx(oXmlExp,"_CNPJ") <> NIL
            cCGCExp := oXmlExp:_CNPJ:TEXT
        ElseIf XmlChildEx(oXmlExp,"_CPF") <> NIL
            cCGCExp := oXmlExp:_CPF:TEXT
        EndIf
    EndIf

    //-- Busca o CNPJ do Recebedor
    If ValType(oXMLREC) <> "U"
        If XmlChildEx(oXmlRec,"_CNPJ") <> NIL
            cCGCRec := oXmlRec:_CNPJ:TEXT
        ElseIf XmlChildEx(oXmlRec,"_CPF") <> NIL
            cCGCRec := oXmlRec:_CPF:TEXT
        EndIf
    EndIf
	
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
	TMSPesqServ('DE5'/*cAlias*/, cCliDev /*cCodCli*/, cLojDev /*cLojCli*/,    /*cSerTMS*/,  /*cTipTra */,  @aItContrat/*aItContrat*/;
							   ,.F.      /*lMostra*/,         /*cTipFre*/, .T./*lRotAuto*/, /*cDocTms */,             /*lChkCliGen*/, /*cTabFre   */;
						       ,         /*cTipTab*/,         /*cVigCon*/,    /*lHelp   */, /*cCdrOri */,             /*cCdrDes   */, /*lPortalTMS*/;
						       ,         /*lRateio*/,         /*cBACRAT*/,    /*cCRIRAT */, /*cPRORAT */,             /*cTABRAT   */, /*cTIPRAT   */;
						       ,         /*cCodNeg*/,         /*cCampo */, .T./*lEDI*/)   	
						      
	cCodNeg := ""
	cSerVic := ""
	cSerTms := ""
	cTipTra := ""
	If !Empty(@aItContrat)
	    If lTMSItCt .And. Len(aItContrat[1]) > 5
	    	cCodNeg := aItContrat[1,6]
	    EndIf
      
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
	If ValType(XmlChildEx(oAE80XML:_InfNfe:_Ide,"_DEMI")) == "O"
		dEmis := StoD(StrTran(AllTrim(oAE80XML:_InfNfe:_Ide:_DEmi:Text),"-",""))
	ElseIf ValType(XmlChildEx(oAE80XML:_InfNfe:_Ide,"_DHEMI")) == "O"
		dEmis := StoD(StrTran(Substr((oAE80XML:_InfNfe:_Ide:_DhEmi:Text),1,10),"-",""))
	EndIf

	If lRet
		DE5->(DbSetOrder(1))
		If !DE5->(DbSeek(xFilial("DE5") + PadR(cCGCRem, Len(DE5->DE5_CGCREM)) + cDoc + cSerie ) )
			//-----------------------------------------
			//³Monta Array e chama ExecAuto do TMSAE55³
			//-----------------------------------------
			Aadd(aHeadDE5,{"DE5_CGCREM" 	,cCGCRem																						, Nil	}) //CGC Remetente
			Aadd(aHeadDE5,{"DE5_DTAEMB"	,dDataBase																							, Nil	})  //Data Embarque
			Aadd(aHeadDE5,{"DE5_CGCDES"	,cCGCDes																							, Nil  })  //CGC Destinatário
			Aadd(aHeadDE5,{"DE5_CGCDEV"	,cCGCDev																							, Nil  })  //CGC Devedor
			Aadd(aHeadDE5,{"DE5_TIPFRE"	,IIf(cTpFrete == "0","1"	 ,If(cTpFrete=='1',"2",""))											, Nil	})  //Tipo de Frete (1=CIF,2=FOB)
			Aadd(aHeadDE5,{"DE5_DOC"		,cDoc																								, Nil	})  //Numero da Nf-e
			Aadd(aHeadDE5,{"DE5_SERIE"	   ,cSerie													 										, Nil	})  //Serie da NF
			Aadd(aHeadDE5,{"DE5_EMINFC"	,dEmis						, Nil	})  //Emissão Nota Fiscal do Cliente
			Aadd(aHeadDE5,{"DE5_NFEID"		,Right(AllTrim(oAE80XML:_InfNfe:_Id:Text),44)													, Nil	})  //CHAVE DA NF-E
			Aadd(aHeadDE5,{"DE5_CFOPNF"	,AllTrim(cCFOP)	 																				, Nil	})  //CFOP DO PRODUT*/
			Aadd(aHeadDE5,{"DE5_SEQEND"	,cSeqEnd																							, Nil  })	 //Sequencia de Endereco
			Aadd(aHeadDE5,{"DE5_TIPTRA"	,cTipTra         																					, Nil  })	 //Tipo de Transporte
			Aadd(aHeadDE5,{"DE5_SERTMS"	,cSerTms         																					, Nil  })	 //Servico de Transporte
			If lTMSItCt
				Aadd(aHeadDE5,{"DE5_CODNEG"	,cCodNeg         																					, Nil})	 //Cód de negociacao
			EndIf
			Aadd(aHeadDE5,{"DE5_SERVIC"	,cSerVic         																					, Nil  })	 //Servico de Transporte
			
			If lINSCEDI .And. DE5->(ColumnPos('DE5_INSCRE')) > 0 .And. DE5->(ColumnPos('DE5_INSDES')) > 0 .And. DE5->(ColumnPos('DE5_INSDEV')) > 0
				Aadd(aHeadDE5,{"DE5_INSCRE"		,cIERem         																			, Nil}) //Inscricao estadual do remetente
				Aadd(aHeadDE5,{"DE5_INSDES"		,cIEDes        																			, Nil}) //Inscricao estadual do destinatario
				Aadd(aHeadDE5,{"DE5_INSDEV"		,cIEDev  																					, Nil}) //Inscricao estadual do devedor 
			EndIf

            //-- Adiciona o Expedidor / Recebedor 
            If DE5->(ColumnPos("DE5_CGCEXP")) > 0
                Aadd(aHeadDE5,{"DE5_CGCEXP"	,cCGCExp																							, Nil  })  //CGC Destinatário
            EndIf
            If DE5->(ColumnPos("DE5_CGCREC")) > 0
                Aadd(aHeadDE5,{"DE5_CGCREC"	,cCGCRec																							, Nil  })  //CGC Destinatário
            EndIf
			
			nTamProd := Len(aProdutos)			
			
			If !SuperGetMV ('MV_PRDDIV',.F.,.F.) .And. nTamProd > 1	//--Se o MV_PRDDIV estiver ativo importa todos os produtos da NF-e, caso contrario importa apenas o primeiro Produto		
				aItemDE5 := {}                			
				Aadd( aItemDE5, {"DE5_CODPRO"	,cProgen																												, Nil	} )  //Produto   
				Aadd( aItemDE5, {"DE5_CODEMB"	,Posicione('SB1',1,xFilial('SB1')+cProgen,IIf (aProdutos[1,5] == '2','B1_SEGUM','B1_UM'))	, Nil	} )  //Embalagem do Primeiro Produto
				Aadd( aItemDE5, {"DE5_VALOR"	,Val(oAE80XML:_InfNfe:_Total:_IcmsTot:_vNF:Text)															 	, Nil	} )  //Valor da NF-e
				Aadd( aItemDE5, {"DE5_QTDVOL"	,nQtdVol, Nil	} )  //Qtde de Volumes
				Aadd( aItemDE5, {"DE5_PESO"  	,Iif(nPesoB >= nPesoL, nPesoB, nPesoL), Nil	} )  //Peso - considera o maior 
				If lDE5PESLIQ
					Aadd( aItemDE5, {"DE5_PESLIQ"  	,nPesoL, Nil	} )  //DLOGTMS01-748 - Armazenamento do Peso Líquido
				EndIf
				Aadd(aColsDE5,aClone(aItemDE5))
				
			Else //--Se o parametro estiver habilitado ou existir apenas um produto pega os dados de todos os produtos existentes no XML
				For nX := 1 To nTamProd
					aItemDE5 := {} 								
					If (Empty(aProdutos[nX,1]))
						cCodPro := cProGen
						cCodEmb := Posicione('SB1',1,xFilial('SB1')+cProgen,IIf (aProdutos[1,5] == '2','B1_SEGUM','B1_UM'))
						If Len(aProdutos) > 1
							nVlrPrd :=  Val(oAE80XML:_InfNfe:_Det[nX]:_PROD:_vPROD:Text)
						Else
							nVlrPrd :=  Val(oAE80XML:_InfNfe:_Det:_PROD:_vPROD:Text)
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
							If lDE5PESLIQ
								Aadd( aItemDE5, {"DE5_PESLIQ"  	,nPesoL, Nil	} )  //DLOGTMS01-748 - Armazenamento do Peso Líquido
							EndIf
						EndIf	
						Aadd(aColsDE5,aClone(aItemDE5))                             
					EndIf	
					
				Next nX								
			
			EndIf							
			
			If ExistBlock("TME80IMP")
				lRet := ExecBlock("TME80IMP",.F.,.F.,{oAE80XML,aHeadDE5,nOpcx,aColsDE5, "2"})				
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
			nNumDet 	+= 1                                         
			cDetalhe += Str(nNumDet,1)+"º " + STR0001 //--Erro:
			cDetalhe += STR0009  + cCGCDev
			lRet := .F.
			cMotivo  := "NF JA IMPORTADA: " + cCGCRem +"/"+ cDoc +"-"+ cSerie
			TmsLogMsg(, "NF JA IMPORTADA: " + cCGCRem +"/"+ cDoc +"-"+ cSerie)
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

oAE80XML		:= Nil
oAE80XMLDes	:= Nil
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

#INCLUDE "PROTHEUS.CH"

Function TSM_XMLCONV(cXML,cIdEnt,cMail,lInverso,cErroSoap,cNFMod,aRespNfe,cUrl)

Local aProd     := {}
Local lRetorno  := .T.
Local lCdata	:= .F.
Local cDirSchema:= IIf(IsSrvUnix(),"/schemas/", "\schemas\")
Local cNewXML   := ""
Local cVersao   := "1.10"
Local cAviso    := ""
Local cErro     := ""
Local nX        := 0
Local aImp      := {{0,0},{0,0},{0,0},{0,0},{0,0},{0,0},{0,0},{0,0},{0,0,0,0,0}}
Local aTot      := {0,0,0,0,0}
Local lBreak    := .F.
Local bErro     := Nil
Local nHandle   := 0
Local cDepc 	:=""
Local cStr		:=""
Local nStr		:=0
Local nY        := 0
Local nV        := 0
Local cChave    := ""
Local nAmbiente := 0
Local cAmb		:=	""
Local cModal	:=	""
Local nTempo	:=	""
Local cVerDpec	:=	""
Local cAmbAnt	:=	""
Local cCRT		:=	""
Local aConting	:=	{}
Local oWS		:=	Nil	

Private cString := ""
Private oNFe

DEFAULT cMail   := ""
DEFAULT lInverso:= .F.
DEFAULT aRespNfe:= {}
DEFAULT cNFMod  := "55"

ProcParam(cIdEnt,cURL,@cAmb,@cModal,@cVersao,@nTempo,.F.,@cVerDpec,@cAmbAnt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Opcoes do parametro de modalidade da aplicacao                                                                                                          ³
//³                                                                                                                                                        ³
//³"1-Normal", "2-Contingência Off-line", "3-Contingência SCAN", "4-Ambiente Nacional", "5-Contingência DPEC", "6-Sefaz Virtual RS", "7-Contingencia FS-DA"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cModal$"2/3/5/7"
	oWS := WsSpedCfgNFe():New()
	oWS:cUSERTOKEN := "TOTVS"
	oWS:cID_ENT    := cIdEnt
	oWS:dDATEINIC	:=	Date()-30
	oWS:dDATEFIM	:=	Date()
	oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
	oWS:GetDateCont()
	aConting	:=	oWS:oWSGETDATECONTRESULT:oWSGETCONT
	        
	If Len(aConting)>0 .And. Empty(aConting[Len(aConting)]:DDATEFIM)
		aConting	:=	{aConting[Len(aConting)]:CCODCONT,;
			aConting[Len(aConting)]:CTIMEFIM,;
			aConting[Len(aConting)]:CTIMEINIC,;
			aConting[Len(aConting)]:CXMOTIVO,;
			aConting[Len(aConting)]:DDATEFIM,;
			aConting[Len(aConting)]:DDATEINIC}
	Else
		aConting	:=	{}
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico se foi enviado alguma clausula CDATA                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lCdata := IIF("CDATA" $ cXML,.T.,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se foi recebido um XML valido                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oNFe := XmlParser(cXML,"_",@cAviso,@cErro)
If Empty(cAviso) .And. Empty(cErro)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem do novo XML                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("oNFe:_TC_RPS")=="U" .And. Type("oNFe:_RPS")=="U"
		If Type("oNFe:_NFE:_INFNFE:_VERSAO:TEXT")=="U" .And. Type("oNFe:_CTE:_INFCTE:_VERSAO:TEXT")=="U"
		    
		    If Type("oNFe:_TC_INFRPS")=="U" .And. Type("oNFe:_INFRPS")=="U"
			    If oNFe:_INFNFE:_VERSAO:TEXT=="T02.00"
			    	cNFMod := AllTrim(oNFe:_INFNFE:_MODELO:TEXT)
			    Else
			    	cNFMod := "55"
			    EndIf
			Else
				cNFMod := "56"
			EndIf
		    Do Case
		    	Case cNFMod == "57"
		    		cXml     := XMLSaveStr(oNFe:_INFNFE:_CTE,.F.)
		    		lRetorno := .T.
		    		cMail    := "" //Provisorio
		    	Case cNFMod== "56"
					nAmbiente := Val(SpedGetMv("MV_AMBINSE",SPED001->ID_ENT))
					cURL := GetURLNSe(GetMunCod(SPED001->ID_ENT),Str(nAmbiente,1))
					lRetorno := .T.
					
					If "/bhiss-ws/"$cURL
						cXml := XMLSaveStr(oNFe:_INFRPS,.F.)
			   			cChave := GetUFCode(SPED001->UF)+SubStr(oNFe:_INFRPS:_DATAEMISSAO:TEXT,3,2)+SubStr(oNFe:_INFRPS:_DATAEMISSAO:TEXT,6,2)+Alltrim(SPED001->CNPJ)+"56"+StrZero(Val(oNFe:_INFRPS:_IDENTIFICACAORPS:_SERIE:TEXT),3)+StrZero(Val(oNFe:_INFRPS:_IDENTIFICACAORPS:_NUMERO:TEXT),9)+StrZero(Val(oNFe:_INFRPS:_IDENTIFICACAORPS:_NUMERO:TEXT),9)
			   			nY := At(">",cXml)//Posição inicial da tag InfRps
	           			nV := At("</InfRps>",cXml)//Posição final da tag InfRps
	           			cNewXML := '<InfRps Id="NSe'+cChave+'" xmlns="http://www.abrasf.org.br/nfse.xsd"'
			   		    cNewXML := cNewXML + SubStr(cXml,nY,nV-nY)+'</InfRps>'//Conteudo da Tag 
						cXml := cNewXML
					Elseif "issnetonline"$cURL
						cXml := XMLSaveStr(oNFe:_TC_INFRPS,.F.)
			   			cChave := GetUFCode(SPED001->UF)+SubStr(oNFe:_TC_INFRPS:_TC_DATAEMISSAO:TEXT,3,2)+SubStr(oNFe:_TC_INFRPS:_TC_DATAEMISSAO:TEXT,6,2)+Alltrim(SPED001->CNPJ)+"56"+StrZero(Val(oNFe:_TC_INFRPS:_TC_IDENTIFICACAORPS:_TC_SERIE:TEXT),3)+StrZero(Val(oNFe:_TC_INFRPS:_TC_IDENTIFICACAORPS:_TC_NUMERO:TEXT),9)+StrZero(Val(oNFe:_TC_INFRPS:_TC_IDENTIFICACAORPS:_TC_NUMERO:TEXT),9)
			   			nY := At(">",cXml)//Posição inicial da tag InfRps
	           			nV := At("</tc:InfRps>",cXml)//Posição final da tag InfRps
	           			cNewXML := '<tc:InfRps Id="NSe'+cChave+'" xmlns="http://www.issnetonline.com.br/webserviceabrasf/vsd/tipos_complexos.xsd" xmlns:tc="http://www.issnetonline.com.br/webserviceabrasf/vsd/tipos_complexos.xsd"'
			   		    cNewXML := cNewXML + SubStr(cXml,nY,nV-nY)+'</tc:InfRps>'//Conteudo da Tag 
						cXml := cNewXML
					Else
						lRetorno := .F.
					EndIf
					
		    		cMail    := "" //Provisorio
		    	OtherWise
		    		bErro     := ErrorBlock({|e| lBreak := .T. ,ErrNfeConv(e,cXML,cNewXML+cString,@cErroSoap)})
					Begin Sequence
						oNFe := oNFe:_infNFe
						cNewXML := ""
						cNewXML := XmlNfeIde(lInverso,cVersao,cIdEnt,oNFe:_Ide,oNFe:_Emit,IIf(Type("oNFe:_Cobr")=="U",Nil,oNFe:_Cobr),cUrl,cAmb,cModal,cVersao,cAmbAnt,aConting)
						cNewXML += XmlNfeEmit(cVersao,oNFe:_Emit,@cCRT)
						cNewXML += XmlNfeDest(cVersao,oNFe:_Dest,@cMail)
						cNewXML += XmlNfeRetirada(cVersao,IIf(Type("oNFe:_Retirada")=="U",Nil,oNFe:_Retirada))
						cNewXML += XmlNfeEntrega(cVersao,IIf(Type("oNFe:_Entrega")=="U",Nil,oNFe:_Entrega))
						
						If ValType(oNfe:_Det)=="A"
							aProd := oNfe:_Det
						Else
							aProd := {oNfe:_Det}
						EndIf
						For nX := 1 To Len(aProd)
							cNewXML += XmlNfeItem(cVersao,aProd[nX],@aImp,@aTot,lCdata,cCRT)
						Next nX
						cNewXml += XmlNfeTotal(cVersao,oNfe:_Total,@aImp,@aTot)
						cNewXml += XmlNfeTransp(cVersao,oNfe:_Transp)
						cNewXml += XmlNfeCob(cVersao,IIf(Type("oNFe:_Cobr")=="U",Nil,oNFe:_Cobr))
						cNewXml += XmlNfeInf(cVersao,IIf(Type("oNFe:_InfAdic")=="U",Nil,oNFe:_InfAdic),lCdata)
						cNewXml += XmlNfeExp(cVersao,IIf(Type("oNFe:_exporta")=="U",Nil,oNFe:_exporta))
						cNewXml += XmlNfeInfCompra(cVersao,IIf(Type("oNFe:_Compra")=="U",Nil,oNFe:_Compra))
					
						cNewXml += "</infNFe>"
						cNewXml := '<NFe xmlns="http://www.portalfiscal.inf.br/nfe">'+cNewXML			
						cNewXml += "</NFe>"	
					
						If !lBreak
							cXML    :=cNewXML
							If !Type("oNFe:_INFADIC:_CPL")=="U"
								nX := At("[CONTRTSS=",UPPER(cXml))
								If nX > 0
									cStr	:=	SubStr(cXml,nX+10)
									aAdd(aRespNfe,SToD(StrTran(SubStr(cStr,1,At("#",cStr)-1),"-","")))
								
									cStr	:=	SubStr(cStr,At("#",cStr)+1)
									aAdd(aRespNfe,SubStr(cStr,1,At("#",cStr)-1))
									
									cStr	:=	SubStr(cStr,At("#",cStr)+1)
									nStr	:=	At("]",cStr)
									aAdd(aRespNfe,SubStr(cStr,1,nStr-1))
									cXml	:=	SubStr(cXml,1,nX-1)+SubStr(cStr,nStr+1)
									cXml 	:= StrTran(cXml,"<infAdic><infAdFisco></infAdFisco><infCpl></infCpl></infAdic>","")
									cXml 	:= StrTran(cXml,"<infAdic><infAdFisco></infAdFisco></infAdic>","")
									cXml 	:= StrTran(cXml,"<infAdic><infCpl></infCpl></infAdic>","")
									cXml 	:= StrTran(cXml,"<infAdic>></infCpl></infAdic>","")
									cXml 	:= StrTran(cXml,"<infAdic></infAdic>","")									
									cXml 	:= StrTran(cXml,"<infCpl></infCpl>","")								
								EndIf 
							EndIf 
						Else
							Break
						EndIf
					Recover
						cXml := cNewXML
						lRetorno := .F.
					End Sequence
					ErrorBlock (bErro)
			EndCase
		Else 

		MyAviso("Erro","Versao deayout incompativel.")
/*
			nX := At("[EMAIL=",UPPER(cXml))
			If nX > 0
				cMail := ""
				cMail := SubStr(cXml,nX+7)
				nX := At("]",UPPER(cMail))
				cMail := SubStr(cMail,1,nX-1)
				If lDelMail
					cXml := StrTran(cXml,"[EMAIL="+cMail+"]","")
				EndIf
				cMail :=AllTrim(cMail)
	        EndIf
			nX := At("[CONTRTSS=",UPPER(cXml))
			If nX > 0
				cStr	:=	SubStr(cXml,nX+10)
				aAdd(aRespNfe,SToD(StrTran(SubStr(cStr,1,At("#",cStr)-1),"-","")))
			
				cStr	:=	SubStr(cStr,At("#",cStr)+1)
				aAdd(aRespNfe,SubStr(cStr,1,At("#",cStr)-1))
				
				cStr	:=	SubStr(cStr,At("#",cStr)+1)
				nStr	:=	At("]",cStr)
				aAdd(aRespNfe,SubStr(cStr,1,nStr-1))
				cXml	:=	SubStr(cXml,1,nX-1)+SubStr(cStr,nStr+1)
			EndIf 
			
			cXml := StrTran(cXml,"<infAdic><infAdFisco></infAdFisco><infCpl></infCpl></infAdic>","")
			cXml := StrTran(cXml,"<infAdic><infAdFisco></infAdFisco></infAdic>","")
			cXml := StrTran(cXml,"<infAdic><infCpl></infCpl></infAdic>","")
			cXml := StrTran(cXml,"<infAdic></infAdic>","")
			
			Do Case
				Case Type("oNFe:_CTE:_INFCTE:_VERSAO:TEXT")<>"U"
					cNFMod := "57"
				OtherWise
					cNFMod := "55"		
			EndCase
    
 */
		EndIf
	Else
		cNFMod := "56"
	EndIf
Else
	cErroSoap := cErro+cAviso
	lRetorno := .F.
EndIf
/*
If SpedGetMv("MV_AMBIENT",cIdEnt)=="2"
	cMail := SpedGetMV("MV_SMTPFAC",cIdEnt)
EndIf
*/
Return(lRetorno)

Static Function ErrNfeConv(oErro,cOrigXML,cNewXML,cErro)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da mensagem de erro                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cErro:= "Mensagem de erro: "+oErro:Description+CRLF
cErro+= ProcName(2)+": "+AllTrim(Str(ProcLine(2),18))+CRLF
cErro+= CRLF
cErro+= "XML recebido: "+cOrigXML+CRLF
cErro+= "XML convertido: "+cNewXML+CRLF
cErro+= CRLF

Break

Return(cErro)

Static Function ConvType(xValor,nTam,nDec)

Local cNovo := ""
DEFAULT nDec := 0
Do Case
	Case ValType(xValor)=="N"
		If xValor <> 0
			cNovo := AllTrim(Str(xValor,nTam+1,nDec))	
		Else
			cNovo := "0"
		EndIf
	Case ValType(xValor)=="D"
		cNovo := FsDateConv(xValor,"YYYYMMDD")
		cNovo := SubStr(cNovo,1,4)+"-"+SubStr(cNovo,5,2)+"-"+SubStr(cNovo,7)
	Case ValType(xValor)=="C"
		If nTam==Nil
			xValor := AllTrim(xValor)
		EndIf
		DEFAULT nTam := 60
		cNovo := AllTrim(EnCodeUtf8(NoAcento(SubStr(xValor,1,nTam))))
EndCase
Return(cNovo)


Static Function NfeTag(cTag,cConteudo,lBranco)

Local cRetorno := ""
Local lBreak   := .F.
Local bErro    := ErrorBlock({|e| lBreak := .T. })
DEFAULT lBranco := .F.
Begin Sequence
	cConteudo := &(cConteudo)
	If lBreak
		BREAK
	EndIf	
Recover
	If lBranco
		cConteudo := ""
	Else
		cConteudo := Nil
	EndIf
End Sequence
ErrorBlock(bErro)
If cConteudo<>Nil .And. ((!Empty(AllTrim(cConteudo)) .And. (HasAlpha(AllTrim(cConteudo))) .Or. Val(AllTrim(cConteudo))<>0) .Or. lBranco)
	cRetorno := cTag+AllTrim(cConteudo)+SubStr(cTag,1,1)+"/"+SubStr(cTag,2)
EndIf
Return(cRetorno)

Static Function HasAlpha(cTexto)
Local lRetorno := .F.
Local cAux     := ""

While !Empty(cTexto)
	cAux := SubStr(cTexto,1,1)
	If Asc(cAux) > 64 .And. Asc(cAux) < 123
		lRetorno := .T.
		cTexto := ""
	EndIf
		cTexto := SubStr(cTexto,2)
EndDo
Return(lRetorno)

Static Function XmlNfeIde(lInverso,cVersao,cIdEnt,oIde,oEmit,oCobr,cUrl,cAmb,cModal,cVersao,cAmbAnt,aConting)
Local aNfVinc 	:= 	{}
Local cIndPag 	:= 	""
Local nX      	:= 	0
local cAutoriz	:= 	"1"

Private oXml  := oCobr   
                           
cString := ""
cAmb    := Left(cAmb,1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Convertendo para o tpEmis conforme layout³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case cVersao <= "1.07"
		cAutoriz	:=	cModal
		
	Case cModal == "2" .And. cVersao <= "2.00"
		cAutoriz	:=	"2"
		
	Case cModal == "3" .And. cVersao <= "2.00"
		cAutoriz	:=	"3"
		
	Case cModal == "5"
		cAutoriz	:=	"4"
		
	Case cModal == "7" 		//"7-Contingência FS-DA"
		cAutoriz	:=	"5"
		
	OtherWise                
		cAutoriz	:=	"1"
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula a chave de acesso sem o digito verificador                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lInverso
	If cVersao < "1.11"
		cChave := GetUFCode(oEmit:_EnderEmit:_UF:TEXT)+SubStr(oIde:_dEmi:TEXT,3,2)+SubStr(oIde:_dEmi:TEXT,6,2)+oEmit:_CNPJ:TEXT+"55"+StrZero(Val(oIde:_Serie:TEXT),3)+StrZero(Val(oIde:_nNF:TEXT),9)+StrZero(Val(oIde:_cNF:TEXT),9)
	Else   	
	   	cChave := GetUFCode(oEmit:_EnderEmit:_UF:TEXT)+SubStr(oIde:_dEmi:TEXT,3,2)+SubStr(oIde:_dEmi:TEXT,6,2)+oEmit:_CNPJ:TEXT+"55"+StrZero(Val(oIde:_Serie:TEXT),3)+StrZero(Val(oIde:_nNF:TEXT),9)+cAutoriz+StrZero(Val(SubStr(oIde:_cNF:TEXT,2,8)),8)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o tipo de pagamento                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oXml  := oIde
	If Type("oIde:_indpag")<>"U"
		cIndPag := oIde:_indpag:TEXT
	Else
		oXml  := oCobr
		Do Case
			Case oXml==Nil
				cIndPag := "2"
			Case ValType(oXml:_Dup)=="A"
				If Len(oXml:_Dup)==1 .And. oXml:_Dup[01]:_DtVenc:TEXT <= oIde:_dEmi:TEXT
					cIndPag := "0"
				Else
					cIndPag := "1"
				EndIf
			OtherWise
				If oXml:_Dup:_DtVenc:TEXT <= oIde:_dEmi:TEXT
					cIndPag := "0"
				Else
					cIndPag := "1"
				EndIf
		EndCase
	EndIf
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o XML                                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oXml := oIde
	cString += '<infNFe versao="'+cVersao+'" Id="NFe'+cChave+Modulo11(cChave)+'">'
	cString += '<ide>'
	cString += '<cUF>'+GetUFCode(oEmit:_EnderEmit:_UF:TEXT)+'</cUF>'
	If cVersao < "1.11"
		cString += '<cNF>'+ConvType(StrZero(Val(oIde:_cNF:TEXT),9,0),9,0)+'</cNF>'
	Else
		cString += '<cNF>'+ConvType(StrZero(Val(Right(oIde:_cNF:TEXT,8)),8,0),8,0)+'</cNF>'
	EndIf		
	cString += '<natOp>'+oIde:_natOp:TEXT+'</natOp>'
	cString += '<indPag>'+cIndPag+'</indPag>'
	cString += '<mod>55</mod>'
	cString += '<serie>'+oIde:_Serie:TEXT+'</serie>'
	cString += '<nNF>'+oIde:_nNF:TEXT+'</nNF>'
	cString += '<dEmi>'+oIde:_dEmi:TEXT+'</dEmi>
	cString += NfeTag('<dSaiEnt>',"oXml:_dSaiEnt:TEXT")
	
	//Implementado pelo layout 2.00 da NF-e
	If cVersao>="2.00"
		cString += NfeTag('<hSaiEnt>',"oXml:_hSaiEnt:TEXT")
	EndIf
	cString += '<tpNF>'+oIde:_tpNF:TEXT+'</tpNF>'
	If Type("oXml:_cMunFG")<>"U"
		cString += '<cMunFG>'+oIde:_cMunFG:TEXT+'</cMunFG>'
	Else
		cString += '<cMunFG>'+oEmit:_EnderEmit:_cMun:TEXT+'</cMunFG>'
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se ha notas referenciadas                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("oXml:_NFRef")<>"U"

		cString += "<NFref>"
        
		//Chave de acesso da NF-e referenciada
		If Type("oXml:_NFRef:_refNFe")<>"U"
			If ValType(oXml:_NFRef:_refNFe)=="A"
				aNfVinc := oXml:_NFRef:_refNFe
			Else
				aNfVinc := {oXml:_NFRef:_refNFe}
			EndIf
			For nX := 1 To Len(aNfVinc)
				If Len(aNfVinc[nX]:TEXT)<44
					cString += '<refNFe>'+aNfVinc[nX]:TEXT+Modulo11(aNfVinc[nX]:TEXT)+'</refNFe>'
				Else
					cString += '<refNFe>'+aNfVinc[nX]:TEXT+'</refNFe>'
				EndIf
			Next nX	
		EndIf
		
		//NF modelo 1/1A referenciada
		If Type("oXml:_NFRef:_refNF")<>"U"
			If ValType(oXml:_NFRef:_refNF)=="A"
				aNfVinc := oXml:_NFRef:_refNF
			Else
				aNfVinc := {oXml:_NFRef:_refNF}
			EndIf
			For nX := 1 To Len(aNfVinc)
				If aNfVinc[nX]:_Mod:TEXT <> "55"
					cString += '<refNF>'
					cString += '<cUF>'  +aNfVinc[nX]:_cUF:TEXT+'</cUF>'
					cString += '<AAMM>' +aNfVinc[nX]:_AAMM:TEXT+'</AAMM>'
					cString += '<CNPJ>' +aNfVinc[nX]:_CNPJ:TEXT+'</CNPJ>'
					cString += '<mod>'  +aNfVinc[nX]:_Mod:TEXT+'</mod>'
					cString += '<serie>'+aNfVinc[nX]:_Serie:TEXT+'</serie>'
					cString += '<nNF>'  +aNfVinc[nX]:_nNF:TEXT+'</nNF>'
					cString += '</refNF>'
				EndIf
			Next nX			
		EndIf
		
		////Implementado pelo layout 2.00 da NF-e - Nota fiscal produtor referenciada
		If cVersao>="2.00" .And. Type("oXml:_NFRef:_refNFP")<>"U"
			If ValType(oXml:_NFRef:_refNFP)=="A"
				aNfVinc := oXml:_NFRef:_refNFP
			Else
				aNfVinc := {oXml:_NFRef:_refNFP}
			EndIf
			For nX := 1 To Len(aNfVinc)
				If aNfVinc[nX]:_Mod:TEXT <> "55"
					cString += '<refNFP>'
					cString += '<cUF>'  +aNfVinc[nX]:_cUF:TEXT+'</cUF>'
					cString += '<AAMM>' +aNfVinc[nX]:_AAMM:TEXT+'</AAMM>'
					cString += '<CNPJ>' +aNfVinc[nX]:_CNPJ:TEXT+'</CNPJ>'
					cString += '<CPF>' 	+aNfVinc[nX]:_CPF:TEXT+'</CPF>'
					cString += '<IE>' 	+aNfVinc[nX]:_IE:TEXT+'</IE>'
					cString += '<mod>'  +aNfVinc[nX]:_Mod:TEXT+'</mod>'
					cString += '<serie>'+aNfVinc[nX]:_Serie:TEXT+'</serie>'
					cString += '<nNF>'  +aNfVinc[nX]:_nNF:TEXT+'</nNF>'
					cString += '</refNFP>'
				EndIf
			Next nX			
		EndIf
		
		////Implementado pelo layout 2.00 da NF-e - CT-e referenciado
		If cVersao>="2.00" .And. Type("oXml:_NFRef:_refCTe")<>"U"
			If ValType(oXml:_NFRef:_refCTe)=="A"
				aNfVinc := oXml:_NFRef:_refCTe
			Else
				aNfVinc := {oXml:_NFRef:_refCTe}
			EndIf
			For nX := 1 To Len(aNfVinc)
				If Len(aNfVinc[nX]:TEXT)<44
					cString += '<refCTe>'+aNfVinc[nX]:TEXT+Modulo11(aNfVinc[nX]:TEXT)+'</refCTe>'
				Else
					cString += '<refCTe>'+aNfVinc[nX]:TEXT+'</refCTe>'
				EndIf
			Next nX	
		EndIf
		
		////Implementado pelo layout 2.00 da NF-e - Cupom fiscal referenciado
		If cVersao>="2.00" .And. Type("oXml:_NFRef:_refECF")<>"U"
			If ValType(oXml:_NFRef:_refECF)=="A"
				aNfVinc := oXml:_NFRef:_refECF
			Else
				aNfVinc := {oXml:_NFRef:_refECF}
			EndIf
			For nX := 1 To Len(aNfVinc)
				If aNfVinc[nX]:_Mod:TEXT <> "55"
					cString += '<refECF>'
					cString += '<mod>'  +aNfVinc[nX]:_Mod:TEXT+'</mod>'
					cString += '<nECF>'+aNfVinc[nX]:_nECF:TEXT+'</nECF>'
					cString += '<nCOO>'  +aNfVinc[nX]:_nCOO:TEXT+'</nCOO>'
					cString += '</refECF>'
				EndIf
			Next nX			
		EndIf
		
		cString += "</NFref>"
	EndIf
	If Type("oIde:_TpImp:TEXT")=="U"
		cString += '<tpImp>1</tpImp>'
	Else
		cString += '<tpImp>'+oIde:_TpImp:TEXT+'</tpImp>'
	EndIf
	cString += '<tpEmis>'+cAutoriz+'</tpEmis>'  
	cString += '<cDV>'+Modulo11(cChave)+'</cDV>'
	If cVersao >= "1.10"
		cString += '<tpAmb>'+Left(cAmb,1)+'</tpAmb>'	
		cString += '<finNFe>'+oIde:_tpNFe:TEXT+'</finNFe>'
		cString += '<procEmi>0</procEmi>'
		cString += '<verProc>'+GetVerTSS(cIdEnt,cUrl)+'</verProc>'
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao utilizo as informações do arquivo texto, porque utilizo o que foi configurado na ferramenta TSM ao se alterar a modadlidade de transmissao.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aConting)>0 .And. cVersao=="2.00"
		cString	+=	"<dhCont>"+Str(Year(aConting[6]),4)+"-"+StrZero(Month(aConting[6]),2)+"-"+StrZero(Day(aConting[6]),2)+"T"+AllTrim(aConting[3])+"</dhCont>"
		cString	+=	"<xJust>"+AllTrim(aConting[4])+"</xJust>"
	EndIf	
	
	cString += '</ide>'
Else
	oXml := oIde
	cString += '<infNFe versao="T01.00">'
	cString += '<ide>'
	cString += '<cNF>'+oIde:_cNF:TEXT+'</cNF>'
	cString += '<natOp>'+oIde:_natOp:TEXT+'</natOp>'
	cString += '<indPag>'+oIde:_indPag:TEXT+'</indPag>'
	cString += '<Serie>'+oIde:_serie:TEXT+'</Serie>'
	cString += '<nNF>'+oIde:_nNF:TEXT+'</nNF>'
	cString += '<dEmi>'+oIde:_dEmi:TEXT+'</dEmi>
	cString += NfeTag('<dSaiEnt>',"oIde:_dSaiEnt:TEXT")
	cString += '<tpNF>'+oIde:_tpNF:TEXT+'</tpNF>'
	If Type("oXml:_cMunFG")<>"U"
		cString += '<cMunFG>'+oIde:_cMunFG:TEXT+'</cMunFG>'
	EndIf
	                        
	If Type("oXml:_NFRef")<>"U"
		cString += '<NFRef>'
		If Type("oXml:_NFRef:_refNFe")<>"U"
			If ValType(oXml:_NFRef:_refNFe)=="A"
				aNfVinc := oXml:_NFRef:_refNFe
			Else
				aNFVinc := {oXml:_NFRef:_refNFe}
			EndIf
			For nX := 1 To Len(aNFVinc)
				cString += '<refNFe>'+aNFVinc[nX]:TEXT+'</refNFe>'
			Next nX
		EndIf
		If Type("oXml:_NFRef:_RefNF")<>"U"
			If ValType(oXml:_NFRef:_refNF)=="A"
				aNfVinc := oXml:_NFRef:_refNF
			Else
				aNFVinc := {oXml:_NFRef:_refNF}
			EndIf
			cString += '<refNF>'
			For nX := 1 To Len(aNFVinc)
				cString += '<cUF>'  +aNfVinc[nX]:_cUF:TEXT+'</cUF>'
				cString += '<AAMM>' +aNfVinc[nX]:_AAMM:TEXT+'</AAMM>'
				cString += '<CNPJ>' +aNfVinc[nX]:_CNPJ:TEXT+'</CNPJ>'
				cString += '<mod>'  +aNfVinc[nX]:_Mod:TEXT+'</mod>'
				cString += '<Serie>'+aNfVinc[nX]:_Serie:TEXT+'</Serie>'
				cString += '<nNF>'  +aNfVinc[nX]:_nNF:TEXT+'</nNF>'
			Next nX
			cString += '</refNF>'
		EndIf
		cString += '</NFRef>'
	EndIf
	If Type("oXml:_TpAmb:TEXT")
		cString += '<tpAmb>'+oIde:_TpAmb:TEXT+'</tpAmb>'
	EndIf			
	If Type("oXml:_TpNFe:TEXT")
		cString += '<Tpnfe>'+oIde:_TpNFe:TEXT+'</Tpnfe>'
	ElseIf Type("oXml:_finNFe:TEXT")
		cString += '<Tpnfe>'+oIde:_finNFe:TEXT+'</Tpnfe>'
	EndIf
	cString += '</ide>'
EndIf
Return(cString)

Static Function XmlNfeEmit(cVersao,oEmit,cCRT)

Private oXml    := oEmit
cString := ""

cString := '<emit>'
If Type("oXml:_CNPJ:TEXT")<>"U"
	cString += '<CNPJ>'+oEmit:_CNPJ:TEXT+'</CNPJ>
EndIf
If cVersao >= "1.10" .And. Type("oXml:_CPF:TEXT")<>"U"
	cString += '<CPF>' +oEmit:_CPF:TEXT+'</CPF>
EndIf
cString += '<xNome>'+oEmit:_Nome:TEXT+'</xNome>'
cString += NfeTag('<xFant>',"oXml:_Fant:TEXT")
cString += '<enderEmit>'
cString += '<xLgr>' +oEmit:_EnderEmit:_Lgr:TEXT+'</xLgr>'
If cVersao <= "1.10" .Or. Type("oXml:_EnderEmit:_Nro:TEXT")<>"U"
	cString += NfeTag('<nro>',"oXml:_EnderEmit:_Nro:TEXT",.T.)
Else
	cString += '<nro>s/n</nro>'
EndIf
cString += NfeTag('<xCpl>',"oXml:_EnderEmit:_Cpl:TEXT")
cString += '<xBairro>'+oEmit:_EnderEmit:_Bairro:TEXT+'</xBairro>'
cString += '<cMun>'   +oEmit:_EnderEmit:_cMun:TEXT+'</cMun>'
cString += '<xMun>'   +oEmit:_EnderEmit:_Mun:TEXT+'</xMun>'
cString += '<UF>'     +oEmit:_EnderEmit:_UF:TEXT+'</UF>'
cString += NfeTag('<CEP>',"oXml:_EnderEmit:_Cep:TEXT")
cString += NfeTag('<cPais>',"oXml:_EnderEmit:_cPais:TEXT")
cString += NfeTag('<xPais>',"oXml:_EnderEmit:_Pais:TEXT")
If cVersao < "1.11"
	cString += NfeTag('<fone>',"ConvType(oXml:_EnderEmit:_Fone:TEXT,10,0)")
Else
	cString += NfeTag('<fone>',"ConvType(oXml:_EnderEmit:_Fone:TEXT,11,0)")
EndIf
cString += '</enderEmit>'
cString += '<IE>'+oEmit:_IE:TEXT+'</IE>'
cString += NfeTag('<IEST>',"oXml:_IEST:TEXT",.F.)
If cVersao >= "1.10"
	cString += NfeTag('<IM>'  ,"oXml:_IM:TEXT")
    If Type("oXml:_CNAE:TEXT")<>"U" 
		cString += NfeTag('<CNAE>',"IIF(!Empty(oXml:_IM:TEXT),oXml:_CNAE:TEXT,'')")
    EndIf
    
    //Implementado pelo layout 2.00 da NF-e
    If cVersao >= "2.00"
		cCRT	:=	oXml:_CRT:TEXT
	    cString += 	'<CRT>'+oXml:_CRT:TEXT+'</CRT>'
    EndIf
Else
	cString += NfeTag('<IM>'  ,"oXml:_IM:TEXT")
EndIf
cString += '</emit>'
Return(cString)

Static Function XmlNfeDest(cVersao,oDest,cMail)

Private oXml    := oDest
cString := ""
cString := '<dest>'
If Type("oXml:_CNPJ:TEXT")<>"U"
	cString += '<CNPJ>'+oDest:_CNPJ:TEXT+'</CNPJ>
ElseIf Type("oXml:_CPF:TEXT")<>"U"
	cString += NfeTag('<CPF>' ,"oXml:_CPF:TEXT")
Else
	cString += '<CNPJ></CNPJ>'
EndIf
cString += '<xNome>'+oDest:_Nome:TEXT+'</xNome>'
cString += '<enderDest>'
cString += '<xLgr>'+oDest:_EnderDest:_Lgr:TEXT+'</xLgr>'
cString += NfeTag('<nro>',"oXml:_EnderDest:_nro:TEXT",.T.)
cString += NfeTag('<xCpl>',"oXml:_EnderDest:_Cpl:TEXT")
cString += '<xBairro>'+oDest:_EnderDest:_Bairro:TEXT+'</xBairro>'
cString += '<cMun>'+oDest:_EnderDest:_cMun:TEXT+'</cMun>'
cString += '<xMun>'+oDest:_EnderDest:_Mun:TEXT+'</xMun>'
cString += '<UF>'+oDest:_EnderDest:_UF:TEXT+'</UF>'
cString += NfeTag('<CEP>',"oXml:_EnderDest:_CEP:TEXT")
cString += NfeTag('<cPais>',"oXml:_EnderDest:_cPais:TEXT")
cString += NfeTag('<xPais>',"oXml:_EnderDest:_Pais:TEXT")
cString += NfeTag('<fone>',"oXml:_EnderDest:_fone:TEXT")
cString += '</enderDest>'
cString += '<IE>'+oDest:_IE:TEXT+'</IE>'
cString += NfeTag('<ISUF>',"oXml:_IESUF:TEXT")

//Implementado pelo layout 2.00 da NF-e
If cVersao>="2.00"
	cString += NfeTag('<email>',"oXml:_eMail:TEXT")
EndIf
cString += '</dest>'

If type('oXml:_eMail:TEXT')<>'U'
	cMail := oXml:_eMail:TEXT
EndIf
Return(cString)

Static Function XmlNfeRetirada(cVersao,oRetira)

Private oXml    := oRetira
cString := ""
If oRetira <> Nil
	cString := '<retirada>'
	cString += '<CNPJ>'+oRetira:_CNPJ:TEXT+'</CNPJ>'
	
	//Implementado pelo layout 2.00 da NF-e
	If cVersao>="2.00"
		cString += NfeTag('<CPF>',"oRetira:_CPF:TEXT")
	EndIf
	cString += '<xLgr>'+oRetira:_Lgr:TEXT+'</xLgr>'
	If cVersao <= "1.10" .Or. Type("oXml:_nro:TEXT")<>"U"
		cString += NfeTag('<nro>',"oXml:_nro:TEXT",.T.)
	Else
		cString += '<nro>s/n</nro>'
	EndIf
	cString += NfeTag('<xCpl>',"oXml:_Cpl:TEXT")
	cString += '<xBairro>'+oRetira:_Bairro:TEXT+'</xBairro>'
	cString += '<cMun>'+oRetira:_cMun:TEXT+'</cMun>'
	cString += '<xMun>'+oRetira:_Mun:TEXT+'</xMun>'
	cString += '<UF>'+oRetira:_UF:TEXT+'</UF>'
	cString += '</retirada>'
EndIf
Return(cString)

Static Function XmlNfeEntrega(cVersao,oEntrega)

Private oXml    := oEntrega
cString := ""
If oEntrega <> Nil
	cString := '<entrega>'
	cString += '<CNPJ>'+oEntrega:_CNPJ:TEXT+'</CNPJ>' 
	
	//Implementado pelo layout 2.00 da NF-e
	If cVersao>="2.00"
		cString += NfeTag('<CPF>',"oEntrega:_CPF:TEXT")
	EndIf
	cString += '<xLgr>'+oEntrega:_Lgr:TEXT+'</xLgr>'
	If cVersao <= "1.10" .Or. Type("oXml:_nro:TEXT")<>"U"
		cString += NfeTag('<nro>',"oXml:_nro:TEXT",.T.)
	Else
		cString += '<nro>s/n</nro>'
	EndIf	
	cString += NfeTag('<xCpl>',"oXml:_Cpl:TEXT")
	cString += '<xBairro>'+oEntrega:_Bairro:TEXT+'</xBairro>'
	cString += '<cMun>'+oEntrega:_cMun:TEXT+'</cMun>'
	cString += '<xMun>'+oEntrega:_Mun:TEXT+'</xMun>'
	cString += '<UF>'+oEntrega:_UF:TEXT+'</UF>'
	cString += '</entrega>'
EndIf
Return(cString)

Static Function XmlNfeItem(cVersao,oDet,aImp,aTot,lCdata,cCRT)

Local nDI        := 0
Local nadi       := 0
Local nMed		 := 0
Local nArma		 := 0
Local nveicProd	 := 0
Local cGrupo     := ""
Local nValPis    := 0
Local nValCof    := 0
Local lICMSComb  := .F.
Local lPis       := .F.
Local lCofins    := .F. 
Local nCSOSN	 :=	0
Default lCdata	 := .F.
Private nX       := 0
Private nY       := 0
Private oXml     := oDet
Private aImposto := {}
Private aadi     := {}
Private aDI      := {}
Private aMed     := {}
Private aArma    := {}
Private aveicProd:= {}
Private cEAN     := ""
Private cString  := ""
cString += '<det nItem="'+oDet:_nItem:TEXT+'">'
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a tag de produtos                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString += '<prod>'
cString += '<cProd>' +oDet:_Prod:_cprod:TEXT+'</cProd>'

cEAN:= AllTrim(oDet:_Prod:_EAN:TEXT)
nX := Len(cEAN)
cEAN := Val(cEAN)
cEAN := AllTrim(Str(cEAN,nX))
nX := Len(cEAN)
If nX <> 8 .And. nX <> 12 .And. nX <> 13 .And. nX <> 14
	cEAN := ""
EndIf
cString += '<cEAN>'  +cEAN+'</cEAN>'
cString += '<xProd>' +oDet:_Prod:_prod:TEXT+'</xProd>'
cString += NfeTag('<NCM>',"oXml:_Prod:_ncm:TEXT")
cString += NfeTag('<EXTIPI>',"oXml:_Prod:_extipi:TEXT")

//Nao utilizado pela versao 2.00 da NF-e
If !cVersao == "2.00"
	cString += NfeTag('<genero>',"SubStr(IIf(type('oXml:_Prod:_ncm:TEXT')=='U','',oXml:_Prod:_ncm:TEXT),1,2)")
EndIF
cString += '<CFOP>'  +oDet:_Prod:_cfop:TEXT+'</CFOP>'
If cVersao == "1.07"
	cString += '<uTrib>' +oDet:_Prod:_uTrib:TEXT+'</uTrib>'
EndIf
cString += NfeTag('<uCom>',"oXml:_Prod:_uCom:TEXT")
If cVersao < "1.10"
	cString += '<qTrib>' +Convtype(Val(oXml:_Prod:_qTrib:TEXT),11,3)+'</qTrib>'
	If Type("oXml:_Prod:_qCom:TEXT") <> "U"
		cString += NfeTag('<qCom>',"Convtype(Val(oXml:_Prod:_qCom:TEXT),11,3)",.T.)
	Else
		cString += "<qCom>0.000</qCom>"
	EndIf
Else
	If Type("oXml:_Prod:_qCom:TEXT") <> "U"
		cString += NfeTag('<qCom>',"Convtype(Val(oXml:_Prod:_qCom:TEXT),12,4)",.T.)
	Else
		cString += "<qCom>0.0000</qCom>"
	EndIf
EndIf
If cVersao >= "1.10"
	If Type("oXml:_Prod:_vUnCom:TEXT") <> "U"
		cString += NfeTag('<vUnCom>',"Convtype(Val(oXml:_Prod:_vUnCom:TEXT),16,4)",.T.)
	Else
		cString += "<vUnCom>0.0000</vUnCom>"
	EndIf
EndIf
cString += '<vProd>' +ConvType(Val(oDet:_Prod:_vProd:TEXT),15,2)+'</vProd>'
If cVersao >= "1.10"
	If Type("oXml:_Prod:_cEANTrib:TEXT")<>"U"	
		cEAN:= AllTrim(oXml:_Prod:_cEANTrib:TEXT)
		nX := Len(cEAN)
		cEAN := Val(cEAN)
		cEAN := AllTrim(Str(cEAN,nX))
		nX := Len(cEAN)
		If nX <> 8 .And. nX <> 12 .And. nX <> 13 .And. nX <> 14
			cEAN := ""
		EndIf
	EndIf
	cString += NfeTag('<cEANTrib>',"cEAN",.T.)
	cString += '<uTrib>' +oDet:_Prod:_uTrib:TEXT+'</uTrib>'
	cString += '<qTrib>' +ConvType(Val(oDet:_Prod:_qTrib:TEXT),12,4)+'</qTrib>'
	cString += NfeTag('<vUnTrib>',"ConvType(Val(oXml:_Prod:_vUnTrib:TEXT),16,4)",.T.)
EndIf
cString += NfeTag('<vFrete>',"ConvType(Val(oXml:_Prod:_vFrete:TEXT),15,2)")
cString += NfeTag('<vSeg>'  ,"ConvType(Val(oXml:_Prod:_vSeg:TEXT),15,2)")
cString += NfeTag('<vDesc>' ,"ConvType(Val(oXml:_Prod:_vDesc:TEXT),15,2)")

//Implementado pelo layout 2.00 da NF-e
If cVersao>="2.00"
	cString += NfeTag('<vOutro>' ,"ConvType(Val(oXml:_Prod:_vOutro:TEXT),15,2)")
	cString += '<indTot>'+oXml:_Prod:_indTot:TEXT+'</indTot>'
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a tag de DI                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("oXml:_Prod:_DI")<>"U" 
	If ValType(oXml:_Prod:_DI)=="A"
		aDI := oXml:_Prod:_DI
	Else
		aDI := {oXml:_Prod:_DI}
	EndIf
	If ValType(oXml:_Prod:_DI:_adicao)=="A"
		aAdi := oXml:_Prod:_DI:_adicao
	Else
		aAdi := {oXml:_Prod:_DI:_adicao}
	EndIf
	For nDi := 1 To Len(aDI)	
		cString += '<DI>'
		cString += '<nDI>' +aDI[nDI]:_ndi:TEXT+'</nDI>'
		cString += '<dDI>' +aDI[nDI]:_dtdi:TEXT+'</dDI>'
		cString += '<xLocDesemb>' +aDI[nDI]:_LocDesemb:TEXT+'</xLocDesemb>'
		cString += '<UFDesemb>' +aDI[nDI]:_UFDesemb:TEXT+'</UFDesemb>'
		cString += '<dDesemb>' +aDI[nDI]:_dtDesemb:TEXT+'</dDesemb>'
		cString += '<cExportador>' +aDI[nDI]:_Exportador:TEXT+'</cExportador>'
		For nAdi := 1 To Len(aAdi)
			cString += '<adi>'
			cString += '<nAdicao>' +aAdi[nAdi]:_Adicao:TEXT+'</nAdicao>'
			cString += '<nSeqAdic>' +aAdi[nAdi]:_SeqAdic:TEXT+'</nSeqAdic>'
			cString += '<cFabricante>' +aAdi[nAdi]:_Fabricante:TEXT+'</cFabricante>'
			cString += NfeTag('<vDescDI>' ,"ConvType(Val(aAdi[nAdi]:_vDescDI:TEXT),15,2)")
			
			//Implementado pelo layout 2.00 da NF-e
			If cVersao>="2.00"
				cString += NfeTag('<xPed>' ,"aAdi[nAdi]:_xPed:TEXT")
				cString += NfeTag('<nItemPed>' ,"aAdi[nAdi]:_nItemPed:TEXT")
			EndIf
			cString += '</adi>'
		Next nAdi
		cString += '</DI>'
	Next nDi
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta da tag de Veiculos Novos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cVersao >= "1.10" .And. Type("oXml:_Prod:_veicProd")<>"U" 
	If 	ValType(oXml:_Prod:_veicProd)=="A"
		aveicProd := oXml:_Prod:_veicProd
	Else
		aveicProd := {oXml:_Prod:_veicProd}
	EndIf
	For nveicProd := 1 To Len(aveicProd)
		nY := nveicProd
		cString += '<veicProd>'
		cString += NfeTag('<tpOp>'   ,"convtype(aVeicProd[nY]:_tpOp:TEXT,1)"   ,.T.)
		cString += NfeTag('<chassi>' ,"convtype(aVeicProd[nY]:_chassi:TEXT,17)",.T.)
		cString += NfeTag('<cCor>'   ,"convtype(aVeicProd[nY]:_cCor:TEXT,4)"   ,.T.)
		cString += NfeTag('<xCor>'   ,"convtype(aVeicProd[nY]:_xCor:TEXT,40)"  ,.T.)
		cString += NfeTag('<pot>'    ,"convtype(aVeicProd[nY]:_pot:TEXT,4)"    ,.T.)
		
		//Implementado pelo layout 2.00 da NF-e
		If cVersao >= "2.00"
			cString += NfeTag('<cilin>'    ,"convtype(aVeicProd[nY]:_cilin:TEXT,4)"    ,.T.)
		Else
			cString += NfeTag('<CM3>'    ,"convtype(aVeicProd[nY]:_cm3:TEXT,4)"    ,.T.)
		EndIf
		cString += NfeTag('<pesoL>'  ,"convtype(aVeicProd[nY]:_pesol:TEXT,9)"  ,.T.)
		cString += NfeTag('<pesoB>'  ,"convtype(aVeicProd[nY]:_pesob:TEXT,9)"  ,.T.)
		cString += NfeTag('<nSerie>' ,"convtype(aVeicProd[nY]:_nserie:TEXT,9)" ,.T.)
		cString += NfeTag('<tpComb>' ,"convtype(aVeicProd[nY]:_tpcomb:TEXT,8)" ,.T.)
		cString += NfeTag('<nMotor>' ,"convtype(aVeicProd[nY]:_nmotor:TEXT,21)",.T.)
		
		//Implementado pelo layout 2.00 da NF-e
		If cVersao >= "2.00"
			cString += NfeTag('<CMT>'   ,"convtype(aVeicProd[nY]:_CMT:TEXT,9)"   ,.T.)
		Else
			cString += NfeTag('<CMKG>'   ,"convtype(aVeicProd[nY]:_cmkg:TEXT,9)"   ,.T.)
		EndIf
		cString += NfeTag('<dist>'   ,"convtype(aVeicProd[nY]:_dist:TEXT,4)"   ,.T.)
		
		//Nao utilizado pelo layout 2.00 da NF-e
		If !cVersao >= "2.00" .And. Type("aVeicProd[nY]:_renavam")<>"U"
			cString += NfeTag('<RENAVAM>',"convtype(aVeicProd[nY]:_renavam:TEXT,9)",.T.)
		EndIf
		cString += NfeTag('<anoMod>' ,"convtype(aVeicProd[nY]:_anomod:TEXT,4)" ,.T.)
		cString += NfeTag('<anoFab>' ,"convtype(aVeicProd[nY]:_anofab:TEXT,4)" ,.T.)
		cString += NfeTag('<tpPint>' ,"convtype(aVeicProd[nY]:_tppint:TEXT,1)" ,.T.)
		cString += NfeTag('<tpVeic>' ,"convtype(aVeicProd[nY]:_tpveic:TEXT,2)" ,.T.)
		cString += NfeTag('<espVeic>',"convtype(aVeicProd[nY]:_espvei:TEXT,1)" ,.T.)
		cString += NfeTag('<VIN>'    ,"convtype(aVeicProd[nY]:_vin:TEXT,1)"    ,.T.)
		cString += NfeTag('<condVeic>',"convtype(aVeicProd[nY]:_condvei:TEXT,1)",.T.)
		cString += NfeTag('<cMod>'   ,"convtype(aVeicProd[nY]:_cmod:TEXT,6)"   ,.T.)

		//Implementado pelo layout 2.00 da NF-e
		If cVersao >= "2.00"
			cString += NfeTag('<cCorDENATRAN>'   ,"convtype(aVeicProd[nY]:_cCorDENATRAN:TEXT,2)"   	,.T.)
			cString += NfeTag('<lota>'   ,"convtype(aVeicProd[nY]:_lota:TEXT,3)"   					,.T.)
			cString += NfeTag('<tpRest>'   ,"convtype(aVeicProd[nY]:_tpRest:TEXT,1)"   				,.T.)
		EndIf
		cString += '</veicProd>'
	Next nveicProd
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta da tag de medicamentos                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cVersao >= "1.10" .And. Type("oXml:_Prod:_med")<>"U" 
	If 	ValType(oXml:_Prod:_med)=="A"
		aMed := oXml:_Prod:_med
	Else
		aMed := {oXml:_Prod:_med}
	EndIf
	For nMed := 1 To Len(aMed)
		nY := nMed
		cString += '<med>'
		cString += NfeTag('<nLote>',"convtype(aMed[nY]:_lote:TEXT,20)",.T.)
		cString += NfeTag('<qLote>',"convtype(val(aMed[nY]:_qlote:TEXT),11,3)",.T.)	
		cString += NfeTag('<dFab>' ,"convtype(aMed[nY]:_dtfab:TEXT)",.T.)	
		cString += NfeTag('<dVal>' ,"convtype(aMed[nY]:_dtval:TEXT)",.T.)		
		cString += NfeTag('<vPMC>' ,"convtype(val(aMed[nY]:_vpmc:TEXT),15,2)",.T.)
		cString += '</med>'
	Next nMed
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta da tag de armamentos                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cVersao >= "1.10" .And. Type("oXml:_Prod:_arma")<>"U" 
	If 	ValType(oXml:_Prod:_arma)=="A"
		aArma := oXml:_Prod:_arma
	Else
		aArma := {oXml:_Prod:_arma}
	EndIf
	For nArma := 1 To Len(aArma)
		nY := nArma
		cString += '<arma>'
		cString += NfeTag('<tpArma>',"convtype(aArma[nY]:_tpArma:TEXT)",.T.)
		cString += NfeTag('<nSerie>',"convtype(aArma[nY]:_nSerie:TEXT)",.T.)	
		cString += NfeTag('<nCano>' ,"convtype(aArma[nY]:_nCano:TEXT)",.T.)	
		cString += NfeTag('<descr>' ,"convtype(aArma[nY]:_descr:TEXT)",.T.)		
		cString += '</arma>'
	Next nArma
EndIf  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta da tag de combustiveis                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cVersao >= "1.10" .And. Type("oXml:_Prod:_comb")<>"U" 
	cString += '<comb>'
	cString += NfeTag('<cProdANP>',"oXml:_Prod:_comb:_cProdANP:TEXT")
	cString += NfeTag('<CODIF>',"oXml:_Prod:_comb:_CODIF:TEXT")	
	cString += NfeTag('<qTemp>',"oXml:_Prod:_comb:_qTemp:TEXT")

	//Implementado pelo layout 2.00 da NF-e
	If cVersao >= "2.00"
		cString += NfeTag('<UFCons>',"oXml:_Prod:_comb:_UFCons:TEXT")
	EndIf
	If Type("oXml:_Prod:_comb:_CIDE")<>"U" 
		cString += '<CIDE>'
		cString += '<qBCprod>' +ConvType(Val(oXml:_Prod:_comb:_CIDE:_qBCProd:TEXT),16,4)+'</qBCprod>'
		cString += '<vAliqProd>'+ConvType(Val(oXml:_Prod:_comb:_CIDE:_vAliqProd:TEXT),15,4)+'</vAliqProd>'
		cString += '<vCIDE>'+ConvType(Val(oXml:_Prod:_comb:_CIDE:_vCIDE:TEXT),15,2)+'</vCIDE>'
		cString += '</CIDE>'
	EndIf
	
	//Nao utilizado pelo layout 2.00 da NF-e
	If !cVersao >= "2.00"
		cString += '<ICMSComb>'
		If ValType(oXml:_Imposto)=="A"
			aImposto := oXml:_Imposto
		Else
			aImposto := {oXml:_Imposto}
		EndIf
		nX := Ascan(aImposto,{|o| o:_Codigo:TEXT == "ICMS"})
		If nX > 0
			lICMSComb := .T.
			cString += '<vBCICMS>'+ConvType(Val(aImposto[nX]:_Tributo:_vBC:TEXT),15,2)+'</vBCICMS>'
			cString += '<vICMS>'  +ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2)+'</vICMS>'
			nY := aScan(aImposto,{|x| x:_codigo:TEXT == "ICMSST" .And. IIf(Type("x:_Tributo:_CST:TEXT")<>"U",x:_Tributo:_CST:TEXT<>"60",.T.)})
			If nY <> 0
				cString += '<vBCICMSST>'+ConvType(Val(aImposto[nY]:_Tributo:_vBC:TEXT),15,2)+'</vBCICMSST>'
				cString += '<vICMSST>'+ConvType(Val(aImposto[nY]:_Tributo:_valor:TEXT),15,2)+'</vICMSST>'
			Else
				cString += '<vBCICMSST>0</vBCICMSST>'
				cString += '<vICMSST>0</vICMSST>'
			EndIf
		EndIf
		If !lICMSComb
			cString += '<vBCICMS>0</vBCICMS>'
			cString += '<vICMS>0</vICMS>'		
			cString += '<vBCICMSST>0</vBCICMSST>'
			cString += '<vICMSST>0</vICMSST>'		
		EndIf
		cString += '</ICMSComb>'
		If Type("oXml:_Prod:_comb:_ICMSInter")<>"U" 
			cString += '<ICMSInter>'
			cString += '<vBCICMSSTDest>' +ConvType(Val(oXml:_Prod:_comb:_ICMSInter:_vBCICMSSTDest:TEXT),15,2)+'</vBCICMSSTDest>'
			cString += '<vICMSSTDest>'   +ConvType(Val(oXml:_Prod:_comb:_ICMSInter:_vICMSSTDest:TEXT),15,2)+  '</vICMSSTDest>'
			cString += '</ICMSInter>'
		EndIf
		If Type("oXml:_Prod:_comb:_ICMSCons")<>"U" 
			cString += '<ICMSCons>'
			cString += '<vBCICMSSTCons>' +ConvType(Val(oXml:_Prod:_comb:_ICMSInter:_vBCICMSSTDest:TEXT),15,2)+'</vBCICMSSTCons>'
			cString += '<vICMSSTCons>'   +ConvType(Val(oXml:_Prod:_comb:_ICMSInter:_vICMSSTDest:TEXT),15,2)+  '</vICMSSTCons>'
			cString += '</ICMSCons>'
		EndIf
	EndIf
	cString += '</comb>'
EndIf
cString += '</prod>'
aTot[1] += Val(oDet:_Prod:_vProd:TEXT)
aTot[2] += Val(IIf(Type("oXml:_Prod:_vFrete:TEXT")=="U","0",oDet:_Prod:_vFrete:TEXT))
aTot[3] += Val(IIf(Type("oXml:_Prod:_vSeg:TEXT")  =="U","0",oDet:_Prod:_vSeg:TEXT))
aTot[4] += Val(IIf(Type("oXml:_Prod:_vDesc:TEXT") =="U","0",oDet:_Prod:_vDesc:TEXT))
aTot[5] += Val(IIf(Type("oXml:_Prod:_vOutro:TEXT") =="U","0",oDet:_Prod:_vOutro:TEXT))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a tag de impostos                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString += '<imposto>'
If ValType(oXml:_Imposto)=="A"
	aImposto := oXml:_Imposto
Else
	aImposto := {oXml:_Imposto}
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³     IMPOSTOS - ICMS           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := Ascan(aImposto,{|o| o:_Codigo:TEXT == "ICMS"})
If nX > 0 .And. cCRT$" 3"
	nY := aScan(aImposto,{|x| x:_codigo:TEXT == "ICMSST"})
	cGrupo  := aImposto[nX]:_Tributo:_CST:TEXT
	If cGrupo $ "40,41,50" .Or. (cGrupo == "51" .And. cVersao<="1.07")
		cGrupo := "40"
	EndIf
	cString += '<ICMS>'
	cString += '<ICMS'    +cGrupo+'>'
	cString += '<orig>'   +aImposto[nX]:_Cpl:_orig:TEXT+'</orig>'
	cString += '<CST>'    +aImposto[nX]:_Tributo:_CST:TEXT+'</CST>'

    //Implementado na versão 2.00 do layout da NF-e
	If cVersao >= "2.00" .And. aImposto[nX]:_Tributo:_CST:TEXT$"40,41,50" 			
		If Type("aImposto[nX]:_Tributo:_VALOR:TEXT")<>"U"
			cString += '<vICMS>'+ConvType(Val(aImposto[nX]:_Tributo:_VALOR:TEXT),15,2)+'</vICMS>'
		Else
			cString += '<vICMS>0</vICMS>'
		EndIf

		If Type("aImposto[nX]:_Tributo:_motDesICMS:TEXT")<>"U"
			cString += '<motDesICMS>'  +aImposto[nX]:_Tributo:_motDesICMS:TEXT+'</motDesICMS>'
		EndIf
	EndIf
	
	If aImposto[nX]:_Tributo:_CST:TEXT$"00,10,20,70,90" .Or. (aImposto[nX]:_Tributo:_CST:TEXT == "51" .And. cVersao>="1.08")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Trata as tags que nao sao obrigatorias e podem nao vir no XML           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    
	    If aImposto[nX]:_Tributo:_CST:TEXT $ "51" 
	    	If Type("aImposto[nX]:_Tributo:_MODBC:TEXT")<>"U" 
				cString += '<modBC>'  +aImposto[nX]:_Tributo:_MODBC:TEXT+'</modBC>'
	        EndIf
	    Else 
			cString += '<modBC>'  +aImposto[nX]:_Tributo:_MODBC:TEXT+'</modBC>'	    
	    EndIf
	EndIf
	If aImposto[nX]:_Tributo:_CST:TEXT$"20,70,90" .Or. (aImposto[nX]:_Tributo:_CST:TEXT == "51" .And. cVersao>="1.08")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Trata as tags que nao sao obrigatorias e podem nao vir no XML           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    
	    If aImposto[nX]:_Tributo:_CST:TEXT$"90"	    
			cString += '<vBC>'    + Iif( Type("aImposto[nX]:_Tributo:_vBC:TEXT")<>"U"     ,ConvType(Val(aImposto[nX]:_Tributo:_vBC:TEXT),15,2)    ,"0" ) +'</vBC>'					
	    EndIf
	    If aImposto[nX]:_Tributo:_CST:TEXT $ "51" 
	    	If Type("aImposto[nX]:_Tributo:_PREDBC:TEXT")<>"U" 
				cString += NfeTag('<pRedBC>',"ConvType(Val(aImposto[nX]:_Tributo:_PREDBC:TEXT),5,2)")
	        EndIf
	    Else 
			cString += NfeTag('<pRedBC>',"ConvType(Val(aImposto[nX]:_Tributo:_PREDBC:TEXT),5,2)")
	    EndIf	
	EndIf
	If aImposto[nX]:_Tributo:_CST:TEXT$"00,10,20,70,90" .Or. (aImposto[nX]:_Tributo:_CST:TEXT == "51" .And. cVersao>="1.08")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Trata as tags que nao sao obrigatorias e podem nao vir no XML           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    
	    If aImposto[nX]:_Tributo:_CST:TEXT $ "51" 
	    	If Type("aImposto[nX]:_Tributo:_vBC:TEXT")<>"U" 
				cString += '<vBC>'    +ConvType(Val(aImposto[nX]:_Tributo:_vBC:TEXT),15,2)+'</vBC>'
			EndIf
			If Type("aImposto[nX]:_Tributo:_Aliquota:TEXT")<>"U" 
				cString += '<pICMS>'  +ConvType(Val(aImposto[nX]:_Tributo:_Aliquota:TEXT),5,2)+'</pICMS>'
			EndIf	
			If Type("aImposto[nX]:_Tributo:_Valor:TEXT")<>"U" 
				cString += '<vICMS>'  +ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2)+'</vICMS>'
			EndIf			
			aImp[1][1] += Val(IIf(Type("aImposto[nX]:_Tributo:_vBC:TEXT")  =="U","0",aImposto[nX]:_Tributo:_vBC:TEXT))
			aImp[1][2] += Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))		
	    Else 
			If aImposto[nX]:_Tributo:_CST:TEXT <> "90"
				cString += '<vBC>'    + Iif( Type("aImposto[nX]:_Tributo:_vBC:TEXT")<>"U"     ,ConvType(Val(aImposto[nX]:_Tributo:_vBC:TEXT),15,2)    ,"0" ) +'</vBC>'
			EndIF
			cString += '<pICMS>'  + Iif( Type("aImposto[nX]:_Tributo:_Aliquota:TEXT")<>"U",ConvType(Val(aImposto[nX]:_Tributo:_Aliquota:TEXT),5,2),"0" ) +'</pICMS>'
			cString += '<vICMS>'  + Iif( Type("aImposto[nX]:_Tributo:_Valor:TEXT")<>"U"   ,ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2)  ,"0" ) +'</vICMS>'
			
			aImp[1][1] += Val(IIf(Type("aImposto[nX]:_Tributo:_vBC:TEXT")  =="U","0",aImposto[nX]:_Tributo:_vBC:TEXT))
			aImp[1][2] += Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))		
	
	    EndIf	
	EndIf
	If aImposto[nX]:_Tributo:_CST:TEXT$"10,30,70,90" .And. nY > 0
		cString += '<modBCST>'+aImposto[nY]:_Tributo:_MODBC:TEXT+'</modBCST>'
		cString += NfeTag('<pMVAST>'  ,"ConvType(Val(aImposto[nY]:_Cpl:_PMVAST:TEXT),5,2)")
		cString += NfeTag('<pRedBCST>',"ConvType(Val(aImposto[nY]:_Tributo:_PREDBC:TEXT),5,2)")
	EndIf
	If aImposto[nX]:_Tributo:_CST:TEXT$"10,30,60,70,90" .And. nY > 0
		If aImposto[nX]:_Tributo:_CST:TEXT$"60"
			cString += '<vBCSTRet>'  + Iif( Type("aImposto[nY]:_Tributo:_vBC:TEXT")<>"U",ConvType(Val(aImposto[nY]:_Tributo:_vBC:TEXT),15,2),"0")+'</vBCSTRet>'
		Else
			cString += '<vBCST>'  + Iif( Type("aImposto[nY]:_Tributo:_vBC:TEXT")<>"U",ConvType(Val(aImposto[nY]:_Tributo:_vBC:TEXT),15,2),"0")+'</vBCST>'
		EndIf
	EndIf
	If aImposto[nX]:_Tributo:_CST:TEXT$"10,30,70,90" .And. nY > 0	
		cString += '<pICMSST>'+ConvType(Val(aImposto[nY]:_Tributo:_Aliquota:TEXT),5,2)+'</pICMSST>'

		aImp[2][1] += Val(IIf(Type("aImposto[nY]:_Tributo:_vBC:TEXT")  =="U","0",aImposto[nY]:_Tributo:_vBC:TEXT))
		aImp[2][2] += Val(IIf(Type("aImposto[nY]:_Tributo:_valor:TEXT")=="U","0",aImposto[nY]:_Tributo:_valor:TEXT))		
	EndIf
	If aImposto[nX]:_Tributo:_CST:TEXT$"10,30,60,70,90" .And. nY > 0
		If aImposto[nX]:_Tributo:_CST:TEXT$"60"
			cString += '<vICMSSTRet>'+ Iif (Type("aImposto[nY]:_Tributo:_valor:TEXT")<>"U", ConvType(Val(aImposto[nY]:_Tributo:_valor:TEXT),15,2),"0")+'</vICMSSTRet>'			
		Else
			cString += '<vICMSST>'+ Iif (Type("aImposto[nY]:_Tributo:_valor:TEXT")<>"U", ConvType(Val(aImposto[nY]:_Tributo:_valor:TEXT),15,2),"0")+'</vICMSST>'
		EndIf
	EndIf
	cString += '</ICMS'+cGrupo+'>'
	cString += '</ICMS>'
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para o SIMPLES NACIONAL³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//nX := Ascan(aImposto,{|o| o:_Codigo:TEXT == "Simples Nacional"})
nX := Ascan(aImposto,{|o| o:_Codigo:TEXT == "SIMPNAC"})
If !cCRT$" 3" .And. nX>0
	cString += '<ICMS>'
	If aImposto[nX]:_TRIBUTO:_CSOSN:TEXT$"101"
		cString += '<ICMSSN'  +aImposto[nX]:_TRIBUTO:_CSOSN:TEXT+'>'
		cString += '<orig>'   +aImposto[nX]:_TRIBUTO:_ORIG:TEXT+'</orig>'
		cString += '<CSOSN>'  +aImposto[nX]:_TRIBUTO:_CSOSN:TEXT+'</CSOSN>'
		cString += '<pCredSN>'   +ConvType(Val(aImposto[nX]:_TRIBUTO:_PCREDSN:TEXT),5,2)+'</pCredSN>'
		cString += '<vCredICMSSN>'   +ConvType(Val(aImposto[nX]:_TRIBUTO:_VCREDICMSSN:TEXT),15,2)+'</vCredICMSSN>'
		cString += '</ICMSSN'  +aImposto[nX]:_TRIBUTO:_CSOSN:TEXT+'>'		
   
	ElseIf aImposto[nX]:_TRIBUTO:_CSOSN:TEXT$"102/103/300/400"	    
		cString += '<ICMSSN102>'
		cString += '<orig>'   +aImposto[nX]:_TRIBUTO:_ORIG:TEXT+'</orig>'
		cString += '<CSOSN>'  +aImposto[nX]:_TRIBUTO:_CSOSN:TEXT+'</CSOSN>'
		cString += '</ICMSSN102>'		
	
	ElseIf aImposto[nX]:_TRIBUTO:_CSOSN:TEXT$"201"
	    cString += '<ICMSSN'  +aImposto[nX]:_TRIBUTO:_CSOSN:TEXT+'>'
		cString += '<orig>'   +aImposto[nX]:_TRIBUTO:_ORIG:TEXT+'</orig>'
		cString += '<CSOSN>'  +aImposto[nX]:_TRIBUTO:_CSOSN:TEXT+'</CSOSN>'
	    cString += '<modBCST>'+aImposto[nX]:_Tributo:_MODBCST:TEXT+'</modBCST>'
	    cString += NfeTag('<pMVAST>',"ConvType(Val(aImposto[nX]:_Tributo:_PMVAST:TEXT),5,2)")
	    cString += NfeTag('<pRedBCST>',"ConvType(Val(aImposto[nX]:_Tributo:_PREDBCST:TEXT),5,2)")
	    cString += '<vBCST>'+Iif(Type("aImposto[nX]:_Tributo:_vBCST:TEXT")<>"U",ConvType(Val(aImposto[nX]:_Tributo:_vBCST:TEXT),15,2),"0")+'</vBCST>'
   		cString += '<pICMSST>'+ConvType(Val(aImposto[nX]:_Tributo:_PICMSST:TEXT),5,2)+'</pICMSST>'	    	    
    	cString += '<vICMSST>'+Iif(Type("aImposto[nX]:_TRIBUTO:_VICMSST:TEXT")<>"U",ConvType(Val(aImposto[nX]:_TRIBUTO:_VICMSST:TEXT),15,2),"0")+'</vICMSST>'
    	cString += '<pCredSN>'+ConvType(Val(aImposto[nX]:_TRIBUTO:_PCREDSN:TEXT),5,2)+'</pCredSN>'
		cString += '<vCredICMSSN>'+ConvType(Val(aImposto[nX]:_TRIBUTO:_VCREDICMSSN:TEXT),15,2)+'</vCredICMSSN>'
	    cString += '</ICMSSN'+aImposto[nX]:_TRIBUTO:_CSOSN:TEXT+'>'	    	    	    		                                                                 			
	
	ElseIf aImposto[nX]:_TRIBUTO:_CSOSN:TEXT$"202/203" 	    	    
	    cString += '<ICMSSN202>'
		cString += '<orig>'+aImposto[nX]:_TRIBUTO:_ORIG:TEXT+'</orig>'
		cString += '<CSOSN>'+aImposto[nX]:_TRIBUTO:_CSOSN:TEXT+'</CSOSN>'	    
	    cString += '<modBCST>'+aImposto[nX]:_Tributo:_MODBCST:TEXT+'</modBCST>'
	    cString += NfeTag('<pMVAST>'  ,"ConvType(Val(aImposto[nX]:_Tributo:_PMVAST:TEXT),5,2)")
	    cString += NfeTag('<pRedBCST>',"ConvType(Val(aImposto[nX]:_Tributo:_PREDBCST:TEXT),5,2)")
		cString += '<vBCST>'+Iif(Type("aImposto[nX]:_Tributo:_vBCST:TEXT")<>"U",ConvType(Val(aImposto[nX]:_Tributo:_vBCST:TEXT),15,2),"0")+'</vBCST>'
		cString += '<pICMSST>'+ConvType(Val(aImposto[nX]:_Tributo:_PICMSST:TEXT),5,2)+'</pICMSST>'	    	    
		cString += '<vICMSST>'+Iif(Type("aImposto[nX]:_TRIBUTO:_VICMSST:TEXT")<>"U",ConvType(Val(aImposto[nX]:_TRIBUTO:_VICMSST:TEXT),15,2),"0")+'</vICMSST>'
		cString += '</ICMSSN202>'						
	
	ElseIf aImposto[nX]:_TRIBUTO:_CSOSN:TEXT$"500"	    
	    cString += '<ICMSSN'+aImposto[nX]:_TRIBUTO:_CSOSN:TEXT+'>'
		cString += '<orig>'+aImposto[nX]:_TRIBUTO:_ORIG:TEXT+'</orig>'
		cString += '<CSOSN>'+aImposto[nX]:_TRIBUTO:_CSOSN:TEXT+'</CSOSN>'		
		cString += '<vBCSTRet>'+Iif(Type("aImposto[nX]:_TRIBUTO:_VBCSTRET:TEXT")<>"U",ConvType(Val(aImposto[nX]:_TRIBUTO:_VBCSTRET:TEXT),15,2),"0")+'</vBCSTRet>'
		cString += '<vICMSSTRet>'+Iif(Type("aImposto[nX]:_TRIBUTO:_VICMSSTRET:TEXT")<>"U",ConvType(Val(aImposto[nX]:_TRIBUTO:_VICMSSTRET:TEXT),15,2),"0")+'</vICMSSTRet>'											
		cString += '</ICMSSN'  +aImposto[nX]:_TRIBUTO:_CSOSN:TEXT+'>'				
	
	ElseIf aImposto[nX]:_TRIBUTO:_CSOSN:TEXT$"900"
	    cString += '<ICMSSN'+aImposto[nX]:_TRIBUTO:_CSOSN:TEXT+'>'
		cString += '<orig>'+aImposto[nX]:_TRIBUTO:_ORIG:TEXT+'</orig>'
		cString += '<CSOSN>'+aImposto[nX]:_TRIBUTO:_CSOSN:TEXT+'</CSOSN>'						
	  	cString += '<modBC>'+aImposto[nX]:_TRIBUTO:_MODBC:TEXT+'</modBC>'
	    cString += '<vBC>'+Iif( Type("aImposto[nX]:_Tributo:_vBC:TEXT")<>"U",ConvType(Val(aImposto[nX]:_Tributo:_vBC:TEXT),15,2),"0") +'</vBC>'					
		cString += NfeTag('<pRedBCST>',"ConvType(Val(aImposto[nX]:_Tributo:_PREDBCST:TEXT),5,2)")
		cString += '<pICMS>'+ConvType(Val(aImposto[nX]:_Tributo:_PICMS:TEXT),5,2)+'</pICMS>'		
		cString += '<vICMS>'+ Iif( Type("aImposto[nX]:_Tributo:_VICMS:TEXT")<>"U",ConvType(Val(aImposto[nX]:_Tributo:_VICMS:TEXT),15,2),"0")+'</vICMS>'
		cString += '<modBCST>'+aImposto[nX]:_Tributo:_MODBCST:TEXT+'</modBCST>'
        cString += NfeTag('<pMVAST>',"ConvType(Val(aImposto[nX]:_Tributo:_PMVAST:TEXT),5,2)")
	    cString += NfeTag('<pRedBCST>',"ConvType(Val(aImposto[nX]:_Tributo:_PREDBCST:TEXT),5,2)")  
		cString += '<vBCST>'+Iif(Type("aImposto[nX]:_Tributo:_vBCST:TEXT")<>"U",ConvType(Val(aImposto[nX]:_Tributo:_vBCST:TEXT),15,2),"0")+'</vBCST>'
		cString += '<pICMSST>'+ConvType(Val(aImposto[nX]:_Tributo:_PICMSST:TEXT),5,2)+'</pICMSST>'	    	    
		cString += '<vICMSST>'+Iif(Type("aImposto[nX]:_TRIBUTO:_VICMSST:TEXT")<>"U",ConvType(Val(aImposto[nX]:_TRIBUTO:_VICMSST:TEXT),15,2),"0")+'</vICMSST>'		          	    
	    cString += '<pCredSN>'+ConvType(Val(aImposto[nX]:_TRIBUTO:_PCREDSN:TEXT),5,2)+'</pCredSN>'
		cString += '<vCredICMSSN>'+ConvType(Val(aImposto[nX]:_TRIBUTO:_VCREDICMSSN:TEXT),15,2)+'</vCredICMSSN>'
	    cString += '</ICMSSN'+aImposto[nX]:_TRIBUTO:_CSOSN:TEXT+'>'	
	EndIf
	cString += '</ICMS>'			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma os valores das tags vBCST e VICMSST no total da nota³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	aImp[2][1] += Val(IIf(Type("aImposto[nX]:_Tributo:_vBCST:TEXT")  =="U","0",aImposto[nX]:_Tributo:_vBCST:TEXT))
	aImp[2][2] += Val(IIf(Type("aImposto[nX]:_TRIBUTO:_VICMSST:TEXT")=="U","0",aImposto[nX]:_TRIBUTO:_VICMSST:TEXT))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³      IMPOSTOS - IPI           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := Ascan(aImposto,{|o| o:_Codigo:TEXT == "IPI"})
If nX > 0 .And. cCRT$" 3"

	cString += '<IPI>'
	cString += Iif( Type("aImposto[nX]:_Cpl:_clEnq:TEXT")<>"U"   ,NfeTag('<clEnq>'   ,"aImposto[nX]:_Cpl:_clEnq:TEXT")    ,"")
	cString += Iif( Type("aImposto[nX]:_Cpl:_CNPJProd:TEXT")<>"U",NfeTag('<CNPJProd>',"aImposto[nX]:_Cpl:_CNPJProd:TEXT") ,"")
	cString += Iif( Type("aImposto[nX]:_Cpl:_cSelo:TEXT")<>"U"   ,NfeTag('<cSelo>'   ,"aImposto[nX]:_Cpl:_cSelo:TEXT")    ,"")
	cString += Iif( Type("aImposto[nX]:_Cpl:_qSelo:TEXT")<>"U"   ,NfeTag('<qSelo>'   ,"aImposto[nX]:_Cpl:_qSelo:TEXT")    ,"")

	If Type("aImposto[nX]:_Cpl:_cEnq:TEXT")=="U"
		cString += '<cEnq>999</cEnq>'
	Else
		cString += NfeTag('<cEnq>'    ,"aImposto[nX]:_Cpl:_cEnq:TEXT")
	EndIf
	If aImposto[nX]:_Tributo:_CST:TEXT$"00,49,50,99"
		cString += '<IPITrib>'
		cString += '<CST>'  +aImposto[nX]:_Tributo:_CST:TEXT+'</CST>'
		If (Type("aImposto[nX]:_Tributo:_vlTrib:TEXT")<>"U" .And. Val(aImposto[nX]:_Tributo:_vlTrib:TEXT)>0 .And.;
			(Type("aImposto[nX]:_Tributo:_modBC:TEXT")=="U" .Or. Empty(aImposto[nX]:_Tributo:_modBC:TEXT)) .Or.;
			(Type("aImposto[nX]:_Tributo:_modBC:TEXT")<>"U" .And. AllTrim(aImposto[nX]:_Tributo:_modBC:TEXT)$'12'))
			If cVersao < "1.10"
				cString += NfeTag('<qUnid>',"ConvType(Val(aImposto[nX]:_Tributo:_qTrib:TEXT),15,2)")
			Else
				cString += NfeTag('<qUnid>',"ConvType(Val(aImposto[nX]:_Tributo:_qTrib:TEXT),16,4)")
			EndIf
			cString += NfeTag('<vUnid>',"ConvType(Val(aImposto[nX]:_Tributo:_vlTrib:TEXT),15,4)")
		Else
			cString += '<vBC>'  +ConvType(Val(aImposto[nX]:_Tributo:_vBC:TEXT),15,2)+'</vBC>'
			cString += NfeTag('<pIPI>' ,"ConvType(Val(aImposto[nX]:_Tributo:_Aliquota:TEXT),5,2)",.T.)
		EndIf
		cString += NfeTag('<vIPI>' ,"ConvType(Val(aImposto[nX]:_Tributo:_valor:TEXT),15,2)",.T.)
		cString += '</IPITrib>'
		
		aImp[3][1] += Val(IIf(Type("aImposto[nX]:_Tributo:_vBC:TEXT")  =="U","0",aImposto[nX]:_Tributo:_vBC:TEXT))
		aImp[3][2] += Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))
	Else
		cString += '<IPINT>'
		cString += '<CST>'+aImposto[nX]:_Tributo:_CST:TEXT+'</CST>'
		cString += '</IPINT>'
	EndIf
	cString += '</IPI>'
EndIf                    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³       IMPOSTOS - II           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := Ascan(aImposto,{|o| o:_Codigo:TEXT == "II"})
If nX > 0 .And. cCRT$" 3"
	cString += '<II>'
	cString += '<vBC>'      + IIF( Type("aImposto[nX]:_Tributo:_vBC:TEXT")<>"U"   , ConvType(Val(aImposto[nX]:_Tributo:_vBC:TEXT),15,2)  ,"0" ) +'</vBC>'
	cString += '<vDespAdu>' + IIF( Type("aImposto[nX]:_Cpl:_vDespAdu:TEXT")<>"U"  , ConvType(Val(aImposto[nX]:_Cpl:_vDespAdu:TEXT),15,2) ,"0" ) +'</vDespAdu>'
	cString += '<vII>'      + IIF( Type("aImposto[nX]:_Tributo:_Valor:TEXT")<>"U" , ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2),"0" ) +'</vII>'
	cString += '<vIOF>'     + IIF( Type("aImposto[nX]:_Cpl:_vIOF:TEXT")<>"U"      , ConvType(Val(aImposto[nX]:_Cpl:_vIOF:TEXT),15,2)     ,"0" ) +'</vIOF>'
	cString += '</II>'
	
	aImp[4][1] += Val(IIf(Type("aImposto[nX]:_Tributo:_vBC:TEXT")  =="U","0",aImposto[nX]:_Tributo:_vBC:TEXT))
	aImp[4][2] += Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³       IMPOSTOS - PIS          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := Ascan(aImposto,{|o| o:_Codigo:TEXT == "PIS"})
If nX > 0 .And. cCRT$" 3"
	lPIS := .T.
	cString += '<PIS>'
	If aImposto[nX]:_Tributo:_CST:TEXT $ "01,02"
		cString += '<PISAliq>'
		cString += '<CST>'    +aImposto[nX]:_Tributo:_CST:TEXT+'</CST>'
		cString += '<vBC>'    +ConvType(Val(aImposto[nX]:_Tributo:_VBC:TEXT),15,2)+'</vBC>'
		cString += '<pPIS>'   +ConvType(Val(aImposto[nX]:_Tributo:_Aliquota:TEXT),5,2)+'</pPIS>'
		cString += '<vPIS>'   +ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2)+'</vPIS>'
		cString += '</PISAliq>'

		aImp[5][1] += Val(IIf(Type("aImposto[nX]:_Tributo:_vBC:TEXT")  =="U","0",aImposto[nX]:_Tributo:_vBC:TEXT))
		aImp[5][2] += Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))
		nValPis    := Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))		
	EndIf
	If aImposto[nX]:_Tributo:_CST:TEXT $ "03"
		cString += '<PISQtde>'
		cString += '<CST>'      +aImposto[nX]:_Tributo:_CST:TEXT+'</CST>'
		If cVersao < "1.10"
			cString += '<qBCProd>'  +ConvType(Val(aImposto[nX]:_Tributo:_qTrib:TEXT),15,2)+'</qBCProd>'
		Else
			cString += '<qBCProd>'  +ConvType(Val(aImposto[nX]:_Tributo:_qTrib:TEXT),16,4)+'</qBCProd>'
		EndIf
		cString += '<vAliqProd>'+ConvType(Val(aImposto[nX]:_Tributo:_VlTrib:TEXT),15,4)+'</vAliqProd>'
		cString += '<vPIS>'     +ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2)+'</vPIS>'
		cString += '</PISQtde>'

		aImp[5][1] += Val(IIf(Type("aImposto[nX]:_Tributo:_vBC:TEXT")  =="U","0",aImposto[nX]:_Tributo:_vBC:TEXT))
		aImp[5][2] += Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))
		nValPis    := Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))			
	EndIf
	If aImposto[nX]:_Tributo:_CST:TEXT $ "04,06,07,08,09"
		cString += '<PISNT>'
		cString += '<CST>'    +aImposto[nX]:_Tributo:_CST:TEXT+'</CST>'
		cString += '</PISNT>'
	EndIf
	If aImposto[nX]:_Tributo:_CST:TEXT $ "99"
		cString += '<PISOutr>'
		cString += '<CST>'    +aImposto[nX]:_Tributo:_CST:TEXT+'</CST>'
		If (Type("aImposto[nX]:_Tributo:_vlTrib:TEXT")<>"U" .And. Val(aImposto[nX]:_Tributo:_vlTrib:TEXT)>0 .And.;
			(Type("aImposto[nX]:_Tributo:_modBC:TEXT")=="U" .Or. Empty(aImposto[nX]:_Tributo:_modBC:TEXT)) .Or.;
			(Type("aImposto[nX]:_Tributo:_modBC:TEXT")<>"U" .And. AllTrim(aImposto[nX]:_Tributo:_modBC:TEXT)$'12'))				
			If cVersao < "1.10"
				cString += '<qBCProd>'  +ConvType(Val(aImposto[nX]:_Tributo:_qTrib:TEXT),15,2)+'</qBCProd>'
			Else
				cString += '<qBCProd>'  +ConvType(Val(aImposto[nX]:_Tributo:_qTrib:TEXT),16,4)+'</qBCProd>'
			EndIf
			cString += '<vAliqProd>'+ConvType(Val(aImposto[nX]:_Tributo:_vlTrib:TEXT),15,4)+'</vAliqProd>
			cString += '<vPIS>'   +ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2)+'</vPIS>'
		Else
			If Type("aImposto[nX]:_Tributo:_vBC:TEXT")=="U" .Or. Type("aImposto[nX]:_Tributo:_Aliquota:TEXT")=="U"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para Simples Nacional                                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                                                    
				cString += '<qBCProd>0.0000</qBCProd>'
				cString += '<vAliqProd>0.0000</vAliqProd>
				cString += '<vPIS>0.00</vPIS>'
   			Else
				cString += '<vBC>'      +ConvType(Val(aImposto[nX]:_Tributo:_vBC:TEXT),15,2)+'</vBC>'
				cString += '<pPIS>'     +ConvType(Val(aImposto[nX]:_Tributo:_Aliquota:TEXT),5,2)+'</pPIS>'
    			cString += '<vPIS>'     +ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2)+'</vPIS>'
		    EndIf
			
		EndIf

		cString += '</PISOutr>'
		
		aImp[5][1] += Val(IIf(Type("aImposto[nX]:_Tributo:_vBC:TEXT")  =="U","0",aImposto[nX]:_Tributo:_vBC:TEXT))
		aImp[5][2] += Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))
		nValPis    := Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))		
	EndIf
	cString += '</PIS>'			
EndIf
If !lPIS
	cString += '<PIS>'
	cString += '<PISNT>'
	cString += '<CST>08</CST>'
	cString += '</PISNT>'
	cString += '</PIS>'
EndIf                     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³     IMPOSTOS - PISST          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := Ascan(aImposto,{|o| o:_Codigo:TEXT == "PISST"})
If nX > 0 .And. cCRT$" 3"
	If Val(aImposto[nX]:_Tributo:_Valor:TEXT)<>0
		cString += '<PISST>'
		If (Type("aImposto[nX]:_Tributo:_vlTrib:TEXT")<>"U" .And. Val(aImposto[nX]:_Tributo:_vlTrib:TEXT)>0 .And.;
			(Type("aImposto[nX]:_Tributo:_modBC:TEXT")=="U" .Or. Empty(aImposto[nX]:_Tributo:_modBC:TEXT)) .Or.;
			(Type("aImposto[nX]:_Tributo:_modBC:TEXT")<>"U" .And. AllTrim(aImposto[nX]:_Tributo:_modBC:TEXT)$'12'))				
			If cVersao < "1.10"
				cString += '<qBCProd>'  +ConvType(Val(aImposto[nX]:_Tributo:_qTrib:TEXT),15,2)+'</qBCProd>'
			Else
				cString += '<qBCProd>'  +ConvType(Val(aImposto[nX]:_Tributo:_qTrib:TEXT),16,4)+'</qBCProd>'
			EndIf
			cString += '<vAliqProd>'+ConvType(Val(aImposto[nX]:_Tributo:_vlTrib:TEXT),15,4)+'</vAliqProd>
		Else
			cString += '<vBC>'    +ConvType(Val(aImposto[nX]:_Tributo:_vBC:TEXT),15,2)+'</vBC>'
			cString += '<pPIS>'   +ConvType(Val(aImposto[nX]:_Tributo:_Aliquota:TEXT),5,2)+'</pPIS>'
		EndIf
		cString += '<vPIS>'+ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2)+'</vPIS>'
		cString += '</PISST>'
		aImp[6][1] += Val(IIf(Type("aImposto[nX]:_Tributo:_vBC:TEXT")  =="U","0",aImposto[nX]:_Tributo:_vBC:TEXT))
		aImp[6][2] += Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))
	EndIf
EndIf                   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³     IMPOSTOS - COFINS         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := Ascan(aImposto,{|o| o:_Codigo:TEXT == "COFINS"})
IF nX == 0
	nX := Ascan(aImposto,{|o| o:_Codigo:TEXT == "CONFIS"})
ENDIF
If nX > 0 .And. cCRT$" 3"
	lCofins := .T.		
	cString += '<COFINS>'
	If aImposto[nX]:_Tributo:_CST:TEXT $ "01,02"
		cString += '<COFINSAliq>'
		cString += '<CST>'       +aImposto[nX]:_Tributo:_CST:TEXT+'</CST>'
		cString += '<vBC>'       +ConvType(Val(aImposto[nX]:_Tributo:_vBC:TEXT),15,2)+'</vBC>'
		cString += '<pCOFINS>'   +ConvType(Val(aImposto[nX]:_Tributo:_Aliquota:TEXT),5,2)+'</pCOFINS>'
		cString += '<vCOFINS>'   +ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2)+'</vCOFINS>'
		cString += '</COFINSAliq>'
	
		aImp[7][1] += Val(IIf(Type("aImposto[nX]:_Tributo:_vBC:TEXT")  =="U","0",aImposto[nX]:_Tributo:_vBC:TEXT))
		aImp[7][2] += Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))
		nValCOF    := Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))
	EndIf
	If aImposto[nX]:_Tributo:_CST:TEXT $ "03"
		cString += '<COFINSQtde>'
		cString += '<CST>'      +aImposto[nX]:_Tributo:_CST:TEXT+'</CST>'
		If cVersao < "1.10"
			cString += '<qBCProd>'  +ConvType(Val(aImposto[nX]:_Tributo:_qTrib:TEXT),15,2)+'</qBCProd>'
		Else
			cString += '<qBCProd>'  +ConvType(Val(aImposto[nX]:_Tributo:_qTrib:TEXT),16,4)+'</qBCProd>'
		EndIf
		cString += '<vAliqProd>'+ConvType(Val(aImposto[nX]:_Tributo:_vlTrib:TEXT),15,4)+'</vAliqProd>'
		cString += '<vCOFINS>'  +ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2)+'</vCOFINS>'
		cString += '</COFINSQtde>'

		aImp[7][1] += Val(IIf(Type("aImposto[nX]:_Tributo:_vBC:TEXT")  =="U","0",aImposto[nX]:_Tributo:_vBC:TEXT))
		aImp[7][2] += Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))
		nValCOF    := Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))
	EndIf
	If aImposto[nX]:_Tributo:_CST:TEXT $ "04,06,07,08,09"
		cString += '<COFINSNT>'
		cString += '<CST>'    +aImposto[nX]:_Tributo:_CST:TEXT+'</CST>'
		cString += '</COFINSNT>'
	EndIf
	If aImposto[nX]:_Tributo:_CST:TEXT $ "99"
		cString += '<COFINSOutr>'
		cString += '<CST>'    +aImposto[nX]:_Tributo:_CST:TEXT+'</CST>'		
		If (Type("aImposto[nX]:_Tributo:_vlTrib:TEXT")<>"U" .And. Val(aImposto[nX]:_Tributo:_vlTrib:TEXT)>0 .And.;
			(Type("aImposto[nX]:_Tributo:_modBC:TEXT")=="U" .Or. Empty(aImposto[nX]:_Tributo:_modBC:TEXT)) .Or.;
			(Type("aImposto[nX]:_Tributo:_modBC:TEXT")<>"U" .And. AllTrim(aImposto[nX]:_Tributo:_modBC:TEXT)$'12'))				
			If cVersao < "1.10"
				cString += '<qBCProd>'  +ConvType(Val(aImposto[nX]:_Tributo:_qTrib:TEXT),15,2)+'</qBCProd>'
			Else
				cString += '<qBCProd>'  +ConvType(Val(aImposto[nX]:_Tributo:_qTrib:TEXT),16,4)+'</qBCProd>'
			EndIf
			cString += '<vAliqProd>'+ConvType(Val(aImposto[nX]:_Tributo:_vlTrib:TEXT),15,4)+'</vAliqProd>
			cString += '<vCOFINS>'   +ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2)+'</vCOFINS>'		
		Else    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para Simples Nacional                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Type("aImposto[nX]:_Tributo:_vBC:TEXT")=="U" .Or. Type("aImposto[nX]:_Tributo:_Aliquota:TEXT")=="U"
				cString += '<qBCProd>0.0000</qBCProd>'
				cString += '<vAliqProd>0.0000</vAliqProd>		
				cString += '<vCOFINS>0.00</vCOFINS>'
			Else
				cString += '<vBC>'      +ConvType(Val(aImposto[nX]:_Tributo:_vBC:TEXT),15,2)+'</vBC>'
				cString += '<pCOFINS>'  +ConvType(Val(aImposto[nX]:_Tributo:_Aliquota:TEXT),5,2)+'</pCOFINS>'				
				cString += '<vCOFINS>'   +ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2)+'</vCOFINS>'
            EndIf
		EndIf

		cString += '</COFINSOutr>'

		aImp[7][1] += Val(IIf(Type("aImposto[nX]:_Tributo:_vBC:TEXT")  =="U","0",aImposto[nX]:_Tributo:_vBC:TEXT))
		aImp[7][2] += Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))
		nValCOF    := Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))
	EndIf
	cString += '</COFINS>'
EndIf
If !lCofins
	cString += '<COFINS>'
	cString += '<COFINSNT>'
	cString += '<CST>08</CST>'
	cString += '</COFINSNT>'
	cString += '</COFINS>'
EndIf                    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³     IMPOSTOS - COFINSST       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := Ascan(aImposto,{|o| o:_Codigo:TEXT == "COFINSST"})
If nX > 0 .And. cCRT$" 3"
	If Val(aImposto[nX]:_Tributo:_Valor:TEXT)<>0
		cString += '<COFINSST>'
		If (Type("aImposto[nX]:_Tributo:_vlTrib:TEXT")<>"U" .And. Val(aImposto[nX]:_Tributo:_vlTrib:TEXT)>0 .And.;
			(Type("aImposto[nX]:_Tributo:_modBC:TEXT")=="U" .Or. Empty(aImposto[nX]:_Tributo:_modBC:TEXT)) .Or.;
			(Type("aImposto[nX]:_Tributo:_modBC:TEXT")<>"U" .And. AllTrim(aImposto[nX]:_Tributo:_modBC:TEXT)$'12'))				
			If cVersao < "1.10"
				cString += '<qBCProd>'+ConvType(Val(aImposto[nX]:_Tributo:_qTrib:TEXT),15,2)+'</qBCProd>'
			Else
				cString += '<qBCProd>'+ConvType(Val(aImposto[nX]:_Tributo:_qTrib:TEXT),16,4)+'</qBCProd>'
			EndIf
			cString += '<vAliqProd>'+ConvType(Val(aImposto[nX]:_Tributo:_vlTrib:TEXT),15,4)+'</vAliqProd>	'
		Else
			cString += '<vBC>'+ConvType(Val(aImposto[nX]:_Tributo:_vBC:TEXT),15,2)+'</vBC>'
			cString += '<pCOFINS>'+ConvType(Val(aImposto[nX]:_Tributo:_Aliquota:TEXT),5,2)+'</pCOFINS>'
		EndIf
		cString += '<vCOFINS>'+ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2)+'</vCOFINS>'
		cString += '</COFINSST>'			
		aImp[8][1] += Val(IIf(Type("aImposto[nX]:_Tributo:_vBC:TEXT")  =="U","0" ,aImposto[nX]:_Tributo:_vBC:TEXT))
		aImp[8][2] += Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))
	EndIf
EndIf                         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³      IMPOSTOS - ISS           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := Ascan(aImposto,{|o| o:_Codigo:TEXT == "ISS"})
If nX > 0 .And. cCRT$" 3"
	cString += '<ISSQN>'
	cString += '<vBC>'      +ConvType(Val(aImposto[nX]:_Tributo:_vBC:TEXT),15,2)+'</vBC>'
	cString += '<vAliq>'    +ConvType(Val(aImposto[nX]:_Tributo:_Aliquota:TEXT),5,2)+'</vAliq>'
	cString += '<vISSQN>'   +ConvType(Val(aImposto[nX]:_Tributo:_Valor:TEXT),15,2)+'</vISSQN>'
	cString += '<cMunFG>'   +aImposto[nX]:_Cpl:_cMunFg:TEXT+'</cMunFG>'
	If cVersao >= "1.10"
		cString += '<cListServ>'+aImposto[nX]:_Cpl:_cListServ:TEXT+'</cListServ>'

		//Implementado pelo layout 2.00 da NF-e
		If cVersao >= "2.00"
			cString += '<cSitTrib>'+aImposto[nX]:_Cpl:_cSitTrib:TEXT+'</cSitTrib>'
		EndIf
	EndIf
	cString += '</ISSQN>'

	aImp[9][1] += Val(IIf(Type("aImposto[nX]:_Tributo:_vBC:TEXT")  =="U","0" ,aImposto[nX]:_Tributo:_vBC:TEXT))
	aImp[9][2] += Val(IIf(Type("aImposto[nX]:_Tributo:_valor:TEXT")=="U","0",aImposto[nX]:_Tributo:_valor:TEXT))
	aImp[9][3] += Val(oDet:_Prod:_vProd:TEXT)
	aImp[9][4] += nValPis
	aImp[9][5] += nValCof
EndIf

cString += '</imposto>'
If !lCdata
	cString += NfeTag('<infAdProd>',"oXml:_infAdProd:TEXT")
Else
	cString += '<infAdProd>'+"<![CDATA[<![CDATA["+oXml:_infAdProd:TEXT+"]]]]><![CDATA[>]]>"+'</infAdProd>'
EndIf
cString += '</det>'
Return(cString)
       


Static Function XmlNfeTotal(cVersao,oTotal,aImp,aTot)

Local nX       := 0
Local aLacre   := {}
Private aAux   := aImp
Private aTrib  := {}
Private oXml   := oTotal
Private cString:= ""

cString += '<total>'
cString += '<ICMSTot>'
cString += '<vBC>'    +ConvType(aImp[1][1],15,2)+'</vBC>'
cString += '<vICMS>'  +ConvType(aImp[1][2],15,2)+'</vICMS>'
cString += '<vBCST>'  +ConvType(aImp[2][1],15,2)+'</vBCST>'
cString += '<vST>'    +ConvType(aImp[2][2],15,2)+'</vST>'
cString += '<vProd>'  +ConvType(aTot[1],15,2)+'</vProd>'
cString += '<vFrete>' +ConvType(aTot[2],15,2)+'</vFrete>'
cString += '<vSeg>'   +ConvType(aTot[3],15,2)+'</vSeg>'
cString += '<vDesc>'  +ConvType(aTot[4],15,2)+'</vDesc>'
cString += '<vII>'    +ConvType(aImp[4][2],15,2)+'</vII>'
cString += '<vIPI>'   +ConvType(aImp[3][2],15,2)+'</vIPI>'
cString += '<vPIS>'   +ConvType(aImp[5][2],15,2)+'</vPIS>'
cString += '<vCOFINS>'+ConvType(aImp[7][2],15,2)+'</vCOFINS>'
cString += '<vOutro>' +ConvType(aTot[5],15,2)+'</vOutro>'
cString += '<vNF>'    +ConvType(Val(oTotal:_vNF:TEXT),15,2)+'</vNF>'
cString += '</ICMSTot>'
If aImp[9][2]>0
	cString += '<ISSQNtot>'
	cString += NfeTag('<vServ>'  ,"ConvType(aAux[9][3],15,2)")	
	cString += NfeTag('<vBC>'    ,"ConvType(aAux[9][1],15,2)")
	cString += NfeTag('<vISS>'   ,"ConvType(aAux[9][2],15,2)")
	cString += NfeTag('<vPIS>'   ,"ConvType(aAux[9][4],15,2)")
	cString += NfeTag('<vCOFINS>',"ConvType(aAux[9][5],15,2)")
	cString += '</ISSQNtot>'
EndIf
If Type("oXml:_TributoRetido")<>"U"
	If Type("oXml:_TributoRetido")=="A"
		aTrib := oTotal:_TributoRetido
	Else
		aTrib := {oTotal:_TributoRetido}
	EndIf
	cString += '<retTrib>'	
	nX := Ascan(aTrib,{|o| o:_Codigo:TEXT == "PIS"})
	If nX > 0
		cString += '<vRetPIS>'+ConvType(Val(aTrib[nX]:_Valor:TEXT),15,2)+'</vRetPIS>'
	EndIf
	nX := Ascan(aTrib,{|o| o:_Codigo:TEXT == "COFINS"})
	If nX > 0
		cString += '<vRetCOFINS>'+ConvType(Val(aTrib[nX]:_Valor:TEXT),15,2)+'</vRetCOFINS>'
	EndIf
	nX := Ascan(aTrib,{|o| o:_Codigo:TEXT == "CSLL"})
	If nX > 0
		cString += '<vRetCSLL>'+ConvType(Val(aTrib[nX]:_Valor:TEXT),15,2)+'</vRetCSLL>'
	EndIf
	nX := Ascan(aTrib,{|o| o:_Codigo:TEXT == "IRRF"})
	If nX > 0
		cString += '<vBCIRRF>'+ConvType(Val(aTrib[nX]:_BC:TEXT),15,2)+'</vBCIRRF>'
		cString += '<vIRRF>'+ConvType(Val(aTrib[nX]:_Valor:TEXT),15,2)+'</vIRRF>'
	EndIf
	nX := Ascan(aTrib,{|o| o:_Codigo:TEXT == "INSS"})
	If nX > 0	
		cString += '<vBCRetPrev>'+ConvType(Val(aTrib[nX]:_BC:TEXT),15,2)+'</vBCRetPrev>'
	EndIf
	If type ("oXml:_TRIBUTORETIDO:_VALOR")<>"U"
		cString += '<vRetPrev>'+ConvType(Val(aTrib[nX]:_Valor:TEXT),15,2)+'</vRetPrev>'
	EndIf
	cString += '</retTrib>'
EndIf
cString += '</total>'
Return(cString)

Static Function XmlNfeTransp(cVersao,oTransp)
        
Local nZ        := 0
Local nY        := 0
Private aVol    := {}
Private nX      := 0
Private oXml    := oTransp
Private aReboque := {}
cString := ""

cString += '<transp>'
cString += '<modFrete>'+oXml:_ModFrete:TEXT+'</modFrete>'
If Type("oXml:_Transporta")<>"U"
	cString += '<transporta>'
	cString += NfeTag('<CNPJ>'  ,"oXml:_Transporta:_CNPJ:TEXT")
	cString += NfeTag('<CPF>'   ,"oXml:_Transporta:_CPF:TEXT")
	cString += NfeTag('<xNome>' ,"oXml:_Transporta:_Nome:TEXT")
	cString += NfeTag('<IE>'    ,"oXml:_Transporta:_IE:TEXT")
	cString += NfeTag('<xEnder>',"oXml:_Transporta:_Ender:TEXT")
	cString += NfeTag('<xMun>'  ,"oXml:_Transporta:_Mun:TEXT")
	cString += NfeTag('<UF>'    ,"oXml:_Transporta:_UF:TEXT")
	cString += '</transporta>'
EndIf
If Type("oXml:_RetTransp")<>"U" .And. Val(oXml:_RetTransp:_Tributo:_Valor:TEXT)>0
	cString += '<retTransp>'
	cString += '<vServ>'   +ConvType(Val(oXml:_RetTransp:_Cpl:_Valor:TEXT),15,2)+'</vServ>'
	cString += '<vBCRet>'  +ConvType(Val(oXml:_RetTransp:_Tributo:_vBC:TEXT),15,2)+'</vBCRet>'
	cString += '<pICMSRet>'+ConvType(Val(oXml:_RetTransp:_Tributo:_Aliquota:TEXT),15,2)+'</pICMSRet>'
	cString += '<vICMSRet>'+ConvType(Val(oXml:_RetTransp:_Tributo:_Valor:TEXT),15,2)+'</vICMSRet>'
	cString += '<CFOP>'    +oXml:_RetTransp:_Cpl:_CFOP:TEXT+'</CFOP>'
	cString += '<cMunFG>'  +oXml:_RetTransp:_Cpl:_cMunFG:TEXT+'</cMunFG>'
	cString += '</retTransp>'
EndIf
If Type("oXml:_Veictransp")<>"U"
	cString += '<veicTransp>'
	cString += '<placa>'+oXml:_Veictransp:_Placa:TEXT+'</placa>'
	cString += '<UF>'   +oXml:_Veictransp:_UF:TEXT+'</UF>'
	cString += NfeTag('<RNTC>',"oXml:_Veictransp:_RNTC:TEXT")
	cString += '</veicTransp>'
EndIf
If Type("oXml:_Reboque")<>"U"
	If Type("oXml:_Reboque")=="A"
		aReboque := oXml:_Reboque
    Else
        aReboque := {oXml:_Reboque}
    EndIf
    For nZ := 1 To Min(2,Len(aReboque))
		nX := nZ
        cString += '<reboque>'
        cString += '<placa>'+aReboque[nX]:_Placa:TEXT+'</placa>'
        cString += '<UF>'   +aReboque[nX]:_UF:TEXT+'</UF>'
        cString += NfeTag('<RNTC>',"aReboque[nX]:_RNTC:TEXT")

		//Implementado pelo layout 2.00 da NF-e
        If cVersao >= "2.00"
	        cString += NfeTag('<vagao>',"aReboque[nX]:_vagao:TEXT")
	        cString += NfeTag('<balsa>',"aReboque[nX]:_balsa:TEXT")
        EndIf
        cString += '</reboque>'
 	Next nZ
EndIf

If Type("oXml:_Vol")<>"U"
	If ValType(oXml:_Vol)=="A"
		aVol := oXml:_Vol
	Else
		aVol := {oXml:_Vol}
	EndIf
	For nZ := 1 To Len(aVol)		
		nX := nZ
		cString += '<vol>'
		cString += NfeTag('<qVol>'  ,"ConvType(Val(aVol[nX]:_qVol:TEXT),15,0)")
		cString += NfeTag('<esp>'   ,"aVol[nX]:_esp:TEXT")
		cString += NfeTag('<marca>' ,"aVol[nX]:_Marca:TEXT")
		cString += NfeTag('<nVol>'  ,"aVol[nX]:_nVol:TEXT")
		cString += NfeTag('<pesoL>' ,"ConvType(Val(aVol[nX]:_pesol:TEXT),15,3)")
		cString += NfeTag('<pesoB>' ,"ConvType(Val(aVol[nX]:_pesob:TEXT),15,3)")
		If Type("aVol[nX]:_Lacres")<>"U"
			If ValType(aVol[nX]:_Lacres) == "A"
				aLacres := aVol[nX]:_Lacres
			Else
				aLacres := {aVol[nX]:_Lacres}
			EndIf
			For nY := 1 To Len(aLacres)
				cString += '<lacres>'
				cString += '<nLacre>'+aLacres[nY]:_LACRE:TEXT+'</nLacre>'
				cString += '</lacres>'
			Next nY
		EndIf
		cString += '</vol>'
	Next nX
EndIf
cString += '</transp>'
Return(cString)

Static Function XmlNfeCob(cVersao,oDupl)

Local nZ        := 0
Private oXml    := oDupl
Private aDupl   := {} 
Private nX      := 0
cString := ""

If oDupl <> Nil
	If ValType(oDupl:_Dup)=="A"
		aDupl := oDupl:_Dup
	Else
		aDupl := {oDupl:_Dup}
	EndIf
	cString += '<cobr>'
	For nZ := 1 To Len(aDupl)
		nX := nZ
		cString += '<dup>'
		cString += '<nDup>' +aDupl[nX]:_Dup:TEXT+'</nDup>'
		cString += '<dVenc>'+aDupl[nX]:_dtVenc:TEXT+'</dVenc>'
		cString += '<vDup>' +ConvType(Val(aDupl[nX]:_vDup:TEXT),15,2)+'</vDup>'
		cString += '</dup>'
	Next nX	
	cString += '</cobr>'
EndIf
Return(cString)

Static Function XmlNfeInf(cVersao,oInf,lCdata)
Local nZ        := 0
Local cCpl		:= ""
Local aObsFisco := {}
Local aprocRef	:=	{}

Private nX      := 0
Private oXml    := oInf

Default lCdata  := .F.

cString := ""
If oInf <> Nil
	cString += '<infAdic>'
	If cVersao < "1.11"
		cString += NfeTag('<infAdFisco>',"ConvType(oXml:_Cpl:_Fisco:TEXT,256,0)")
	Else
		cString += NfeTag('<infAdFisco>',"ConvType(oXml:_Cpl:_Fisco:TEXT,2000,0)")
	EndIf
	If cVersao < "1.10"
		cString += NfeTag('<infCpl>',"oXml:_Cpl:TEXT")
	Else
		If Type("oXml:_Cpl")<>"U" .And. !Empty("oXml:_Cpl:TEXT")
			cCpl := oXml:_Cpl:TEXT 
			If "<![CDATA[" $ cCpl                  
				cCpl := (StrTran(cCpl,"<![CDATA[","<![CDATA[<![CDATA["))
				cCpl = (StrTran(cCpl,"]]>","]]]]><![CDATA[>]]>"))
		   		cString += '<infCpl>'+cCpl+'</infCpl>'
		  	Else
				cString += NfeTag('<infCpl>',"ConvType(oXml:_Cpl:TEXT,5000,0)")
            EndIf

		EndIf
	EndIf

	If Type("oXml:_obsCont")<>"U"
		If Type("oXml:_obsCont")=="A"
			aObsCont := oXml:_obsCont
	    Else
	        aObsCont := {oXml:_obsCont}
	    EndIf
	    For nZ := 1 To Len(aObsCont) // conforme manual da SEFAZ possibilita ter informacoes somente 10 TAG's obsCont
			nX := nZ 
			If nx <= 10
				cXcampo := Convtype(aObsCont[nX]:_xCampo:TEXT,20)
		        cString += '<obsCont xCampo="'+cXcampo+'">'
		        cString += '<xTexto>'+Convtype(aObsCont[nX]:_xTexto:TEXT,60)+'</xTexto>'
		        cString += '</obsCont>'
		  	Else
		  		Exit
		  	EndIf
	 	Next nZ
	EndIf
	
	//Implementado pelo layout 2.00 da NF-e
	If cVersao >= "2.00" .And. Type("oXml:_obsFisco")<>"U"
		If Type("oXml:_obsFisco")=="A"
			aObsFisco := oXml:_obsFisco
	    Else
	        aObsFisco := {oXml:_obsFisco}
	    EndIf
	    For nZ := 1 To Len(aObsFisco) // conforme manual da SEFAZ possibilita ter informacoes somente 10 TAG's obsCont
			nX := nZ 
			If nx <= 10
				cXcampo := Convtype(aObsFisco[nX]:_xCampo:TEXT,20)
		        cString += '<obsFisco xCampo="'+cXcampo+'">'
		        cString += '<xTexto>'+Convtype(aObsFisco[nX]:_xTexto:TEXT,60)+'</xTexto>'
		        cString += '</obsFisco>'
		  	Else
		  		Exit
		  	EndIf
	 	Next nZ
	EndIf
	
	//Implementado pelo layout 2.00 da NF-e
	If cVersao >= "2.00" .And. Type("oXml:_procRef")<>"U"
		If Type("oXml:_procRef")=="A"
			aprocRef := oXml:_procRef
	    Else
	        aprocRef := {oXml:_procRef}
	    EndIf
	    For nZ := 1 To Len(aprocRef) // conforme manual da SEFAZ possibilita ter informacoes somente 10 TAG's obsCont
			nX := nZ 
			If nx <= 10
				cXcampo := Convtype(aprocRef[nX]:_xCampo:TEXT,20)
		        cString += '<procRef>'
		        cString += '<nProc>'+Convtype(aprocRef[nX]:_nProc:TEXT,60)+'</nProc>'
		        cString += '<indProc>'+Convtype(aprocRef[nX]:_indProc:TEXT,1)+'</indProc>'
		        cString += '</procRef>'
		  	Else
		  		Exit
		  	EndIf
	 	Next nZ
	EndIf
	cString += '</infAdic>'	
EndIf
Return(cString)

Static Function XmlNfeExp(cVersao,oExp)

Private oXml    := oExp
cString := ""
If oExp <> Nil
	cString += '<exporta>'
	cString += NfeTag('<UFEmbarq>',"oXml:_UFEmbarq:TEXT")
	cString += NfeTag('<xLocEmbarq>',"oXml:_locembarq:TEXT")
	cString += '</exporta>'	
EndIf
Return(cString)


Static Function XmlNfeInfCompra(cVersao,oCompra)

Private oXml    := oCompra
cString := ""
If oCompra <> Nil .And. cVersao >= "1.09"
	cString += '<compra>'
	cString += NfeTag('<xNEmp>',"oXml:_NEmp:TEXT")
	cString += NfeTag('<xPed>',"oXml:_Pedido:TEXT")
	cString += NfeTag('<xCont>',"oXml:_Contrato:TEXT")
	cString += '</compra>'
EndIf
Return(cString)




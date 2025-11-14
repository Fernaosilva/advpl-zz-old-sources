#INCLUDE 'Protheus.ch' 
#INCLUDE 'MATA116I.ch'

#DEFINE DIRXML  "XMLNFE\" 
#DEFINE DIRALER "NEW\"
#DEFINE DIRLIDO "OLD\"
#DEFINE DIRERRO "ERR\" 
#DEFINE DIRSOLU "SOL\"

/*/{Protheus.doc}ImpXML_Cte
Faz o processamento do arquivo xml CT-e no diretorio NEW para 
gravar os registros do arquivo XML nas tabelas SDS e SDT.

@param	cFile: caminho do Arquivo XML.
@param	lJob: indica se a rotina esta sendo executada via JOB.
@param	aProc: grava msgs de sucesso no array aProc durante a importacao.
@param	aErros: grava msg de falha no array durante a importacao.
@param	oXML: objeto com o conteudo XML do documento.

@return lRet: indica se a importacao foi feita com sucesso.

@author Rodrigo de Toledo Silva
@since  16/05/12
/*/

Function ImpXML_Cte(cFile,lJob,aProc,aErros,oXml,aErroErp,aFilDest,oXMLCanc)

Local cPrdFrete	:= ""
Local cError		:= ""
Local cCNPJ_CT	:= ""
Local cCNPJ_CF	:= ""
Local cFornCTe	:= ""
Local cLojaCTe	:= ""
Local cNomeCTe	:= ""
Local cCodiRem	:= ""
Local cLojaRem	:= ""
Local cChaveNF	:= ""
Local cTES_CT		:= ""
Local cCPag_CT	:= ""
Local cTipoFrete	:= ""
Local cTagDest	:= ""
local cTagRem		:= ""
Local cQuery		:= ""
Local cTabRem		:= ""
Local cRetPrd		:= ""
Local cFilSeek	:= ""
Local cFilBkp		:= ""
Local cDoc			:= ""
Local cSerie		:= ""
Local cTpCte		:= ""
Local cChvNFOr	:= ""
Local cIEDestT4	:= ""
Local cTagMsg		:= ""
Local cNomeXml	:= ""
Local cVersao		:= oXML:_InfCte:_Versao:Text
Local cMotivo		:= ""
Local cHrEmis		:= ""

Local lRet			:= .T.
Local lRemet		:= .F.
Local lDelFile	:= .T.
Local lDesTrFil	:= .F.
Local lCliente	:= .F.
Local lDevSemSF1	:= .F.
Local lToma4		:= .F.
Local lNoFilial	:= .F.
Local lMovSolu	:= .F.
Local lComp		:= .F. // Indica se CTe é do tipo complementar
Local lDevBen		:= .F. // Devolução ou Beneficiamento
Local lT4DifDest	:= .F.
Local lT3Exped	:= .F.
Local lT3Remet	:= .F.
Local lBaseICMS	:= .F.
Local lValICMS	:= .F.
Local lAliqICMS	:= .F.
Local lFornExt	:= .F.
Local lCliForDup	:= .F.
Local lFornOri	:= .T.
Local lMt116XmlCt	:= ExistBlock("MT116XMLCT")
Local lA116IFor	:= ExistBlock("A116IFOR")
Local lA116ITPCT	:= ExistBlock("A116ITPCT")
Local lA116ICHV	:= ExistBlock("A116ICHV")
Local lA116iComp	:= ExistBlock("A116ICOMP")
Local lSoluConf	:= SuperGetMV("MV_XMLSOLU",.F.,.F.)
Local lNewColab	:= Findfunction("ColUsaColab") .And. ColUsaColab('6')
Local lVlrFrtZero	:= .F.

//lPreNota = .T. (Não Classificado), lPreNota = .F. (Classificado)
//MV_CTECLAS = .F. (Não Classificado), MV_CTECLAS = .T. (Classificado)
Local lPreNota	:= !SuperGetMV("MV_CTECLAS",.F.,.F.) 

Local nX			:= 0
Local nPesoBruto	:= 0
Local nPesoLiqui	:= 0    
Local nY			:= 0
Local nCount		:= 0
Local nTamFil		:= 0
Local nZ			:= 0
Local nBaseICMS	:= 0
Local nValICMS	:= 0
Local nAliqICMS	:= 0
Local nDevOri		:= 0
Local nNorOri		:= 0
Local nPos			:= 0
Local nVlrFrt		:= 0

Local aDadosAux	:= Array(4) //-- 1- Codigo; 2-Loja; 3-Fornecedor ou Cliente
Local aDadosFor	:= Array(2) //-- 1- Codigo; 2-Loja
Local aDadosCli	:= Array(2) //-- 1- Codigo; 2-Loja
Local aCabec116	:= {}
Local aItens116	:= {}
Local aAux			:= {}
Local aEspecVol	:= {}
Local aAux1		:= {}
Local aAuxFor		:= {}
Local aParamPE	:= {}
Local aChave		:= {}
Local aItensComp	:= {}
Local aA116IDOC	:= {}
Local aFornChv	:= {}
Local aExcStat 	:= {"100","102","103","104","105","106","107","108","109","110","111","112","113","114","134","135","136","301"}

Local oICMS
Local oICMSTipo
Local oICMSNode

Default lJob    := .T.
Default aProc   := {}
Default aErros  := {}
Default aErroERP := {} 
Default aFilDest := {"","","","",""}

//-- Verifica se o arquivo pertence a filial corrente
If !CTe_VldEmp(oXML,SM0->M0_CGC,@lDesTrFil,@lToma4,lJob,cFile,@lNoFilial,@aFilDest,@lMovSolu,lSoluConf,,,@aErros,@aErroERP,@lT4DifDest,@lT3Exped,@lT3Remet)
	If ValType(oXML) == "U"
		lRet := .F.
	Else
		If !lNewColab	
			If !lJob
				aAdd(aErros,{cFile,"COM002 - " + STR0002,""})
				Aviso(STR0001,STR0002,{"OK"},2,"ImpXML_CTe")//"Erro"#"Este XML pertence a outra empresa/filial e não podera ser processado na empresa/filial corrente."
			EndIf
			
			aAdd(aErroErp,{cFile,"COM002"})
			lDelFile := .F.		
			lRet := .F.
			
			If lNoFilial
				aAdd(aErros,{cFile,STR0020,STR0021}) // Nao foi localizada nenhuma empresa/filial que corresponde ao destinatario desta nota. O arquivo XML foi movido para o diretorio de inconsistencias.
				lDelFile := .T.
			EndIf
			
			If lMovSolu
				aAdd(aErros,{cFile,STR0022,STR0023}) // Foi encontrada mais de uma filial que corresponde ao destinatario desta nota. O arquivo XML foi movido para o diretorio de solucao de conflitos.
				lDelFile := .T.
			EndIf
		Else
			lRet := .F.
		EndIf
	Endif
EndIf

//Verifica se XML é Cancelado ou Rejeitado.
If lRet .And. ValType(oXMLCanc) <> "U"
	If Valtype(XmlChildEx(oXMLCanc:_infProt,"_CSTAT")) <> "U"
		//Chave CT-e
		cChaveCte	:= Right(AllTrim(oXML:_InfCte:_Id:Text),44)
		
		//Motivo rejeição
		If Valtype(XmlChildEx(oXMLCanc:_infProt,"_XMOTIVO")) <> "U"
			cMotivo := ConvASC(oXMLCanc:_infProt:_xMotivo:Text)  
		Endif
		
		//Busca status
		nPos := aScan(aExcStat,AllTrim(oXMLCanc:_infProt:_cStat:Text))
		
		//Status de cancelado ou rejeitado
		If nPos == 0
			If AllTrim(oXMLCanc:_infProt:_cStat:Text) == "101" //Cancelado
				If !lJob
					Aviso(STR0001,"CT-e cancelado: " + cChaveCte,{"OK"},2,"ImpXML_CTe")//"Erro"#"CT-e cancelado
				EndIf
				
				aAdd(aErros,{cFile,"COM036 - CT-e cancelado: " + cChaveCte,""})
				aAdd(aErroErp,{cFile,"COM036"})
				lRet := .F.
			Else //Rejeitado
				If !lJob
					Aviso(STR0001,"CT-e rejeitado: " + cChaveCte + " - Motivo: " + cMotivo,{"OK"},2,"ImpXML_CTe")//"Erro"#"CT-e cancelado
				EndIf
				
				aAdd(aErros,{cFile,"COM037 - CT-e rejeitado: " + cChaveCte + " - Motivo: " + cMotivo,""})
				aAdd(aErroErp,{cFile,"COM037"})
				lRet := .F.
			Endif	
		Endif
	Endif
	
	If Valtype(XmlChildEx(oXMLCanc:_infProt,"_DHRECBTO")) <> "U"
		cHrEmis := Substr(oXMLCanc:_infProt:_DhRecbto:Text,12)
	Endif	
Endif

//-- Verifica se o ID ja foi processado
If lRet
	SDS->(dbSetOrder(2))
	cFilSeek := A140IFSeek("SDS",aFilDest)
	If lRet .And. SDS->(dbSeek(cFilSeek+Right(AllTrim(oXML:_InfCte:_Id:Text),44)))
		If lJob
			aAdd(aErros,{cFile,"COM019 - " + STR0003 +SDS->(DS_DOC+"/"+DS_SERIE); //"ID de CT-e já registrado na NF "
							 + STR0004 + " (" +SDS->(DS_FORNEC +"/" +DS_LOJA)+ ").",STR0005}) //"do Fornecedor/Cliente "#"Exclua o documento registrado na ocorrência."
		Else 
			Aviso(STR0001,STR0003 +SDS->(DS_DOC+"/"+DS_SERIE);
								 + STR0004 + SDS->(DS_FORNEC+"/"+DS_LOJA) +".",{"OK"},2,"ImpXML_CTe")
		EndIf
		aAdd(aErroErp,{cFile,"COM019"})
		lRet := .F.
		lMovSolu := .F.
	EndIf
EndIf

//-- Verifica se CTe é do tipo complementar
If lRet .And. Valtype(XmlChildEx(oXml:_InfCte,"_INFCTECOMP")) != "U"
	lComp := .T.
EndIf

//-- Verifica se o fornecedor do conhecimento esta cadastrado no sistema.
If lRet
	If ValType(XmlChildEx(oXML:_InfCte:_Emit,"_CNPJ")) <> "U"
		cCNPJ_CT := AllTrim(oXML:_InfCte:_Emit:_CNPJ:Text)
	Else
		cCNPJ_CT := AllTrim(oXML:_InfCte:_Emit:_CPF:Text)
	EndIf
	
	aDadosAux := A116ICLIFOR(cCNPJ_CT,AllTrim(oXML:_InfCte:_Emit:_IE:Text),"SA2",aFilDest,oXML,'E')
	
	If Len(aDadosAux) == 0
		If lJob
			aAdd(aErros,{cFile,"COM007 - " + STR0006 + oXML:_InfCte:_Emit:_Xnome:Text +" [" + Transform(cCNPJ_CT,"@R 99.999.999/9999-99") +"] "+ STR0007,STR0008}) //"Fornecedor"#"inexistente na base."#"Gere cadastro para este fornecedor."
		Else
			Aviso(STR0001,STR0006 + oXML:_InfCte:_Emit:_Xnome:Text +" [" + Transform(cCNPJ_CT,"@R 99.999.999/9999-99") +"] "+ STR0007,STR0008,2,"ImpXML_CTe") //"Fornecedor inexistente na base. Gere cadastro para este fornecedor."#"	
		EndIF		
		aAdd(aErroErp,{cFile,"COM007"})			
		lRet := .F.
	ElseIf !aDadosAux[1,1] .And. aDadosAux[1,5] // Se encontrou o cadastro e o mesmo esta bloqueado.
		If lJob
			aAdd(aErros,{cFile,"COM030 - " + STR0006 + oXML:_InfCte:_Emit:_Xnome:Text +" [" + Transform(cCNPJ_CT,"@R 99.999.999/9999-99") +"] "+ STR0037,STR0038}) //"Fornecedor"#"bloqueado."#"Realize o desbloqueio"
		Else
			Aviso(STR0001,STR0006 + oXML:_InfCte:_Emit:_Xnome:Text +" [" + Transform(cCNPJ_CT,"@R 99.999.999/9999-99") +"] "+ STR0037,STR0038,2,"ImpXML_CTe") //"Fornecedor""bloqueado."#"Realize o desbloqueio"#"	
		EndIF		
		
		aAdd(aErroErp,{cFile,"COM030"})			
		lRet := .F.
	Elseif !aDadosAux[1,1]
		If lJob
			aAdd(aErros,{cFile,"COM028 - " + STR0032 + Transform(cCNPJ_CT,"@R 99.999.999/9999-99") + STR0033, STR0034})
		Else
			Aviso(STR0001,STR0032 + Transform(cCNPJ_CT,"@R 99.999.999/9999-99") + STR0033 ,{"OK"},2,"ImpXML_CTe")
		EndIf
		aAdd(aErroErp,{cFile,"COM028"})
		lRet := .F.
	Else
		cFornCTe := aDadosAux[1,2]
		cLojaCTe := aDadosAux[1,3]
		cNomeCTe := Posicione("SA2",1,xFilial("SA2") + cFornCTe + cLojaCTe,"A2_NOME")
	Endif
EndIf

//Identifica se a empresa foi remetente das notas fiscais contidas no conhecimento:

//Se sim, significa que as notas contidas no conhecimento sao notas de saida, podendo ser
//notas de venda, devolucao de compras ou devolucao de remessa para beneficiamento.

//Se nao, significa que as notas contidas no conhecimento sao notas de entrada, podendo ser
//notas de compra, devolucao de vendas ou remessa para beneficiamento.
If lRet
	cTagRem := If(ValType(XmlChildEx(oXML:_InfCte,"_REM")) == "O",If(ValType(XmlChildEx(oXML:_InfCte:_Rem,"_CNPJ")) == "O","_CNPJ","_CPF"),"")
	
	If ( lRemet := (SM0->M0_CGC == If(!Empty(cTagRem),(AllTrim(XmlChildEx(oXML:_InfCte:_Rem,cTagRem):Text)),"")) .And. !lDesTrFil )
		cTagDest := If(ValType(XmlChildEx(oXML:_InfCte:_Dest,"_CNPJ")) == "O","_CNPJ","_CPF")
		
		cCNPJ_CF  := AllTrim(XmlChildEx(oXML:_InfCte:_Dest,cTagDest):Text) //-- Armazena o CNPJ do destinatario das notas contidas no conhecimento
		cIEDestT4 := Iif(ValType(XmlChildEx(oXML:_InfCte:_Dest,"_IE")) == "O",AllTrim(oXML:_InfCte:_Dest:_IE:Text),"")
		cNomeXml  := AllTrim(XmlChildEx(oXML:_InfCte:_Dest, "_XNOME"):Text)
		
		cTipoFrete := "F"
			
		//-- Como no XML nao e possivel saber se o destinatario e cliente ou fornecedor
		//-- Validarei os dois casos
		If !Empty(cCNPJ_CF)
			aDadosAux := A116ICLIFOR(cCNPJ_CF,cIEDestT4,"SA2",aFilDest,oXML,'D')
			If Len(aDadosAux) == 0
				aDadosAux := A116ICLIFOR(cCNPJ_CF,cIEDestT4,"SA1",aFilDest,oXML,'D')
			Endif
		EndIf
		
		// Verifica a TAG <TpCte> para analisar se a nota eh complementar.
		cTpCte := If(ValType(XmlChildEx(oXML:_InfCte,"_IDE")) == "O",AllTrim(oXML:_InfCte:_Ide:_tpCTe:Text),"") //-- Armazena o tipo do CT-e.
		
		// Opcoes para <TpCte>:
		// 0 - CT-e Normal;
		// 1 - CT-e de Complemento de Valores;
		// 2 - CT-e de Anulação de Valores;
		// 3 - CT-e Substituto.
		
		If cTpCte == '1' // CT-e de Complemento de Valores
			lRemet := .F.
		EndIf
		
		cTagMsg := '_Dest'
	ElseIf lToma4
		cCNPJ_CF := If(ValType(XmlChildEx(oXML:_InfCte,"_REM")) == "O",AllTrim(XmlChildEx(oXML:_InfCte:_Rem,cTagRem):Text),"") //-- Armazena o CNPJ do remetente das notas contidas no conhecimento
		cIERem   := If(ValType(XmlChildEx(oXML:_InfCte,"_REM")) == "O",AllTrim(XmlChildEx(oXML:_InfCte:_Rem,"_IE"):Text),"")
		cNomeXml := If(ValType(XmlChildEx(oXML:_InfCte,"_REM")) == "O",AllTrim(XmlChildEx(oXML:_InfCte:_Rem,"_XNOME"):Text),"")
		
		cTipoFrete := "F" 
		
		//-- Como no XML nao e possivel saber se o destinatario e cliente ou fornecedor
		//-- Validarei os dois casos
		If !Empty(cCNPJ_CF)
			aDadosAux := A116ICLIFOR(cCNPJ_CF,cIERem,"SA2",aFilDest,oXML,'R')
			If Len(aDadosAux) == 0
				aDadosAux := A116ICLIFOR(cCNPJ_CF,cIERem,"SA1",aFilDest,oXML,'R')
			Endif
		Endif
		
		cTagMsg := '_Rem'
	Else
		cCNPJ_CF := If(ValType(XmlChildEx(oXML:_InfCte,"_REM")) == "O",AllTrim(XmlChildEx(oXML:_InfCte:_Rem,cTagRem):Text),"") //-- Armazena o CNPJ do remetente das notas contidas no conhecimento
		cIERem   := If(ValType(XmlChildEx(oXML:_InfCte,"_REM")) == "O",AllTrim(XmlChildEx(oXML:_InfCte:_Rem,"_IE"):Text),"")
		cNomeXml := If(ValType(XmlChildEx(oXML:_InfCte,"_REM")) == "O",AllTrim(XmlChildEx(oXML:_InfCte:_Rem,"_XNOME"):Text),"")
		
		cTipoFrete := "C" 
		
		//-- Como no XML nao e possivel saber se o destinatario e cliente ou fornecedor
		//-- Validarei os dois casos
		If !Empty(cCNPJ_CF)
			aDadosAux := A116ICLIFOR(cCNPJ_CF,cIERem,"SA2",aFilDest,oXML,'R')
			If Len(aDadosAux) == 0
				aDadosAux := A116ICLIFOR(cCNPJ_CF,cIERem,"SA1",aFilDest,oXML,'R')
			Endif
		Endif
		
		cTagMsg := '_Rem'
	Endif
	
	If lComp
		aAux1 := If(ValType(oXML:_InfCte:_InfCTeComp) == "O",{oXML:_InfCte:_InfCTeComp},oXML:_InfCte:_InfCTeComp)
	ElseIf cVersao >= "2.00"
		If ValType(XmlChildEx(oXML:_InfCte:_InfCTeNorm,"_INFDOC")) != "U" .And. ValType(XmlChildEx(oXML:_InfCte:_InfCTeNorm:_InfDoc,"_INFNF")) != "U"
			aAux := If(ValType(oXML:_InfCte:_InfCTeNorm:_InfDoc:_INFNF) == "O",{oXML:_InfCte:_InfCTeNorm:_InfDoc:_INFNF},oXML:_InfCte:_InfCTeNorm:_InfDoc:_INFNF)
		ElseIf ValType(XmlChildEx(oXML:_InfCte:_InfCTeNorm,"_INFDOC")) != "U" .And. ValType(XmlChildEx(oXML:_InfCte:_InfCTeNorm:_InfDoc,"_INFNFE")) != "U"
			aAux1 := If(ValType(oXML:_InfCte:_InfCTeNorm:_InfDoc:_INFNFE) == "O",{oXML:_InfCte:_InfCTeNorm:_InfDoc:_INFNFE},oXML:_InfCte:_InfCTeNorm:_InfDoc:_INFNFE)
		EndIf
	Else
		If ValType(XmlChildEx(oXML:_InfCte:_Rem,"_INFNF")) != "U"
			aAux := If(ValType(oXML:_InfCte:_Rem:_INFNF) == "O",{oXML:_InfCte:_Rem:_INFNF},oXML:_InfCte:_Rem:_INFNF)
		ElseIf ValType(XmlChildEx(oXML:_InfCte:_Rem,"_INFNFE")) != "U"
			aAux1 := If(ValType(oXML:_InfCte:_Rem:_INFNFE) == "O",{oXML:_InfCte:_Rem:_INFNFE},oXML:_InfCte:_Rem:_INFNFE)
		EndIf
	EndIf
	
	If Len(aAux) > 0 .Or. (Len(aAux) == 0 .And. Len(aAux1) == 0)	// Quando preenche aAux significa que o XML contem os numeros das notas originais, portanto o emitente do CTe nao trabalha com NF-e
		If Len(aAux) > 0
			//Se Toma4 diferente do destinatario não validar existencia do cliente/fornecedor
			If lT3Exped .Or. lT4DifDest
				cCodiRem 		:= CriaVar("A2_COD",.F.)
				cLojaRem 		:= CriaVar("A2_LOJA",.F.)
				aDadosFor[1]	:= CriaVar("A2_COD",.F.)
				aDadosFor[2]	:= CriaVar("A2_LOJA",.F.)
				aDadosCli[1]	:= CriaVar("A1_COD",.F.)
				aDadosCli[2]	:= CriaVar("A1_LOJA",.F.)
			Else
				If Len(aDadosAux) > 0
					If aDadosAux[1,1]
						If aDadosAux[1,4] //É Cliente
							cCodiRem 		:= aDadosAux[1,2]
							cLojaRem 		:= aDadosAux[1,3]
							aDadosCli[1]	:= aDadosAux[1,2]
							aDadosCli[2]	:= aDadosAux[1,3]
							aDadosFor[1]	:= CriaVar("A2_COD",.F.)
							aDadosFor[2]	:= CriaVar("A2_LOJA",.F.)
							lCliente := .T.
						Else //Fornecedor
							cCodiRem 		:= aDadosAux[1,2]
							cLojaRem 		:= aDadosAux[1,3]
							aDadosFor[1]	:= aDadosAux[1,2]
							aDadosFor[2]	:= aDadosAux[1,3]
							aDadosCli[1]	:= CriaVar("A1_COD",.F.)
							aDadosCli[2]	:= CriaVar("A1_LOJA",.F.)
						Endif
					Endif
					If !aDadosAux[1,1] .And. aDadosAux[1,5] // Se Fornecedor ou Cliente bloqueado.
						If lJob
							AAdd(aErros,{cFile,"COM030 - " + STR0009 + cNomeXml + " [" + Transform(cCNPJ_CF,"@R 99.999.999/9999-99") + "] " + STR0037, STR0038})
						Else
							Aviso(STR0001, STR0009 + Transform(cCNPJ_CF,"@R 99.999.999/9999-99") + Space(1) + STR0037 , {"OK"}, 2, "ImpXML_CTe")
						EndIf
						AAdd(aErroErp,{cFile, "COM030"})
						lRet := .F.
					ElseIf !aDadosAux[1,1]
						lCliForDup := .T.
						If lJob
							aAdd(aErros,{cFile,"COM028 - " + STR0032 + Transform(cCNPJ_CF,"@R 99.999.999/9999-99") + STR0033, STR0034})
						Else
							Aviso(STR0001,STR0032 + Transform(cCNPJ_CF,"@R 99.999.999/9999-99") + STR0033 ,{"OK"},2,"ImpXML_CTe")
						EndIf
						aAdd(aErroErp,{cFile,"COM028"})
						lRet := .F.
					ElseIf cCNPJ_CF == "00000000000000"
						lFornExt := .T. //tratamento para quando CTE for com remetente extrangeiro (nao tem CNPJ)
											// deve processar apenas se for NF-E
					ElseIf !Empty(cCNPJ_CF) .And. Empty(cCodiRem) .And. Empty(cLojaRem)
						lRet := .F.	
					EndIf
				Else
					If cTagMsg == "_Rem"
						If lJob
							aAdd(aErros,{cFile,"COM007 - " + STR0006 + oXML:_InfCte:_Rem:_Xnome:Text +" [" + Transform(cCNPJ_CF,"@R 99.999.999/9999-99") +"] "+ STR0007,STR0008}) //"Fornecedor"#"inexistente na base."#"Gere cadastro para este fornecedor."
						Else
							Aviso(STR0001,STR0006 + oXML:_InfCte:_Rem:_Xnome:Text +" [" + Transform(cCNPJ_CF,"@R 99.999.999/9999-99") +"] "+ STR0007,STR0008,2,"ImpXML_CTe") //"Fornecedor inexistente na base. Gere cadastro para este fornecedor."#"	
						EndIF
					Elseif cTagMsg == "_Dest"
						If lJob
							aAdd(aErros,{cFile,"COM007 - " + STR0006 + oXML:_InfCte:_Dest:_Xnome:Text +" [" + Transform(cCNPJ_CF,"@R 99.999.999/9999-99") +"] "+ STR0007,STR0008}) //"Fornecedor"#"inexistente na base."#"Gere cadastro para este fornecedor."
						Else
							Aviso(STR0001,STR0006 + oXML:_InfCte:_Dest:_Xnome:Text +" [" + Transform(cCNPJ_CF,"@R 99.999.999/9999-99") +"] "+ STR0007,STR0008,2,"ImpXML_CTe") //"Fornecedor inexistente na base. Gere cadastro para este fornecedor."#"	
						EndIF
					Endif
					
					aAdd(aErroErp,{cFile,"COM007"})			
					lRet := .F.
				EndIf
			Endif
		Endif
		
		If lRet //Validou fornecedor ou cliente
			
			SF2->(dbClearFilter())
			SF2->(dbSetOrder(1))
			
			SF1->(dbClearFilter())
			SF1->(dbSetOrder(1))
			
			For nX := 1 To Len(aAux)
				If lCliente
					// Tratamento para CTe de devolucao quando o cliente nao aceitou receber a mercadoria
					// Neste caso a transportadora emite um novo CTe referenciando as notas de venda, as notas estarao em SF2 e nao SF1
					cFilSeek := A140IFSeek("SF2",aFilDest)
					
					cChaveNF :=	Padr(AllTrim(aAux[nX]:_nDoc:Text),TamSX3("F2_DOC")[1]) +;
									Padr(AllTrim(aAux[nX]:_Serie:Text),TamSX3("F2_SERIE")[1])
					
					If SF2->(dbSeek(cFilSeek+cChaveNF+aDadosCli[1]+aDadosCli[2]))
						cCodiRem := aDadosCli[1]
						cLojaRem := aDadosCli[2]
					EndIf
				
					If lRet
						aErros	:= {}
						cTipoFrete := "F"
						lDevSemSF1 := .T.
					EndIf
				Else
					cChaveNF :=	PadL(AllTrim(aAux[nX]:_nDoc:Text),TamSX3("F1_DOC")[1], "0") +;
									PadR(AllTrim(aAux[nX]:_Serie:Text),TamSX3("F1_SERIE")[1])
					
					//Ponto de entrada para manipulaça da chave(nº do doc + serie) do doc de origem
					If lA116ICHV
						aChave := ExecBlock("A116ICHV",.F.,.F.,{AllTrim(aAux[nX]:_nDoc:Text),AllTrim(aAux[nX]:_Serie:Text)})
						If ValType(aChave) == "A" .And. Len(aChave) >= 2
							cChaveNF :=	Padr(AllTrim(aChave[1]),TamSX3("F1_DOC")[1],) +;
											Padr(AllTrim(aChave[2]),TamSX3("F1_SERIE")[1])   
						EndIf
					EndIf
				
					//-- Se remetente nao identificado e porque pode ser cliente ou fornecedor
					//-- Dai identifica atraves de seek no SF1
					cFilSeek := A140IFSeek("SF1",aFilDest)
					
					If SF1->(dbSeek(cFilSeek+cChaveNF+aDadosFor[1]+aDadosFor[2])) // Se achar, significa que sao notas de compra
						cCodiRem := aDadosFor[1]
						cLojaRem := aDadosFor[2]
					Else //-- Se nao achou, e porque nota ainda nao estao no sistema: dai nao da pra processar
						lRet := .F.
					EndIf
								
					//-- Registra notas que farao parte do conhecimento
					If lRet
						nTamFil := Len(xFilial("SF1"))
						cChvNFOr := SF1->F1_CHVNFE
						aAdd(aItens116,{{"PRIMARYKEY",SubStr(SF1->&(IndexKey()),nTamFil+1), cCodiRem, cLojaRem}})
						
						lDevBen	:= SF1->F1_TIPO $ "D*B"
						
						If lDevBen
							nDevOri++
						Else
							nNorOri++
						Endif
						
						If nDevOri > 0 .And. nNorOri > 0
							lFornOri := .F.
						Endif
					Else
						If lT3Exped .Or. lT4DifDest .Or. lT3Remet
							lRet := .T.
						Else
							If lJob
								aAdd(aErros,{cFile,"COM020 - " + STR0011 + cChaveNF +" "+ STR0007,STR0012}) //"Documento de entrada inexistente na base. Processe o recebimento deste documento de entrada."
							Else
								Aviso(STR0001,STR0011 + cChaveNF +" "+ STR0007 + STR0012,2,"ImpXML_CTe") //"Documento de entrada inexistente na base. Processe o recebimento deste documento de entrada."
							EndIf
							aAdd(aErroErp,{cFile,"COM020"})
							Exit
						Endif
					EndIf
				Endif
			Next nX
		Endif
	Endif
	
	If lRet .And. Len(aAux1) > 0	// Quando preenche aAux1 significa que o XML contem a chave DANFE das notas originais, portanto o emitente do CTe trabalha com NF-e
		cFilSeek := A140IFSeek("SF1",aFilDest)
		For nX := 1 To Len(aAux1)
			SF1->(dbSetOrder(8))

			If ValType(XmlChildEx(aAux1[nX],"_CHAVE")) == "O"
				cChaveNF := Padr(AllTrim(aAux1[nX]:_chave:Text),TamSX3("F1_CHVNFE")[1])
			ElseIf ValType(XmlChildEx(aAux1[nX],"_CHCTE")) == "O"
				cChaveNF := Padr(AllTrim(aAux1[nX]:_chCTE:Text),TamSX3("F1_CHVNFE")[1])
			EndIf

			//Verifica existência da nota
			If SF1->(dbSeek(xFilial("SF1")+cChaveNF)) .And. !Empty(cChaveNF) //Se nota existir, preenche informações do Remetente com dados da nota
				cCodiRem 	:= SF1->F1_FORNECE
				cLojaRem 	:= SF1->F1_LOJA
				lDevBen	:= SF1->F1_TIPO $ "D*B" 
				
				If lDevBen
					nDevOri++
				Else
					nNorOri++
				Endif
				
				//Se as chaves nfe pertencem a mais de 1 fornecedor, ao incluir o documento de frente
				//não deve ser filtrado pelo fornecedor.
				nPFornChv := aScan(aFornChv,{|x| x == cCodiRem+cLojaRem})
				If nPFornChv == 0
					aAdd(aFornChv,cCodiRem+cLojaRem)
				Endif
				
				If (nDevOri > 0 .And. nNorOri > 0) .Or. Len(aFornChv) > 1
					lFornOri := .F.
				Endif
				
				//-- Registra notas que farao parte do conhecimento
				SF1->(dbSetOrder(1))
				nTamFil := Len(xFilial("SF1"))
				cChvNFOr := SF1->F1_CHVNFE
				aAdd(aItens116,{{"PRIMARYKEY",SubStr(SF1->&(IndexKey()),nTamFil+1), cCodiRem, cLojaRem}})
			Else
				If lT3Exped .Or. lT4DifDest .Or. lT3Remet
					lRet := .T.
				Else
					If lJob
						aAdd(aErros,{cFile, STR0011 + cChaveNF +" "+ STR0007,STR0012}) //"Documento de entrada inexistente na base. Processe o recebimento deste documento de entrada."
					Else
						Aviso(STR0001,STR0011 + cChaveNF +" "+ STR0007 + STR0012,2,"ImpXML_CTe") //"Documento de entrada inexistente na base. Processe o recebimento deste documento de entrada."
					EndIf
					aAdd(aErroErp,{cFile,"COM020"})
					lRet := .F.
				EndIf
			EndIf

			If !lRet	// Nao encontrou NF origem na SF1
						// Tratamento para CTe de devolucao quando o cliente nao aceitou receber a mercadoria
						// Neste caso a transportadora emite um novo CTe referenciando as notas de venda, as notas estarao em SF2 e nao SF1
				SF2->(dbClearFilter())
				SF2->(dbSetOrder(1))
				
				cQuery := " SELECT R_E_C_N_O_ AS RECNO "
				cQuery += " FROM " + RetSqlName("SF2") + " SF2 "
				cQuery += " WHERE D_E_L_E_T_ = ' ' AND"
				cQuery += " F2_CHVNFE = '" + cChaveNF + "' AND"
				cQuery += " F2_FILIAL = '" + xFilial("SF2") + "'"
				cQuery := ChangeQuery(cQuery)
				
				dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),"TMP", .T., .T.)
				TMP->(dbGoTop())
				If TMP->(!Eof())
					aErros	:= {}
					cTipoFrete := "F"
					lDevSemSF1 := .T.
					lRet := .T.
				EndIf
				TMP->(dbCloseArea())
			EndIf

			If !lRet
				If lT3Exped .Or. lT4DifDest
					lRet := .T.
				Else
					Exit
				EndIf
			EndIf

		Next nX
	Endif
	
	If lToma4 .And. Len(aItens116) == 0 
		lToma4NFOri := .F.
	Endif

	If lRet .And. ( (Len(aAux1) == 0 .And. Len(aAux) == 0) .Or. lDevSemSF1 .Or. Len(aItens116) == 0 )
		//-- Ponto de entrada para mudar o produto frete
 		If ExistBlock("A116PRDF")
			cPrdFrete := ExecBlock("A116PRDF",.F.,.F.,{oXML})
			If ValType(cPrdFrete) <> "C" .Or. !SB1->(dbSeek(xFilial("SB1")+cPrdFrete))
				cPrdFrete := SuperGetMV("MV_XMLPFCT",.F.,"")
				If At(";",cPrdFrete) > 0
					cPrdFrete := SubStr(cPrdFrete,1,(At(";",cPrdFrete)-1))
				EndIf
				cPrdFrete := PadR(cPrdFrete,TamSX3("B1_COD")[1])
			EndIf
		Elseif lA116ITPCT
			aParamPE := If(Len(aAux) > 0,aAux,aAux1)
			cRetPrd := ExecBlock("A116ITPCT",.F.,.F.,{aParamPE, oXML})
			If ValType(cRetPrd) == "C" .And. SB1->(dbSeek(xFilial("SB1")+cRetPrd))
				cPrdFrete := PadR(cRetPrd,TamSX3("B1_COD")[1])
				cTipoFrete := "F"
				lRemet := .T.
			Else
				cPrdFrete := SuperGetMV("MV_XMLPFCT",.F.,"")
				If At(";",cPrdFrete) > 0
					cPrdFrete := SubStr(cPrdFrete,1,(At(";",cPrdFrete)-1))
				EndIf
				cPrdFrete := PadR(cPrdFrete,TamSX3("B1_COD")[1])	
			EndIf
		Else
			cPrdFrete := SuperGetMV("MV_XMLPFCT",.F.,"")
			If At(";",cPrdFrete) > 0
				cPrdFrete := SubStr(cPrdFrete,1,(At(";",cPrdFrete)-1))
			EndIf
			cPrdFrete := PadR(cPrdFrete,TamSX3("B1_COD")[1])
		EndIf
	
		If Empty(cPrdFrete) .Or. !SB1->(dbSeek(xFilial("SB1")+cPrdFrete))
			If lJob
				aAdd(aErros,{cFile,"COM023 - " + STR0017,STR0018}) //"Produto frete não informado no parâmetro MV_XMLPFCT ou inexistente no cadastro correspondente."#"Verifique a configuração do parâmetro."
			Else
				Aviso(STR0001,STR0017+STR0018,2,"ImpXML_CTe")
			EndIf
			aAdd(aErroErp,{cFile,"COM023"})
			lRet := .F.
		Else
			cTipoFrete := "F"
			lRemet := .T.
		EndIf
	Endif
	
	//-- Obtem TES e cond. pagto para utilizacao no CT-e
	CTe_RetTES(oXML,@cTES_CT,@cCPag_CT,1)
	
	//-- Valida existencia da TES a utilizar no CTe
	cFilSeek := A140IFSeek("SF4",aFilDest)
	If lRet .And. Empty(cTES_CT) .Or. !SF4->(dbSeek(cFilSeek+cTES_CT))
 		If lJob
			aAdd(aErros,{cFile,"COM021 - " + STR0013,STR0014}) //"TES não informada no parâmetro MV_XMLTECT ou inexistente no cadastro correspondente."
		Else
			Aviso(STR0001,STR0013 + STR0014,2,"ImpXML_CTe")
		EndIf
		aAdd(aErroErp,{cFile,"COM021"})
		lRet := .F.
	EndIf
	
	//-- Valida se o TES esta desbloqueado.
	If lRet
		If SF4->F4_MSBLQL == '1' .And. !lPreNota // TES bloqueado.
	 		If lJob
				aAdd(aErros,{cFile,"COM029 - " + STR0035 + SF4->F4_CODIGO,STR0036}) //"TES bloqueado. Codigo: "#"Verifique a configuração do cadastro."
			Else
				Aviso(STR0001,STR0035 + SF4->F4_CODIGO + Space(1) + STR0036,2,"ImpXML_CTe")
			EndIf
			aAdd(aErroErp,{cFile,"COM029"})
			lRet := .F.
		EndIf
	EndIf
	
	//-- Se TES gera dup., valida existencia da cond. pgto a utilizar no CTe
	cFilSeek := A140IFSeek("SE4",aFilDest)
	If lRet .And. SF4->F4_DUPLIC == "S" .And. (Empty(cCPag_CT) .Or. !SE4->(dbSeek(cFilSeek+cCPag_CT)))
 		If lJob
			aAdd(aErros,{cFile,"COM022 - " + STR0015,STR0016}) //"Condição de pagamento não informada no parâmetro MV_XMLCPCT ou inexistente no cadastro correspondente.Verifique a configuração do parâmetro.
		Else
			Aviso(STR0001,STR0015+STR0016,2,"ImpXML_CTe") //"Condição de pagamento não informada no parâmetro MV_XMLCPCT ou inexistente no cadastro correspondente.Verifique a configuração do parâmetro.
		EndIf
		lRet := .F.
		aAdd(aErroErp,{cFile,"COM022"})
	EndIf
EndIf

// Verifica existência de documento com mesma numeração.
If lRet	
	cDoc := PadL(oXML:_InfCte:_Ide:_nCt:Text,TamSx3("F1_DOC")[1],"0")
	cSerie := PadR(oXML:_InfCte:_Ide:_Serie:Text,TamSx3("F1_SERIE")[1]) 
	
	If ExistBlock("A116IDOC") //Manipula numero e serie do documento
		aA116IDOC := ExecBlock("A116IDOC",.F.,.F.,{cDoc, cSerie})
		If ValType(aA116IDOC) == 'A' .And. Len(aA116IDOC) >= 2
			cDoc	:= aA116IDOC[1]
			cSerie := aA116IDOC[2]
		EndIf
	EndIf
	
	dbSelectArea("SDS")
	dbSetorder(1)
	If msSeek(xFilial("SDS")+cDoc+cSerie+cFornCTe+cLojaCTe)
		If lJob
			aAdd(aErros,{cFile,"COM025 - " + STR0026+" "+cDoc+", "+STR0027+" "+cSerie+" , "+STR0028,STR0029}) //Documento cdoc, serie cSerie, já cadastrado. verifique se o documento já foi importado para o ERP. 
		Else
			Aviso(STR0001,STR0026+" "+cDoc+", "+STR0027+""+cSerie+" , "+STR0028+" "+STR0029,2,"ImpXML_CTe")
		EndIf
		aAdd(aErroErp,{cFile,"COM025"})
		lRet := .F.
	EndIf
EndIf

If lRet
	//-- Separa secao que contem as notas do conhecimento para laco
	If ValType(XmlChildEx(oXML:_InfCte,"_INFCTENORM")) <> "U"
	 	aAux := If(ValType(oXML:_InfCte:_InfCteNorm:_InfCarga:_InfQ) == "O",{oXML:_InfCte:_InfCteNorm:_InfCarga:_InfQ},oXML:_InfCte:_InfCteNorm:_InfCarga:_InfQ)
	EndIf
	
 	For nX := 1 To Len(aAux)
		If Upper(AllTrim(aAux[nX]:_TPMED:Text)) == "PESO BRUTO"
			nPesoBruto := Val(aAux[nX]:_QCARGA:Text)
		EndIf
		If Upper(AllTrim(aAux[nX]:_TPMED:Text)) == "PESO LíQUIDO"
			nPesoLiqui := Val(aAux[nX]:_QCARGA:Text)
		EndIf
		If !("PESO" $ Upper(aAux[nX]:_TPMED:Text)) .And. Len(aEspecVol) < 5
			aAdd(aEspecVol,{AllTrim(aAux[nX]:_TPMED:Text),Val(aAux[nX]:_QCARGA:Text)})
		EndIf
	Next nX
	
	// Apuracao do ICMS para as diversas situacoes tributarias
	If ValType(XmlChildEx(oXML:_InfCte:_imp,"_ICMS")) <> "U"
		If ( oICMS := oXML:_INFCTE:_IMP:_ICMS ) != Nil
			If ( oICMSTipo := XmlGetChild( oICMS, 1 )) != Nil
				For nZ := 1 To 5	// O nivel maximo para descer dentro da tag que define o tipo do ICMS para obter tanto base quanto valor é 5, conforme manual de orientacao do CTe
					If ( oICMSNode := XmlGetChild( oICMSTipo, nZ )) != Nil
						If "vBC" $ oICMSNode:REALNAME
							nBaseICMS := Val(oICMSNode:TEXT)
							lBaseICMS := .T.
						ElseIf "vICMS" $ oICMSNode:REALNAME
							nValICMS := Val(oICMSNode:TEXT)
							lValICMS := .T.
						ElseIf "pICMS" $ oICMSNode:REALNAME
							nAliqICMS := Val(oICMSNode:TEXT)
							lAliqICMS := .T.
						EndIf
						If lBaseICMS .And. lValICMS .And. lAliqICMS
							Exit
						EndIf
					EndIf
				Next nZ
			EndIf
		EndIf
	EndIf
	
	//Valida tamanho dos campos
	If (TamSx3("DS_PLIQUI")[1] - (TamSx3("DS_PLIQUI")[2]+1) < Len(AllTrim(STR(Int(nPesoLiqui)))) .Or. TamSx3("DS_PLIQUI")[2] < Len(AllTrim(Str(nPesoLiqui - Int(nPesoLiqui))))-2) 
		aAdd(aErros,{cFile,"COM016 - DS_PLIQUI " + STR0030, STR0031}) //"DS_PLIQUI - O tamanho do campo não suporta o valor fornecido "
		aAdd(aErroErp,{cFile,"COM016"})
		lRet := .F.
	ElseIf (TamSx3("DS_PBRUTO")[1] - (TamSx3("DS_PBRUTO")[2]+1) < Len(AllTrim(STR(Int(nPesoBruto)))) .Or. TamSx3("DS_PBRUTO")[2] < Len(AllTrim(Str(nPesoBruto - Int(nPesoBruto))))-2) 
		aAdd(aErros,{cFile,"COM017 - DS_PBRUTO - " + STR0030, STR0031}) //"DS_PBRUTO - O tamanho do campo não suporta o valor fornecido "
		aAdd(aErroErp,{cFile,"COM017"})
		lRet := .F. 
	ElseIf Len(aEspecVol) >= 1 .And. TamSx3("DS_VOLUME1")[1] < Len(AllTrim(STR(Int(aEspecVol[1][2])))) 
		aAdd(aErros,{cFile,"COM026 - DS_VOLUME1 - " + STR0030, STR0031}) //"DS_VOLUME1 - O tamanho do campo não suporta o valor fornecido "
		aAdd(aErroErp,{cFile,"COM026"})
		lRet := .F.
	ElseIf Len(aEspecVol) >= 2 .And. TamSx3("DS_VOLUME2")[1] < Len(AllTrim(STR(Int(aEspecVol[2][2]))))
		aAdd(aErros,{cFile,"COM026 - DS_VOLUME2 - " + STR0030, STR0031}) //"DS_VOLUME2 - O tamanho do campo não suporta o valor fornecido "
		aAdd(aErroErp,{cFile,"COM026"})
		lRet := .F.	
	ElseIf Len(aEspecVol) >= 3 .And. TamSx3("DS_VOLUME3")[1] < Len(AllTrim(STR(Int(aEspecVol[3][2]))))
		aAdd(aErros,{cFile,"COM026 - DS_VOLUME3 - " + STR0030, STR0031}) //"DS_VOLUME3- O tamanho do campo não suporta o valor fornecido "
		aAdd(aErroErp,{cFile,"COM026"})
		lRet := .F.
	ElseIf Len(aEspecVol) >= 4 .And. TamSx3("DS_VOLUME4")[1] < Len(AllTrim(STR(Int(aEspecVol[4][2]))))
		aAdd(aErros,{cFile,"COM026 - DS_VOLUME4 - " + STR0030, STR0031}) //"DS_VOLUME4 - O tamanho do campo não suporta o valor fornecido "
		aAdd(aErroErp,{cFile,"COM026"})
		lRet := .F.
	EndIf
EndIf

// Ponto de entrada utilizado para manipular a gravacao dos itens da nota de frete
// Exemplo: Desmembrar o valor do frete entre seus componentes (tags <vPrest><Comp>)
If lRet .And. lA116iComp
	If (lRemet .And. !lToma4) .Or. lDevSemSF1 .Or. (lToma4 .And. !lToma4NFOri)
		aItensComp := ExecBlock("A116ICOMP",.F.,.F.,{oXml})
		If ValType(aItensComp) == "A" .And. Len(aItensComp) > 0
			For nX := 1 To Len(aItensComp)
				If	aScan(aItensComp[nX],{|x| x[1] == "DT_ITEM" })	> 0 .And.;
					aScan(aItensComp[nX],{|x| x[1] == "DT_COD" })	> 0 .And.;
					aScan(aItensComp[nX],{|x| x[1] == "DT_VUNIT" })	> 0 .And.;
					aScan(aItensComp[nX],{|x| x[1] == "DT_TOTAL" })	> 0
					lRet := .T.
				Else
					lRet := .F.
					Exit
				EndIf
			Next nX
		Else
			lRet := .F.
		EndIf
		If !lRet
			aAdd(aErros,{cFile,"COM032 - A116ICOMP - " + STR0039, STR0040}) //"Retorno do ponto de entrada A116ICOMP inconsistente." - "Verifique a documentacao do mesmo no portal TDN."
			aAdd(aErroErp,{cFile,"COM032"})
		EndIf
	EndIf
EndIf

//Valor do frete
If lRet .And. ValType(XmlChildEx(oXML:_InfCte,"_VPREST")) <> "U"
	If ValType(XmlChildEx(oXML:_InfCte:_vPrest,"_VREC")) <> "U" .And. ValType(XmlChildEx(oXML:_InfCte:_vPrest,"_VTPREST")) <> "U"
		If Val(oXML:_InfCte:_VPrest:_VRec:Text) == 0  
			nVlrFrt := Val(oXML:_InfCte:_VPrest:_vTPrest:Text)
			lVlrFrtZero := .T.
		Else
			nVlrFrt := Val(oXML:_InfCte:_VPrest:_VRec:Text)
		Endif
	Endif
Endif

If lRet
	Begin Transaction

	//-- Grava cabeca do conhecimento de transporte
	cFilSeek := A140IFSeek("SDS",aFilDest)
	RecLock("SDS",.T.)
	SDS->DS_FILIAL		:= cFilSeek																// Filial			
   	SDS->DS_CNPJ			:= cCNPJ_CT																// CGC
   	SDS->DS_DOC			:= cDoc																	// Numero do Documento
   	SDS->DS_SERIE			:= cSerie 																	// Serie
   	SDS->DS_FORNEC		:= cFornCTe																// Fornecedor do Conhecimento de transporte
   	SDS->DS_LOJA			:= cLojaCTe																// Loja do Fornecedor do Conhecimento de transporte
   	SDS->DS_EMISSA		:= StoD(StrTran(AllTrim(oXML:_InfCte:_Ide:_Dhemi:Text),"-",""))	// Data de Emissão
   	SDS->DS_EST			:= Posicione("SA2",1,xFilial("SA2")+cFornCTe+cLojaCTe,"A2_EST")	// Estado de emissao da NF
   	SDS->DS_TIPO			:= "T"													 					// Tipo da Nota
   	SDS->DS_FORMUL		:= "N" 																	// Formulario proprio
   	SDS->DS_ESPECI		:= "CTE"															  		// Especie
   	SDS->DS_ARQUIVO		:= AllTrim(cFile)															// Arquivo importado
   	SDS->DS_CHAVENF		:= Right(AllTrim(oXML:_InfCte:_Id:Text),44)							// Chave de Acesso da NF
   	SDS->DS_VERSAO		:= AllTrim(oXML:_InfCte:_Versao:Text) 									// Versão
   	SDS->DS_USERIMP		:= If(!lJob,cUserName,"TOTVS Colaboração")							// Usuario na importacao
   	SDS->DS_DATAIMP		:= dDataBase																// Data importacao do XML
   	SDS->DS_HORAIMP		:= SubStr(Time(),1,5)													// Hora importacao XML
   	SDS->DS_VALMERC		:= nVlrFrt																	// Valor Mercadoria
   	SDS->DS_TPFRETE		:= cTipoFrete																// Tipo de Frete
   	SDS->DS_PBRUTO		:= nPesoBruto																// Peso Bruto
   	SDS->DS_PLIQUI		:= nPesoLiqui																// Peso Liquido
    
    //Chave da Nota de Origem
    If SDS->(FieldPos("DS_CHVNFOR")) > 0
    	SDS->DS_CHVNFOR		:= cChvNFOr
    Endif
    
    For nX := 1 To Len(aEspecVol)
    	If SDS->(FieldPos("DS_ESPECI" +Str(nX,1))) > 0
		    SDS->&("DS_ESPECI" +Str(nX,1)) := aEspecVol[nX,1]							 		// Especie
			SDS->&("DS_VOLUME" +Str(nX,1)) := aEspecVol[nX,2]							 		// Volume
		EndIf
	Next nX
	
	If SDS->(FieldPos("DS_BASEICM")) > 0 .And. lBaseICMS
		SDS->DS_BASEICM := nBaseICMS
	EndIf
	
	If SDS->(FieldPos("DS_VALICM")) > 0 .And. lValICMS
		SDS->DS_VALICM := nValICMS
	EndIf
	
	If SDS->(FieldPos('DS_TPCTE')) > 0
		SDS->DS_TPCTE := TIPOCTE116(oXML:_InfCte:_Ide:_tpCTe:Text)
	EndIf
	
	If !Empty(cHrEmis) .And. SDS->(FieldPos("DS_HORNFE")) > 0
		SDS->DS_HORNFE := cHrEmis
	Endif
	
	//Valor a pagar igual a 0
	If lVlrFrtZero
		SDS->DS_FRETE := nVlrFrt
	Endif
	
	SDS->(MsUnlock())
	
	//Se for remetente mas a notas de origem existem no sistema
	If (lRemet .And. !lToma4) .And. Len(aItens116) > 0
		lRemet := .F.
	Endif 
	
	//-- Grava itens do conhecimento de transporte
	cFilSeek := A140IFSeek("SDT",aFilDest)
	If (lRemet .And. !lToma4) .Or. lDevSemSF1 .Or. (lToma4 .And. !lToma4NFOri)

		If lA116iComp
			For nX := 1 To Len(aItensComp)
				RecLock("SDT",.T.)
				SDT->DT_FILIAL:= cFilSeek
				SDT->DT_DOC	:= cDoc
				SDT->DT_SERIE	:= cSerie
				SDT->DT_FORNEC:= cFornCTe
				SDT->DT_LOJA	:= cLojaCTe
				SDT->DT_CNPJ	:= SDS->DS_CNPJ
				SDT->DT_QUANT	:= 1
				For nY := 1 To Len(aItensComp[nX])
					&("SDT->"+AllTrim(aItensComp[nX][nY][1])) := aItensComp[nX][nY][2]
				Next nY
				SDT->(MsUnlock())
			Next nX
		Else
			RecLock("SDT",.T.)
			SDT->DT_FILIAL		:= cFilSeek														// Filial
			SDT->DT_ITEM			:= StrZero(1,TamSX3("DT_ITEM")[1])						   		// Item
			SDT->DT_COD			:= cPrdFrete														// Codigo do produto
			SDT->DT_FORNEC		:= cFornCTe														// Forncedor
			SDT->DT_LOJA			:= cLojaCTe														// Loja
			SDT->DT_DOC			:= cDoc															// Docto
			SDT->DT_SERIE			:= cSerie 					   										// Serie
			SDT->DT_CNPJ			:= SDS->DS_CNPJ													// Cnpj do Fornecedor
			SDT->DT_QUANT			:= 1																// Quantidade
			SDT->DT_VUNIT			:= Val(oXML:_InfCte:_VPrest:_VRec:Text)						// Valor Unitário 			
			SDT->DT_TOTAL			:= Val(oXML:_InfCte:_VPrest:_VRec:Text)				   		// Vlor Total 			 	

			If SDT->(FieldPos("DT_PICM")) > 0 .And. lAliqICMS
				SDT->DT_PICM := nAliqICMS
			EndIf

			SDT->(MsUnlock())
		EndIf

		If lMt116XmlCt
			ExecBlock("Mt116XmlCt",.F.,.F.,{oXML,cDoc,cSerie,cFornCTe,cLojaCTe,"T","PF"})
		EndIf
		
	Else 
		
		aAdd(aCabec116,{"",dDataBase-90})       												// Data inicial para filtro das notas
		aAdd(aCabec116,{"",dDataBase})          												// Data final para filtro das notas
		aAdd(aCabec116,{"",2})                  												// 2-Inclusao ; 1=Exclusao
		aAdd(aCabec116,{"",Space(TamSx3("F1_FORNECE")[1])}) 									// Rementente das notas contidas no conhecimento
		aAdd(aCabec116,{"",Space(TamSx3("F1_LOJA")[1])}) 									// Loja do remetente das notas contidas no conhecimento*
		aAdd(aCabec116,{"",IIf(lDevBen,2,1)})                  												// Tipo das notas contidas no conhecimento: 1=Normal ; 2=Devol/Benef
		aAdd(aCabec116,{"",2})                  												// 1=Aglutina itens ; 2=Nao aglutina itens
		aAdd(aCabec116,{"F1_EST",""})  		  													// UF das notas contidas no conhecimento
		aAdd(aCabec116,{"",nVlrFrt}) 															// Valor do conhecimento
		aAdd(aCabec116,{"F1_FORMUL",1})															// Formulario proprio: 1=Nao ; 2=Sim
		aAdd(aCabec116,{"F1_DOC",PadR(oXML:_InfCte:_Ide:_nCt:Text,TamSx3("F1_DOC")[1])})		// Numero da nota de conhecimento
		aAdd(aCabec116,{"F1_SERIE",PadR(oXML:_InfCte:_Ide:_Serie:Text,TamSx3("F1_SERIE")[1])})	// Serie da nota de conhecimento
		aAdd(aCabec116,{"F1_FORNECE",cFornCTe}) 												// Fornecedor da nota de conhecimento
		aAdd(aCabec116,{"F1_LOJA",cLojaCTe})													// Loja do fornecedor da nota de conhecimento
		aAdd(aCabec116,{"",cTES_CT})															// TES a ser utilizada nos itens do conhecimento
		aAdd(aCabec116,{"F1_BASERET",nBaseICMS})												// Valor da base de calculo do ICMS retido
		aAdd(aCabec116,{"F1_ICMRET",nValICMS})													// Valor do ICMS retido
		aAdd(aCabec116,{"F1_COND",cCPag_CT})											   		// Condicao de pagamento
		aAdd(aCabec116,{"F1_EMISSAO",SToD(Substr(StrTran(oXML:_InfCte:_Ide:_dhEmi:Text,"-",""),1,8))}) // Data de emissao do conhecimento
		aAdd(aCabec116,{"F1_ESPECIE","CTE"})															 // Especie do documento
		aAdd(aCabec116,{"COLAB","S"})	
		
		If SDT->(FieldPos("DT_PICM")) > 0 .And. lAliqICMS
			aAdd(aCabec116,{"DT_PICM",nAliqICMS})
		EndIf												   				 // Chave para tratamentos especificos
		
		aAdd(aCabec116,{"F1_TPCTE",TIPOCTE116(oXML:_InfCte:_Ide:_tpCTe:Text)})				// Tipo do CT-e.
		
		//Executa a ExecAuto do MATA116 para gravar os itens com o valor de frete rateado
		cFilBkp := cFilAnt
		
		If !Empty(aFilDest[1])
			cFilAnt := aFilDest[1]
		EndIf
		
		lMsErroAuto    := .F.
		lAutoErrNoFile := .T. 
		
		MsExecAuto({|x,y,z| MATA116(x,y,,z)},aCabec116,aItens116,lPreNota)  
		
		If lMsErroAuto
			//-- Desfaz transacao
			DisarmTran()
	 		If lJob
	 			aAux := GetAutoGRLog()
	 			For nX := 1 To Len(aAux)
		 			cError += aAux[nX]
		 		Next nX
				aAdd(aErros,{cFile,"COM024 - " + cError,STR0019}) //"Corrija a inconsistência apontada no log."
			Else
				MostraErro()
			EndIf
			aAdd(aErroErp,{cFile,"COM024"})
			lRet := .F.
		Else
			If lMt116XmlCt
				ExecBlock("Mt116XmlCt",.F.,.F.,{oXML,cDoc,cSerie,cFornCTe,cLojaCTe,"T","PN"})
			EndIf
		EndIf
		cFilAnt := cFilBkp
	EndIf
	
	End Transaction
EndIf

If !lNewColab
	If lRet
			//-- Move arquivo para pasta dos processados
		Copy File &(DIRXML+DIRALER+cFile) To &(DIRXML+DIRLIDO+cFile)
		FErase(DIRXML+DIRALER+cFile)
		If lSoluConf .And. !lMovSolu
			Copy File &(DIRXML+DIRSOLU+cFile) To &(DIRXML+DIRLIDO+cFile)
			FErase(DIRXML+DIRSOLU+cFile)			
		EndIf
		aAdd(aProc,{	PadL(oXML:_InfCte:_Ide:_nCt:Text,TamSx3("F1_DOC")[1],"0"),;
			PadR(oXML:_InfCte:_Ide:_Serie:Text,TamSx3("F1_SERIE")[1]),;
			cNomeCTe,;
			If(!Empty(aFilDest[1]),aFilDest[1],cFilAnt)})
	ElseIf lDelFile .And. !lMovSolu
			//-- Move arquivo para pasta de erros
		Copy File &(DIRXML+DIRALER+cFile) To &(DIRXML+DIRERRO+cFile)
		FErase(DIRXML+DIRALER+cFile)
	ElseIf lDelFile .And. lSoluConf .And. lMovSolu
		//-- Move arquivo para pasta de solucao de conflitos
		Copy File &(DIRXML+DIRALER+cFile) To &(DIRXML+DIRSOLU+cFile)
		FErase(DIRXML+DIRALER+cFile)
	EndIf
Else
	If lRet
		aAdd(aProc,{	PadL(oXML:_InfCte:_Ide:_nCt:Text,TamSx3("F1_DOC")[1],"0"),;
			PadR(oXML:_InfCte:_Ide:_Serie:Text,TamSx3("F1_SERIE")[1]),;
			cNomeCTe,;
			If(!Empty(aFilDest[1]),aFilDest[1],cFilAnt)})
	Endif
Endif

oXML := Nil
DelClassIntf()

Return lRet

/*/{Protheus.doc}CTe_VldEmp
Verifica se o XML deve ser processado pela empresa.

@param	oXml: XML do arquivo CTe.
@param	cCNPJ_CPF: CNPJ/CPF da empresa que ira processar.

@return lRet: indica se o arquivo deve ser processado.

@author Andre Anjos
@since  08/06/12
/*/

Function CTe_VldEmp(oXML,cCNPJ_CPF,lDesTrFil,lToma4,lJob,cFile,lNoFilial,aFilDest,lMovSolu,lSoluConf,lLoadFiles,cCGCDes,aErros,aErroErp,lT4DifDest,lT3Exped,lT3Remet)

Local lRet			:= .T.
Local lRem			:= .F.
Local lNewColab	:= Findfunction("ColUsaColab") .And. ColUsaColab('6')

Local cTagRem		:= If(ValType(XmlChildEx(oXML:_InfCte,"_REM")) == "O", If(ValType(XmlChildEx(oXML:_InfCte:_Rem,"_CNPJ")) == "O","_CNPJ","_CPF"),"")
Local cTagDest	:= If(ValType(XmlChildEx(oXML:_InfCte,"_DEST")) == "O",If(ValType(XmlChildEx(oXML:_InfCte:_Dest,"_CNPJ")) == "O","_CNPJ","_CPF"),"")
Local cIERem		:= If(ValType(XmlChildEx(oXML:_InfCte,"_REM")) == "O", If(ValType(XmlChildEx(oXML:_InfCte:_Rem,"_IE")) == "O","_IE",""),"")
Local cIEDest		:= If(ValType(XmlChildEx(oXML:_InfCte,"_DEST")) == "O",If(ValType(XmlChildEx(oXML:_InfCte:_Dest,"_IE")) == "O","_IE",""),"")
Local cTagToma4	:= ""
Local cTagRec		:= ""
Local cTagExp		:= ""
Local cCNPJDes	:= ""
Local cCNPJRem	:= ""
Local cIEDestin	:= ""
Local cIERemete	:= ""
Local cCGC			:= ""
Local cCGCDes		:= ""
Local cTag			:= ""
Local cIE			:= ""
Local cT4DstCNPJ	:= ""
Local cT4DstIE	:= ""
Local cTagToma3	:= ""
Local cTgTom3		:= ""

Local aSm0			:= FWLoadSM0()

Local nX			:= 0
Local nQtdCNPJD	:= 0
Local nQtdINSCD	:= 0
Local nQtdCNPJR	:= 0
Local nQtdINSCR	:= 0

Local aDirFilial	:= {}

DEFAULT lDesTrFil		:= .F.
DEFAULT lToma4		:= .F.
DEFAULT lNoFilial		:= .F.
DEFAULT aFilDest		:= {"","","","",""}
DEFAULT lMovSolu		:= .F.
DEFAULT lSoluConf		:= SuperGetMV("MV_XMLSOLU",.F.,.F.)
DEFAULT lLoadFiles	:= .F.
DEFAULT aErros		:= {}
DEFAULT aErroErp		:= {}

If ValType(oXML) == "U"
	lRet := .F.
Endif

If lRet
	If ValType(XmlChildEx(oXML:_InfCte:_Ide,"_TOMA03")) <> "U"
		cTagToma3	:= AllTrim(oXML:_InfCte:_Ide:_Toma03:_TOMA:Text)
		cTgTom3	:= "_TOMA03"
	Elseif ValType(XmlChildEx(oXML:_InfCte:_Ide,"_TOMA3")) <> "U"
		cTagToma3	:= AllTrim(oXML:_InfCte:_Ide:_Toma3:_TOMA:Text)
		cTgTom3	:= "_TOMA3"
	Endif
Endif

If lRet
	If lNewColab
		If ValType(XmlChildEx(oXML:_InfCte:_Ide,cTgTom3)) <> "U" 
			If cTagToma3 == "0" //Remetente
				If ValType(XmlChildEx(oXML:_InfCte:_Rem,cTagRem)) == "O"
					cTag 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Rem,cTagRem):Text)
				EndIf
				
				If ValType(XmlChildEx(oXML:_InfCte:_Rem,cIERem)) == "O"
					cIE 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Rem,cIERem):Text)
				EndIf
				lT3Remet := .T.
			ElseIf cTagToma3 == "1" //Expedidor
				cTagExp := If(ValType(XmlChildEx(oXML:_InfCte:_Exped,"_CNPJ")) == "O","_CNPJ","_CPF")
				
				If ValType(XmlChildEx(oXML:_InfCte:_Exped,cTagExp)) == "O"
					cTag 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Exped,cTagExp):Text)
				EndIf
				
				If ValType(XmlChildEx(oXML:_InfCte:_Exped,"_IE")) == "O"
					cIE 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Exped,"_IE"):Text)
				EndIf
				lT3Exped := .T.
			ElseIf cTagToma3 == "2" //Recebedor
				cTagRec := If(ValType(XmlChildEx(oXML:_InfCte:_Receb,"_CNPJ")) == "O","_CNPJ","_CPF")
				
				If ValType(XmlChildEx(oXML:_InfCte:_Receb,cTagRec)) == "O"
					cTag 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Receb,cTagRec):Text)
				EndIf
				
				If ValType(XmlChildEx(oXML:_InfCte:_Receb,"_IE")) == "O"
					cIE 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Receb,"_IE"):Text)
				EndIf
			ElseIf cTagToma3 == "3" //Destinatario
				lDesTrFil := .T.	// Destinatario da nota no processo de transferencia entre filiais
				
				If ValType(XmlChildEx(oXML:_InfCte:_Dest,cTagDest)) == "O"
					cTag 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Dest,cTagDest):Text)
				EndIF
				
				If ValType(XmlChildEx(oXML:_InfCte:_Dest,cIEDest)) == "O"
					cIE 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Dest,cIEDest):Text)			
				EndIF
			EndIf
		ElseIf ValType(XmlChildEx(oXML:_InfCte:_Ide,"_TOMA4")) <> "U"
			If AllTrim(oXML:_InfCte:_Ide:_Toma4:_TOMA:Text) == "4"
				cTagToma4 := If(ValType(XmlChildEx(oXML:_InfCte:_Ide:_Toma4,"_CNPJ")) == "O","_CNPJ","_CPF")
				lToma4 := .T.
				
				If ValType(XmlChildEx(oXML:_InfCte:_Ide:_Toma4,cTagToma4)) == "O"
					cTag 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Ide:_Toma4,cTagToma4):Text)
				EndIf
				
				If ValType(XmlChildEx(oXML:_InfCte:_Ide:_Toma4,"_IE")) == "O"
					cIE 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Ide:_Toma4,"_IE"):Text)
				EndIf
				
				//Valida se Toma4 é igual a Destinatario
				If ValType(XmlChildEx(oXML:_InfCte,"_DEST")) == "O" .And. ValType(XmlChildEx(oXML:_InfCte:_Dest,cTagDest)) == "O"
					cT4DstCNPJ	:= AllTrim(XmlChildEx(oXML:_InfCte:_Dest,cTagDest):Text)
				EndIF
				
				If ValType(XmlChildEx(oXML:_InfCte,"_DEST")) == "O" .And. ValType(XmlChildEx(oXML:_InfCte:_Dest,cIEDest)) == "O"
					cT4DstIE 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Dest,cIEDest):Text)			
				EndIF
				
				If !Empty(cT4DstCNPJ) .And. !Empty(cT4DstIE)
					If cTag <> cT4DstCNPJ .Or. cIE <> cT4DstIE
						lT4DifDest := .T.
					Endif
				Endif
			EndIf
		Else //Se o xml não possui as tags Toma3 e Toma4, o documento será processado na filial do destinatario
			If ValType(XmlChildEx(oXML:_InfCte,"_DEST")) == "O" .And. ValType(XmlChildEx(oXML:_InfCte:_Dest,cTagDest)) == "O"
				cTag 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Dest,cTagDest):Text)
			EndIF
			
			If ValType(XmlChildEx(oXML:_InfCte,"_DEST")) == "O" .And. ValType(XmlChildEx(oXML:_InfCte:_Dest,cIEDest)) == "O"
				cIE 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Dest,cIEDest):Text)			
			EndIF
		EndIf
		
		aDirFilial := DirFilial(cFile,cTag,cIE,lJob)
		
		If !aDirFilial[1]
			If !aDirFilial[2]	
				If !lJob
					Aviso("Erro","Este XML pertence a outra empresa/filial e não podera ser processado na empresa/filial corrente.",{"OK"},2,"ImpXML_CTe")	//"Erro"#""Este XML pertence a outra empresa/filial e não podera ser processado na empresa/filial corrente." "#"OK"
				Else
					aAdd(aErros,{cFile,"COM002 - Nao foi localizada nenhuma empresa/filial que corresponde ao destinatario desta nota.","O arquivo XML foi movido para o diretorio de inconsistencias."}) // Nao foi localizada nenhuma empresa/filial que corresponde ao destinatario desta nota. O arquivo XML foi movido para o diretorio de inconsistencias.
					aAdd(aErroErp,{cFile,"COM002"})
				EndIf
				lRet := .F.	
			Else
				lRet := .F.
			Endif
		Else
			lRet := .T.
		Endif
		
	 Else
		// Verifica se existe mais de uma filial com mesmo CNPJ, neste caso a validação para importação da nota será feita pela inscricao estadual
		If ValType(XmlChildEx(oXML:_InfCte:_Ide,cTgTom3)) <> "U" 
			If cTagToma3 == "0" //Remetente
				If ValType(XmlChildEx(oXML:_InfCte:_Rem,cTagRem)) == "O"
					cCNPJDes 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Rem,cTagRem):Text)
				EndIf
				
				If ValType(XmlChildEx(oXML:_InfCte:_Rem,cIERem)) == "O"
					cIEDestin 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Rem,cIERem):Text)
				EndIf
				lT3Remet := .T.
			ElseIf cTagToma3 == "1" //Expedidor
				cTagExp := If(ValType(XmlChildEx(oXML:_InfCte:_Exped,"_CNPJ")) == "O","_CNPJ","_CPF")
				
				If ValType(XmlChildEx(oXML:_InfCte:_Exped,cTagExp)) == "O"
					cCNPJDes 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Exped,cTagExp):Text)
				EndIf
				
				If ValType(XmlChildEx(oXML:_InfCte:_Exped,"_IE")) == "O"
					cIEDestin 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Exped,"_IE"):Text)
				EndIf
				lT3Exped := .T.
			ElseIf cTagToma3 == "2" //Recebedor
				cTagRec := If(ValType(XmlChildEx(oXML:_InfCte:_Receb,"_CNPJ")) == "O","_CNPJ","_CPF")
				
				If ValType(XmlChildEx(oXML:_InfCte:_Receb,cTagRec)) == "O"
					cCNPJDes 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Receb,cTagRec):Text)
				EndIf
				
				If ValType(XmlChildEx(oXML:_InfCte:_Receb,"_IE")) == "O"
					cIEDestin 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Receb,"_IE"):Text)
				EndIf
			ElseIf cTagToma3 == "3" //Destinatario
				cTagDest := If(ValType(XmlChildEx(oXML:_InfCte:_Dest,"_CNPJ")) == "O","_CNPJ","_CPF")
				
				If ValType(XmlChildEx(oXML:_InfCte:_Dest,cTagDest)) == "O"
					cCNPJDes 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Dest,cTagDest):Text)
				EndIF
				
				If ValType(XmlChildEx(oXML:_InfCte:_Dest,cIEDest)) == "O"
					cIEDestin 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Dest,"_IE"):Text)			
				EndIF
			EndIf
		ElseIf ValType(XmlChildEx(oXML:_InfCte:_Ide,"_TOMA4")) <> "U"
			If AllTrim(oXML:_InfCte:_Ide:_Toma4:_TOMA:Text) == "4"
				cTagToma4 := If(ValType(XmlChildEx(oXML:_InfCte:_Ide:_Toma4,"_CNPJ")) == "O","_CNPJ","_CPF")
				
				If ValType(XmlChildEx(oXML:_InfCte:_Ide:_Toma4,cTagToma4)) == "O"
					cCNPJDes 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Ide:_Toma4,cTagToma4):Text) 
				EndIf
				
				If ValType(XmlChildEx(oXML:_InfCte:_Ide:_Toma4,"_IE")) == "O"
					cIEDestin 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Ide:_Toma4,"_IE"):Text) 
				EndIf
				
				//Valida se Toma4 é igual a Destinatario
				If ValType(XmlChildEx(oXML:_InfCte,"_DEST")) == "O" .And. ValType(XmlChildEx(oXML:_InfCte:_Dest,cTagDest)) == "O"
					cT4DstCNPJ	:= AllTrim(XmlChildEx(oXML:_InfCte:_Dest,cTagDest):Text)
				EndIF
				
				If ValType(XmlChildEx(oXML:_InfCte,"_DEST")) == "O" .And. ValType(XmlChildEx(oXML:_InfCte:_Dest,cIEDest)) == "O"
					cT4DstIE 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Dest,cIEDest):Text)			
				EndIF
				
				If !Empty(cT4DstCNPJ) .And. !Empty(cT4DstIE)
					If cCNPJDes <> cT4DstCNPJ .Or. cIEDestin <> cT4DstIE
						lT4DifDest := .T.
					Endif
				Endif
			EndIf
		Else //Se o xml não possui as tags Toma3 e Toma4, o documento será processado na filial do destinatario
			If ValType(XmlChildEx(oXML:_InfCte,"_DEST")) == "O" .And. ValType(XmlChildEx(oXML:_InfCte:_Dest,cTagDest)) == "O"
				cCNPJDes 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Dest,cTagDest):Text)
			EndIF
			
			If ValType(XmlChildEx(oXML:_InfCte,"_DEST")) == "O" .And. ValType(XmlChildEx(oXML:_InfCte:_Dest,cIEDest)) == "O"
				cIEDestin 	:= AllTrim(XmlChildEx(oXML:_InfCte:_Dest,cIEDest):Text)			
			EndIF
		EndIf
		
		cCNPJRem := If(ValType(XmlChildEx(oXML:_InfCte,"_REM")) == "O", AllTrim(XmlChildEx(oXML:_InfCte:_Rem,cTagRem):Text),"")
		cIERemete:= If(ValType(XmlChildEx(oXML:_InfCte,"_REM")) == "O", AllTrim(XmlChildEx(oXML:_InfCte:_Rem,cIERem):Text),"")
		
		For nX := 1 To Len(aSm0)
			If cCNPJDes $ aSm0[nX][SM0_CGC]
				nQtdCNPJD++
				cCGCDes := cCNPJDes
			ElseIf cCNPJRem $ aSm0[nX][SM0_CGC]
				nQtdCNPJR++
			EndIf
			If Len(aSM0[1]) > 21 .And.  cIEDestin $ aSm0[nX][22]
				nQtdINSCD++
			ElseIf Len(aSM0[1]) > 21 .And. cIERemete $ aSm0[nX][22]
				nQtdINSCR++
			EndIf
		Next nX
	
		// Verifica se a nota nao pertence a nenhuma filial, neste caso o XML sera movido para pasta ERR e sera enviado workflow de inconsistencia
		If aScan( aSM0, {|x| x[SM0_CGC] == cCNPJDes } ) > 0
			lNoFilial := .F.
		ElseIf aScan( aSM0, {|x| x[SM0_CGC] == cCNPJRem } ) > 0
			lNoFilial := .F.
		ElseIf Len(aSM0[1]) > 21 .And. aScan( aSM0, {|x| cIEDestin $ x[22] } ) > 0
			lNoFilial := .F.
		ElseIf Len(aSM0[1]) > 21 .And. aScan( aSM0, {|x| cIERemete $ x[22] } ) > 0
			lNoFilial := .F.
		Else
			lNoFilial := .T.
		EndIf
	
		//-- Verifica se o arquivo pertence a filial corrente
		If (cCNPJDes == AllTrim(cCNPJ_CPF) .And. nQtdCNPJD == 1)  .Or. (cCNPJRem == AllTrim(cCNPJ_CPF) .And. nQtdCNPJR == 1) 	
			lRet := .T.
		ElseIf  ((!Empty(cIEDest) .And. (AllTrim(SM0->M0_INSC) $ cIEDestin .Or. cIEDestin $ AllTrim(SM0->M0_INSC)) .And. nQtdINSCD == 1) .Or.;
				 (!Empty(cIERem)  .And. (AllTrim(SM0->M0_INSC) $ cIERemete .Or. cIERemete $ AllTrim(SM0->M0_INSC)) .And. nQtdINSCR == 1))
			lRet := .T.
		ElseIf lSoluConf .And. ((nQtdCNPJD > 1 .And. ( nQtdINSCD > 1 .Or. nQtdINSCD == 0 )) .Or. (nQtdCNPJR > 1  .And. ( nQtdINSCR > 1 .Or. nQtdINSCR == 0 ))) .And. Empty(aFilDest[1]) .And. !lLoadFiles
			If ValType(XmlChildEx(oXML:_InfCte:_Emit,"_CNPJ")) <> "U"
				cCGC := AllTrim(oXML:_InfCte:_Emit:_CNPJ:Text)
			Else
				cCGC := AllTrim(oXML:_InfCte:_Emit:_CPF:Text)
			EndIf
			
			If FindFunction("A140IConfl")
				If ValType(XmlChildEx(oXML:_InfCte:_Ide,"_TOMA03")) <> "U" .And. AllTrim(oXML:_InfCte:_Ide:_Toma03:_TOMA:Text) == "0"
					lRem := .T.
				EndIf
				aFilDest := A140IConfl(oXML,cCGC,If(lRem,cCNPJRem,cCGCDes),,,,,.T.,aSM0)
			EndIf
			
			If Empty(aFilDest[1])
				lMovSolu := .T.
				lRet := .F.
			EndIf
		ElseIf Empty(aFilDest[1]) .And. !lLoadFiles
			lRet := .F.
		EndIf
	
		//Validacao para Transferencia entre Filiais:
		
		//Valida se o CT-e deve ser importado na filial remetente ou na filial destinataria
		//para o caso de ser uma operacao de transferencia entre filiais
		
		//Validacao efetuada pela tag TOMA03 conforme Manual do Conhecimento de Transporte Eletronico
		//Versao 1.0.4c - Abril/2012, que identifica quem e o tomador do servico, sendo:
		//0-Remetente
		//1-Expedidor
		//2-Recebedor
		//3-Destinatario
		
		If ValType(XmlChildEx(oXML:_InfCte:_Ide,"_TOMA03")) <> "U" .And. !lMovSolu
			If AllTrim(oXML:_InfCte:_Ide:_Toma03:_TOMA:Text) == "0"
				If AllTrim(XmlChildEx(oXML:_InfCte:_Rem,cTagRem):Text) == AllTrim(cCNPJ_CPF)
					cCGCDes := AllTrim(cCNPJ_CPF)
					lRet := .T.
				Else 
					lRet := .F.
				EndIf
			ElseIf AllTrim(oXML:_InfCte:_Ide:_Toma03:_TOMA:Text) == "1"
				cTagExp := If(ValType(XmlChildEx(oXML:_InfCte:_Exped,"_CNPJ")) == "O","_CNPJ","_CPF")
				If AllTrim(XmlChildEx(oXML:_InfCte:_Exped,cTagExp):Text) == AllTrim(cCNPJ_CPF)
					cCGCDes := AllTrim(cCNPJ_CPF) 
					lRet := .T.
				Else 
					lRet := .F.
				EndIf
			ElseIf AllTrim(oXML:_InfCte:_Ide:_Toma03:_TOMA:Text) == "2"
				cTagRec := If(ValType(XmlChildEx(oXML:_InfCte:_Receb,"_CNPJ")) == "O","_CNPJ","_CPF")
				If AllTrim(XmlChildEx(oXML:_InfCte:_Receb,cTagRec):Text) == AllTrim(cCNPJ_CPF)
					cCGCDes := AllTrim(cCNPJ_CPF)
					lRet := .T.
				Else 
					lRet := .F.
				EndIf
			ElseIf AllTrim(oXML:_InfCte:_Ide:_Toma03:_TOMA:Text) == "3"
				lDesTrFil := .T.					// Destinatario da nota no processo de transferencia entre filiais
				If AllTrim(XmlChildEx(oXML:_InfCte:_Dest,cTagDest):Text) == AllTrim(cCNPJ_CPF)
					cCGCDes := AllTrim(cCNPJ_CPF)
					lRet := .T.
				Else 
					lRet := .F.
				EndIf
			EndIf
		EndIf
		
		//Validacao para tag TOMA4 quando a empresa nao e Remetente, Expedidor, Recebedor nem
		//Destinatario																	 			³
		If ValType(XmlChildEx(oXML:_InfCte:_Ide,"_TOMA4")) <> "U" .And. !lMovSolu .And. !lLoadFiles
			If AllTrim(oXML:_InfCte:_Ide:_Toma4:_TOMA:Text) == "4"
				cTagToma4 := If(ValType(XmlChildEx(oXML:_InfCte:_Ide:_Toma4,"_CNPJ")) == "O","_CNPJ","_CPF")
				lToma4 := .T.
				If AllTrim(XmlChildEx(oXML:_InfCte:_Ide:_Toma4,cTagToma4):Text) == AllTrim(cCNPJ_CPF)
					lRet := .T.
				Else
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
Endif

Return lRet

/*/{Protheus.doc}A116ICLIFOR
Verifica o fornecedor do conhecimento de frete

@param	c116CNPJ: CNPJ
@param	c116INSC: IE
@param	c116Alias: Alias (SA2 ou SA1)
@param	aFilDest: Filiais destino
@param	oXML: oXML do CT-e
@param	cBusca116: CNPJ/CPF da empresa que ira processar.

@author Andre Anjos
@since  08/06/12
/*/

Static Function A116ICLIFOR(c116CNPJ,c116INSC,c116Alias,aFilDest,oXML,cBusca116)

Local aRet			:= {}
Local aAuxFor		:= {}
Local aArea		:= {}
Local c116Fil		:= A116IFSeek(c116Alias,aFilDest)

Local cCodigo		:= ""
Local cLoja		:= ""
Local cNomeFor	:= ""
Local cCodBlq		:= ""
Local cLojBlq		:= ""
Local cNomFBlq	:= ""


Local nQCNPJ		:= 0
Local nQINSC		:= 0
Local nBloq		:= 0

Local lAchoCliFor	:= .F.
Local lCliente	:= .F.
Local lBloq      := .F.

Default cBusca116 := ''

aArea := GetArea()

DbSelectArea(c116Alias)
(c116Alias)->(DbSetOrder(3))

If (c116Alias)->(DbSeek(c116Fil+c116CNPJ))
	While !(c116Alias)->(EOF()) .And. c116CNPJ $ A140ICAES((c116Alias)->&(Substr(c116Alias,2,2)+"_CGC"))
		
		// Validacao para cliente ou fornecedor bloqueado.
		If (c116Alias)->&(Substr(c116Alias,2,2)+"_MSBLQL") == "1" .And. (A140INSC(c116INSC,(c116Alias)->&(Substr(c116Alias,2,2)+"_INSCR")) .Or. Empty(A140ICAES(Alltrim((c116Alias)->&(Substr(c116Alias,2,2)+"_INSCR")))))
			cCodBlq		:= (c116Alias)->&(Substr(c116Alias,2,2)+"_COD")
			cLojBlq		:= (c116Alias)->&(Substr(c116Alias,2,2)+"_LOJA")
			cNomFBlq		:= (c116Alias)->&(Substr(c116Alias,2,2)+"_NOME")
			nBloq++
		ElseIf (c116Alias)->&(Substr(c116Alias,2,2)+"_MSBLQL") <> "1" .And. (A140INSC(c116INSC,(c116Alias)->&(Substr(c116Alias,2,2)+"_INSCR")) .Or. Empty(A140ICAES(Alltrim((c116Alias)->&(Substr(c116Alias,2,2)+"_INSCR")))))
			If A140INSC(c116INSC,(c116Alias)->&(Substr(c116Alias,2,2)+"_INSCR")) 
				cCodigo 	:= (c116Alias)->&(Substr(c116Alias,2,2)+"_COD")
				cLoja   	:= (c116Alias)->&(Substr(c116Alias,2,2)+"_LOJA")
				cNomeFor 	:= (c116Alias)->&(Substr(c116Alias,2,2)+"_NOME")
				nQCNPJ++
				nQINSC++
				lAchoCliFor := .T.
			ElseIf Empty(A140ICAES(Alltrim((c116Alias)->&(Substr(c116Alias,2,2)+"_INSCR")))) .And. nQINSC = 0
				cCodigo	:= (c116Alias)->&(Substr(c116Alias,2,2)+"_COD")
				cLoja		:= (c116Alias)->&(Substr(c116Alias,2,2)+"_LOJA")
				cNomeFor 	:= (c116Alias)->&(Substr(c116Alias,2,2)+"_NOME")
				nQCNPJ++
				lAchoCliFor := .T.
			ElseIf Empty(A140ICAES(Alltrim((c116Alias)->&(Substr(c116Alias,2,2)+"_INSCR")))) .And. nQINSC <> 0 
				nQCNPJ++
				lAchoCliFor := .T.
			EndIf
		EndIf
		
		(c116Alias)->(DbSkip())
	EndDo
	
	If nQCNPJ > 1 .And. nQINSC <> 1 .And. ExistBlock("A116IFor")
		aAuxFor := ExecBlock("A116IFor",.F.,.F.,{oXML, c116Alias, cBusca116})
		If	Len(aAuxFor) == 3 .And.;
			ValType(aAuxFor[1]) == "C" .And. !Empty(aAuxFor[1]) .And. (aAuxFor[1] $ "SA1#SA2") .And.;
			ValType(aAuxFor[2]) == "C" .And. !Empty(aAuxFor[2]) .And.;
			ValType(aAuxFor[3]) == "C" .And. !Empty(aAuxFor[3])
			
			c116Alias	:= aAuxFor[1]
			cCodigo		:= Padr(aAuxFor[2],TamSX3("A2_COD")[1])
			cLoja		:= Padr(aAuxFor[3],TamSX3("A2_LOJA")[1])
			
			If c116Alias == "SA1" .Or. c116Alias == "SA2"
				(c116Alias)->(dbSetOrder(1))
				If (c116Alias)->(dbSeek(xFilial(c116Alias)+cCodigo+cLoja))
					If c116Alias $ "SA1"
						cCodigo		:= SA1->A1_COD
						cLoja			:= SA1->A1_LOJA
						lCliente		:= .T.
						nQCNPJ 		:= 1
						nQINSC 		:= 1
						lAchoCliFor	:= .T.
					Else
						cCodigo		:= SA2->A2_COD
						cLoja			:= SA2->A2_LOJA
						nQCNPJ			:= 1
						nQINSC			:= 1
						lAchoCliFor	:= .T.
					EndIf
				EndIf
			EndIf
		EndIf
	Endif
Endif

If !lAchoCliFor .And. nBloq > 0
	lBloq		:= .T.
	cCodigo	:= cCodBlq
	cLoja		:= cLojBlq
Endif

If (nQCNPJ > 1 .And. nQINSC <> 1) .Or. lBloq
	aAdd(aRet,{.F.,cCodigo,cLoja,lCliente,lBloq})
ElseIf lAchoCliFor
	aAdd(aRet,{.T.,cCodigo,cLoja,lCliente,lBloq})
EndIf

RestArea(aArea)

Return aRet

/*/{Protheus.doc}A116IFSEEK
Funcao criada para verificar o compartilhamento das
tabelas para utilizacao em conjunto com a funcionalidade
de solucao de conflitos

@author TOTVS
@since  30/12/14
/*/

Function A116IFSeek(cTabela,aFilDest)

Local cFilSeek	:= ""

Default cTabela	:= ""
Default aFilDest	:= {"","","","",""}

If !Empty(aFilDest[1])
	Do Case
		Case FWModeAccess(cTabela,3) == "E"
			cFilSeek := aFilDest[1]
		Case FWModeAccess(cTabela,2) == "E"
			cFilSeek := aFilDest[2]+aFilDest[3]+Space(Len(aFilDest[4]))
		Case FWModeAccess(cTabela,1) == "E"
			cFilSeek := aFilDest[2]+Space(Len(aFilDest[3]))+Space(Len(aFilDest[4]))
		OtherWise
			cFilSeek := xFilial(cTabela)
	EndCase
Else
	cFilSeek := xFilial(cTabela)
EndIf

Return cFilSeek

/*/{Protheus.doc}CTe_RetTES
Funcao que retorna TES e cond. pagto para utilizacao no CTe

@param	oXml: objeto com o XML do CTe
@param	cTES_CT: variavel que recebera o codigo da TES (referencia)
@param	cCPag_CT: variavel que recebera o codigo da cond pagto.

@author Andre Anjos
@since  06/08/12
/*/

Function CTe_RetTES(oXML,cTES_CT,cCPag_CT,nExec)

Local aAux 	   := {}
Local cError   := ""
Local cWarning := ""

Default oXML   	 := NIL 
Default cTES_CT  := ""
Default cCPag_CT := ""
Default nExec   	 := 1

cTES_CT  := PadR(SuperGetMV("MV_XMLTECT",.F.,""),TamSX3("F4_CODIGO")[1])
cCPag_CT := PadR(SuperGetMV("MV_XMLCPCT",.F.,""),TamSX3("E4_CODIGO")[1])

SF4->(dbSetOrder(1))
SDS->(dbSetOrder(2))

oXML := XmlParserFile("XMLNFE\OLD\" + AllTrim(SDS->DS_ARQUIVO),"_",@cError,@cWarning)

//-- Ponto de entrada para alterar a TES a utilizar no CTe
If ExistBlock("A116TECT")
	aAux := ExecBlock("A116TECT",.F.,.F.,{oXML,nExec})
	If ValType(aAux[1]) == "C" .And. !Empty(aAux[1]) .And. SF4->(dbSeek(xFilial("SF4")+aAux[1]))
		cTES_CT := aAux[1]
	EndIf
	If ValType(aAux[2]) == "C" .And. !Empty(aAux[2]) .And. SE4->(dbSeek(xFilial("SE4")+aAux[2]))
		cCPag_CT := aAux[2]
	EndIf
EndIf

Return

/*/{Protheus.doc}TIPOCTE116
Converte as opcoes do campo F1_TPCTE em relacao ao XML do CT-e

@author Ciro Pedreira Data
@since  16/05/2016
/*/

Function TIPOCTE116(cTpCte)

Local cRet := ''
Local aOpc := {}
Local nPos := 0

// Neste momento é realizado um De/Para das opcoes, pois o XML da Fazenda trabalha com numeros
// e o Protheus com letras no campo F1_TPCTE.
AAdd(aOpc, {'0', 'N'})
AAdd(aOpc, {'1', 'C'})
AAdd(aOpc, {'2', 'A'})

nPos := AScan(aOpc, {|o| o[1] == AllTrim(cTpCte) })

If nPos > 0
	
	cRet := aOpc[nPos][2]
	
EndIf 

Return cRet
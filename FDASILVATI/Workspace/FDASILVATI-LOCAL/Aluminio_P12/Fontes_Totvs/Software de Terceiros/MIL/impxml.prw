// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 016    º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#INCLUDE "TOTVS.CH"
#INCLUDE "XMLXFUN.CH"
#include "protheus.ch"
#include "topconn.ch"
#include "fileio.ch"
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | IMPXML     | Autor | MIL			          | Data | 18/01/13 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição |                                                              |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
User Function IMPXML()
//
Local cDesc1       := "" // TODO - Descrição do FormBatch
Local cDesc2       := "" // TODO - Descrição do FormBatch
Local cDesc3       := "" // TODO - Descrição do FormBatch
Local aSay         := {}
Local aButton      := {}
PRIVATE cCadastro  := ""
PRIVATE oXmlHelper := nil
PRIVATE aRotina
//
Private cTitulo    := "Importação XML Entrada" // TODO - Titulo do Assunto (Vai no relatório e FormBatch)
Private cPerg      := "GOBJXML2"
Private lErro      := .f.		// Se houve erro, não move arquivo gerado
Private cArquivo				// Nome do Arquivo a ser importado
Private aLinhasRel := {}		// Linhas que serão apresentadas no relatorio
Private aItemFalta := {}
Private cPedido := ""
Private cItemPc := ""

if Empty(GetNewPar("MV_ESPECNF",""))
   MsgStop("Parâmetro MV_ESPECNF não esta preenchido, favor configurar o parâmetro para prosseguir!")
   Return(.f.)
Endif
   
CriaSX1()
//
aAdd( aSay, cDesc1 ) // Um para cada cDescN
aAdd( aSay, cDesc2 ) // Um para cada cDescN
aAdd( aSay, cDesc3 ) // Um para cada cDescN
//
nOpc := 0
aAdd( aButton, { 5, .T., {|| Pergunte(cPerg,.T. )    }} )
aAdd( aButton, { 1, .T., {|| nOpc := 1, FechaBatch() }} )
aAdd( aButton, { 2, .T., {|| FechaBatch()            }} )
//
FormBatch( cTitulo, aSay, aButton )
//
If nOpc <> 1
	Return
Endif
//
Pergunte(cPerg,.f.)
If Empty(MV_PAR01) .or. Empty(MV_PAR02)
	MsgStop("Favor preencher os parâmetros corretamente.")
	Return
EndIf
//
RptStatus( {|lEnd| ImportaXML(@lEnd)},"Aguarde...","Importando XML da Nota.")
//
if !lErro
	//	RptStatus({|lEnd| ImprimeRel(@lEnd) },"Aguarde...", "Imprimindo relatório.", .T. )
endif
//
return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | OFIXN050   | Autor | Luis Delorme          | Data | 29/10/12 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Exportação do DEF VW Caminhões                               |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function ImportaXML()
	Local cError   := ""
	Local cWarning := ""
	Local cFile    := ""   
	Local lAchou   := .f.
	Local nCntFor3 := 0   
	Local lRetorno := .t.
	Local oNo      := LoadBitmap( GetResources(), "LBNO" )
	Local oTik     := LoadBitmap( GetResources(), "LBTIK" )

	Local aVetNome := {}
	Local aVetTam  := {}
	Local aVetData := {}
	Local aVetHora := {}

	Local cVerXML := ""

	Local nCntFor, nCntFor2

	Local cQuery     := ""
	Local nAcao 	:=  1

	Local cChaveNFE := Space(44)

	Local cDir      := ""
	Local cMarca    := ""   

	Local	nSModulo  := nModulo
	
	Private aArquivos := {{.f.,""}}
	Private	nBasICM    	:= 0
	Private	nPerICM    	:= 0
	Private	nValICM    	:= 0
	Private	nBasICMST  	:= 0
	Private	nPerICMST  	:= 0
	Private	nValICMST  	:= 0
	Private	cModBCST    := ""
	Private nAlqSB1		:= 0

	Private lError := .f.

	Private cProduto := ""
	Private cDescP   := ""
	Private cCFOP    := ""
	Private nQuant   := 0
	Private nValUni  := 0

	Private nBasIPITri := 0
	Private nPerIPITri := 0
	Private nValIPITri := 0
	Private nBasPIS    := 0
	Private nPerPIS    := 0    
	Private lMarcar  := .f.
	Private nValPIS    := 0
	Private nBasCOF    := 0
	Private nPerCOF    := 0
	Private nValCOF    := 0
	Private nTBaseIPI  := 0

	Private cNumIte    := Repl( "0", Len(SD1->D1_ITEM) )
	Private aItens 	   := {}

	Private oDet

	Private cAliasSB   := "SQLSB"

	Private oXml := NIL
   	
   	Private lContinue := .t.
	Private aVetPed := {}
	   	
	if aDir(Alltrim(MV_PAR01)+"*.xml" ,aVetNome,aVetTam,aVetData,aVetHora) <= 0
		MsgStop("Nenhum arquivo XML encontrado no diretório!")
		Return
	endif

	for nCntFor := 1 to Len(aVetNome) 
		if Len(aArquivos) == 1 .and. Empty(aArquivos[1,2])
			aArquivos := {}
	  	Endif	
  		aAdd(aArquivos,{.f.,aVetNome[nCntFor]})    
	Next
	
	DEFINE MSDIALOG oDlg2 TITLE "Importação do XML" FROM  01,11 TO 23,56 OF oMainWnd 
	
	@ 001,001  LISTBOX oLbox2 FIELDS HEADER "","Arquivo" COLSIZES 30,50 SIZE 177,140 OF Odlg2 PIXEL ON DBLCLICK(FS_TIK(lMarcar,"0"))
 	oLbox2:SetArray(aArquivos)
	oLbox2:bLine := { || { IIf(!aArquivos[oLbox2:nAt,01],oNo,oTik),;
 	aArquivos[oLbox2:nAt,02]}}   
	oLbox2:bHeaderClick := {|oObj,nCol| IIf( nCol==1 , ( lMarcar := !lMarcar , FS_TIK(lMarcar,"1") ) , ) , }

	DEFINE SBUTTON FROM 152,90  TYPE 1 ACTION (nOpca := 1,oDlg2:End()) ENABLE OF oDlg2
	DEFINE SBUTTON FROM 152,120 TYPE 2 ACTION (nOpca := 0,oDlg2:End()) ENABLE OF oDlg2

	ACTIVATE MSDIALOG oDlg2 CENTER

	if nOpca == 0
		Return(.f.)
	Endif
		
	cParam := GetNewPar("MV_ESPECNF","NF")

	nAcao := Aviso("Tipo de Movimento","O que deseja fazer?", { "Pré-Nota" , "Classificar" } ) // Cancelamento do Atendimento / Voltar Atendimento para Aberto / Cancelar Total o Atendimento / Voltar / Cancelar

	cDir  := Alltrim(MV_PAR01)
	cMarca:= MV_PAR02
	
	for nCntFor := 1 to Len(aArquivos)  
		if !aArquivos[nCntFor,1]   
			Loop
		Endif	
		lError := .f.
		lContinue := .t.
		
		cFile := cDir + aArquivos[nCntFor,2]
		cFileSalva := cDir + ALLTRIM("salva\ ") + aArquivos[nCntFor,2]
		//Gera o Objeto XML
		oXml       := XmlParserFile( cFile, "_", @cError, @cWarning )
		
		If !Empty(cError) .or. VALTYPE( XmlChildEx(oXml, "_NFEPROC") ) == "U" // valida se o xml é válido
			MsgStop("Arquivo XML inválido" + chr(13) + chr(10)  + chr(13) + chr(10) + ;
				"Arquivo: " + AllTrim(cFile) + chr(13) + chr(10) + ;
				IIf( !Empty(cError), "Erro: " + AllTrim(cError), "" ),"Erro")
			Loop
		EndIf
		
		oXmlHelper := Mil_XmlHelper():New(oXml)
	
//		BEGIN TRANSACTION

			cVerXML := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_VERSAO:Text")
			
			aPedidos := {}
			cTxtObs := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_INFADIC:_INFADFISCO:TEXT")
			cResto := AllTrim(cTxtObs)+" "
			nPos1 := IIF(AT(" ",cResto)==0,99999,AT(" ",cResto))
			nPos2 := IIF(AT(";",cResto)==0,99999,AT(";",cResto))
			nPos3 := IIF(AT(",",cResto)==0,99999,AT(",",cResto))
			nPos := min(nPos1,min(nPos2,nPos3))
			while nPos != 99999
				cPalavra := Alltrim(Left(cResto,nPos - 1))
				if Len(cPalavra) == 10
					if VAL(Left(cPalavra,4)) >= 2003
						aAdd(aPedidos,cPalavra)
					endif
				endif
				cResto := Subs(cResto,nPos+1)
				nPos1 := IIF(AT(" ",cResto)==0,99999,AT(" ",cResto))
				nPos2 := IIF(AT(";",cResto)==0,99999,AT(";",cResto))
				nPos3 := IIF(AT(",",cResto)==0,99999,AT(",",cResto))
				nPos := min(nPos1,min(nPos2,nPos3))
			enddo
			cStringPed := ""
			for nCntFor2 := 1 to Len(aPedidos)
				cStringPed += "'"+aPedidos[nCntFor2]+"',"
			next
			if cStringPed != ""
				cStringPed := Left(cStringPed,Len(cStringPed) - 1)
			endif
			
			If ValType(oXml:_NFEPROC:_NFE:_INFNFE:_DET) == "O"
				nPecas := 1
			Else
				nPecas := Len(oXml:_NFEPROC:_NFE:_INFNFE:_DET)
			EndIf

			if nPecas > 0
				cTxtObs := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_INFADIC:_INFADFISCO:Text")
				cSerie  := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_IDE:_serie:Text")
 				cNF     := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_IDE:_NNF:Text")

				If Val(Left(cVerXML,1)) <= 2
					cEmissao := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_IDE:_DEMI:Text")
				Else
					cEmissao := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_IDE:_DHEMI:Text")
				EndIf
				dEmissao := stod(Left(cEmissao,4)+subs(cEmissao,6,2)+subs(cEmissao,9,2))
				cCNPJFor := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_EMIT:_CNPJ:Text")
				//-------------------------------------------------------------------------------------------------------------------//
				//  Estes campos abaixo não estavam sendo utilizados mas serão mantidos por 1 versao para manter historico           //
				//-------------------------------------------------------------------------------------------------------------------//
				//		nCNPJCli  := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_DEST:_CNPJ:Text")                                   //
				//		nTBasICM  := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VBC:Text", 0)                       //
				//		nTValMerc := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VPROD:Text", 0)                     //
				//		nTValDesc := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VDESC:Text", 0)                     //
				//		nTValPIS  := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VPIS:Text", 0)                      //
				//		nTValCOF  := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VCOFINS:Text", 0)                   //
				//		nTotNF    := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VNF:Text", 0)                       //
				//		cDatVenc  := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_COBR:_DUP:_DVENC:Text", 0)                          //
				//		nNumDupl  := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_COBR:_DUP:_NDUP:Text", 0)                           //
				//		nValDupl  := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_COBR:_DUP:_VDUP:Text", 0)                           //
				//		dDatVenc  := stod(Left(cDatVenc,4)+subs(cDatVenc,6,2)+subs(cDatVenc,9,2))                                    //
				//-------------------------------------------------------------------------------------------------------------------//

				nTValICM  := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VICMS:Text"  , '0')
				nTBasST   := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VBCST:Text"  , '0')
				nTValST   := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VST:Text"    , '0')
				nTValFre  := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VFRETE:Text" , '0')
				nTValSeg  := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VSEG:Text"   , '0')
				nTValIPI  := oXmlHelper:GetValue("_NFEPROC:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VIPI:Text"   , '0')

				cChaveNFE := oXmlHelper:GetValue("_NFEPROC:_PROTNFE:_INFPROT:_CHNFE:Text"   , '0')

				cNF := STRZERO(VAL(cNF),9)

				DbSelectArea("VE4")
				DbSetOrder(1)
				If !DbSeek( xFilial("VE4") + cMarca + cCNPJFor) // Busca por marca + CNPJ do fornecedor da nota fiscal
					MsgStop("Não foi possível encontrar o cadastro do fornecedor com CNPJ " + Alltrim(cCNPJFor) + " na rotina Parâmetro Marca (OFIPA980). A operação será abortada. Por favor verifique!","Atenção!")
//					DisarmTransaction()
					lError := .t.
				EndIf
				
				If Empty(VE4->VE4_PGTNFP)
					MsgStop("A condição de pagamento padrão a ser utilizada na importação de pedido de compras está em branco. Por favor, verifique o conteúdo do campo F.Pgto NF Pc (VE4_PGTNFP) da rotina Parâmetro Marca (OFIPA980)!","Atenção!")
//					DisarmTransaction()
					lError := .t.
				EndIf

				DBSelectArea("SA2")
				DBSetOrder(3)
				if !DBSeek(xFilial("SA2") + Alltrim(cCNPJFor))
					MsgStop("O fornecedor com CNPJ " + Alltrim(cCNPJFor) + " não foi encontrado. A NF " + Alltrim(cNF) + " não será importada.")
//					DisarmTransaction()
					lError := .t.
				endif
	     		If FM_SQL("SELECT SF1.R_E_C_N_O_ RECSF1 FROM "+RetSQLName("SF1")+" SF1 WHERE SF1.F1_FILIAL='"+xFilial("SF1")+"' AND SF1.F1_DOC='"+cNF+"' AND SF1.F1_SERIE = '"+cSerie+"' AND SF1.F1_FORNECE = '"+SA2->A2_COD+"' AND SF1.F1_LOJA = '"+SA2->A2_LOJA+"' AND SF1.D_E_L_E_T_ = ' '") > 0
					MsgStop("Nota fiscal "+cNF+"/"+cSerie+" já existe e não será importada.")
//					DisarmTransaction()
  					lError := .t.
				endif           
				nSModulo := nModulo
				nModulo  := 41 // Auto Peças
				if !lError   
					for nCntFor3 := 1 to Len(aPedidos)
						if !OFJD10I(aPedidos[nCntFor3],SA2->A2_COD,SA2->A2_LOJA,VE4->VE4_PGTNFP,cMarca)						 
//							DisarmTransaction()
							Return(.f.)
						Endif	
					Next	
				Endif			
				nModulo  := nSModulo
				if !lError   
					lAchou := .t.
					// Cabecalho da nota fiscal de entrada
					aCabec   := {}
					aItens   := {}
					aadd(aCabec,{"F1_TIPO"   	,"N"})
					aadd(aCabec,{"F1_FORMUL" 	,"N"})
					aadd(aCabec,{"F1_DOC"    	,cNF})
					aadd(aCabec,{"F1_SERIE"  	,Alltrim(cSerie)})
					aadd(aCabec,{"F1_EMISSAO"	,dEmissao})
					aadd(aCabec,{"F1_FORNECE"	,SA2->A2_COD})
					aadd(aCabec,{"F1_LOJA"   	,SA2->A2_LOJA})
					aadd(aCabec,{"F1_ESPECIE"	,cParam})
					aadd(aCabec,{"F1_COND"		,VE4->VE4_PGTNFP})
					aadd(aCabec,{"F1_EST"		,SA2->A2_EST}) // Alteraçao realizada pois estava gravando incorretamente quando transferencia entre estado - MAQNELSON
					aadd(aCabec,{"F1_SEGURO"  	, Val(nTValSeg) })
					aadd(aCabec,{"F1_FRETE"   	, Val(nTValFre) })
					aadd(aCabec,{"F1_VALICM"	, Val(nTValICM)	})
					aadd(aCabec,{"F1_VALIPI"	, Val(nTValIPI)	})
					aadd(aCabec,{"F1_BRICMS"	, Val(nTBasST)  })
					aadd(aCabec,{"F1_ICMSRET"	, Val(nTValST)  })
					aadd(aCabec,{"F1_RECBMTO"	, dDataBase		})

					cChaveSD1 := xFilial("SD1") + cNF + Left(Alltrim(cSerie)+SPACE(100),TamSX3("D1_SERIE")[1])+SA2->A2_COD+SA2->A2_LOJA
					lRetorno := .t.
					if !(OFINJD22(cNF, cSerie, SA2->A2_COD, SA2->A2_LOJA,aVetPed))
//						DisarmTransaction()
						Return .f.
					EndIf
										
					If nPecas == 1
						oDet := oXml:_NFEPROC:_NFE:_INFNFE:_DET
					   FS_CRIAVIA()
					   ItemFalta()  
					   if Len(aItemFalta) > 0 
					   	lRetorno := .f.
					   Endif
					Else
						for nCntFor2 := 1 to nPecas
							oDet := oXml:_NFEPROC:_NFE:_INFNFE:_DET[nCntFor2]
							FS_CRIAVIA()
						   ItemFalta()  
						   if Len(aItemFalta) > 0 
						   	lRetorno := .f.
					   	Endif
						next nCntFor2
					EndIf
					if !lRetorno  
						DEFINE MSDIALOG oDlg2 TITLE "Itens com problemas" FROM  01,11 TO 23,56 OF oMainWnd 
	
						@ 001,001  LISTBOX oLbox2 FIELDS HEADER "Cód.Produto","Descrição" COLSIZES 40,50 SIZE 177,140 OF Odlg2 PIXEL
						 	oLbox2:SetArray(aItemFalta)
							oLbox2:bLine := { || { aItemFalta[oLbox2:nAt,01],aItemFalta[oLbox2:nAt,02]}}   

							DEFINE SBUTTON FROM 152,90  TYPE 1 ACTION (nOpca := 1,oDlg2:End()) ENABLE OF oDlg2

							ACTIVATE MSDIALOG oDlg2 CENTER
					   
//						DisarmTransaction()
						Return .f.
					Endif

					

					aAdd(aCabec,{"F1_BASEIPI", nTBaseIPI , Nil})  // Carrega o total da base do IPI
				
					If VVF->(FieldPos("VVF_CHVNFE")) > 0
						aAdd(aCabec,{"F1_CHVNFE" , cChaveNFE   ,Nil})
					endif
					
					LMSERROAUTO := .F.
					
					//if ! Mil_NotaFiscal():Exists(SA2->A2_COD, SA2->A2_LOJA, cNF, cSerie)
						MATA140(aCabec,aItens,3)
					//EndIf

					If lMsErroAuto
//						DisarmTransaction()
						MostraErro()
						Return .f.
					else
						DBSelectArea("SD1")
						DBSetOrder(1)
						DBSeek(cChaveSD1)
						while xFilial(cChaveSD1) == SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA
							reclock("SD1",.f.)
							SD1->D1_CONBAR := "0"
							msunlock()
							DBSkip()
						 enddo
					EndIf

					// Baixa Pedidos Encomendados
//					if !Empty(cStringPed)
//						FS_BxaPedEnc(cNF,cSerie) // 
//					endif
					
					If nAcao == 1 //PRE NOTA
						cCadastro := ""
						aRotina                := {;
						{ "Pesquisar"            , "AxPesqui"   , 0 , 1, 0, .F.},;
						{ "Visualizar"           , "A140NFiscal", 0 , 2, 0, .F.},;
						{ "Incluir"              , "A140NFiscal", 0 , 3, 0, nil},;
						{ "Alterar"              , "A140NFiscal", 0 , 4, 0, nil},;
						{ "Excluir"              , "A140NFiscal", 0 , 5, 0, nil},;
						{ "Imprimir"             , "A140Impri"  , 0 , 4, 0, nil},;
						{ "Estorna Classificacao", "A140EstCla" , 0 , 5, 0, nil},;
						{ "Legenda"              , "A103Legenda", 0 , 2, 0, .F.}}
						
						PRIVATE aHeadSD1 := {}

						antArotina := aRotina
						ALTERA    := .T.   
						INCLUI    := .F.
						EXCLUI    := .F.
						VISUALIZA := .F.
						
						// Executa alteração da pre-nota
						A140NFiscal('SF1',SF1->(recno()),4)
						
						aRotina := antArotina
						
					ElseIf nAcao == 2 //Classifica
						cCadastro := ""
						PRIVATE aRotina := {{"Pesquisar"  , "AxPesqui"   , 0, 1},;
						{"Visualizar" , "A103NFiscal", 0, 2},;
						{"Incluir"    , "A103NFiscal", 0, 3},;
						{"Classificar", "A103NFiscal", 0, 4},;
						{"Retornar"   , "A103Devol"  , 0, 3},;
						{"Excluir"    , "A103NFiscal", 3, 5},;
						{"Imprimir"   , "A103Impri"  , 0, 4},;
						{"Legenda"    , "A103Legenda", 0, 2} }

						antArotina := aRotina
						ALTERA    := .T.
						INCLUI    := .F.
						EXCLUI    := .F.
						VISUALIZA := .F.
						
						// Executa classificao da rotina de documento de entrada
						A103NFiscal('SF1',SF1->(recno()),4)
						
						aRotina := antArotina
						
					Endif
					
					Copy File &(cFile) to &(cFileSalva)
					Dele File &(cFile)
					 
				endif
			endif
//		END TRANSACTION
	next 
	if lAchou
		MsgInfo("Todos os arquivos foram importados.")
	Else
		MsgInfo("Nenhum arquivo foi importado, verifique!")
	Endif	 
	if lError   
		ImportaXML()
	Endif	
return .t.

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | CriaSX1    | Autor |  Luis Delorme         | Data | 29/10/12 |##
##+----------+------------+-------+-----------------------+------+----------+##
###############################################################################
===============================================================================
*/
Static Function CriaSX1()
Local aSX1    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local lSX1	  := .F.

aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL"	,;
"X1_GSC"    ,"X1_VALID","X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02"  ,"X1_DEF02"  ,"X1_DEFSPA2"	,;
"X1_DEFENG2","X1_CNT02","X1_VAR03"  ,"X1_DEF03" ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04"  ,"X1_DEF04"  ,"X1_DEFSPA4"	,;
"X1_DEFENG4","X1_CNT04","X1_VAR05"  ,"X1_DEF05" ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3"     ,"X1_GRPSXG" ,"X1_PYME"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aAdd a Pergunta                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX1")
dbSetOrder(1)
if dbSeek("GOBJXML2  01")                      
	if Alltrim(SX1->X1_VALID) == "mv_par01 := impxmlGtF()"
		RecLock("SX1",.f.)
   	SX1->X1_VALID := "mv_par01 := u_impxmlGtF()"
		MsUnlock()
	Endif	
Endif
aAdd(aSX1,{cPerg,"01","Caminho do Arquivo","","","MV_CH1","C", 40, 0, 0,"G","mv_par01 := u_impxmlGtF()","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""	,"S"})
aAdd(aSX1,{cPerg,"02","Marca"             ,"","","MV_CH2","C",  3, 0, 0,"G",                        "","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""	,"S"})
ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !Empty(aSX1[i][1])
		If !dbSeek(Left(Alltrim(aSX1[i,1])+SPACE(100),Len(SX1->X1_GRUPO))+aSX1[i,2])
			lSX1 := .T.
			RecLock("SX1", !Found()) //.T.)
			
			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Perguntas (SX1)...")
		EndIf
	EndIf
Next i

return

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | CriaSX1    | Autor |  Vinicius Gati        | Data | 29/05/15 |##
##+----------+------------+-------+-----------------------+------+----------+##
##+ Criado para ser usado no pergunte                                       +##
##+----------+------------+-------+-----------------------+------+----------+##
###############################################################################
===============================================================================
*/
User Function impxmlGtF()
Return	cGetFile("","Local dos arquivos XML para importação",,"",.T.,GETF_RETDIRECTORY,.T.)


/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | CriaVIA    | Autor |  ?????????????        | Data | 29/05/15 |##
##+----------+------------+-------+-----------------------+------+----------+##
##+ Criado para ser usado no pergunte                                       +##
##+----------+------------+-------+-----------------------+------+----------+##
###############################################################################
===============================================================================
*/
Static Function FS_CRIAVIA()

Local cTesE   := ""
Local cPedido := ""
Local cItemPc := ""
Local nPosPed := 0

oXmlDetHlp := Mil_XmlHelper():New(oDet)

cProduto   := oXmlDetHlp:GetValue('_PROD:_CPROD:Text')
cDescP     := oXmlDetHlp:GetValue('_PROD:_XPROD:Text')
cCFOP      := oXmlDetHlp:GetValue('_PROD:_CFOP:Text' )
nQuant     := Val( oXmlDetHlp:GetValue('_PROD:_QCOM:Text'  , '0') )
nValUni    := Val( oXmlDetHlp:GetValue('_PROD:_VUNCOM:Text', '0') )

nBasICM    := 0
nPerICM    := 0
nValICM    := 0
nBasICMST  := 0
nPerICMST  := 0
nValICMST  := 0
FS_TrataICM()

if XmlChildEx(oDET:_Imposto:_IPI, "_IPITRIB" )!= Nil
	nBasIPITri := Val( oXmlDetHlp:GetValue('_IMPOSTO:_IPI:_IPITRIB:_VBC:Text' , '0') )
	nPerIPITri := Val( oXmlDetHlp:GetValue('_IMPOSTO:_IPI:_IPITRIB:_PIPI:Text', '0') )
	nValIPITri := Val( oXmlDetHlp:GetValue('_IMPOSTO:_IPI:_IPITRIB:_VIPI:Text', '0') )
Endif

if XmlChildEx(oDET:_Imposto:_PIS, "_PISALIQ" ) != Nil
	nBasPIS    := Val( oXmlDetHlp:GetValue('_IMPOSTO:_PIS:_PISALIQ:_VBC:Text' , '0') )
	nPerPIS    := Val( oXmlDetHlp:GetValue('_IMPOSTO:_PIS:_PISALIQ:_PPIS:Text', '0') )
	nValPIS    := Val( oXmlDetHlp:GetValue('_IMPOSTO:_PIS:_PISALIQ:_VPIS:Text', '0') )
Endif

if XmlChildEx(oDET:_Imposto:_COFINS, "_COFINSALIQ" ) != Nil
	nBasCOF    := Val( oXmlDetHlp:GetValue('_IMPOSTO:_COFINS:_COFINSALIQ:_VBC:Text'    , '0') )
	nPerCOF    := Val( oXmlDetHlp:GetValue('_IMPOSTO:_COFINS:_COFINSALIQ:_PCOFINS:Text', '0') )
	nValCOF    := Val( oXmlDetHlp:GetValue('_IMPOSTO:_COFINS:_COFINSALIQ:_VCOFINS:Text', '0') )
Endif
//

cQuery := " SELECT B1_COD, B1_GRUPO, B1_TE , B1_PICMENT, B1_UM, B1_LOCPAD  "
cQuery += "   FROM "+RetSqlName("SB1")
cQuery += "  WHERE B1_FILIAL  = '" + xFilial("SB1")    + "' "
cQuery += "    AND B1_CODFAB  = '" + Alltrim(cProduto) + "' "
cQuery += "    AND D_E_L_E_T_ = ' ' "
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasSB , .F., .T. )

if !lError
		
	cTesE := ""
	
	If !Empty((cAliasSB)->(B1_TE))
		cTesE := (cAliasSB)->(B1_TE)
	ElseIf !Empty(VE4->VE4_TESENT)
		cTesE := VE4->VE4_TESENT
	Else
		cTesE := FM_PRODSBZ((cAliasSB)->(B1_COD),"SB1->B1_TE")
	EndIf
	
	DbSelectArea("SF4")
	DbSetOrder(1)
	DbSeek( xFilial("SF4") + cTesE )

 	If Len(aVetPed) > 0
		nPosPed := aScan(aVetPed,{|x| x[2]+x[8] == (cAliasSB)->(B1_COD)+"naousado"})
		If nPosPed > 0
			cPedido := aVetPed[nPosPed,4]
			cItemPc := aVetPed[nPosPed,5]
			aVetPed[nPosPed,8] := "usado"
		EndIf
	EndIf
		
	If Len(aItens) > 0
		cNumIte := aItens[Len(aItens),1,2]
	EndIf
	cNumIte := SOMA1(cNumIte)      
	if !Empty(cPedido) .and. !Empty(cItemPc)
		Aadd(aItens , {	;
		{"D1_ITEM"		, cNumIte								  						,NIL},;
		{"D1_COD"		, (cAliasSB)->(B1_COD)             								,NIL},;
		{"D1_UM"    	, (cAliasSB)->(B1_UM)              								,NIL},;
		{"D1_QUANT"		, nQuant		                 								,NIL},;
		{"D1_VUNIT"		, nValUni						 								,NIL},;
		{"D1_TOTAL"		, nValUni*nQuant	               								,NIL},;
		{"D1_PEDIDO"	, cPedido			                   							,NIL},;
		{"D1_ITEMPC"	, cItemPc			                   							,NIL},;
		{"D1_VALIPI"   	, nValIPITri	                 								,NIL},;
		{"D1_IPI"      	, nPerIPITri	                 								,NIL},;
		{"D1_PICM"      , nPerICM   	                 								,NIL},;
		{"D1_BASEIPI"   , Round( ( nValIPITri / ( nPerIPITri/100 ) ) ,2 )				,NIL},;
		{"D1_VALICM"   	, nValIcm		                 								,NIL},;
		{"D1_TES"	   	, cTesE                           								,NIL},;
		{"D1_RATEIO"	, "2"				                   							,NIL},;
		{"D1_ALIQSOL"	, nPerICMST			                   							,NIL},;
		{"D1_BRICMS"	, nBasICMST			                   							,NIL},;
		{"D1_ICMSRET"	, nValICMST			                   							,NIL},;
		{"D1_LOCAL"		, (cAliasSB)->B1_LOCPAD            								,NIL}})
	Endif	
	nTBaseIPI += ( VIA->VIA_VALIPI / ( VIA->VIA_TXAIPI / 100 ) )
endif

(cAliasSB)->(DBCloseArea())
DbSelectArea("VIA")

Return .t.

/*
================================================================================
################################################################################
##+----------+-------------+-------+-----------------------+------+----------+##
##|Função    | FS_TrataIcm | Autor | ??????????????        | Data | 29/05/15 |##
##+----------+-------------+-------+-----------------------+------+----------+##
##+ Criado para ser usado no pergunte                                        +##
##+----------+-------------+-------+-----------------------+------+----------+##
################################################################################
================================================================================
*/
Static Function FS_TrataIcm()

if XmlChildEx(oDET:_Imposto, "_ICMS" )!= Nil
	
	// Identifica a tag do xml
	SX5->( DbSetOrder(1) )
	SX5->( DbSeek( xFilial("SX5") + "S2" ) )
	
	Do While !SX5->(Eof()) .And. SX5->X5_FILIAL + SX5->X5_TABELA == xFilial("SX5") + "S2"
		
		nBasICM    := 0
		nPerICM    := 0
		nValICM    := 0
		nBasICMST  := 0
		nPerICMST  := 0
		nValICMST  := 0
		
		If XmlChildEx(oDET:_Imposto:_ICMS, "_ICMS"+Alltrim(SX5->X5_CHAVE) )!= Nil
			
			// ICMS
			If XmlChildEx( &("oDET:_Imposto:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)) , "_VICMS" )!= Nil
				nValICM    := Val( &("oDET:_Imposto:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)+":_VICMS:Text") )
			EndIf
			If XmlChildEx( &("oDET:_Imposto:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)) , "_PICMS" )!= Nil
				nPerICM    :=  Val( &("oDET:_Imposto:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)+":_PICMS:Text") )
			EndIf
			If XmlChildEx( &("oDET:_Imposto:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)) , "_VBC" )!= Nil
				nBasICM    := Val( &("oDET:_Imposto:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)+":_VBC:Text") )
			EndIf
			
			// ICMS ST
			If Alltrim(SX5->X5_CHAVE) == "10" .OR. Alltrim(SX5->X5_CHAVE) == "30" .OR.  Alltrim(SX5->X5_CHAVE)=="70"  // O conteudo 10/30 considera o ST
				
				If XmlChildEx( &("oDET:_Imposto:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)) , "_VICMSST" )!= Nil
					nValICMST  :=  Val( &("oDET:_Imposto:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)+":_VICMSST:Text") )
				EndIf
				
				If XmlChildEx( &("oDET:_Imposto:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)) , "_VBCST" )!= Nil
					nBasICMST  :=  Val( &("oDET:_Imposto:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)+":_VBCST:Text") )
				EndIf
				
				If XmlChildEx( &("oDET:_Imposto:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)) , "_PMVAST" )!= Nil
					nAlqSB1    := Val( &("oDET:_IMPOSTO:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)+":_PMVAST:Text"))
				EndIf
				
				If XmlChildEx( &("oDET:_Imposto:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)) , "_MODBCST" )!= Nil
					cModBCST   :=      &("oDET:_IMPOSTO:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)+":_MODBCST:Text")
				EndIf

				If XmlChildEx( &("oDET:_Imposto:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)) , "_PICMSST" )!= Nil
					nPerICMST   := Val(&("oDET:_IMPOSTO:_ICMS:_ICMS"+Alltrim(SX5->X5_CHAVE)+":_PICMSST:Text"))
				EndIf

			EndIf
			
			Exit
			
		EndIf
		
		SX5->(DbSkip())
		
	EndDo
Endif
return

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡…o    |FS_TIK      | Autor | Thiago                | Data | 03/09/15 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descricao |Marca listbox.                                                |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_TIK(lMarcar,nOpcao)
Local ni := 0
if nOpcao == "1"
	For ni := 1 to Len(aArquivos)
		aArquivos[ni,1] := lMarcar
	Next
Else
  	aArquivos[oLbox2:nAt,1] := !aArquivos[oLbox2:nAt,1]
Endif
oLbox2:Refresh()
Return(.t.)

/*
=================================================================================
#################################################################################
##+----------+--------------+-------+-----------------------+------+----------+##
##|Função    | PosicionaItem| Autor |  ?????????????        | Data | 29/05/15 |##
##+----------+--------------+-------+-----------------------+------+----------+##
##+ Posicina no Item.					                                          +##
##+----------+------------+---------+-----------------------+------+----------+##
#################################################################################
=================================================================================
*/
Static Function ItemFalta()

oXmlDetHlp := Mil_XmlHelper():New(oDet)

cProduto   := oXmlDetHlp:GetValue('_PROD:_CPROD:Text')
cDescP     := oXmlDetHlp:GetValue('_PROD:_XPROD:Text')
    
nPosPedido := aScan(aVetPed,{|x| x[2]+x[8] == Padr(cProduto,len(SC7->C7_PRODUTO))+"usado"})     
if nPosPedido > 0 
	cNPedido := aVetPed[nPosPedido,4]

	dbSelectArea("SC7")
	dbSetOrder(4)
	if !dbSeek(xFilial("SC7")+Padr(cProduto,len(SC7->C7_PRODUTO))+cNPedido)
		aAdd( aItemFalta, {cProduto,cDescP} )
	Endif
Endif

Return(.t.)

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡…o    | ImprimeRel | Autor | Luis Delorme          | Data | 20/05/09 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡…o | Imprime o resultado da importação                           |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
/*
Static Function ImprimeRel()

Local nCntFor

Local cDesc1  := "Desc 1" // TODO
Local cDesc2  := "Desc 2" // TODO
Local cDesc3  := "Desc 3" // TODO

Private cString  := "VV1" // TODO
Private Tamanho  := "M"
Private aReturn  := { "Zebrado",2,"Administracao",2,2,1,"",1 }
Private wnrel    := "EXPORTEDI" // TODO
Private NomeProg := "EXPORTEDI" // TODO
Private nLastKey := 0
Private Limite   := 132
Private Titulo   := cTitulo+" ("+cArquivo+")"+" - " + dtoc(ddatabase)
Private nTipo    := 0
Private cbCont   := 0
Private cbTxt    := " "
Private Li       := 80
Private m_pag    := 1
Private aOrd     := {}
Private Cabec1   := " "  // TODO
Private Cabec2   := " "  // TODO
Private cPerg := ""
//+-------------------------------------------------------------------------------
//| Solicita ao usuario a parametrizacao do relatorio.
//+-------------------------------------------------------------------------------
wnrel := SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,.F.,.F.)
//+-------------------------------------------------------------------------------
//| Se teclar ESC, sair
//+-------------------------------------------------------------------------------
If nLastKey == 27
Return
Endif
//+-------------------------------------------------------------------------------
//| Estabelece os padroes para impressao, conforme escolha do usuario
//+-------------------------------------------------------------------------------
SetDefault(aReturn,cString)
//+-------------------------------------------------------------------------------
//| Verificar se sera reduzido ou normal
//+-------------------------------------------------------------------------------
nTipo := Iif(aReturn[4] == 1, 15, 18)
//+-------------------------------------------------------------------------------
//| Se teclar ESC, sair
//+-------------------------------------------------------------------------------
If nLastKey == 27
Return
Endif
//+-------------------------------------------------------------------------------
//| Chama funcao que processa os dados
//+-------------------------------------------------------------------------------
for nCntFor = 1 to Len(aLinhasRel)

If Li > 55
li := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
li++
Endif
//
@ Li++, 1   PSay aLinhasRel[nCntFor]
//+-------------------------------------------------------------------------------
//| Se teclar ESC, sair
//+-------------------------------------------------------------------------------
If nLastKey == 27
@ Li++ , 1 psay "... ABORTADO PELO OPERADOR."
exit
Endif
next
//
If Li <> 80
Roda(cbCont,cbTxt,Tamanho)
Endif
//
If aReturn[5] == 1
Set Printer TO
dbCommitAll()
OurSpool(wnrel)
EndIf
//
Ms_Flush()
//
return
*/

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Fun‡…o    |FS_BxaPedEnc| Autor | Thiago                | Data | 07/08/15 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descri‡…o | Gravacao do C7_QUJE.						                         |##
##+----------+--------------------------------------------------------------+##
##| Uso      | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================

Static Function FS_BxaPedEnc(cNumNF,cSerNF) 
Local i := 0

oWS := WSJohnDeereJDPointNF():New()
oWS:SetDebug()
oWS:oWSInput:cinvSequenceNumber := AllTrim(str(val(cNumNF)))
//oWS:oWSInput:cinvoiceSeriesNumber   := alltrim(cSerNF)
oWS:oWSInput:csoldByUnitCode := "2003"
oWS:oWSInput:caccountID := alltrim(GetNewPar("MV_MIL0005",""))
lProcessado:= .f.
MsgRun("Atualizando Pré-Nota","Processando",{|| lProcessado := oWS:getAdvanceShipNotice() })
If !lProcessado
	oWS:ExibeErro()
	Return                                                             
EndIf              

If oWS:oWSgetAdvanceShipNoticeReturn:creturnCode == "0"
	MsgInfo("Error: " +oWS:oWSgetAdvanceShipNoticeReturn:cresponseMessage )
Else         
	nQtdItem := oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem
	For i := 1 to Len(nQtdItem)
		cQuery := "SELECT R_E_C_N_O_ NUMREC , SC7.C7_NUM , SC7.C7_ITEM , SC7.C7_PRODUTO "
		cQuery += "FROM "
		cQuery += RetSqlName( "SC7" ) + " SC7 " 
		cQuery += "WHERE " 
		cQuery += "SC7.C7_FILIAL='"+ xFilial("SC7")+ "' AND SC7.C7_PEDFAB = '"+oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem[i]:corderID+"' AND SC7.C7_PRODUTO = '"+oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem[i]:cpartNumber+"' AND SC7.C7_ITEPED = '"+substr(oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem[i]:cMoveOrderID,11,4)+"' AND "
		cQuery += "SC7.D_E_L_E_T_=' '"                                             
		
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSC7, .T., .T. )
		
		if !( cAliasSC7 )->( Eof() )  

			DBSelectArea("SC7")
			nQuantRem := nQuant
			DBGoTo(( cAliasSC7 )->(NUMREC))
			nFalta := SC7->C7_QUANT - SC7->C7_QUJE
			if nQuantRem > 0
				if nFalta >= nQuantRem
					reclock("SC7",.f.)
					SC7->C7_QUJE := SC7->C7_QUJE + nQuantRem
					msunlock()
					nQuantRem = 0
				else
					reclock("SC7",.f.)
					SC7->C7_QUJE := SC7->C7_QUANT
					msunlock()
					nQuantRem := nQuantRem - nFalta
				endif
			endif
			( cAliasSC7 )->(DBCloseArea())
		Endif
	Next
Endif

Return(.t.)			
*/				

#INCLUDE "PROTHEUS.CH"	
	
// ----------------------------------------------------------------------------
// Funções relacionadas a integração entre Protheus x GFE				
// ----------------------------------------------------------------------------

 
//-----------------------------------------------------
/* GFECHVNFE
Atualiza a Chave NF-e no Documento de Carga

@param
	cFil		: F2_FILIAL
	cSerie		: F2_SERIE
	cNumDoc		: F2_DOC
	cF2Tipo		: F2_TIPO
	cCGC		: A2_CGC
	cCod		: A2_COD
	cCodLoja	: A2_LOJA
	cChaveNFE	: F2_CHVNFE
	
@author Israel A. Possoli
@version P11
@since 21/05/2014
*/
//------------------------------------------------------
Function GFECHVNFE(cFil, cSerie, cNumDoc, cF2Tipo, cCGC, cCod, cCodLoja, cChaveNFE, cAutSef)
	Local aRet[2]
	Local aChaveGW1[7]
	Local cGW1_AUTSEF := "0"
	Default cChaveNFE := ""
	Default cAutSef := "T"
	
	aRet[1] := .T.
	aRet[2] := ""
	
	If Empty(cChaveNFE)
		aRet[1] := .F.
		aRet[2] := "Chave NF-e não informada"
		
		Return (aRet)
	EndIf
	
	// Verifica se existe algum Documento de Carga com a chave NF-e informada
	dbSelectArea("GW1")
	dbSetOrder(12)
	If dbSeek(cChaveNFE)
		aRet[1] := .F.
		aRet[2] := "Já existe um documento de carga com a chave NF-e: " + cChaveNFE + ". Filial: " + GW1->GW1_FILIAL + ", Serie: " + GW1->GW1_SERDC + ", Nr: " + GW1->GW1_NRDC
	Else
		aChaveGW1 := GFESF2TGW1(cFil, cSerie, cNumDoc, cF2Tipo, cCGC, cCod, cCodLoja)
	
		If aChaveGW1[6]
			// Define a situação da autornização no Sefaz
			Do Case
				Case cAutSef== "T" //transmitida
					cGW1_AUTSEF := "0" //Nao informado
				
				Case cAutSef == "S" //NF Autorizada
					cGW1_AUTSEF := "1" //Autorizado
				
				Case cAutSef == "D" //NF Uso Denegado
					cGW1_AUTSEF := "2" //Nao-autorizado
				
				Case cAutSef == "N" //NF Não-autorizada
					cGW1_AUTSEF := "2" //Nao-autorizado
					
				otherwise
					cGW1_AUTSEF := "0" //Nao informado
			EndCase
					
			dbSelectArea("GW1")
			dbSetOrder(1)
			dbSeek(aChaveGW1[1] + aChaveGW1[2] + aChaveGW1[3] + aChaveGW1[4] + aChaveGW1[5])
			aRet[1] := .T.
			aRet[2] := "Documento de carga: Filial: " + GW1->GW1_FILIAL + ", Série: " + GW1->GW1_SERDC + ", Nr: " + GW1->GW1_NRDC
			
			RecLock("GW1", .F.)
				GW1->GW1_AUTSEF := cGW1_AUTSEF
				GW1->GW1_DANFE  := cChaveNFE
			MsUnlock()
		Else
			aRet[1] := .F.
			aRet[2] := aChaveGW1[7]
		EndIf
	EndIf
Return (aRet)


//-----------------------------------------------------
/* GFESF2TGW1
Retorna a chave do Documento de Carga (GW1) com base em um Documento de Saída (SF2)

@param
	cFil		: F2_FILIAL
	cSerie		: F2_SERIE
	cNumDoc		: F2_DOC
	cF2Tipo		: F2_TIPO
	cCGC		: A2_CGC
	cCod		: A2_COD
	cCodLoja	: A2_LOJA
	
@return
	aRet[1]		: Filial (GW1_FILIAL)
	aRet[2]		: Tipo Documento de Carga (GW1_CDTPDC)
	aRet[3]		: Emissor (GW1_EMISDC)
	aRet[4]		: Série	(GW1_SERDC)
	aRet[5]		: Número (GW1_NRDC)
	aRet[6]		: Sucesso .T./.F.
	aRet[7]		: Mensagem de Erro
	
@author Israel A. Possoli
@version P11
@since 21/05/2014
*/
//------------------------------------------------------
Function GFESF2TGW1(cFil, cSerie, cNumDoc, cF2Tipo, cCGC, cCod, cCodLoja)
	Local aRet[7]
	Local lNumProp  := SuperGetMv("MV_EMITMP",.F.,"0") == "1" .And. SuperGetMv("MV_INTGFE2",.F.,"2") == "1"
	Local cCDTPDC   := ""
	Local cEmisDC   := ""
	Local aDocCarga := {}

	aRet[1] := ""
	aRet[2] := ""
	aRet[3] := ""
	aRet[4] := ""
	aRet[5] := ""
	aRet[6] := .F.
	aRet[7] := ""
	
	// Define o Tipo de Documento de Carga (GW1_CDTPDC)
	cCDTPDC := Posicione("SX5", 1, xFilial("SX5") + "MQ" + AllTrim(cF2Tipo) + "S", "X5_DESCRI")
	If Empty(cCDTPDC)
		cCDTPDC := Posicione("SX5", 1, xFilial("SX5") + "MQ" + AllTrim(cF2Tipo), "X5_DESCRI")
	EndIf
	
	// Define o Emissor do Documento de Carga (GW1_EMISDC)
	If lNumProp
		cEmisDc := OMSM011COD(,,,.T.,cFil)
	Else
		dbSelectArea("GU3")
		dbSetOrder(11) // GU3_FILIAL + GU3_IDFED
		If dbSeek(xFilial("GU3") + cCGC)
			cEmisDc := GU3->GU3_CDEMIT
		EndIf
	EndIf
	
	// Acerta o tamanho dos campos
	cFil	:= PadR(cFil, TamSx3("GW1_FILIAL")[1])
	cSerie	:= PadR(cSerie, TamSx3("GW1_SERDC")[1])
	cNumDoc	:= PadR(cNumDoc, TamSx3("GW1_NRDC")[1])
	cEmisDC	:= PadR(cEmisDC, TamSx3("GW1_EMISDC")[1])
	cCDTPDC := SubStr(cCDTPDC, 1, TamSx3("GW1_CDTPDC")[1])
	
	// Ponto de entrada MOBLY
	If  ExistBlock("GFEXIN01")
		aDocCarga 	:= ExecBlock("GFEXIN01",.F.,.F.,{cFil, cSerie, cNumDoc, cEmisDC, cCDTPDC })
		cFil	 := aDocCarga[1] 
		cSerie  := aDocCarga[2]
		cNumDoc := aDocCarga[3]
		cEmisDC := aDocCarga[4]
		cCDTPDC := aDocCarga[5]
	EndIf
	
	// Busca o Documento de Carga pelo índice 1 (Chave completa)
	dbSelectArea("GW1")
	dbSetOrder(1) // GW1_FILIAL + GW1_CDTPDC + GW1_EMISDC + GW1_SERDC + GW1_NRDC
	If dbSeek(cFil + cCDTPDC + cEmisDC + cSerie + cNumDoc)
		aRet[1] := GW1->GW1_FILIAL
		aRet[2] := GW1->GW1_CDTPDC
		aRet[3] := GW1->GW1_EMISDC
		aRet[4] := GW1->GW1_SERDC
		aRet[5] := GW1->GW1_NRDC
		aRet[6] := .T.
		aRet[7] := "Documento de Carga: Filial: " + GW1->GW1_FILIAL + ", Série: " + GW1->GW1_SERDC + ", Nr: " + GW1->GW1_NRDC
	Else
		// Busca o Documento de carga pelo índice 11 (Chave parcial) 
		dbSelectArea("GW1")
		dbSetOrder(11)	// GW1_FILIAL + GW1_SERDC + GW1_NRDC
		If dbSeek(cFil + cSerie + cNumDoc)
			aRet[1] := GW1->GW1_FILIAL
			aRet[2] := GW1->GW1_CDTPDC
			aRet[3] := GW1->GW1_EMISDC
			aRet[4] := GW1->GW1_SERDC
			aRet[5] := GW1->GW1_NRDC
			aRet[6] := .T.
			aRet[7] := "Documento de Carga: Filial: " + GW1->GW1_FILIAL + ", Série: " + GW1->GW1_SERDC + ", Nr: " + GW1->GW1_NRDC
		Else
			aRet[6] := .F.
			aRet[7] := "Documento de Carga não encontrado"
		EndIf
	EndIf

Return (aRet)

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} -()
Função utilizada em Integração.
Generico

@parametros
cSituacao: Situação a ser atribuida
1=Nao Enviado
2=Pendente
3=Rejeitado
4=Atualizado
5=Pendente Desatualizacao
6=Nao se Aplica
dData: Data a ser atribuida
tpAcaoInt: Tipo de integração, influencia em quais campos a situação e data serão atribuidos. 
1 = Fiscal, 
2 = Despesas, 
3 = Ambos

@sample

@author Ana Claudia da Silva
@since 02/09/2015
@version 1.0
/*///------------------------------------------------------------------------------------------------
Function GFEAIntGW3(cSituacao, dData, tpAcaoInt,cFatu)
	Local aRet      := {.T., {}}
	Local aRetAux   := {.T.,""}
	Local cProg     := "1"
	Local cSiGFE    := SuperGetMv("MV_SIGFE", .F., "2")
	Local lRet	     := .T.
	Local cERPGFE   := SuperGetMv("MV_ERPGFE", .F., "2")

	// 1=Nao Enviado;2=Pendente;3=Rejeitado;4=Atualizado;5=Pendente Desatualizacao;6=Nao se Aplica

	If cSituacao == "5" //Desatualização do Documento de Frete

		//Desatualização do Documento de Frete no Protheus. Nova integração.
		//Uso do RecLock pelo confronto do retorno de erro do MsExecAuto com o model
		aRetAux := GFEXIDcEnt(tpAcaoInt,"5")

		If aRetAux[1]
			RecLock("GW3", .F.)
			If tpAcaoInt == "1" // Fiscal
				GW3->GW3_SITFIS := "1" //1=Nao Enviado
				GW3->GW3_MOTFIS := ""
				GW3->GW3_DTFIS := SToD("        ")
			ElseIf tpAcaoInt == "2" .And. !(GW3->GW3_TPDF == "3" .And. GW3->GW3_VLDF == 0) // Recebimento
				GW3->GW3_SITREC := "1"
				GW3->GW3_MOTREC := ""
				GW3->GW3_DTREC := SToD("        ")
			EndIf
			GW3->( MsUnlock() )
			Return {.T., {}}
		Else
			RecLock("GW3", .F.)
			If tpAcaoInt == "1" // Fiscal
				GW3->GW3_SITFIS := "4" // 4=Atualizado
				GW3->GW3_MOTFIS := aRetAux[2]
			ElseIf tpAcaoInt == "2" // Recebimento
				GW3->GW3_SITREC := "4"
				GW3->GW3_MOTREC := aRetAux[2]
			EndIf
			GW3->( MsUnlock() )
			Return {.F., {,,,,,aRetAux[2]}}
		EndIf
	EndIf


		

	If IsInCallStack("GFEA115AIN")
		cProg = "2"
	EndIf

	If cSituacao == "2"
		// Fiscal
		If tpAcaoInt $ "1;3" .And. GW3->GW3_SITFIS != '6'
		
			aRetAux := GFEXIDcEnt("1","2")
			RecLock("GW3", .F.)
			If !aRetAux[1] //Retorno Falso					
				GW3->GW3_SITFIS := "3" //Situação Rejeitado
				GW3->GW3_MOTFIS := aRetAux[2]				
			Else //Retorno Verdadeiro
				GW3->GW3_SITFIS := "4" //Situação Atualizado
				GW3->GW3_MOTFIS := " "
			EndIf
			GW3->GW3_DTFIS := dData
			GW3->( MsUnlock() )
			
		EndIf

		// Recebimento
		If tpAcaoInt $ "2;3" .And. GW3->GW3_SITREC != '6'

			aRetAux := GFEXIDcEnt("2","2")
			RecLock("GW3", .F.)
			If !aRet[1] //Retorno Falso
				GW3->GW3_SITREC := "3" //Situação Rejeitado
				GW3->GW3_MOTREC := AllTrim(aRetAux[2])
			Else //Retorno Verdadeiro
				GW3->GW3_SITREC := "4" //Situação Atualizado
				GW3->GW3_MOTREC := " "
			EndIf
			GW3->GW3_DTREC := dData
			GW3->( MsUnlock() )
			
		EndIf	
		
	EndIf
		
	If !IsInCallStack("GFEA065")
		//Quando a integração não ocorreu, é necessário retornar falso e a mensagem de erro
		If tpAcaoInt == "3"
			If GW3->GW3_SITFIS == "3" //Situação Rejeitado
				aRet := {.F., {,,,,,GW3->GW3_MOTFIS,,,}}
			EndIf
		EndIf
		If tpAcaoInt $ "2;3;5"
			If GW3->GW3_SITREC == "3" //Situação Rejeitado
				aRet := {.F., {,,,,,GW3->GW3_MOTREC,,,}}
			EndIf
		EndIf
	EndIf
		
	Return aRet

//-----------------------------------------------------
/*/ Integração de Documentos de Frete como Documento de Entrada

@author Ana Claudia da Silva
@since 02/09/2015
@version 1.0
*/
//------------------------------------------------------

Function GFEXIDcEnt(nInt,cSituacao)

	Local cMsg := ""
	Local lIntGFE := SuperGetMv("MV_INTGFE",.F.,.F.)
	Local cIntGFE2 := SuperGetMv("MV_INTGFE2",.F.,"2")
	Local cERPGFE := GetMv("MV_ERPGFE")
	Local aRet := {}

	If lIntGFE .And. cIntGFE2 $ "1S" .And. cERPGFE == "2"

		Do Case

			Case cSituacao == "2"
				If !AtuDocInt(nInt,@cMsg) //Atualização Doc. Frete Fiscal/Recebimento
					aRet := {.F.,cMsg}
				Else
					aRet := {.T.,""}
				EndIf

			Case cSituacao == "5"
				If !DesAtDcInt(nInt,@cMsg) //Desatualização Doc. Frete Fiscal/Recebimento
					aRet := {.F.,cMsg}
				Else
					aRet := {.T.,""}
				EndIf

			Otherwise

				Return aRet

		EndCase

	Else

		aRet := {.F.,"Verifique os parâmetros de integração do GFE (MV_INTGFE, MV_INTGFE2 e MV_ERPGFE)."}

	EndIf

Return aRet
//-----------------------------------------------------
/*/	Atualização do documento de frete no Protheus

@param nInt = "1"(Integração de Documentos de Frete como Documento de Entrada)
= "2"(Integração de Documentos de Frete como Nota de Conhecimento)

cMsg
@author Ana Claudia da Silva
@since 02/09/2015
@version 1.0
*/
//------------------------------------------------------

Function AtuDocInt(nInt,cMsg,nOpc)

	Local aDocFrete := {}
	Local aItensDoc := {}
	Local aNotasFis := {}
	Local lErro := .F.
	Local aForLoj := GFEA055GFL(GW3->GW3_EMISDF)
	Local aCliLoj := GFEA055GFL(GW3->GW3_CDDEST)	
	Local cF1_DOC := GW3->GW3_NRDF
	Local cOper := ""
	Local cTes := ""
	Local aErro := {}
	Local nX := 0
	Local cCpdGFE	:= ""
	Local cSigfe	:= SuperGetMv("MV_SIGFE",,"2")
	Local cNtfGfe   := SuperGetMv("MV_NTFGFE",,"")
	Local cFilAtu
	Local aCustFis 	:= {}
	Local aCustRec 	:= {}
	Local cTpCte 	:= ""
	Local cOpcInteg := ""
	Local aCidades	    := {}
	Local aCidadesUF    := {}
	Local lCpoTES 	:= GFEA065INP()
	Default cMsg 	:= ""

	Private lMsHelpAuto := .T.
	Private lAutoErrNoFile := .T.
	Private lMsErroAuto := .F.
	Private aHeader := {}
	Private cOperPE := ""
	Private ctpNfMat	   := ""

	If Empty(aForLoj[1])
		cMsg := "Fornecedor não cadastrado no Protheus."
		lErro := .T.
	EndIf

	cOpcInteg := nInt //GW3->GW3_ACINT

	If !lErro
		If Empty(aForLoj[2])
			aForLoj[2] := "01"
		EndIf

		cF1_DOC := SubStr(cF1_DOC,1,TamSx3("F1_DOC")[1])

		/* Array com dados da Cidade e UF da Origem e Destino dos TRECHOS - Ato Cotepe 48
		   aCidadesUF[1][1] - Cidade Origem do Transporte
		   aCidadesUF[1][2] - UF Origem do Transporte
		   aCidadesUF[1][3] - Cidade Destino do Transporte
		   aCidadesUF[1][4] - UF Destino do Transporte   */
		   
		aCidades   := (GFEWSCITY( GW3->GW3_FILIAL, GW3->GW3_EMISDF, GW3->GW3_CDESP, GW3->GW3_SERDF, GW3->GW3_NRDF, DTOS(GW3->GW3_DTEMIS), GW3->GW3_TPDF))   
		aAdd(aCidadesUF,{Substr(aCidades[1][1], 3,7), Posicione("GU7", 1, xFilial("GU7") + aCidades[1][1], "GU7_CDUF"), Substr(aCidades[1][2], 3,7), Posicione("GU7", 1, xFilial("GU7") + aCidades[1][2], "GU7_CDUF") })
		//		BEGIN TRANSACTION
		If nInt == "2" .And. (Empty(cOpcInteg) .Or. cOpcInteg $ "2") //Recebimento/Pré-CT
		
			//Notas Fiscais do Conhecimento de Frete
			GetNotasFis(@aNotasFis,,aForLoj,cF1_DOC)

			//Parametros para geração do Conhecimento no MATA116
			ParamMt116 ( 2,@aDocFrete,aForLoj,cF1_DOC,aCidadesUF )
			
			If (cOpcInteg $ "2") .And. !Empty(GW3->GW3_CTE) 
                If GW3->GW3_TPCTE == "0" 
                    cTpCte = "N" 
                ElseIF GW3->GW3_TPCTE == "1" 
                    cTpCte = "C" 
                ElseIF GW3->GW3_TPCTE == "2" 
                    cTpCte = "A" 
                ElseIF GW3->GW3_TPCTE == "3" 
                    cTpCte = "S" 
                EndIf 
                
                aAdd(aDocFrete,{"F1_TPCTE" ,cTpCte ,nil}) //Tipo CTE 
      EndIf

			//Notas Fiscais do Conhecimento de Frete
			GetNotasFis(@aNotasFis,,aForLoj,cF1_DOC)

			//Geração do Conhecimento no MATA116
			If !Empty(aNotasFis)


				If  ExistBlock("GFEA0654")
					aCustRec := ExecBlock("GFEA0654",.F.,.F., {aDocFrete, aNotasFis, cOperPE})
					aDocFrete := aCustRec[1][1]
					aNotasFis := aCustRec[1][2]
				EndIf
				If cOpcInteg != "4"
					MSExecAuto( { |x,y| MATA116(x,y) }, aDocFrete, aNotasFis )
				Else
					MSExecAuto( { |x,y| MATA116(x,y,,.T.) }, aDocFrete, aNotasFis )
				EndIf
			Else
				lErro := .T.
				cMsg := "Notas Fiscais não selecionadas."
			EndIf
		Else
			//Cabeçalho do Documento de Entrada
			Aadd(aDocFrete, {"F1_DOC"     , cF1_DOC                     , Nil } )
			Aadd(aDocFrete, {"F1_SERIE"   , GW3->GW3_SERDF              , Nil } )
			Aadd(aDocFrete, {"F1_FORNECE" , aForLoj[1]                  , Nil } )
			Aadd(aDocFrete, {"F1_LOJA"    , aForLoj[2]                  , Nil } )
			Aadd(aDocFrete, {"F1_EMISSAO" , GW3->GW3_DTEMIS             , Nil } )

			//Ponto de entrada da CROWN EMBALAGENS
			If  ExistBlock("GFEA0653")
				cCpdGFE :=  ExecBlock("GFEA0653",.F.,.F.,{3}) // Ponto de entrada para alterar a cond. de pagamento
			EndIf

			If Empty(cCpdGFE)
				If lCpoTES
					cCpdGFE := GW3->GW3_CPDGFE
				else
					cCpdGFE := SuperGetMv("MV_CPDGFE",,"1")
				Endif
			EndIf
			//Fim do Ponto de entrada da CROWN EMBALAGENS

			Aadd(aDocFrete, {"F1_COND"    , cCpdGFE                     , Nil } )
			
			Aadd(aDocFrete, {"F1_RECBMTO" , GW3->GW3_DTFIS              , Nil } )
			Aadd(aDocFrete, {"F1_CHVNFE"  , GW3->GW3_CTE                , Nil } )

			if cOpcInteg == "4" // Pré Ct-e
				Aadd(aDocFrete, {"F1_TIPO"    , "C"                     , Nil } )
			Else // Fiscal ou Pré Nota
				Aadd(aDocFrete, {"F1_TIPO"    , "N"                           , Nil } )
			Endif
			Aadd(aDocFrete, {"F1_FORMUL"  , "N"                         , Nil } )
			Aadd(aDocFrete, {"F1_ESPECIE" , GW3->GW3_CDESP              , Nil } )
			Aadd(aDocFrete, {"F1_ORIGEM"  , "GFEA065"                   , Nil } )    
			Aadd(aDocFrete, {"F1_VALPEDG" , GW3->GW3_PEDAG              , Nil } )
			    
			If !(cOpcInteg $ "3") .And. !Empty(GW3->GW3_CTE) 
				If GW3->GW3_TPCTE == "0"
					cTpCte = "N"
				ElseIF GW3->GW3_TPCTE == "1"
					cTpCte = "C"
				ElseIF GW3->GW3_TPCTE == "2"
					cTpCte = "A"
				ElseIF GW3->GW3_TPCTE == "3"
					cTpCte = "S"
				EndIf
				aAdd(aDocFrete,{"F1_TPCTE" ,cTpCte ,nil}) //Tipo CTE
			EndIf
		  	AAdd(aDocFrete, {"F1_TPFRETE" , "C"							 , Nil } ) //Tipo Frete integração realizada pelo MATA103/MATA140, enviar a informação como CIF

			AAdd(aDocFrete, {"F1_CLIDEST" , PADR(aCliLoj[1], TamSX3("F1_CLIDEST") [1])				 , Nil } )
			AAdd(aDocFrete, {"F1_LOJDEST" , PADR(aCliLoj[2], TamSX3("F1_LOJDEST") [1])				 , Nil } )

			/* Origem x Destino do transporte - Ato Cotepe 48 */
			Aadd(aDocFrete, {"F1_EST"     , aCidadesUF[1][2]    , Nil } )
			Aadd(aDocFrete, {"F1_ESTDES"  , aCidadesUF[1][4]    , Nil } )				
			Aadd(aDocFrete, {"F1_MUORITR" , aCidadesUF[1][1]    , Nil } )
			Aadd(aDocFrete, {"F1_UFORITR" , aCidadesUF[1][2]    , Nil } )
			Aadd(aDocFrete, {"F1_MUDESTR" , aCidadesUF[1][3]    , Nil } )
			Aadd(aDocFrete, {"F1_UFDESTR" , aCidadesUF[1][4]    , Nil } )
			Aadd(aDocFrete, {"E2_NATUREZ" , cNtfGfe    , Nil } )
			//Itens do Documento de Entrada
			GetItensDoc(@aItensDoc,aForLoj,cF1_DOC,3, cOpcInteg)

			//Utilizado para que não seja atribuida a filial do usuário logado
			// dentro do módulo de compras
			cFilAtu := cFilAnt
			cFilAnt := GW3->GW3_FILIAL


			If  ExistBlock("GFEA0655")
				aCustFis := ExecBlock("GFEA0655",.F.,.F.,{aDocFrete, aItensDoc, cOperPE})
				aDocFrete := aCustFis[1][1]
				aItensDoc := aCustFis[1][2]
			EndIf

			If cOpcInteg $ "3"
				//Se for Pré Nota executar o MATA140
				MSExecAuto( { |x,y,z| MATA140(x,y,z) }, aDocFrete,aItensDoc,3 )
			Else
				//Inclusão do Documento de Entrada no MATA103
				MSExecAuto( { |x,y,z| MATA103(x,y,z) }, aDocFrete,aItensDoc,3 )
			EndIf
			cFilAnt := cFilAtu

		EndIf

		If lMsErroAuto
			aErro := GetAutoGrLog()
			cMsg := ""

			For nX := 1 To Len(aErro)
				cMsg += aErro[nX] + CRLF
			Next nX

			lErro := .T.
			//				DisarmTransaction()
		EndIf
		//		END TRANSACTION
	EndIf

	If nInt == "1"
		cTipInt := "Fiscal"
	Else
		cTipInt := "Recebimento"
	EndIf

	If IsInCallStack("GFEA065")
		If lErro
			MsgInfo("Documento de Frete não enviada para atualização. Verificar motivo no campo 'Mot Rej "+SubStr(cTipInt,1,3)+"'.")
		Else
			MsgInfo("Documento de Frete atualizado no "+cTipInt+".")
		EndIf
	EndIf

Return !lErro

//-----------------------------------------------------
/*/	Desatualização do documento de frete no Protheus

@param nInt = "1"(Integração de Documentos de Frete como Documento de Entrada)
= "2"(Integração de Documentos de Frete como Nota de Conhecimento)

cMsg
@author Ana Claudia da Silva
@since 02/09/2015
@version 1.0
*/
//------------------------------------------------------

Function DesAtDcInt(nInt,cMsg)

	Local aDocFrete := {}
	Local aItensDoc := {}
	Local aNotasFis := {}
	Local lErro     := .F.
	Local lErroDc   := .F.
	Local aForLoj   := GFEA055GFL(GW3->GW3_EMISDF)
	Local cF1_DOC   := SubStr(GW3->GW3_NRDF,1,TamSx3("F1_DOC")[1])
	Local cTipInt   := ""
	Local aErro := {}
	Local nX := 0
	Local cCpdGFE := ""
	Local cOpcInteg := ""
	Local lCpoTES := GFEA065INP()
	Local aAreaSF1
	Local cTipo := ""
    Local aCidadesUF    := {}
	Default cMsg    := ""

	Private lMsHelpAuto := .T.
	Private lAutoErrNoFile := .T.
	Private lMsErroAuto    := .F.
	Private aHeader        := {}
	Private ctpNfMat	   := ""

	If Empty(aForLoj[1])
		cMsg := "Fornecedor não cadastrado no Protheus."
		lErro := .T.
	EndIf

	If !lErro

		If Empty(aForLoj[2])
			aForLoj[2] := "01"
		EndIf

		aAreaSF1 := SF1->(GetArea())
		dbSelectArea("SF1")
		SF1->(dbSetOrder(1))//F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
		If SF1->(dbSeek(xFilial("SF1") + cF1_DOC + PadR(GW3->GW3_SERDF, TamSX3("F1_SERIE")[1]) + aForLoj[1] + aForLoj[2]))
			If (nInt > '0') .And. !Empty(nInt)
				cOpcInteg := cValToChar(nInt)
				If cOpcInteg $ '3'
					If !Empty(SF1->F1_STATUS)
						cOpcInteg := '1' //Documento já classificado, enviar pelo MATA103
						cTipo := SF1->F1_TIPO
					EndIf
				EndIf
			EndIf
		Else
			//Documento não localizado para exclusão
			lErro := .T.
			lErroDc := .T.
			cMsg := "O documento de Frete não foi localizado no ERP para desatualização."
		EndIf
		RestArea(aAreaSF1)
		aSize(aAreaSF1,0)
	EndIf

	If !lErro
		/* Array com dados da Cidade e UF da Origem e Destino dos TRECHOS - Ato Cotepe 48
		   aCidadesUF[1][1] - Cidade Origem do Transporte
		   aCidadesUF[1][2] - UF Origem do Transporte
		   aCidadesUF[1][3] - Cidade Destino do Transporte
		   aCidadesUF[1][4] - UF Destino do Transporte   */		   
		aCidades   := (GFEWSCITY( GW3->GW3_FILIAL, GW3->GW3_EMISDF, GW3->GW3_CDESP, GW3->GW3_SERDF, GW3->GW3_NRDF, DTOS(GW3->GW3_DTEMIS), GW3->GW3_TPDF))   
		aAdd(aCidadesUF,{Substr(aCidades[1][1], 3,7), Posicione("GU7", 1, xFilial("GU7") + aCidades[1][1], "GU7_CDUF"), Substr(aCidades[1][2], 3,7), Posicione("GU7", 1, xFilial("GU7") + aCidades[1][2], "GU7_CDUF") })
		If nInt == "2" .And. (Empty(cOpcInteg) .Or. cOpcInteg $ "2;4") //Recebimento/Pré-ct
		
			//Notas Fiscais do Conhecimento de Frete
			GetNotasFis(@aNotasFis,,aForLoj,cF1_DOC)
		
			//Parametros para exclusão do Conhecimento no MATA116
			ParamMt116 ( 1,@aDocFrete,aForLoj,cF1_DOC,aCidadesUF )
			
			//Exclusão do Conhecimento no MATA116
			If !Empty(aNotasFis)
				If cOpcInteg != "4"
					MSExecAuto( { |x,y| MATA116(x,y) }, aDocFrete,aNotasFis )
				Else
					MSExecAuto( { |x,y| MATA116(x,y,,.T.) }, aDocFrete,aNotasFis )
				EndIf
			Else
				lErro := .T.
				cMsg := "Notas Fiscais não selecionadas."
			EndIf
		Else //Fiscal
			//Cabeçalho do Documento de Entrada
			Aadd(aDocFrete, {"F1_DOC"     , cF1_DOC                  , Nil } )
			Aadd(aDocFrete, {"F1_SERIE"  , PadR(GW3->GW3_SERDF, TamSX3("F1_SERIE")[1]), Nil } )
			Aadd(aDocFrete, {"F1_FORNECE" , aForLoj[1]               , Nil } )
			Aadd(aDocFrete, {"F1_LOJA"    , aForLoj[2]               , Nil } )
			Aadd(aDocFrete, {"F1_EMISSAO" , GW3->GW3_DTEMIS          , Nil } )
			//Ponto de entrada CROWN EMBALAGENS
			If  ExistBlock("GFEA0653")
				cCpdGFE :=  ExecBlock("GFEA0653",.F.,.F.,{5}) // Ponto de entrada para alterar a cond. de pagamento
			EndIf
			If Empty(cCpdGFE)
				If lCpoTES
					cCpdGFE := GW3->GW3_CPDGFE
				else
					cCpdGFE := SuperGetMv("MV_CPDGFE",,"1")
				Endif
			EndIf
			//Fim do Ponto de entrada da CROWN EMBALAGENS
			Aadd(aDocFrete, {"F1_COND"    , cCpdGFE                  , Nil } )
			Aadd(aDocFrete, {"F1_EST"     , Posicione("GU7",1,XFILIAL("GU7")+Posicione("GU3",1,xFilial("GU3")+GW3->GW3_EMISDF,"GU3_NRCID") ,"GU7_CDUF") } )
			Aadd(aDocFrete, {"F1_RECBMTO" , GW3->GW3_DTFIS           , Nil } )
			Aadd(aDocFrete, {"F1_CHVNFE"  , GW3->GW3_CTE             , Nil } )
			If !Empty(cTipo)
				Aadd(aDocFrete, {"F1_TIPO"    , cTipo           , Nil } )
			Else
				Aadd(aDocFrete, {"F1_TIPO"    , "N"                      , Nil } )
			EndIf
			Aadd(aDocFrete, {"F1_FORMUL"  , "N"                      , Nil } )
			Aadd(aDocFrete, {"F1_ESPECIE" , GW3->GW3_CDESP           , Nil } )
			Aadd(aDocFrete, {"F1_ORIGEM"  , "GFEA065"                , Nil } )
		  AAdd(aDocFrete, {"F1_TPFRETE" , "C"						 , Nil } ) //Tipo Frete integração realizada pelo MATA103/MATA140, enviar a informação como CIF
			
			//Itens do Documento de Entrada
			GetItensDoc(@aItensDoc,aForLoj,cF1_DOC,5, cOpcInteg)
			If cOpcInteg $ "3"	// Pré Nota
				//Exclusão do Documento de Entrada no MATA140
				MSExecAuto( { |x,y,z| MATA140(x,y,z) }, aDocFrete,aItensDoc,5 )
			Else // Documento Fiscal
				//Exclusão do Documento de Entrada no MATA103
				MSExecAuto( { |x,y,z| MATA103(x,y,z) }, aDocFrete,aItensDoc,5 )
			EndIf

		EndIf

		If lMsErroAuto
			aErro := GetAutoGrLog()
			cMsg := ""
			For nX := 1 To Len(aErro)
				cMsg += aErro[nX] + CRLF
			Next nX
			lErro := .T.
			//				DisarmTransaction()
		EndIf
		//		END TRANSACTION
	EndIf

	If nInt == "1"
		cTipInt := "Fiscal"
	Else
		cTipInt := "Recebimento"
	EndIf

	If IsInCallStack("GFEA065")
		If lErro
			If lErroDc
				MsgInfo(cMsg)
			Else
				MsgInfo("Documento de Frete não enviado para desatualização. Verificar motivo no campo 'Mot Rej "+SubStr(cTipInt,1,3)+"'.")
			EndIf
		Else
			MsgInfo("Documento de Frete desatualizado no "+cTipInt+".")
		EndIf
	EndIf

Return !lErro


//---------------------------------------------------
/* Retorna o Código correspondente no GFE
@author Felipe Machado de Oliveira
@version P11
@since 09/09/2013
@param cCod = Codigo ERP (cliente ou fornecedor)
		cLoja = Loja ERP (cliente ou fornecedor)
		nForCli = 1=Cliente 2=Fornecedor
		lFilial = Se .T. retorna o codigo da Filial
		cFil = Filial que deseja retornar o código (se lFilial == .T.)
/*/
//---------------------------------------------------
Function GFEXINTCOD(cCod,cLoja,nForCli,lFilial,cFilPar)
	Local aAreaGW0
	Local aAreaGU3
	Local lNumProp := GFEXIEMITM()
	Local cInSc := ""
	Local cCodGFE := ""
	Local cCgc	
	Local aRetFil
	Local nCont := 0
	
	Default cCod := ""
	Default cLoja := ""
	Default nForCli := 0
	Default lFilial := .F.
	Default cFilPar := ""	
	
	If !lFilial .And. lNumProp
		If nForCli == 1 // Cliente
			If Type("M->A1_CGC") != "U" .And. !Empty(M->A1_CGC)
			   cCgc    := M->A1_CGC
			ElseIf !Empty(SA1->A1_CGC)
				cCgc    := SA1->A1_CGC
			EndIf
		ElseIf nForCli == 2 // Fornecedor
			If Type("M->A2_CGC") != "U" .And. !Empty(M->A2_CGC)
				cCgc    := M->A2_CGC
			ElseIf !Empty(SA2->A2_CGC)
				cCgc    := SA2->A2_CGC
			EndIf
	   	EndIf
	
		/* Quando a filial é cadastrada pelo GFEA015 pela ação relacionada "Cadastrar Filial", 
		   pra não ficar um registro sem COD + LOJA no GFE, é retornado este cadastro para o primeiro 
		   Cliente ou Fornecedor cadastrado */
		If !Empty(cCgc)
			aAreaGU3 := GU3->( GetArea() )
			dbSelectArea("GU3")
			GU3->( dbSetOrder(11) )
			GU3->( dbSeek( xFilial("GU3")+PadR( cCgc,TamSx3("GU3_IDFED")[1] ) ) )
			While !GU3->( Eof() ) .And. GU3->GU3_FILIAL == xFilial("GU3");
								  .And. GU3->GU3_IDFED == PadR( cCgc,TamSx3("GU3_IDFED")[1] )
				If Empty(GU3->GU3_CDERP) .And. Empty(GU3->GU3_CDCERP) .And. GU3->GU3_ORIGEM == "2" .And.;
				   GU3->GU3_EMFIL == "1" .And. GU3->GU3_FORN == "2" .And. GU3->GU3_CLIEN == "2" .And.;
				   GU3->GU3_TRANSP == "2" .And. GU3->GU3_AUTON == "2"
					cCodGFE := GU3->GU3_CDEMIT				
					lFilial := .T.				
				EndIf
				
				GU3->( dbSkip() )
			EndDo
			RestArea( aAreaGU3 )
		EndIf
	EndIf
	
	If lFilial
		If lNumProp
			aAreaGW0 := GW0->( GetArea() )
			dbSelectArea("GW0")
			GW0->( dbSetOrder(1) )
			GW0->( DbSeek( Space( TamSx3("F2_FILIAL")[1] )+PadR( "FILIALEMIT",TamSx3("GW0_TABELA")[1] )+PadR( cFilPar,TamSx3("GW0_CHAVE")[1] ) ) )
			If !GW0->( EOF() ) ; 
				.And. GW0->GW0_FILIAL == Space( TamSx3("F2_FILIAL")[1] );
				.And. GW0->GW0_TABELA == PadR( "FILIALEMIT",TamSx3("GW0_TABELA")[1] );
				.And. GW0->GW0_CHAVE == PadR( cFilPar,TamSx3("GW0_CHAVE")[1] )
			
				cCodGFE := PadR( GW0->GW0_CHAR01,TamSx3("GW1_EMISDC")[1] )
			EndIf
			RestArea( aAreaGW0 )
			
		EndIf
		
		If Empty(cCodGFE)
			aRetFil := FWLoadSM0()
			
			for nCont:= 1 to Len(aRetFil)
				If (FwGetTamFilial == 2 .AND. Alltrim(cFilPar) == AllTrim(aRetFil[nCont][2]) .And. Alltrim(cEmpAnt) == AllTrim(aRetFil[nCont][1])) .OR. ;
				   (FwGetTamFilial > 2 .AND. Alltrim(cFilPar) == Alltrim(FwGetCodFilial))
					cCodGFE	:= aRetFil[nCont][18]
					cInSc	:= aRetFil[nCont][22] // Dentro deste campo tem a inscrição estadual, cnpj e UF.
					Exit
				EndIf
			next
			
			If lNumProp
				aAreaGU3 := GU3->( GetArea() )
				GU3->( dbSetOrder(11) )
				GU3->( dbSeek( xFilial("GU3")+PadR( cCodGFE,TamSx3("GU3_IDFED")[1] ) ) )
				While !GU3->( EOF() ) .And. GU3->GU3_FILIAL == xFilial("GU3");
										.And. GU3->GU3_IDFED == PadR( cCodGFE,TamSx3("GU3_IDFED")[1] )
										
					If AllTrim(GU3->GU3_IE) $ AllTrim(cInSc)
						cCodGFE := GU3->GU3_CDEMIT
					EndIf
					
					
					GU3->( dbSkip() )
				EndDo
				RestArea( aAreaGU3 )
			EndIf
		EndIf
	ElseIf Empty(cCodGFE)
	
		aAreaGU3 := GU3->( GetArea() )
		GU3->( dbSetOrder(12) )
		GU3->( dbSeek( xFilial("GU3") + cCod + cLoja ) )
		While !GU3->( EOF() ) .AND. ;
		       GU3->GU3_FILIAL == xFilial("GU3") .AND. ;
			   GU3->GU3_CDERP == cCod			 .AND. ;
			   GU3->GU3_CDCERP == cLoja
								  
			If nForCli == 1
				If GU3->GU3_CLIEN == "1"
					cCodGFE := GU3->GU3_CDEMIT
					Exit
				EndIf
			ElseIf nForCli == 2
				If GU3->GU3_FORN == "1"
					cCodGFE := GU3->GU3_CDEMIT
					Exit
				EndIf
			EndIf
			
			If Empty(cCodGFE)
				GU3->( dbSkip() )
			EndIF
		EndDo
		RestArea( aAreaGU3 )
	EndIf
Return cCodGFE

//---------------------------------------------------
/*/{Protheus.doc} GFEXIEMITM
Função que verifica o controle do codigo de emitente  (GU3)
@author	Katia 
@version	1.0
@since		12/07/2017
@sample    Esta função tem por objetivo verificar a 
regra utilizada para o controle da Numeração do Codigo
do Emitente entre TMS x GFE (MV_EMITMP)
/*/
//----------------------------------------------------
Function GFEXIEMITM()

Return (SuperGetMv("MV_EMITMP",.F.,"0") == "1" .And. SuperGetMv("MV_INTGFE2",.F.,"2") == "1")

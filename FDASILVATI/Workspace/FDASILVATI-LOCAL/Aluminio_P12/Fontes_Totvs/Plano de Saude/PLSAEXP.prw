#define CRLF chr(13)+chr(10)

#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include 'PLSAREXP.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSAEXP
Exportação de RPS

@author David

@since 17/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function PLSAEXP()
Local lRet  := .T.
Local nOpca := 0
Local oDlg

AjustaSX3()
DEFINE MSDIALOG oDlg FROM 102,98  TO 300,680 TITLE STR0001 PIXEL  //"Geração de Arquivo RPS - XML"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se execucao do compatibilizador da rotina                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BAU->(FieldPos("BAU_ANSOPI")) == 0 .Or. B83->(FieldPos("B83_ANSOPI")) == 0 
	MsgInfo(STR0035) //"Para utilizar esta rotina, é necessário a aplicação do compatibilizador UPDPLSZH."
	Return
EndIf

If B84->(FieldPos("B84_LOCAL")) == 0 .Or. B84->(FieldPos("B84_CODLOC")) == 0 
	MsgInfo(STR0036) //"Esta rotina sofreu alterações a vinculação RPS agora é feita pelo complemento da RDA, é necessário a aplicação do compatibilizador UPDPLSZS."
	Return
EndIf


	CriaSX1()
	Pergunte("PLSARPS",.F.)

	@ 18, 6 TO 66, 287 LABEL "" OF oDlg  PIXEL
	@ 29, 15 SAY OemToAnsi(STR0002) SIZE 270, 8 OF oDlg PIXEL
	@ 38, 15 SAY OemToAnsi(STR0003) SIZE 270, 8 OF oDlg PIXEL
	
	DEFINE SBUTTON oBtnParam FROM 80, 183 TYPE 5 ACTION Pergunte("PLSARPS",.T.) ENABLE OF oDlg
	oBtnParam:nWidth := 80
	DEFINE SBUTTON FROM 80, 223 TYPE 1 ACTION (oDlg:End(),nOpca:=1) ENABLE OF oDlg
	DEFINE SBUTTON FROM 80, 253 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
	
ACTIVATE MSDIALOG oDlg CENTERED 

If nOpca == 1

	If Empty(MV_PAR04)
		MSGALERT( "Diretório não informado!" , STR0017)//"Diretório não informado!" - "Exportação RPS"
		lRet := .F.
	Else
		If !ExistDir(MV_PAR04)
			MSGALERT( "Diretório não encontrado!" , STR0017)//"Diretório não encontrado!" - "Exportação RPS"
			lRet := .F.
		EndIf
	EndIf

	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz Processamento.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Processa({|lEnd| ExportRPSProcess(@lEnd)},STR0004,STR0005,.F.)//"Exportação RPS" - "Processando"
	EndIf	
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ExportRPSProcess
Exportação de RPS

@author David

@since 17/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function ExportRPSProcess()
		
BA0->(DbSelectArea("BA0"))
BA0->(DbSetOrder(1))
BAU->(DbSelectArea('BAU'))
BAU->(DbSetOrder(1))
B83->(DbSelectArea("B83"))
B83->(DbSetOrder(1))
B84->(DbSelectArea("B84"))
B84->(DbSetOrder(2))
	
If MV_PAR05 == 1//Inclusão
	ExpXmlInclu()
ElseIf MV_PAR05 == 2//Alteração
	ExpXmlAlte()
ElseIf MV_PAR05 == 3//Exclusão
	ExpXmlExclu()
Else//Vinculação
	ExpXmlVinc()
EndIF

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ExpXmlInclu
Gera o XML de Inclusão

@author David

@since 17/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ExpXmlInclu()
Local cDestino  := Alltrim(MV_PAR04)
Local cXML      := ""
Local cArq      := ""
Local cCodigo   := ""
Local cArqLocal := ""
Local cBkpRec   := ""
Local cUrgeme   := ""  
Local cDtInse   := ""  
Local cDtInct   := ""
Local cAnsOpInd   := ""
Local cContra   := ""  
Local cRecPro   := ""
Local cNome     := ""
Local cCodMun   := ""
Local cEst      := ""
Local cCPFCGC   := ""
Local cClaEst   := ""
Local cCnes     := ""
Local cTipDis   := ""
Local nOPca     := 0
Local nHdl      := 0
Local lRet      := .T.
Local aCpoBro	:= {{ "TRB_MARCA"   ,, " "			," "},;
					{ "TRB_CODIGO"  ,, STR0006		,"@!"},;//"RDA"  
					{ "TRB_NOME"	,, STR0007		,"@!"},;//"NOME"
					{ "TRB_CLASS"	,, STR0008		,"@!"},;//"CLASSIFICAÇÃO"
					{ "TRB_CPFCGC"	,, STR0009		,"@!"},;//"CNPJ/CPF"
					{ "TRB_CNES"	,, STR0010		,"@!"},;//"CNES"
					{ "TRB_CODPRO"  ,, STR0011		,"@!"},;//"PRODUTO"
					{ "TRB_VERSAO"	,, STR0012		,"@!"},;//VERSAO
					{ "TRB_SUSEP"	,, STR0013		,"@!"},;//"REGISTRO"
					{ "TRB_DESSEG"  ,, STR0014		,"@!"}}//"NOME"					

Local aRegula	:= {}
Local aNaoreg	:= {}
Local nL := 0

lRet := GeraTMP(cArq)

If lRet 
	nOPca := CriaBrowse(aCpoBro)
EndIf
	
If nOPca == 1

	TRB->(DbGoTop())
	cCNES := Alltrim(TRB->TRB_CNES)//POSICIONE('BB8',1,xFilial('BB8')+TRB->TRB_CODIGO, "BB8_CNES")

	If TRB->(!EOF())

		cArqLocal := STR0015+GravaData(DATE(),.F.,5)+"_"+STRTRAN(TIME(), ":", "")+".RPI"//Prestadores
		nHdl := Fcreate("\Data\"+cArqLocal)
		TRB->(DbGoTop())	
		cXML += '<?xml version="1.0" encoding="UTF-8" ?>' + CRLF					
		cXML += '<operadora>' + CRLF
		
		If BA0->( DbSeek(xFilial("BA0")+ PlsIntPad() ) )
			cXml += '<registroANS>'+BA0->BA0_SUSEP+'</registroANS>' + CRLF
			cXml += '<cnpjOperadora>'+AjustaCGC(BA0->BA0_CGC)+'</cnpjOperadora>' + CRLF
		EndIf

		cXML += '<solicitacao>' + CRLF
		cXML += '<nossoNumero>'+SubStr(MV_PAR06,1,17)+'</nossoNumero>' + CRLF
		cXML += '<isencaoOnus>'+IIF(MV_PAR07==1,"S","N")+'</isencaoOnus>' + CRLF
			
		BEGIN TRANSACTION
			
			While TRB->(!EOF())
				If Alltrim(TRB->TRB_CNES) <> cCNES
					cCNES :=	Alltrim(TRB->TRB_CNES)
				EndIf
							
				if( ! empty( TRB->TRB_DATBLO ) )
					if( TRB->TRB_DATBLO <= dDataBase )
						TRB->(DbSkip())
						loop						
					endIf
				endIf
				
				//Se não tiver o CNES no local de atendimento não é enviado. 
				If Empty(TRB->TRB_CNES)
					TRB->(DbSkip())
					loop						
				EndIf
					
				BAU->(DbSeek(xFilial('BAU')+TRB->TRB_CODIGO))
				B83->(DbSeek(xFilial('B83')+TRB->TRB_CODIGO))
				
				dDtCon := BAU->BAU_DTINCT
				
				cClaEst := BAU->BAU_CLAEST
				cCPFCGC := AjustaCGC(BAU->BAU_CPFCGC)
				cEst := POSICIONE('BB8',1,xFilial('BB8')+TRB->TRB_CODIGO, "BB8_EST")
				cCodMun := SubStr(AllTrim(POSICIONE('BB8',1,xFilial('BB8')+TRB->TRB_CODIGO, "BB8_CODMUN")),1,6)
				
				cNome := Alltrim(SUBSTR(BAU->BAU_NOME,1,60))
				
				cNome := StrTran(cNome, "&", "&amp;")
				cNome := StrTran(cNome, '"', "&quot;")
				cNome := StrTran(cNome, "'", "&apos;")
				cNome := StrTran(cNome, "<", "&lt;")
				cNome := StrTran(cNome, ">", "&gt;")
				
				If BAU->BAU_RECPRO == "0"//Rec. Proprio = Nao
					cRecPro := "C" //Contratualizado
				ElseIf BAU->BAU_RECPRO == "1"//Sim 
					cRecPro := "P" //Próprio
				Else
					cRecPro := ""
				EndIf
	
				If BAU->BAU_CONTRA == "1"//Tp Contratua = Direta 
					cContra := "D"
				ElseIf BAU->BAU_CONTRA == "2"//Indireta
					cContra := "I"
				Else
					cContra := ""	
				EndIf
	
				cAnsOpInd := BAU->BAU_ANSOPI
				cDtInct := DtoC(BAU->BAU_DTINCT)
				cDtInse := DtoC(BAU->BAU_DTINSE)
						
				If BAU->BAU_URGEME == "0"//Urgente = Não
					cUrgeme := "N"
				ElseIf BAU->BAU_URGEME == "1"//Urgente = Sim
					cUrgeme := "S"
				Else
					cUrgeme := ""
				EndIf
	
				If BAU->BAU_TIPDIS == "1"//Dispon Servi = Parcial
					cTipDis := "P"
				ElseIf BAU->BAU_TIPDIS == "2"//Total
					cTipDis := "T"
				Else
					cTipDis := ""
				Endif
	
				cXML += '<inclusaoPrestador>' + CRLF
				cXML += '<classificacao>'+cClaEst+'</classificacao>' + CRLF
				cXML += '<cnpjCpf>'+cCPFCGC+'</cnpjCpf>' + CRLF
				cXML += '<cnes>'+cCnes+'</cnes>' + CRLF
				cXML += '<uf>'+cEst+'</uf>' + CRLF
				cXML += '<codigoMunicipioIBGE>'+cCodMun+'</codigoMunicipioIBGE>' + CRLF	
				cXML += '<razaoSocial>'+cNome+'</razaoSocial>' + CRLF
				cXML += '<relacaoOperadora>'+cRecPro+'</relacaoOperadora>' + CRLF
				cXML += '<tipoContratualizacao>'+cContra+'</tipoContratualizacao>' + CRLF
				
				cXML += '<registroANSOperadoraIntermediaria>'+ Iif(cRecPro = "C" .And. cContra = "I",cAnsOpInd,"")+'</registroANSOperadoraIntermediaria>' + CRLF
								
				cXML += '<dataContratualizacao>'+Iif(!Empty(dDtCon),DTOC(dDtCon),"")+'</dataContratualizacao>' + CRLF
				cXML += '<dataInicioPrestacaoServico>'+cDtInse+'</dataInicioPrestacaoServico>' + CRLF
				cXML += '<disponibilidadeServico>'+cTipDis+'</disponibilidadeServico>' + CRLF
				cXML += '<urgenciaEmergencia>'+cUrgeme+'</urgenciaEmergencia>' + CRLF
				cXML += '<vinculacao>' + CRLF	
				
				cCodigo := TRB->TRB_CODIGO	
				cBkpRec := TRB->(RECNO())
				lImpTagVaz := TRB->TRB_URGEME == 'N' //.F.//A ANS definiu que eu tenho que imprimir a tag vazia

				While TRB->(!EOF()) .AND. TRB->TRB_CODIGO == cCodigo 
				
					If !lImpTagVaz

						If TRB->TRB_APOSRG=="S"
							AADD(aRegula , {Alltrim(TRB->TRB_SUSEP)})
						Else		
							AADD(aNaoReg, {Alltrim(TRB->(TRB_CODINT+TRB_CODPRO+TRB_VERSAO))})
						EndIf
				
						If B84->(DbSeek(xFilial('B84')+cCodigo+TRB->(TRB_CODINT+TRB_CODLOC+TRB_LOCAL+TRB_CODPRO))) .And. B84->B84_ENVRPS <> "1"  
							B84->(RecLock("B84", .F. ))
							B84->B84_ENVRPS := "1"//1-Enviado
							B84->(MsUnlock())
						EndIf
						
					EndIf
				
					TRB->(DbSkip())
					If Alltrim(TRB->TRB_CNES) <> cCNES    //----TRB->TRB_CODIGO <> cCodigo .AND.
						Exit
					EndIf
				End
			
				If BAU->(DbSeek(xFilial('BAU')+cCodigo)) .And. BAU->BAU_ENVRPS <> "1"  
					BAU->(RecLock("BAU", .F. ))
					BAU->BAU_ENVRPS := "1"//1-Enviado
					BAU->(MsUnlock())
				EndIf

					
				If len(aRegula) > 0
					For nL:=1 to Len(aRegula)
						cXML += Space(2) + '<numeroRegistroPlanoVinculacao>'+aRegula[nL][1]+'</numeroRegistroPlanoVinculacao>' + CRLF
					Next
					aRegula := {}
				Else
					cXML += Space(2) + '<numeroRegistroPlanoVinculacao></numeroRegistroPlanoVinculacao>' + CRLF
				Endif
				
				If len(aNaoreg) > 0
					For nL:=1 to Len(aNaoReg)
						cXML += Space(2) + '<codigoPlanoOperadoraVinculacao>'+aNaoreg[nL][1]+'</codigoPlanoOperadoraVinculacao>' + CRLF
					Next
					aNaoReg := {}
				Else
					cXML += Space(2) + '<codigoPlanoOperadoraVinculacao></codigoPlanoOperadoraVinculacao>' + CRLF
				Endif
	
				cXML += '</vinculacao>' + CRLF	
				cXML += '</inclusaoPrestador>' + CRLF

			EndDo
	
			cXML += '</solicitacao>' + CRLF
			cXML += '</operadora>' + CRLF
	
			FWRITE(nHdl,cXML)
			FCLOSE(nHdl)
			
		END TRANSACTION
		
		If CpyS2T( "\Data\"+cArqLocal, cDestino+"/", .F. )
			lRet := .T. 
			FERASE("\Data\"+cArqLocal)
			MSGALERT( STR0016 , STR0017)//"Arquivos exportados com sucesso." - "Exportação RPS"
		Else
			lRet  := .F.
			FERASE("\Data\"+cArqLocal)
		EndIf
	
		If !lRet
			MSGALERT( STR0018 , STR0019 )//"Nenhum arquivo foi exportado"
		EndIf
	EndIf
EndIf

If Select("TRB") > 0
	TRB->(DbCloseArea())
	Iif(File(cArq + GetDBExtension()),FErase(cArq  + GetDBExtension()) ,Nil)
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ExpXmlVinc
Gera o XML de Vinculacao

@author David

@since 17/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ExpXmlVinc()
Local cDestino   := Alltrim(MV_PAR04)
Local cArqLocal  := ""
Local cArq       := ""
Local nHdl       := 0
Local nOPca      := 0
Local cXML       := ""
Local cCodigo    := ""
Local cBkpRec    := ""
Local lRet       := .F.
Local aCpoBro	:= {{ "TRB_MARCA"   ,, " "			," "},;
					{ "TRB_CODIGO"  ,, STR0006		,"@!"},;//"RDA"  
					{ "TRB_NOME"	,, STR0007		,"@!"},;//"NOME"
					{ "TRB_CLASS"	,, STR0008		,"@!"},;//"CLASSIFICAÇÃO"
					{ "TRB_CPFCGC"	,, STR0009		,"@!"},;//"CNPJ/CPF"
					{ "TRB_CNES"	,, STR0010		,"@!"},;//"CNES"
					{ "TRB_CODPRO"  ,, STR0011		,"@!"},;//"PRODUTO"
					{ "TRB_VERSAO"	,, STR0012		,"@!"},;//VERSAO
					{ "TRB_SUSEP"	,, STR0013		,"@!"},;//"REGISTRO"
					{ "TRB_DESSEG"  ,, STR0014		,"@!"}}//"NOME"	
					
Local aRegula	:= {}
Local aNaoreg	:= {}
Local nL := 0					
										
//Cria temporário
lRet := GeraTMP(cArq)

If lRet

	nOPca := CriaBrowse(aCpoBro)
	TRB->(DbGoTop())
	
	cCNES := Alltrim(TRB->TRB_CNES)//POSICIONE('BB8',1,xFilial('BB8')+TRB->TRB_CODIGO, "BB8_CNES")

	If nOPca == 1 .And. TRB->(!EOF())

		cArqLocal := STR0015+GravaData(DATE(),.F.,5)+"_"+STRTRAN(TIME(), ":", "")+".RPV"//"prestadores_"
		nHdl := Fcreate("\Data\"+cArqLocal)	
		TRB->(DbGoTop())
		cXML += '<?xml version="1.0" encoding="UTF-8" ?>' + CRLF				
		cXML += '<operadora>' + CRLF
		
		If BA0->( DbSeek(xFilial("BA0")+ PlsIntPad() ) )
			cXml += '<registroANS>'+BA0->BA0_SUSEP+'</registroANS>' + CRLF
			cXml += '<cnpjOperadora>'+AjustaCGC(BA0->BA0_CGC)+'</cnpjOperadora>' + CRLF
		EndIf

		cXML += '<solicitacao>' + CRLF
		cXML += '<nossoNumero>'+SubStr(MV_PAR06,1,17)+'</nossoNumero>' + CRLF
		cXML += '<isencaoOnus>'+IIF(MV_PAR07==1,"S","N")+'</isencaoOnus>' + CRLF
		
		BEGIN TRANSACTION

			While TRB->(!EOF())
				If Alltrim(TRB->TRB_CNES) <> cCNES
					cCNES :=	Alltrim(TRB->TRB_CNES)
				EndIf
			
				if( ! empty( TRB->TRB_DATBLO ) )
					if( TRB->TRB_DATBLO <= dDataBase )
						TRB->(DbSkip())
						loop						
					endIf
				endIf
				
				//Se não tiver o CNES no local de atendimento não é enviado. 
				If Empty(TRB->TRB_CNES)
					TRB->(DbSkip())
					loop						
				EndIf

				cXML += '<vinculacaoPrestadorRede>' + CRLF
				cXML += '<prestador>' + CRLF
				cXML += '<cnpjCpf>'+AjustaCGC(TRB->TRB_CPFCGC)+'</cnpjCpf>' + CRLF
				cXML += '<cnes>'+Alltrim(TRB->TRB_CNES)+'</cnes> ' + CRLF
				cXML += '<codigoMunicipioIBGE>'+SubStr(Alltrim(TRB->TRB_CODMUN),1,6)+'</codigoMunicipioIBGE>' + CRLF
				cXML += '</prestador>' + CRLF
				cXML += '<vinculacao>' + CRLF
				
				cCodigo := TRB->TRB_CODIGO
				cBkpRec := TRB->(RECNO())
				lImpTagVaz := TRB->TRB_URGEME == 'N' // A ANS definiu que eu tenho que imprimir a tag vazia
				
				While TRB->(!EOF()).AND. TRB->TRB_CODIGO == cCodigo
			
					If !lImpTagVaz .AND. (TRB->TRB_VINCUL = '1' .AND. TRB->TRB_ENVRPS = '0')
	
						If TRB->TRB_APOSRG=="S"
							AADD(aRegula , {Alltrim(TRB->TRB_SUSEP)})
						Else		
							AADD(aNaoReg, {Alltrim(TRB->(TRB_CODINT+TRB_CODPRO+TRB_VERSAO))})
						EndIf
						
						If B84->(DbSeek(xFilial('B84')+cCodigo+TRB->(TRB_CODINT+TRB_CODLOC+TRB_LOCAL+TRB_CODPRO))) .And. B84->B84_ENVRPS <> "1"  
							B84->(RecLock("B84", .F. ))
							B84->B84_ENVRPS := "1"//1-Enviado
							B84->(MsUnlock())
						EndIf
					
					EndIf
				
					TRB->(DbSkip())
					If Alltrim(TRB->TRB_CNES) <> cCNES    //----TRB->TRB_CODIGO <> cCodigo .AND.
						Exit
					EndIf
				End
			
				If BAU->(DbSeek(xFilial('BAU')+cCodigo)) .And. BAU->BAU_ENVRPS <> "1"  
					BAU->(RecLock("BAU", .F. ))
					BAU->BAU_ENVRPS := "1"//1-Enviado
					BAU->(MsUnlock())
				EndIf
	
						
				If len(aRegula) > 0
					For nL:=1 to Len(aRegula)
						cXML += Space(2) + '<numeroRegistroPlanoVinculacao>'+aRegula[nL][1]+'</numeroRegistroPlanoVinculacao>' + CRLF
					Next
					aRegula := {}
				Else
					cXML += Space(2) + '<numeroRegistroPlanoVinculacao></numeroRegistroPlanoVinculacao>' + CRLF
				Endif
			
				If len(aNaoreg) > 0
					For nL:=1 to Len(aNaoReg)
						cXML += Space(2) + '<codigoPlanoOperadoraVinculacao>'+aNaoreg[nL][1]+'</codigoPlanoOperadoraVinculacao>' + CRLF
					Next
					aNaoreg := {}
				Else
					cXML += Space(2) + '<codigoPlanoOperadoraVinculacao></codigoPlanoOperadoraVinculacao>' + CRLF
				Endif
			
				cXML += '</vinculacao>' + CRLF
				cXML += '</vinculacaoPrestadorRede>' + CRLF
			
			EndDo
			
			cXML += '</solicitacao>' + CRLF
			cXML += '</operadora>' + CRLF
			FWRITE(nHdl,cXML)
			FCLOSE(nHdl)
			cXML := ""
		
		END TRANSACTION		

		If CpyS2T( "\Data\"+cArqLocal, cDestino+"/", .F. )
			lRet := .T. 
			FERASE("\Data\"+cArqLocal)
			MSGALERT( STR0016, STR0017)//"Arquivos exportados com sucesso." - "Exportação RPS" 
		Else
			lRet :=  .F.
			FERASE("\Data\"+cArqLocal)
		EndIf
		
		If !lRet
			MSGALERT( STR0018, STR0019)//"Nenhum arquivo foi exportado"
		EndIf
	
	EndIf

EndIf	

If Select("TRB") > 0
	TRB->(DbCloseArea())
	Iif(File(cArq + GetDBExtension()),FErase(cArq  + GetDBExtension()) ,Nil)
EndIf

RETURN lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AjustaCGC
Retira os pontos do CNPJ/CPF

@author David

@since 17/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AjustaCGC(cCgc)

Default cCgc := ""

cCgc := STRTRAN(cCgc, ".", "")
cCgc := STRTRAN(cCgc, "-", "")

Return Alltrim(cCgc)


//-------------------------------------------------------------------
/*/{Protheus.doc} GeraTMP
Cria uma nova tabela temporária

@author David Moraes
@since 23/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GeraTMP(cArq)
Local cQuery     := ""
Local cAlias     := ""
Local cIndice    := ""
Local cMsg       := ""
Local cRecPro    := ""
Local cCabec     := ""
Local cContra    := ""
Local cTipDis    := ""
Local cUrgeme    := ""
Local cDtInse    := ""  
Local cDtInct    := ""
Local cAnsOpInd    := ""
Local cNome      := ""
Local cCodMun    := ""
Local cEst       := ""
Local cCPFCGC    := ""
Local cClaEst    := ""
Local cCnes      := ""
Local lAtual     := .F.
Local lRet       := .T.
Local aEstrutura := {{"TRB_CODIGO"		, "C",TAMSX3('B83_CODIGO')[1], 0},;
						{"TRB_NOME"			, "C",TAMSX3('B83_NOME')[1], 0},;
						{"TRB_CPFCGC"		, "C",TAMSX3('B83_CPFCGC')[1], 0},;
						{"TRB_CNES"			, "C",TAMSX3('BB8_CNES')[1], 0},;
						{"TRB_CODMUN"		, "C",TAMSX3('B83_CODMUN')[1], 0},;
						{"TRB_SUSEP"		, "C",TAMSX3('B84_SUSEP')[1], 0},;
						{"TRB_DESSEG"		, "C",TAMSX3('B84_DESSEG')[1], 0},;
						{"TRB_CODINT"		, "C",TAMSX3('B84_CODINT')[1], 0},;
						{"TRB_CODPRO"		, "C",TAMSX3('B84_CODPRO')[1], 0},;
						{"TRB_VERSAO"		, "C",TAMSX3('B84_VERSAO')[1], 0},;
						{"TRB_VINCUL"		, "C",TAMSX3('B84_VINCUL')[1], 0},;
						{"TRB_ENVRPS"		, "C",TAMSX3('B84_ENVRPS')[1], 0},;
						{"TRB_CLASS"		, "C",30, 0},;
						{"TRB_MARCA"		, "C",2, 0},;
		         		{"TRB_RECNO"	    , "N",6, 0},;
		         		{"TRB_DTINCT"	    , "C",TAMSX3('BAU_DTINCT')[1], 0},;
		         		{"TRB_DTINSE"	    , "C",TAMSX3('BAU_DTINSE')[1], 0},;
		         		{"TRB_TIPDIS"	    , "C",TAMSX3('BAU_TIPDIS')[1], 0},;
		         		{"TRB_URGEME"	    , "C",TAMSX3('BAU_URGEME')[1], 0},;
		         		{"TRB_RECPRO"	    , "C",TAMSX3('BAU_RECPRO')[1], 0},;
		         		{"TRB_CONTRA"	    , "C",TAMSX3('BAU_CONTRA')[1], 0},;
		         		{"TRB_LEGEND"	    , "L",1, 0},;
		         		{"TRB_RECBAU"	    , "L",4, 0},;
		         		{"TRB_OCORRE"	    , "C",500, 0},;
		         		{"TRB_APOSRG"		, "C",TAMSX3('BI3_APOSRG')[1], 0},;
		         		{"TRB_DATBLO"		, "D",8, 0},;
		         		{"TRB_CODLOC"		, "C",TAMSX3('BB8_CODLOC')[1], 0},;
		         		{"TRB_LOCAL"		, "C",TAMSX3('BB8_LOCAL')[1], 0}}

cQuery := "SELECT DISTINCT(BB8_CNES), BB8_DATBLO, B83_CODIGO,B83_NOME,B83_CPFCGC,BB8_CNES,B83_CODMUN,B84_CODPRO,BI3_APOSRG,"+CRLF
cQuery += "B84_VERSAO,B84_SUSEP,B84_DESSEG,B84_CODINT,B84_CODPRO,B84_VERSAO, B84_FILIAL,B84_ENVRPS,B84_VINCUL, B83.R_E_C_N_O_ AS RECB83 , B84.R_E_C_N_O_ AS RECB84, "+CRLF
cQuery += " BAU_DTINCT, BAU_DTINSE, BAU_TIPDIS, BAU_URGEME, BAU_CLAEST,"+CRLF
cQuery += "BAU_RECPRO, BAU_CONTRA, BAU_RELAOP,BAU_ANSOPI, BAU_CODBLO, BB8_CODLOC, BB8_LOCAL "+CRLF


cQuery += " FROM "+CRLF
cQuery += retSQLName("BAU") + " BAU INNER JOIN "+CRLF
cQuery += retSQLName("B83") + " B83 ON "+CRLF
cQuery += " B83.B83_FILIAL = BAU.BAU_FILIAL AND "+CRLF
cQuery += " B83.B83_CODIGO = BAU.BAU_CODIGO AND "+CRLF
cQuery += " B83.D_E_L_E_T_ = '' INNER JOIN "+CRLF

cQuery += retSQLName("B84") + " B84 ON "+CRLF
cQuery += " B84.B84_FILIAL = B83.B83_FILIAL AND "+CRLF
cQuery += " B84.B84_CODIGO = B83.B83_CODIGO AND "+CRLF

if( MV_PAR05 == 1 .Or. MV_PAR05 == 4 ) //Inclusão - vinculacao 
	cQuery += " B84.B84_VINCUL  IN ('', '1') AND "+CRLF
EndIf

cQuery += " B84.D_E_L_E_T_ = '' INNER JOIN "+CRLF

cQuery += retSQLName("BB8") + " BB8 ON "+CRLF
cQuery += " BB8.BB8_FILIAL = B84.B84_FILIAL AND "+CRLF
cQuery += " BB8.BB8_CODIGO = B84.B84_CODIGO AND "+CRLF
cQuery += " BB8.BB8_CODINT = B84.B84_CODINT AND "+CRLF
cQuery += " BB8.BB8_CODLOC = B84.B84_CODLOC AND "+CRLF
cQuery += " BB8.BB8_LOCAL = B84.B84_LOCAL AND "+CRLF
cQuery += " BB8.D_E_L_E_T_ = '' INNER JOIN "+CRLF

cQuery += retSqlName('BI3') + " BI3 ON "+CRLF
cQuery += " BI3.BI3_FILIAL = B84.B84_FILIAL AND "+CRLF
cQuery += " BI3.BI3_CODINT = B84.B84_CODINT AND "+CRLF
cQuery += " BI3.BI3_CODIGO = B84.B84_CODPRO AND "+CRLF
cQuery += " BI3.BI3_VERSAO = B84.B84_VERSAO AND "+CRLF
cQuery += " BI3.D_E_L_E_T_ = '' "+CRLF

cQuery += " WHERE "+CRLF
cQuery += " B83.B83_CODIGO BETWEEN '" + MV_PAR02 + "' AND '" + MV_PAR03 + "' AND " + CRLF
cQuery += " BAU.BAU_FILIAL = '"+ xFilial( "BAU" ) +"' AND "+CRLF 
cQuery += " BAU.BAU_GERRPS = '1' AND "+CRLF//Gera RPS


if( MV_PAR05 == 1 )		//--< Inclusão >--
	cQuery += " BAU.BAU_ENVRPS IN ('', '0') AND "+CRLF	//--< Não Enviado >
elseIf( MV_PAR05 == 2 )	//--< Alteração>--
	cQuery += " BAU.BAU_ENVRPS  = '1' AND "+CRLF		//--< Enviado >
elseIf( MV_PAR05 == 3 )	//--< Exclusão>--
	cQuery += " BAU.BAU_ENVRPS  = '2' AND "+CRLF		//--< Excluido >
else					//--< Vinculação >--
	cQuery += " BAU.BAU_ENVRPS  = '1' AND "+CRLF		//--< Enviado >
endIF

cQuery += " BAU.D_E_L_E_T_ = '' "+CRLF
cQuery += "ORDER BY B83.B83_CODIGO, B84.B84_CODINT,BB8.BB8_CNES, B84.B84_CODPRO,B84.B84_VERSAO "

cQuery := ChangeQuery( cQuery )

IIF(Select("QRYTRB83")>0,QRYTRB83->(DbCloseArea()),Nil)
DbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYTRB83", .F., .F.)

If  QRYTRB83->(!EOF())
	If Select("TRB") > 0
		TRB->(DbCloseArea())
	EndIf
		
	cArq:= CriaTrab(aEstrutura, .T.)
	cAlias:= "TRB"
	cIndice := "TRB_CODIGO"
	DBUseArea(.T.,, cArq, cAlias, .T., .F.)
	IndRegua(cAlias,cArq,cIndice,,,"Processando Indice")
	DbSetIndex(cArq+OrdBagExt())
Else
	lRet := .F.
	MSGALERT( STR0020 , STR0004 )//"Não foram encontrados registros para ser exportados" - "ExportarRPS"
	If Select("TRB") > 0
		TRB->(DbCloseArea())
		Iif(File(cArq + GetDBExtension()),FErase(cArq  + GetDBExtension()) ,Nil)
	EndIf
EndIf

BAU->(dbSetOrder(1))
If lRet
	While QRYTRB83->(!EOF())

		If !BAU->(msSeek(xFilial("BAU")+QRYTRB83->B83_CODIGO))
		 	QRYTRB83->(DbSkip())
		 	Loop
		EndIf
	
		If !Empty(QRYTRB83->BAU_CODBLO)
			BAP->(DbSelectArea('BAP'))
			BAP->(DbSetOrder(1))
			If BAP->(DbSeek(xFilial('BAP')+QRYTRB83->BAU_CODBLO))
				If BAP->BAP_CONRPS == '0'
		 			QRYTRB83->(DbSkip())
		 			Loop
		 		EndIf
			EndIf
		EndIf

		If QRYTRB83->BAU_RECPRO == "0"//Rec. Proprio = Nao
			cRecPro := "C" //Contratualizado
		ElseIf QRYTRB83->BAU_RECPRO == "1"//Sim 
			cRecPro := "P" //Próprio
		Else
			cRecPro := ""
		EndIf

		If QRYTRB83->BAU_CONTRA == "1"//Tp Contratua = Direta 
			cContra := "D"
		ElseIf QRYTRB83->BAU_CONTRA == "2"//Indireta
			cContra := "I"
		Else
			cContra := ""	
		EndIf
		
		If QRYTRB83->BAU_TIPDIS == "1"//Dispon Servi = Parcial
			cTipDis := "P"
		ElseIf QRYTRB83->BAU_TIPDIS == "2"//Total
			cTipDis := "T"
		Else
			cTipDis := ""
		Endif

		If QRYTRB83->BAU_URGEME == "0"//Urgente = Não
			cUrgeme := "N"
		ElseIf QRYTRB83->BAU_URGEME == "1"//Urgente = Sim
			cUrgeme := "S"
		Else
			cUrgeme := ""
		EndIf

		//Valida se os campos obrigatórios estão preenchidos
		//If  Empty(QRYTRB83->B84_SUSEP)
		//	cMsg += STR0021+RetTitle("B84_SUSEP" )+CRLF//"Campo obrigatório: "
		//EndIf
	
		If  Empty(QRYTRB83->B83_CPFCGC)
			cMsg += STR0021+RetTitle("B83_CPFCGC" )+CRLF//"Campo obrigatório: "			
		EndIf
	
		If  Empty(QRYTRB83->B83_CODMUN)
			cMsg += STR0021+RetTitle("B83_CODMUN" )+CRLF//"Campo obrigatório: "
		EndIf
	
		If Empty(QRYTRB83->B84_CODINT) 
			cMsg += STR0021+RetTitle("B84_CODINT" )+CRLF//"Campo obrigatório: "
		EndIf
		If Empty(QRYTRB83->B84_CODPRO)
			cMsg += STR0021+RetTitle("B84_CODPRO")+CRLF//"Campo obrigatório: "
		EndIf
		If Empty(QRYTRB83->B84_VERSAO)
			cMsg += STR0021+RetTitle("B84_VERSAO")+CRLF//"Campo obrigatório: "
		EndIf

		If MV_PAR05 == 1 .Or. MV_PAR05 == 2//Inclusão e Altracao 
			//Campos obrigatórios
			If Empty(QRYTRB83->BAU_TIPDIS)
				cMsg +=	STR0021+RetTitle("BAU_TIPDIS")+CRLF//"Campo obrigatório: "
			EndIf
			If Empty(QRYTRB83->BAU_URGEME)
				cMsg += STR0021+RetTitle("BAU_URGEME")+CRLF//"Campo obrigatório: "
			EndIf
			If Empty(QRYTRB83->BAU_CLAEST)
				cMsg += STR0021+RetTitle("BAU_CLAEST")+CRLF//"Campo obrigatório: "
			EndIf
			If !QRYTRB83->BAU_CLAEST $ "1|2|3"
				cMsg += STR0021+RetTitle("BAU_CLAEST")+CRLF//"Campo obrigatório: "
			EndIf
			If Empty(POSICIONE('BB8',1,xFilial('BB8')+QRYTRB83->B83_CODIGO, "BB8_EST")) 
				cMsg += STR0021+RetTitle("BB8_EST")+CRLF//"Campo obrigatório: "
			EndIf
				If Empty(cRecPro) 
				cMsg += RetTitle("BAU_RECPRO")+", "
			EndIf
			If cRecPro == "P" 
				If !Empty(cContra)
					cMsg += STR0022+RetTitle("BAU_CONTRA")+STR0023+QRYTRB83->BAU_CONTRA+CRLF//"Não permitido: " - " conteúdo: "
				EndIf
			EndIf
			If cRecPro == "C"
				If Empty(cContra)//Obrigatorio
					cMsg += STR0021+RetTitle("BAU_CONTRA")+CRLF//"Campo obrigatório: "
				EndIf
				If cContra == "I" .And. Empty(QRYTRB83->BAU_ANSOPI) //Obrigatorio
					cMsg += STR0021+RetTitle("BAU_ANSOPI")+CRLF//"Campo obrigatório: "
				EndIf
			EndIf
			If cRecPro == "P"
				If cContra == "D"
					If !Empty(QRYTRB83->BAU_ANSOPI)
						cMsg += STR0022+RetTitle("BAU_ANSOPI")+STR0023+QRYTRB83->BAU_ANSOPI+CRLF//"Não permitido: " - " conteúdo: "
					EndIf
				EndIf
			EndIf
			
			If QRYTRB83->(BAU_CLAEST) == "1"//Assistência Hospitalar
				If !Empty (QRYTRB83->(BAU_DTINCT))
					If STOD(QRYTRB83->(BAU_DTINCT)) < CTOD("07/07/2003") .And. cRecPro <> "P"
			    		cMsg += STR0021+RetTitle("BAU_DTINCT")+STR0024+CRLF//"Campo obrigatório: " - " valor informado menor que o permitido"
			    	EndIf
			    Endif	
			EndIf
			
			If QRYTRB83->(BAU_CLAEST) $ "2|3"//Serviços de Alta Complexidade e Demais Estabelecimentos
				If STOD(QRYTRB83->(BAU_DTINCT)) < CTOD("01/12/2003") .And. cRecPro <> "P"
			    	cMsg += STR0021+RetTitle("BAU_DTINCT")+STR0024+CRLF//"Campo obrigatório: " - " valor informado menor que o permitido"
			    EndIf
			EndIf	        

			
			If Empty(cTipDis)
				cMsg += STR0021+RetTitle("BAU_TIPDIS")+CRLF//"Campo obrigatório: "
			EndIf
			If Empty(cUrgeme)
				cMsg += STR0021+RetTitle("BAU_URGEME")+CRLF//"Campo obrigatório: "
			EndIf
		EndIf
		
		If MV_PAR05 == 2

			cRecPro := ""
			cContra := ""
			cAnsOpInd := ""
			cDtInct := ""
			cDtInse := ""
			cUrgeme := ""
			cTipDis := ""
		
			BAU->(DbSelectArea("BAU"))
			BAU->(DbSetOrder(1))
			BAU->(DbSeek(xFilial('BAU')+QRYTRB83->B83_CODIGO))

			B83->(DbSelectArea("B83"))
			B83->(DbSetOrder(1))
			B83->(DbSeek(xFilial('B83')+QRYTRB83->B83_CODIGO))

			If BAU->BAU_CLAEST <> B83->B83_CLAEST
				cClaEst := BAU->BAU_CLAEST
				lAtual := .T.
			EndIf
			If BAU->BAU_CPFCGC <> IIF(Empty(B83->B83_CPFCGC),B83->B83_CPFCGC, AjustaCGC(B83->B83_CPFCGC) )
				cCPFCGC := AjustaCGC(BAU->BAU_CPFCGC) 
				lAtual := .T.
			EndIf 
			If POSICIONE('BB8',1,xFilial('BB8')+QRYTRB83->B83_CODIGO, "BB8_EST") <> B83->B83_EST
				cEst := POSICIONE('BB8',1,xFilial('BB8')+QRYTRB83->B83_CODIGO, "BB8_EST")
				lAtual := .T.
			EndIf
			If POSICIONE('BB8',1,xFilial('BB8')+QRYTRB83->B83_CODIGO, "BB8_CODMUN") <> B83->B83_CODMUN
				cCodMun := POSICIONE('BB8',1,xFilial('BB8')+QRYTRB83->B83_CODIGO, "BB8_CODMUN")
				lAtual := .T. 
			EndIf
			If POSICIONE('BB8',1,xFilial('BB8')+QRYTRB83->B83_CODIGO, "BB8_CNES") <> B83->B83_CNES
				cCnes := POSICIONE('BB8',1,xFilial('BB8')+QRYTRB83->B83_CODIGO, "BB8_CNES")
			EndIf
			If BAU->BAU_NOME <>  B83->B83_NOME
				cNome := BAU->BAU_NOME
				lAtual := .T.
			EndIf

			
			If BAU->BAU_RECPRO <> B83->B83_RECPRO

				If BAU->BAU_RECPRO == "0"//Rec. Proprio = Nao
					cRecPro := "C" //Contratualizado
				ElseIf BAU->BAU_RECPRO == "1"//Sim 
					cRecPro := "P" //Próprio
				Else
					cRecPro := ""
				EndIf
				lAtual := .T.  
			EndIf

			If BAU->BAU_CONTRA <> B83->B83_CONTRA   
				If BAU->BAU_CONTRA == "1"//Tp Contratua = Direta 
					cContra := "D"
				ElseIf BAU->BAU_CONTRA == "2"//Indireta
					cContra := "I"
				Else
					cContra := ""	
				EndIf
				lAtual := .T.  
			EndIf

			If BAU->BAU_ANSOPI <> B83->B83_ANSOPI
		 		cAnsOpInd := BAU->BAU_ANSOPI
		 		lAtual := .T.
			EndIf
			If BAU->BAU_DTINCT <> B83->B83_DTINCT
				cDtInct := DtoC(BAU->BAU_DTINCT)
				lAtual := .T.
			EndIf
			If BAU->BAU_DTINSE <> B83->B83_DTINSE
				cDtInse := DtoC(BAU->BAU_DTINSE)
				lAtual := .T.  
			EndIf
			If BAU->BAU_URGEME <> B83->B83_URGEME
				If BAU->BAU_URGEME == "0"//Urgente = Não
					cUrgeme := "N"
				ElseIf BAU->BAU_URGEME == "1"//Urgente = Sim
					cUrgeme := "S"
				Else
					cUrgeme := ""
				EndIf
				lAtual := .T.
			EndIf

			If BAU->BAU_TIPDIS <> B83->B83_TIPDIS
				If BAU->BAU_TIPDIS == "1"//Dispon Servi = Parcial
					cTipDis := "P"
				ElseIf BAU->BAU_TIPDIS == "2"//Total
					cTipDis := "T"
				Else
					cTipDis := ""
				Endif
				
				lAtual := .T.
			EndIf
			
			If !lAtual//Não existe itens para ser atualizados
				QRYTRB83->(DbSkip())
		 		Loop
			EndIf

		EndIf
		
		TRB->(DbSelectArea('TRB'))
		TRB->(DbSetOrder(1))
		TRB->(RecLock("TRB", .T. ))

		TRB->TRB_CODIGO := QRYTRB83->B83_CODIGO
		TRB->TRB_NOME   := QRYTRB83->B83_NOME
		TRB->TRB_CPFCGC := QRYTRB83->B83_CPFCGC
		TRB->TRB_CNES   := QRYTRB83->BB8_CNES
		TRB->TRB_CODMUN := QRYTRB83->B83_CODMUN
		TRB->TRB_SUSEP  := QRYTRB83->B84_SUSEP
		TRB->TRB_DESSEG := QRYTRB83->B84_DESSEG
		TRB->TRB_CODINT := QRYTRB83->B84_CODINT
		TRB->TRB_CODPRO := QRYTRB83->B84_CODPRO
		TRB->TRB_VERSAO := QRYTRB83->B84_VERSAO
		TRB->TRB_VINCUL := QRYTRB83->B84_VINCUL
		TRB->TRB_ENVRPS := QRYTRB83->B84_ENVRPS
		TRB->TRB_MARCA  := ''
		TRB->TRB_RECNO  := QRYTRB83->RECB84
		If QRYTRB83->BAU_CLAEST== "1" //Assistência Hospitalar
			TRB->TRB_CLASS  := "Assistência Hospitalar"
		ElseIf QRYTRB83->BAU_CLAEST== "2" //Serviços de Alta 
			TRB->TRB_CLASS  := "Serviços de Alta" 
		Else
			TRB->TRB_CLASS  := "Demais Estabelecimentos" 
		EndIf
		TRB->TRB_DTINCT := QRYTRB83->BAU_DTINCT
		TRB->TRB_DTINSE := QRYTRB83->BAU_DTINSE
		TRB->TRB_TIPDIS := cTipDis 
		TRB->TRB_URGEME := cUrgeme 
		TRB->TRB_RECPRO := cRecPro //'P' para Próprio e 'C' para Contratualizado.
		TRB->TRB_CONTRA := cContra //'D' para Direto e 'I' para Indireto.
		TRB->TRB_LEGEND := IIF(!Empty(cMsg),.F., .T.)
		TRB->TRB_APOSRG := IIF(Empty(QRYTRB83->BI3_APOSRG).OR. QRYTRB83->BI3_APOSRG=="1" .OR. QRYTRB83->BI3_APOSRG=="2","S","N")
		
		If !Empty(cMsg)
			cCabec := STR0025+TRB_CODIGO+STR0026+TRB->TRB_CODPRO+STR0027+TRB->TRB_VERSAO+STR0028+TRB->TRB_SUSEP+CRLF
			cCabec += cMsg
			TRB->TRB_OCORRE :=cCabec
		Else
	    	TRB->TRB_OCORRE := ""
		EndIf
		TRB->TRB_DATBLO := StoD(QRYTRB83->BB8_DATBLO)
		TRB->TRB_CODLOC := QRYTRB83->BB8_CODLOC
		TRB->TRB_LOCAL := QRYTRB83->BB8_LOCAL
		TRB->(MsUnlock())


		cMsg := ""
		QRYTRB83->(DbSkip())
	EndDo
EndIf

If lRet
	TRB->(DbGoTop())
	If TRB->(EOF())
		lRet := .F.

		MSGALERT( STR0020 , STR0004 )//"Não foram encontrados registros para ser exportados" - "ExportarRPS"
		If Select("TRB") > 0
			TRB->(DbCloseArea())
			Iif(File(cArq + GetDBExtension()),FErase(cArq  + GetDBExtension()) ,Nil)
		EndIf
	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaBrowse
Cria o Browse

@author David Moraes
@since 23/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CriaBrowse(aCpoBro)
Local cMsg       := ""
Local aRet       := {}
Local lRet       := .F.
Local lMsg       := .F.
Local lTodas     := .F.
Local nY         := 0
Local nOpca      := 0
Local nCount     := 0
Local nDesPosici := 2 //Desmarca a seleção do arquivo posicionado
Local oDlg
Local oBrowse
Local aCores     := {}
Local aButtons   := {}
					
Private lInverte := .T.
Private cMark    := GetMark() 
Private oMark

aCores := {}
aAdd(aCores,{"TRB_LEGEND == .T.","BR_VERDE"	})
aAdd(aCores,{"TRB_LEGEND == .F.","BR_VERMELHO"})

aSize := MSADVSIZE()
	
//DEFINE DIALOG oDlg TITLE "RPS XML" FROM aSize[7],0 To aSize[6],aSize[5] PIXEL
DEFINE DIALOG oDlg TITLE "RPS XML" FROM 180,180 TO 500,800 PIXEL
oDlg:lMaximized := .T.

	oMark := MsSelect():New("TRB","TRB_MARCA","",aCpoBro,@lInverte,@cMark,{05 , 10, 145, 303},,,,,aCores)
	oMark:bMark := {| | Inverte(oMark)}
	oMark:oBrowse:lCanAllmark := .t.
	oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	
	Aadd( aButtons, {STR0029, {|| Visualizar()}, STR0029, STR0029 , {|| .T.}} )//"Visualizar"
	Aadd( aButtons, {STR0030, {|| TLog()}, STR0030, STR0030 , {|| .F.}} )//"Ocorrências"
	
ACTIVATE MSDIALOG oDlg CENTERED ON INIT (EnchoiceBar(oDlg,{||nOpca:= 1,oDlg:End()},{||oDlg:End()},,@aButtons))

If nOpca == 1
	TRB->(DbGoTop())
	While TRB->(!EOF())
		//Apaga os arquivos que não serão exportados
		If !Empty(TRB->TRB_MARCA) .OR. !TRB->TRB_LEGEND
			TRB->(RecLock("TRB", .F. ))
			TRB->(DbDelete())
			TRB->(MsUnLock())
		EndIf 
		If Empty(TRB->TRB_MARCA)
			If !TRB->TRB_LEGEND
				lMsg := .T.
			EndIf
		EndIf
		TRB->(DbSkip())
	EndDo
EndIf

If lMsg
	MSGALERT( STR0031 , STR0017)//"Os arquivos criticados não serão exportados." - "Exportação RPS"
EndIf

Return nOpca

//-------------------------------------------------------------------
/*/{Protheus.doc} Inverte
Inverte a marcação

@author David Moraes
@since 23/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Inverte(oMark)

RecLock("TRB",.F.)
MSUNLOCK()
oMark:oBrowse:Refresh()

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} TLog
Imprime ocorrencia

@author David Moraes
@since 23/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TLog()
Local cTexto     := ""
Local cMsg       := ""
Local __cFileLog := ""
Local cFile      := ""
Local oFont      := Nil
Local oDlg1      := Nil
Local oMemo      := Nil
Local cMask      := "Arquivos Texto (*.TXT) |*.txt|"
Local nCount     := 0

nCount := TRB->(Recno())
TRB->(DbGoTop())
While TRB->(!EOF())
	//Apaga os arquivos que não serão exportados
	If !Empty(TRB->TRB_MARCA) .OR. !TRB->TRB_LEGEND
		cMsg += TRB_OCORRE+CRLF
	EndIf 
	TRB->(DbSkip())
EndDo

TRB->(DbGoTo(nCount))

cTexto := cMsg

If !Empty(cTexto)
	cTexto		:= 	STR0030+CRLF+cTexto	//	"Ocorrência "
	__cFileLog	:= MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
	
	DEFINE FONT oFont NAME "Mono AS" SIZE 6,15	//6,15
	DEFINE DIALOG oDlg1 TITLE STR0032 From 3,0 to 340,417 PIXEL//"Ocorrências RDA."
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg1 PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont
		
	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg1:End() ENABLE OF oDlg1 PIXEL //Apaga
	DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg1 PIXEL //Salva e Apaga //"Salvar Como..."

	ACTIVATE MSDIALOG oDlg1 CENTERED
Else
	MSGALERT( STR0033 , STR0030)//"Não possui ocorrência"
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Visualizar
Visular RDA

@author David Moraes
@since 23/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Visualizar()
Private aNewBtn 	:= {}
Private cCadastro 	:= "RDA"

BAU->(DbSelectArea("BAU"))
BAU->(DbSetOrder(1))
If BAU->(DbSeek(xFilial('BAU')+TRB->TRB_CODIGO))
	AxVisual( "BAU",BAU->(RECNO()), 2,/*aAcho*/,/*nColMens*/,/*cMensagem*/,/*cFunc*/,aNewBtn,/*lMaximized*/)
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ExpXmlAlte
XML de alteração

@author David Moraes
@since 23/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ExpXmlAlte()
Local cDestino  := Alltrim(MV_PAR04)
Local cXML      := ""
Local cArq      := ""
Local cCodigo   := ""
Local cArqLocal := ""
Local cBkpRec   := ""
Local cUrgeme   := ""  
Local cDtInse   := ""  
Local cDtInct   := ""
Local cAnsOpInd   := ""
Local cContra   := ""  
Local cRecPro   := ""
Local cNome     := ""
Local cCodMun   := ""
Local cEst      := ""
Local cCPFCGC   := ""
Local cClaEst   := ""
Local cCnes     := ""
Local cTipDis   := ""
Local nOPca     := 0
Local nHdl      := 0
Local lRet      := .T.
Local aCpoBro	:= {{ "TRB_MARCA"   ,, " "			," "},;
					{ "TRB_CODIGO"  ,, STR0006		,"@!"},;//"RDA"  
					{ "TRB_NOME"	,, STR0007		,"@!"},;//"NOME"
					{ "TRB_CLASS"	,, STR0008		,"@!"},;//"CLASSIFICAÇÃO"
					{ "TRB_CPFCGC"	,, STR0009		,"@!"},;//"CNPJ/CPF"
					{ "TRB_CNES"	,, STR0010		,"@!"},;//"CNES"
					{ "TRB_CODPRO"  ,, STR0011		,"@!"},;//"PRODUTO"
					{ "TRB_VERSAO"	,, STR0012		,"@!"},;//VERSAO
					{ "TRB_SUSEP"	,, STR0013		,"@!"},;//"REGISTRO"
					{ "TRB_DESSEG"  ,, STR0014		,"@!"}}//"NOME"	
					
Local aRegula		:= {}
Local aNaoReg		:= {}
Local nL := 0 								
//Cria temporário
lRet := GeraTMP(cArq)

If lRet
	nOPca := CriaBrowse(aCpoBro)
EndIf
	
If nOPca == 1

	TRB->(DbGoTop())
	cCNES := Alltrim(TRB->TRB_CNES)//POSICIONE('BB8',1,xFilial('BB8')+TRB->TRB_CODIGO, "BB8_CNES")

	If TRB->(!EOF())

		cArqLocal := "prestadores_"+GravaData(DATE(),.F.,5)+"_"+STRTRAN(TIME(), ":", "")+".RPA"
		nHdl := Fcreate("\Data\"+cArqLocal)	
		TRB->(DbGoTop())
		cXML += '<?xml version="1.0" encoding="UTF-8" ?>' + CRLF
		cXML += '<operadora>' + CRLF

		If BA0->( DbSeek(xFilial("BA0")+ PlsIntPad() ) )
			cXml += '<registroANS>'+BA0->BA0_SUSEP+'</registroANS>' + CRLF
			cXml += '<cnpjOperadora>'+AjustaCGC(BA0->BA0_CGC)+'</cnpjOperadora>' + CRLF
		EndIf

		cXML += '<solicitacao>' + CRLF
		cXML += '<nossoNumero>'+SubStr(MV_PAR06,1,17)+'</nossoNumero>' + CRLF
		cXML += '<isencaoOnus>'+IIF(MV_PAR07==1,"S","N")+'</isencaoOnus>' + CRLF
		
		BEGIN TRANSACTION

		While TRB->(!EOF())
			If Alltrim(TRB->TRB_CNES) <> cCNES
				cCNES :=	Alltrim(TRB->TRB_CNES)
			EndIf
		
			if( ! empty( TRB->TRB_DATBLO ) )
				if( TRB->TRB_DATBLO <= dDataBase )
					TRB->(DbSkip())
					loop						
				endIf
			endIf
			
			//Se não tiver o CNES no local de atendimento não é enviado. 
			If Empty(TRB->TRB_CNES)
				TRB->(DbSkip())
				loop						
			EndIf
		
			BAU->(DbSeek(xFilial('BAU')+TRB->TRB_CODIGO))
			B83->(DbSeek(xFilial('B83')+TRB->TRB_CODIGO))
			B84->(DbSeek(xFilial('B84')+TRB->TRB_CODIGO))

			cClaEst := BAU->BAU_CLAEST
			cCPFCGC := AjustaCGC(BAU->BAU_CPFCGC)
			cEst := POSICIONE('BB8',1,xFilial('BB8')+TRB->TRB_CODIGO, "BB8_EST")
			cCodMun := POSICIONE('BB8',1,xFilial('BB8')+TRB->TRB_CODIGO, "BB8_CODMUN")
			//cCnes := POSICIONE('BB8',1,xFilial('BB8')+TRB->TRB_CODIGO, "BB8_CNES")
			cNome := BAU->BAU_NOME
			
			If BAU->BAU_RECPRO == "0"//Rec. Proprio = Nao
				cRecPro := "C" //Contratualizado
			ElseIf BAU->BAU_RECPRO == "1"//Sim 
				cRecPro := "P" //Próprio
			Else
				cRecPro := ""
			EndIf

			If BAU->BAU_CONTRA == "1"//Tp Contratua = Direta 
				cContra := "D"
			ElseIf BAU->BAU_CONTRA == "2"//Indireta
				cContra := "I"
			Else
				cContra := ""	
			EndIf

			cAnsOpInd := BAU->BAU_ANSOPI
			cDtInct := DtoC(BAU->BAU_DTINCT)
			cDtInse := DtoC(BAU->BAU_DTINSE)
					
			If BAU->BAU_URGEME == "0"//Urgente = Não
				cUrgeme := "N"
			ElseIf BAU->BAU_URGEME == "1"//Urgente = Sim
				cUrgeme := "S"
			Else
				cUrgeme := ""
			EndIf

			If BAU->BAU_TIPDIS == "1"//Dispon Servi = Parcial
				cTipDis := "P"
			ElseIf BAU->BAU_TIPDIS == "2"//Total
				cTipDis := "T"
			Else
				cTipDis := ""
			Endif

			cXML += '<alteracaoPrestador>' + CRLF
			cXML += '<identificacao>' + CRLF
			cXML += '<cnpjCpf>'+cCPFCGC+'</cnpjCpf>' + CRLF
			cXML += '<cnes>'+Alltrim(cCnes)+'</cnes>' + CRLF
			cXML += '<codigoMunicipioIBGE>'+SubStr(AllTrim(cCodMun),1,6)+'</codigoMunicipioIBGE>' + CRLF
			cXML += '</identificacao>' + CRLF

			cXML += '<alterarDados>' + CRLF
			cXML += '<classificacao>'+cClaEst+'</classificacao>' + CRLF
			cXML += '<cnpjCpf>'+cCPFCGC+'</cnpjCpf>' + CRLF
			cXML += '<cnes>'+Alltrim(cCnes)+'</cnes>' + CRLF
			cXML += '<uf>'+cEst+'</uf>' + CRLF
			cXML += '<codigoMunicipioIBGE>'+SubStr(AllTrim(cCodMun),1,6)+'</codigoMunicipioIBGE>' + CRLF
			cXML += '<razaoSocial>'+cNome+'</razaoSocial>' + CRLF
			cXML += '<relacaoOperadora>'+cRecPro+'</relacaoOperadora>' + CRLF
			cXML += '<tipoContratualizacao>'+cContra+'</tipoContratualizacao>' + CRLF
			cXML += '<registroANSOperadoraIntermediaria>'+iif(cRecPro = "C" .And. cContra = "I",cAnsOpInd,"")+'</registroANSOperadoraIntermediaria>' + CRLF
			cXML += '<dataContratualizacao>'+IIF(!Empty(cDtinct), cDtinct,"")+'</dataContratualizacao>' + CRLF
			cXML += '<dataInicioPrestacaoServico>'+IIF(!EMPTY(cDtInse),cDtInse,"")+'</dataInicioPrestacaoServico>' + CRLF
			cXML += '<disponibilidadeServico>'+cTipDis+'</disponibilidadeServico>' + CRLF
			cXML += '<urgenciaEmergencia>'+cUrgeme+'</urgenciaEmergencia>' + CRLF
			cXML += '<vinculacao>' + CRLF
			cCodigo := TRB->TRB_CODIGO
			cBkpRec := TRB->(RECNO())
			lImpTagVaz := TRB->TRB_URGEME == 'N' // A ANS definiu que eu tenho que imprimir a tag vazia
			
			While TRB->(!EOF()).AND. TRB->TRB_CODIGO == cCodigo
			
				If !lImpTagVaz .AND. (TRB->TRB_VINCUL = '1' .AND. TRB->TRB_ENVRPS = '0')

					If TRB->TRB_APOSRG=="S"
						AADD(aRegula , {Alltrim(TRB->TRB_SUSEP)})
					Else		
						AADD(aNaoReg, {Alltrim(TRB->(TRB_CODINT+TRB_CODPRO+TRB_VERSAO))})
					EndIf
				
					If B84->(DbSeek(xFilial('B84')+cCodigo+TRB->(TRB_CODINT+TRB_CODLOC+TRB_LOCAL+TRB_CODPRO))) .And. B84->B84_ENVRPS <> "1"  
						B84->(RecLock("B84", .F. ))
						B84->B84_ENVRPS := "1"//1-Enviado
						B84->(MsUnlock())
					EndIf
				
				EndIf
				
				TRB->(DbSkip())
				If Alltrim(TRB->TRB_CNES) <> cCNES    //----TRB->TRB_CODIGO <> cCodigo .AND.
					Exit
				EndIf
			End
			
			If BAU->(DbSeek(xFilial('BAU')+cCodigo)) .And. BAU->BAU_ENVRPS <> "1"  
				BAU->(RecLock("BAU", .F. ))
				BAU->BAU_ENVRPS := "1"//1-Enviado
				BAU->(MsUnlock())
			EndIf

					
			If len(aRegula) > 0
				For nL:=1 to Len(aRegula)
					cXML += Space(2) + '<numeroRegistroPlanoVinculacao>'+aRegula[nL][1]+'</numeroRegistroPlanoVinculacao>' + CRLF
				Next
				aRegula := {}
			Else
				cXML += Space(2) + '<numeroRegistroPlanoVinculacao></numeroRegistroPlanoVinculacao>' + CRLF
			Endif
			
			If len(aNaoreg) > 0
				For nL:=1 to Len(aNaoReg)
					cXML += Space(2) + '<codigoPlanoOperadoraVinculacao>'+aNaoreg[nL][1]+'</codigoPlanoOperadoraVinculacao>' + CRLF
				Next
				aNaoreg := {}
			Else
				cXML += Space(2) + '<codigoPlanoOperadoraVinculacao></codigoPlanoOperadoraVinculacao>' + CRLF
			Endif
 			
 
			cXML += '</vinculacao>' + CRLF
			cXML += '</alterarDados>' + CRLF
			cXML += '</alteracaoPrestador>' + CRLF	

			cUrgeme   := ""  
			cDtInse   := ""  
			cDtInct   := ""
			cAnsOpInd   := ""
			cContra   := ""  
			cRecPro   := ""
			cNome     := ""
			cCodMun   := ""
			cEst      := ""
			cCPFCGC   := ""
			cClaEst   := ""
			cCnes     := ""
			cTipDis   := ""		

		EndDo

		END TRANSACTION

		cXML += '</solicitacao>'
		cXML += '</operadora>'

		FWRITE(nHdl,cXML)
		FCLOSE(nHdl)

		If CpyS2T( "\Data\"+cArqLocal, cDestino+"/", .F. )
			lRet := .T. 
			FERASE("\Data\"+cArqLocal)
			MSGALERT( STR0016 , STR0017)//"Arquivos exportados com sucesso."
		Else
			lRet := .F.
			FERASE("\Data\"+cArqLocal)
		EndIf

		If !lRet
			MSGALERT( STR0018, STR0019 )//"Nenhum arquivo foi exportado"
		EndIf

	EndIf
EndIf

If Select("TRB") > 0
	TRB->(DbCloseArea())
	Iif(File(cArq + GetDBExtension()),FErase(cArq  + GetDBExtension()) ,Nil)
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ExpXmlExclu
Exporta o XML de exclusão

@author David Moraes
@since 23/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ExpXmlExclu()
Local cDestino  := Alltrim(MV_PAR04)
Local cXML      := ""
Local cArq      := ""
Local cArqLocal := ""
Local lRet      := .F.
Local nOPca     := 0
Local nHdl      := 0
Local aCpoBro	:= {{ "TRB_MARCA"   ,, " "			," "},;
					{ "TRB_CODIGO"  ,, STR0006		,"@!"},;//"RDA"  
					{ "TRB_NOME"	,, STR0007		,"@!"},;//"NOME"
					{ "TRB_CLASS"	,, STR0008		,"@!"},;//"CLASSIFICAÇÃO"
					{ "TRB_CPFCGC"	,, STR0009		,"@!"},;//"CNPJ/CPF"
					{ "TRB_CNES"	,, STR0010		,"@!"}}//"CNES"

//Cria temporário
lRet := GeraTmpExcl(cArq)

If lRet
	nOPca := CriaBrowse(aCpoBro)
EndIf

If nOPca == 1

	TRB->(DbGoTop())

	If TRB->(!EOF())
		
		cArqLocal := "prestadores_"+GravaData(DATE(),.F.,5)+"_"+STRTRAN(TIME(), ":", "")+".RPE"
		nHdl := Fcreate("\Data\"+cArqLocal)
		cXML += '<?xml version="1.0" encoding="UTF-8" ?>' + CRLF
		cXml += '<operadora>' + CRLF

		If BA0->( DbSeek(xFilial("BA0")+ PlsIntPad() ) )
			cXml += '<registroANS>'+BA0->BA0_SUSEP+'</registroANS>' + CRLF
			cXml += '<cnpjOperadora>'+AjustaCGC(BA0->BA0_CGC)+'</cnpjOperadora>' + CRLF
		EndIf
	
		cXml += '<solicitacao>' + CRLF
		TRB->(DbGoTop())

		BEGIN TRANSACTION

		While TRB->(!EOF())
			cXml += '<exclusaoPrestador>' + CRLF
			cXml += '<identificacao>' + CRLF
			cXml += '<cnpjCpf>'+AjustaCGC(TRB->TRB_CPFCGC)+'</cnpjCpf>' + CRLF
			cXml += '<cnes>'+Alltrim(TRB->TRB_CNES)+'</cnes>' + CRLF
			cXml += '<codigoMunicipioIBGE>'+SubStr(AllTrim(TRB->TRB_CODMUN),1,6)+'</codigoMunicipioIBGE>' + CRLF
			cXml += '</identificacao>' + CRLF
			cXml += '</exclusaoPrestador>' + CRLF
		
			If BAU->(DbSeek(xFilial('BAU')+TRB->TRB_CODIGO)) .And. BAU->BAU_ENVRPS <> "1"
				BAU->(RecLock("BAU", .F. ))
				BAU->BAU_ENVRPS := "1"//Enviado
				BAU->(MsUnlock())
			EndIf
			
			FWRITE(nHdl,cXML)
			cXML := ""
			TRB->(DbSkip())

		EndDo

		cXml += '</solicitacao>' + CRLF
		cXml += '</operadora>' + CRLF
		FWRITE(nHdl,cXML)
		FCLOSE(nHdl)

		If CpyS2T( "\Data\"+cArqLocal, cDestino+"/", .F. )
			lRet := .T. 
			FERASE("\Data\"+cArqLocal)
			MSGALERT( STR0016 , STR0017)
		Else
			lRet  := .F.
			FERASE("\Data\"+cArqLocal)
		EndIf
	
		If !lRet
			MSGALERT( STR0018, STR0019 )//"Nenhum arquivo foi exportado"
		EndIf
		
		END TRANSACTION
	EndIf
EndIf

If Select("TRB") > 0
	TRB->(DbCloseArea())
	Iif(File(cArq + GetDBExtension()),FErase(cArq  + GetDBExtension()) ,Nil)
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GeraTmpExcl
XML de Exclusão

@author David Moraes
@since 23/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GeraTmpExcl(cArq)
Local cQuery     := ""
Local cAlias     := ""
Local cIndice    := ""
Local cMsg       := ""
Local cCabec     := ""
Local lRet       := .T.	

Local aEstrutura := {{"TRB_CODIGO"		, "C",TAMSX3('B83_CODIGO')[1], 0},;
						{"TRB_NOME"			, "C",TAMSX3('B83_NOME')[1], 0},;
						{"TRB_CPFCGC"		, "C",TAMSX3('B83_CPFCGC')[1], 0},;
						{"TRB_CNES"			, "C",TAMSX3('BB8_CNES')[1], 0},;
						{"TRB_CODMUN"		, "C",TAMSX3('B83_CODMUN')[1], 0},;
						{"TRB_CLASS"		, "C",30, 0},;
						{"TRB_MARCA"		, "C",2, 0},;
		         		{"TRB_RECNO"	    , "N",6, 0},;
		         		{"TRB_LEGEND"	    , "L",1, 0},;
		         		{"TRB_RECBAU"	    , "L",4, 0},;
		         		{"TRB_OCORRE"	    , "C",500, 0}}

cQuery := "SELECT BAU.BAU_FILIAL, BAU.BAU_CODIGO, BAU.BAU_NOME, "+CRLF
cQuery += "BAU.BAU_CODBLO, BAU.BAU_CPFCGC,BAU.BAU_CLAEST, "+CRLF
cQuery += "BAU_RECPRO, BAU_CONTRA, BAU_RELAOP,BAU_ANSOPI, BAU.R_E_C_N_O_ AS RECBAU "+CRLF
cQuery += "FROM "+RetSqlName('BAU')+" BAU"+CRLF
cQuery += "INNER JOIN "+RetSqlName('BAP')+" BAP ON "+CRLF
cQuery += "BAU.BAU_CODBLO = BAP.BAP_CODBLO "+CRLF
cQuery += "AND BAP.BAP_CONRPS = '1' "+CRLF
cQuery += "INNER JOIN "+RetSqlName('BB8')+" BB8 ON "+CRLF
cQuery += "BB8.BB8_FILIAL = BAU.BAU_FILIAL AND "+CRLF
cQuery += "BB8.BB8_CODIGO = BAU.BAU_CODIGO AND BB8.D_E_L_E_T_ = ' ' "+CRLF
cQuery += "WHERE BAU.D_E_L_E_T_ <> '*'"+CRLF
cQuery += "AND BAU.BAU_ENVRPS  = '2'"+CRLF//Excluido
cQuery += "AND BAU.BAU_GERRPS  = '1'"+CRLF//Gera RPS
cQuery += "AND BB8.BB8_CNES <> '' "+CRLF
cQuery += "AND BAU.BAU_CODIGO BETWEEN '"+MV_PAR02+"' AND '"+MV_PAR03+"' "+CRLF

cQuery += "UNION ALL " 

cQuery += "SELECT BAU.BAU_FILIAL, BAU.BAU_CODIGO, BAU.BAU_NOME, "+CRLF
cQuery += "BAU.BAU_CODBLO, BAU.BAU_CPFCGC,BAU.BAU_CLAEST, "+CRLF
cQuery += "BAU_RECPRO, BAU_CONTRA, BAU_RELAOP,BAU_ANSOPI, BAU.R_E_C_N_O_ AS RECBAU "+CRLF
cQuery += "FROM "+RetSqlName('BAU')+" BAU"+CRLF
cQuery += "INNER JOIN "+RetSqlName('BB8')+" BB8 ON "+CRLF
cQuery += "BB8.BB8_FILIAL = BAU.BAU_FILIAL AND "+CRLF
cQuery += "BB8.BB8_CODIGO = BAU.BAU_CODIGO AND BB8.D_E_L_E_T_ = ' ' "+CRLF
cQuery += "WHERE BAU.D_E_L_E_T_ <> '*' AND "+CRLF
cQuery += "BB8.BB8_DATBLO  <> '' AND  "+CRLF
cQuery += "BAU.BAU_GERRPS  = '1' AND  "+CRLF
cQuery += "BAU.BAU_CODIGO BETWEEN '"+MV_PAR02+"' AND '"+MV_PAR03+"' "+CRLF

cQuery += "ORDER BY BAU_CODIGO"+CRLF

cQuery := ChangeQuery( cQuery )

IIF(Select("QRYTRB")>0,QRYTRB->(DbCloseArea()),Nil)
DbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYTRB", .F., .F.)

If  QRYTRB->(!EOF())
	If Select("TRB") > 0
		TRB->(DbCloseArea())
	EndIf
		
	cArq:= CriaTrab(aEstrutura, .T.)
	cAlias:= "TRB"
	cIndice := "TRB_CODIGO"
	DBUseArea(.T.,, cArq, cAlias, .T., .F.)
	IndRegua(cAlias,cArq,cIndice,,,STR0034)//"Processando Indice"
	DbSetIndex(cArq+OrdBagExt())
Else
	lRet := .F.
	MSGALERT( STR0020, STR0017 )//"Não foram encontrados registros para ser exportados"
EndIf

If lRet
	While QRYTRB->(!EOF())
	
		TRB->(DbSelectArea('TRB'))
		TRB->(DbSetOrder(1))
		TRB->(RecLock("TRB", .T. ))
		TRB->TRB_CODIGO := QRYTRB->BAU_CODIGO
		TRB->TRB_NOME   := QRYTRB->BAU_NOME
		TRB->TRB_CPFCGC := QRYTRB->BAU_CPFCGC
		TRB->TRB_CNES   := POSICIONE('BB8',1,xFilial('BB8')+TRB->TRB_CODIGO, "BB8_CNES")
		TRB->TRB_CODMUN := POSICIONE('BB8',1,xFilial('BB8')+TRB->TRB_CODIGO, "BB8_CODMUN")
		If QRYTRB->BAU_CLAEST== "1" //Assistência Hospitalar
			TRB->TRB_CLASS  := "Assistência Hospitalar"
		ElseIf QRYTRB->BAU_CLAEST== "2" //Serviços de Alta 
			TRB->TRB_CLASS  := "Serviços de Alta" 
		Else
			TRB->TRB_CLASS  := "Demais Estabelecimentos" 
		EndIf
		
		TRB->TRB_MARCA  := ''
		TRB->TRB_RECNO  := QRYTRB->RECBAU
	    TRB->TRB_LEGEND := IIF(!Empty(cMsg),.F., .T.)

	    If !Empty(cMsg)
	    	cCabec := ""
	    	cCabec += cMsg
	    	TRB->TRB_OCORRE :=cCabec
	    Else
	    	TRB->TRB_OCORRE := ""
	    EndIf	
		TRB->(MsUnlock())
		
		cMsg := ""
		 QRYTRB->(DbSkip())
	EndDo
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaSX1
Pergunte

@author David Moraes
@since 23/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CriaSX1()
Local cPerg := "PLSARPS"

PutSx1(cPerg	,"01"   ,"Operadora?			",""                    ,""                    ,"mv_ch1"	,"C"   	,04      	,0       	,0      		, "G"		,"" 				,"B89PLS"  		,""      ,""   	,"mv_par01"	,""     			,""      ,""      ,""    	,""   		,""     		,""      ,""      ,""      		,""      	,""    	,""      ,""     ,""    		,""      	,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg	,"02"   ,"Prestador De?         ",""                    ,""                    ,"mv_ch2"	,"C"   	,06      	,0       	,0      		, "G"		,"" 				,"BAUPLS"  		,""      ,""   	,"mv_par02"	,""	 				,""      ,""      ,""    	,""	      	,""     		,""      ,""      ,""      		,""      	,""    	,""      ,""     ,""    		,""      	,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg	,"03"   ,"Prestador Até?        ",""                    ,""                    ,"mv_ch3"	,"C"   	,06      	,0       	,0      		, "G"		,"" 				,"BAUPLS"  		,""      ,""   	,"mv_par03"	,""	 				,""      ,""      ,""    	,""	      	,""     		,""      ,""      ,""      		,""      	,""    	,""      ,""     ,""    		,""      	,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg	,"04"   ,"Diretorio?            ",""                    ,""                    ,"mv_ch4"	,"C"   	,30      	,0       	,0      		, "G"		,"" 				,""		  		,""      ,""   	,"mv_par04"	,""	 				,""      ,""      ,""    	,""	      	,""     		,""      ,""      ,""      		,""      	,""    	,""      ,""     ,""    		,""      	,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg	,"05"   ,"Tipo de Arquivo?      ",""                    ,""                    ,"mv_ch5"	,"C"   	,1      	,0       	,1      		, "C"		,"" 				,""		  		,""      ,""   	,"mv_par05"	,"Inclusão"		,""      ,""      ,""    	,"Alteração"	   	,""     		,""      ,"Exclusão"      ,""      		,""      	,"Vinculação"    	,""      ,""     ,""    		,""      	,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg	,"06"   ,"Numero GRU?			",""                    ,""                    ,"mv_ch6"	,"C"   	,17     	,0       	,0      		, "G"		,"" 				,""		  		,""      ,""   	,"mv_par06"	,""			,""      ,""      ,""    	,""	   	,""     		,""      ,""      ,""      		,""      	,"Vinculação"    	,""      ,""     ,""    		,""      	,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg	,"07"   ,"Isencao Onus?         ",""                    ,""                    ,"mv_ch7"	,"C"   	,1      	,0       	,1      		, "C"		,"" 				,""		  		,""      ,""   	,"mv_par07"	,"Sim"		,""      ,""      ,""    	,"Não"	   	,""     		,""      ,""      ,""      		,""      	,""    	,""      ,""     ,""    		,""      	,""      ,""      ,""      ,""      ,"")

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX3  ³ Autor ³ Dennis Calabrez      | Data ³ 16.01.2015±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³AjustaSX3                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Static Function AjustaSX3()
Local aArea   := GetArea()

 
If SX3->(dbSeek("B83_CONTRA"))
	SX3->(RecLock("SX3",.F.))
		SX3->X3_RESERV := ""
	SX3->(MsUnlock())
EndIf

RestArea(aArea)

Return 

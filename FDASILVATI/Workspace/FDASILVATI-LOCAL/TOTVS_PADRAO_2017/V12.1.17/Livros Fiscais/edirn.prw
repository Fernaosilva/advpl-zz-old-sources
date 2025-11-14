#Include "Protheus.Ch"          

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³EDIRN     ³ Autor ³  Cleber S. A. Santos  ³ Data ³ 28.09.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³EDIRN - Informações de Cargas Transportadas através do      ³±±
±±³          ³Estado do Rio Grande do Norte - RN           		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ProcEDIRN(cNumManif,cTipArq,cTipMan,dDatIni,dDataFin)
	Local aTrbs		:= {}
	Private lEnd	:=	.F.
    Private	nHandle

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera arquivos temporarios            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTrbs := GeraTemp(cTipMan)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processa Registros                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
    ProcReg(cNumManif,cTipArq,cTipMan,dDatIni,dDataFin)
    
   
Return (aTrbs)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ProcReg    ³ Autor ³Cleber S. A. Santos    ³ Data ³ 28.09.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Processa os documentos contidos nas Cargas                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcReg(cNumManif,cTipArq,cTipMan,dDatIni,dDataFin)
Local cAliasDUD	:= GetNextAlias()
Local cAliasDTX	:= GetNextAlias()
Local cAliasDTC	:= GetNextAlias()
Local aDud		:= {"DUD","",cAliasDUD}
Local aDtx		:= {"DTX","",cAliasDTX}
Local aDtc		:= {"DTC","",cAliasDTC}
Local cCGCDest	:=""
Local cCGCRem	:=""
Local cIEDest	:=""
Local cIERem	:=""
Local cUFDest	:=""
Local cUFRem	:=""
Local cEstDes	:=""
Local cLib		:= ""
Local aAreaSM0	:= {}
Local nValIcm	:=0.00
Local nValRet	:=0.00


//Se for varios manifestos considera periodo
//10/08/2009 - Necessário criar um novo indice na DTX com os campos de DATA query foi baseada no indice 3 (DTX_FILIAL+DTX_FILORI+DTX_VIAGEM+DTX_FILMAN+DTX_MANIFE) para melhor peformace.

IiF("2"$cTipArq;
	,FsQuery(aDtx,1,"DTX_FILIAL='"+ xFilial("DTX")+"' AND DTX_FILORI='"+cFilAnt+"' AND DTX_DATMAN>='"+DTOS(dDatIni)+"' AND DTX_DATMAN<='"+DTOS(dDataFin)+"'",DTX->(IndexKey()));
	,FsQuery(aDtx,1,"DTX_FILIAL='"+ xFilial("DTX")+"' AND DTX_FILORI='"+cFilAnt+"' AND DTX_MANIFE='"+cNumManif+"'",DTX->(IndexKey())))
(cAliasDTX)->(dbGotop())

Do While !(cAliasDTX)->(Eof ())
	aAreaSM0 := SM0->(GetArea())
	SM0->(dbSeek(cEmpAnt+(cAliasDTX)->DTX_FILDCA))
	cEstDes:= SM0->M0_ESTENT
	RestArea(aAreaSM0)
	If (cEstDes == "RN" .AND. Substr(cTipMan,1,1)=="E") .Or. (cEstDes <> "RN" .AND. Substr(cTipMan,1,1)=="S")
		FsQuery(aDud,1,"DUD_FILIAL='"+ xFilial("DUD") +"' AND DUD_FILORI='"+ (cAliasDTX)->DTX_FILORI +"' AND DUD_VIAGEM='"+ (cAliasDTX)->DTX_VIAGEM+"' AND DUD_FILMAN='"+ (cAliasDTX)->DTX_FILMAN+"' AND DUD_MANIFE='"+ (cAliasDTX)->DTX_MANIFE+"'","DUD_FILIAL=='"+xFilial("DUD")+"' .AND. DUD_FILORI=='"+ (cAliasDTX)->DTX_FILORI +"' .AND. DUD_VIAGEM=='"+ (cAliasDTX)->DTX_VIAGEM +"' .AND. DUD_FILMAN=='"+ (cAliasDTX)->DTX_FILMAN+"' .AND. DUD_MANIFE=='"+ (cAliasDTX)->DTX_MANIFE+"'",DUD->(IndexKey()))
		(cAliasDUD)->(dbGotop())
		Do While !(cAliasDUD)->(Eof ())
			DT6->(dbSetOrder(1))
			DT6->(dbSeek(xFilial("DT6")+(cAliasDUD)->DUD_FILDOC+(cAliasDUD)->DUD_DOC+(cAliasDUD)->DUD_SERIE))
			
			SA1->(dbSetOrder(1))
			SA1->(dbSeek(xFilial("SA1")+DT6->DT6_CLIDES+DT6->DT6_LOJDES))
			cCGCDest := SA1->A1_CGC
			cIEDest  := SA1->A1_INSCR
			cUFDest  := SA1->A1_EST
			SA1->(dbSeek(xFilial("SA1")+DT6->DT6_CLIREM+DT6->DT6_LOJREM))
			cCGCRem := SA1->A1_CGC
			cIERem  := SA1->A1_INSCR
			cUFRem  := SA1->A1_EST
			If UPPER(AllTrim(cIEDest))<>"ISENTO" .And. UPPER(AllTrim(cIEDest))<>"ISENTA" .And. !Empty(cIEDest)
				//Veiculos da Viagem
				DTR->(dbSetOrder(1))
				DTR->(dbSeek(xFilial("DTR") + (cAliasDUD)->DUD_FILORI + (cAliasDUD)->DUD_VIAGEM))
				//Cadastro de Veiculos
				DA3->(dbSetOrder(1))
				DA3->(dbSeek(xFilial("DA3") + DTR->DTR_CODVEI))
				
				//DTC->(dbSetOrder(3))
				FsQuery(aDtc,1,"DTC_FILIAL='"+ xFilial("DTC") +"' AND DTC_FILDOC='"+ DT6->DT6_FILDOC +"' AND DTC_DOC='"+ DT6->DT6_DOC +"' AND DTC_SERIE='"+ DT6->DT6_SERIE+"'","DTC_FILIAL=='"+xFilial("DTC")+"' .AND. DTC_FILDOC=='"+ DT6->DT6_FILDOC +"' .AND. DTC_DOC=='"+ DT6->DT6_DOC+"' .AND. DTC_SERIE=='"+ DT6->DT6_SERIE+"'",DTC->(IndexKey()))
				(cAliasDTC)->(dbGotop())
				
				Do While !(cAliasDTC)->(Eof())
					
					If Substr(cTipMan,1,1)=="S"
						dbSelectArea("NOTSAIDA")
						If  NOTSAIDA->(dbseek(Str(Val(DT6->DT6_DOC),6)+Str(Val((cAliasDTC)->DTC_NUMNFC),6)+(cAliasDTC)->DTC_SERNFC))
							RecLock("NOTSAIDA",.F.)
							//Recebe valor inserido anteriormente
							nValIcm				 := NOTSAIDA->VALICM
							nValRet				 := NOTSAIDA->ICMSUBST
						Else
							RecLock("NOTSAIDA",.T.)
							// AQUI ! CONTORNO PARA DBF !!! NAO MEXER - JULIO LOUCO
							NOTSAIDA->VALICM	 := 1
							NOTSAIDA->ICMSUBST   := 1
							NOTSAIDA->PESO       := 1
							NOTSAIDA->ICMSFRETE  := 1
							dbcommit()
							// Precisa inserir na tabela com valores numericos diferentes de ZERO
							// se o registro é inserido com zero, na tabela fisica vai "espaços"
							// no lugar do zero ... O Insert deve ser feito com comit e valor diferente de zero
							
							//Zera acumuladores
							nValIcm				 := 0
							nValRet				 := 0
						Endif
						//Acumula Valores
						nValIcm += (cAliasDTC)->DTC_VALICM
						nValRet += (cAliasDTC)->DTC_ICMRET
						
						NOTSAIDA->INSCRICAO  := Val(SubStr(cIERem,1,9))
						NOTSAIDA->NUM_NOTA   := Val(RetNf((cAliasDTC)->DTC_NUMNFC,6,"N"))
						NOTSAIDA->SER_NOTA   := (cAliasDTC)->DTC_SERNFC
						NOTSAIDA->EMISSAO    := (cAliasDTC)->DTC_EMINFC
						NOTSAIDA->VALTOTAL   += (cAliasDTC)->DTC_VALOR
						NOTSAIDA->VALICM     := nValIcm
						NOTSAIDA->ICMSUBST   := nValRet
						NOTSAIDA->CGCDESTINO := cCGCDest
						NOTSAIDA->UFDESTINO  := cUFDest
						NOTSAIDA->TRANSP     := Val(SubStr(SM0->M0_INSC,1,9))
						NOTSAIDA->CTRC       := Val(DT6->DT6_DOC)
						NOTSAIDA->VLRCTRC    := DT6->DT6_VALTOT
						NOTSAIDA->PESO       := Val(StrZero(DT6->DT6_PESO,6,2))
						NOTSAIDA->ICMSFRETE  := DT6->DT6_VALIMP
						NOTSAIDA->PLACA      := DA3->DA3_PLACA
						NOTSAIDA->UFPLACA    := DA3->DA3_ESTPLA
						NOTSAIDA->SDOC   	 := SerieNfId(cAliasDTC,2,"DTC_SERNFC")
						MsUnlock()

					Else
						
						dbSelectArea("ROMANEIO")
						If  ROMANEIO->(dbseek(Str(Val((cAliasDTC)->DTC_NUMNFC),7)+(cAliasDTC)->DTC_SERNFC))
							RecLock("ROMANEIO",.F.)
							//Recebe valor inserido anteriormente
							nValIcm		:= ROMANEIO->VALICM
							nValRet		:= ROMANEIO->ICMSUBST
						Else
							RecLock("ROMANEIO",.T.)
							//AQUI ! CONTORNO PARA DBF !!! NAO MEXER - JULIO LOUCO
							ROMANEIO->VALICM	 := 1
							ROMANEIO->ICMSUBST   := 1
							dbcommit()
							//Precisa inserir na tabela com valores numericos diferentes de ZERO
							//se o registro é inserido com zero, na tabela fisica vai "espaços"
							//no lugar do zero ... O Insert deve ser feito com comit e valor diferente de zero
							
							//Zera acumuladores
							nValIcm				 := 0
							nValRet				 := 0
						Endif
						//Acumula Valores
						nValIcm += (cAliasDTC)->DTC_VALICM
						nValRet += (cAliasDTC)->DTC_ICMRET
						
						ROMANEIO->INSCRICAO 	:= Val(SubStr(cIEDest,1,9))
						ROMANEIO->NUM_NOTA  	:= Val(RetNf((cAliasDTC)->DTC_NUMNFC,7,"N"))
						ROMANEIO->SER_NOTA  	:= (cAliasDTC)->DTC_SERNFC
						ROMANEIO->EMISSAO	 	:= substr(dataint((cAliasDTC)->DTC_EMINFC),1,4) + substr(dataint((cAliasDTC)->DTC_EMINFC),7,8)
						ROMANEIO->VALTOTAL	+= (cAliasDTC)->DTC_VALOR
						ROMANEIO->VALICM	 	:= nValIcm
						ROMANEIO->ICMSUBST  	:= nValRet
						ROMANEIO->CGCEMIT   	:= cCGCRem
						ROMANEIO->RAZAOSOC  	:= SA1->A1_NOME
						ROMANEIO->INSCEMIT  	:= cIERem
						ROMANEIO->UFEMIT    	:= cUFRem						
						ROMANEIO->SDOC   		:= SerieNfId(cAliasDTC,2,"DTC_SERNFC")
						
						MsUnlock()
					EndIf
					(cAliasDTC)->(dbSkip())
				Enddo
				FsQuery (aDtc,2,)
			EndIf
			(cAliasDUD)->(dbSkip())
		Enddo
		FsQuery (aDud,2,)
	EndIf
       
	(cAliasDTX)->(dbSkip())
	Enddo     
	FsQuery (aDtx,2,) 
	dbCloseArea()
   
	If Substr(cTipMan,1,1)=="S"
		getRemoteType(@cLib)
		qOut(cLib)
		if "QT" $ cLib
			__CopyFIle("NOTSAIDA.DBF",AllTrim(mv_par05)+"NOTSAIDA.DBF")
		elseIf "HTML" $ cLib
			cMsg := "Em função do acesso ao sistema ser via SmartClient HTML, o caminho informado para salvar o arquivo será desconsiderado, e será processado conforme configuração do navegador." //FISMSG("HTML")
			msgAlert(cMsg)
			CPYS2TW(GetSrvProfString("StartPath","")+"NOTSAIDA.DBF") 
		endIf
	Else
		getRemoteType(@cLib)
		qOut(cLib)
		if "QT" $ cLib
			__CopyFIle("ROMANEIO.DBF",AllTrim(mv_par05)+"ROMANEIO.DBF")
		elseIf "HTML" $ cLib
			cMsg := "Em função do acesso ao sistema ser via SmartClient HTML, o caminho informado para salvar o arquivo será desconsiderado, e será processado conforme configuração do navegador." //FISMSG("HTML")
			msgAlert(cMsg)
			CPYS2TW(AllTrim(mv_par05)+"ROMANEIO.DBF",.F.)
		endIf
	Endif 

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GeraTemp   ³ Autor ³Cleber S. A. Santos    ³ Data ³ 28.09.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gera arquivos temporarios                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraTemp(cTipMan)
Local aStru1	:= {}
Local aStru2	:= {}
Local aTrbs		:= {}
Local cArq		:= ""

If Substr(cTipMan,1,1)=="S"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro das Notas Fiscais de Saida 																			  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aStru1	:= {}
	cArq	:= ""
	AADD(aStru1,{"INSCRICAO"   	,"N",009,0})
	AADD(aStru1,{"NUM_NOTA"    	,"N",006,0})
	AADD(aStru1,{"SER_NOTA"    	,"C",TamSx3("DTC_SERNFC")[1],0})
	AADD(aStru1,{"EMISSAO"     	,"D",008,0})
	AADD(aStru1,{"VALTOTAL"    	,"N",015,2})
	AADD(aStru1,{"VALICM"      	,"N",013,2})
	AADD(aStru1,{"ICMSUBST"    	,"N",013,2})
	AADD(aStru1,{"CGCDESTINO"  	,"C",014,0})
	AADD(aStru1,{"UFDESTINO"   	,"C",002,0})
	AADD(aStru1,{"TRANSP"      	,"N",009,0})
	AADD(aStru1,{"CTRC"        ,"N",006,0})
	AADD(aStru1,{"VLRCTRC"    	,"N",012,2})
	AADD(aStru1,{"PESO"      	,"N",006,2})
	AADD(aStru1,{"ICMSFRETE"   	,"N",012,2})
	AADD(aStru1,{"PLACA"    	,"C",007,0})
	AADD(aStru1,{"UFPLACA"    	,"C",002,0})
	AADD(aStru1,{"SDOC"    		,"C",002,0})
	
	//Verifica se o arquivo já existe e deleta o mesmo
	cArqBkp:="NOTSAIDA.DBF"
	If File(cArqBkp)
		Ferase(cArqBkp)
	Endif
	//Cria Arquivo temporario
	dbcreate("NOTSAIDA.DBF",aStru1, "DBFCDXADS")
	//Trabalha apenas com o novo arquivo
	dbUseArea(.T.,"DBFCDXADS","NOTSAIDA","NOTSAIDA")
	IndRegua("NOTSAIDA","NOTSAIDA","Str(CTRC,6)+Str(NUM_NOTA,6)+SER_NOTA")
	AADD(aTrbs,{"NOTSAIDA","NOTSAIDA"})
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro das Notas Fiscais de Entrada 																			  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aStru2	:= {}
	cArq	:= ""
	AADD(aStru2,{"INSCRICAO"   	,"N",009,0})
	AADD(aStru2,{"NUM_NOTA"    	,"N",007,0})
	AADD(aStru2,{"SER_NOTA"    	,"C",TamSx3("DTC_SERNFC")[1],0})
	AADD(aStru2,{"EMISSAO"     	,"C",006,0})
	AADD(aStru2,{"VALTOTAL"    	,"N",015,2})
	AADD(aStru2,{"VALICM"      	,"N",013,2})
	AADD(aStru2,{"ICMSUBST"    	,"N",013,2})
	AADD(aStru2,{"CGCEMIT"     	,"C",014,0})
	AADD(aStru2,{"RAZAOSOC"    	,"C",046,0})
	AADD(aStru2,{"INSCEMIT"    	,"C",017,0})
	AADD(aStru2,{"UFEMIT"    	, "C",002,0})
	AADD(aStru2,{"SDOC"    		,"C",002,0})
	
	//Verifica se o arquivo já existe e deleta o mesmo
	cArqBkp:="ROMANEIO.DBF"
	If File(cArqBkp)
		Ferase(cArqBkp)
	Endif
	//Cria Arquivo temporario
	dbcreate("ROMANEIO.DBF",aStru2, "DBFCDXADS")
	//Trabalha apenas com o novo arquivo
	dbUseArea(.T.,"DBFCDXADS","ROMANEIO","ROMANEIO")
	IndRegua("ROMANEIO","ROMANEIO","Str(NUM_NOTA,7)+SER_NOTA")
	AADD(aTrbs,{"ROMANEIO","ROMANEIO"})
EndIf

Return (aTrbs)

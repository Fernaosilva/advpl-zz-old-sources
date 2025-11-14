#INCLUDE "TOTVS.CH"
#INCLUDE "TBICONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบFuncao    ณRHIMP15          บAutor  ณLeandro Drumond     บ Data ณ 08/12/2012 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณResponsavel em Processar a Importacao dos dados de Ferias         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณfName  - Nome do Arquivo 						                   	บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑณ27/12/2013 ณDaniel .A.Braga ณ   TIEAUHณ - Acerto nos valores monetarios      ณฑฑ
ฑฑณ           ณ                ณ         ณ                                      ณฑฑ
ฑฑณ			  ณ				   ณ         ณAdicionando AllTrim no campo de Filialณฑฑ
ฑฑณ			  ณ				   ณ         ณAdicionando mensagem quando nใo       ณฑฑ
ฑฑณ           ณ				   ณ         ณencontra a emp/filial                 ณฑฑ
ฑฑณ12/03/2014 ณSidney O.       ณ   TIIOHOณRemovido o tratamento da SRD. Valores ณฑฑ
ฑฑณ           ณ                ณ         ณserao lancados no migrador da folha   ณฑฑ
ฑฑณ12/01/2015 ณL.Trombini      ณ   TPK883ณAjustado tratamento de migra็ใo por   ณฑฑ
ฑฑณ           ณ                ณ         ณvarios periodos  divididos em arquivosณฑฑ
ฑฑณ           ณ                ณ         ณanuais ou mensais de acordo com a geraณฑฑ
ฑฑณ           ณ                ณ         ณ็ใo no sistema Logix                  ณฑฑ
ฑฑ11/08/2015  ณ Luํs Trombini   ณ TTBOQP ณ Nova carga dos fontes de integra็ใo 	 ฑฑ
ฑฑ            ณ                 ณ        ณ Logix Protheus.						 ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RHIMP15(fName)
Local aGrvCpo	 	:= Array(4,0)
Local aCampos		:= {}
Local aFuncImp		:= {}
Local aPDImp		:= {}
Local cBuffer       := ""
Local cEmpAux   	:= ""
Local cFilAux    	:= ""
Local cEmpSMO		:= ""
Local cFilSMO		:= ""
Local cMatImp		:= ""
Local cTipo			:= ""
Local cDescErro		:= ""
Local cEmpOri    	:= "##"
Local cFilOri		:= "##"
Local lIncluiu 		:= .F.
Local nCount        := 0

Private aErro 		:= {}
Private lPicFormat  := 	(Upper(GetSrvProfString("PictFormat", "DEFAULT")) == "DEFAULT")

/*Ordem dos campos no array que sera montado com base na linha do TXT ferias_logix.unl 
01 - IDENTIFICADOR = 1 (Cabecalho)
02 - * - Empresa Protheus
03 - RH_FILIAL 	- Filial Protheus
04 - RH_MAT 	- Matrํcula
05 - RH_DATABAS	- Inicio do Periodo Aquisitivo
06 - RH_DBASEAT	- Fim do Periodo Aquisitivo
07 - RH_DFALTAS	- Dias de Falta
08 - RH_DFERIAS	- Dias de Gozo
09 - RH_DABONPE	- Dias de Abono
10 - RH_DATAINI	- Data Inicio de Gozo
11 - RH_DATAFIM - Data Final de Gozo
12 - RH_TIPCAL 	- Tipo do cแlculo de ferias
13 - RH_PERC13S - Percentual Adiantamento de 13o Salario
14 - RH_DIALREM	- Dias de Licenca Remunerada - 1o Mes
15 - RH_DIALRE1	- Dias de Licenca Remunerada - 2o Mes
16 - RH_SALMES	- Salario Mes
17 - RH_SALDIA	- Salario Dia
18 - RH_SALHRS	- Salario Hora
19 - RH_DTRECIB - Data do Recibo de Ferias
20 - RH_DTAVISO - Data do Aviso de Ferias

// Excluido - Essas mesmas informacoes vem na folha e estavam 
//            sendo lancadas em duplicidade
01 - IDENTIFICADOR = 2 (Itens)
02 - * - Empresa Protheus
03 - RD_FILIAL 	- Filial Protheus
04 - RD_MAT 	- Matrํcula
05 - RD_PD		- Verba
06 - RD_DATARQ	- Data de Referencia
07 - RD_CC		- Centro de Custos
08 - RD_TIPO1	- Tipo de Verba
09 - RD_HORAS 	- Quantidade Calculada
10 - RD_VALOR 	- Valor da Verba
11 - RD_DATPGT  - Data de Processamento
12 - RR_DATAPAG	- Data de Pagamento
13 - RD_DEPTO   - Departamento
14 - RD_ITEM    - ITEM
15 - RD_INSS 	- Incidencia INSS
16 - RD_IR   	- Incidencia IR
17 - RD_FGTS	- Incidencia FGTS

01 - IDENTIFICADOR = 3 (Periodo aquisitivo)
02 - * - Empresa Protheus
03 - RF_FILIAL 	- Filial Protheus
04 - RF_MAT 	- Matricula
05 - RF_ADMISSA - Data de Admissใo
06 - RF_DATABAS - Data do Perํodo Aquisitivo em aberto
07 - RF_DFERANT - Dias de F้rias jแ antecipadas
08 - RF_PERC13S - Percentual de 13บ Salแrio
09 - RF_TEMABPE - Possui abono na Programa็ใo
10 - RF_DATAINI - Data de Inํcio da 1ช Programa็ใo
11 - RF_DFEPRO1 - Quantidade de Dias de Gozo da 1ช Programa็ใo
12 - RF_DABPRO1 - Quantidade de Dias de Abono da 1ช Programa็ใo
*/

nCount := U_RIM01Line(fName)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Numero de registros a importar                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua(nCount)

FT_FUSE(fName)
FT_FGOTOP()

While !FT_FEOF()
	cBuffer := FT_FREADLN()
	
	aLinha := {}
	aLinha := Separa(cBuffer,"|") //Distribui os itens no array
	
	cTipo	  := aLinha[1]
	
	cEmpAux   := aLinha[2]
	
	cFilAux   := aLinha[3]
	
	If Empty(cFilAux)
		cFilAux := "  "
	EndIf
	
	If cEmpAux <> cEmpOri .or. cFilAux <> cFilOri
		
		If cEmpAux <> cEmpOri .and. !Empty(aGrvCpo[1])
			//fGrvFer(aGrvCpo)
			aGrvCpo	 := Array(4,0)
		EndIf		

		lExiste:= .F.
		dbSelectArea("SM0")
		dbGoTop()
		
		RpcClearEnv()
		OpenSm0Excl()
		
		While ! Eof()
			cEmpSMO := SM0->M0_CODIGO
			cFilSMO := SM0->M0_CODFIL

			If cEmpSMO == cEmpAux .AND. (Empty(cFilAux) .OR. allTrim(cFilAux) == allTrim(cFilSMO))
				lExiste = .T.
				Exit
			EndIf
			SM0->(dbSkip())
		EndDo
		
		If lExiste == .T.
			RpcSetType(3)
			PREPARE ENVIRONMENT EMPRESA (cEmpSMO) FILIAL (cFilSMO) MODULO "GPE" USER "ADMIN" FUNNAME "GPEA250"
			CHKFILE("SRA")
			CHKFILE("SRV")
			CHKFILE("SRR")
			CHKFILE("SRF")
			CHKFILE("SRH")
			CHKFILE("SR8")
			
			SRV->(DbSetOrder(1))
	        if MsgYesNo("Apaga Importa็ใo de Movimento Anterior?")		
//			If MsgYesNo("Apaga importa็ใo de Movimento Anterior?")
				fDelMov('SRR')	//Exclui todos os registros tipo R (RR_TIPO2) da SRR
				fDelMov('SRH')	//Exclui todos os registros da SRG
				fDelMov('SRF')	//Exclui todos os registros da SRF
			EndIf	
		Else
			lIncluiu := .F.
			cDescErro := "F้rias cujo c๓digo da empresa igual a " + AllTrim(cEmpAux)+'/'+ AllTrim(cFilAux)+" nใo foram importados."
			aAdd(aErro,cDescErro)
		EndIf
	EndIf
	
	If lExiste == .T.
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Incrementa a regua                                                  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		lIncluiu := .T.
		
		cMatImp	 := aLinha[4] + Space(TAMSX3('RA_MAT')[1]-Len(aLinha[4]))
		
		If !(SRA->(DbSeek(xFilial("SRA")+cMatImp)))
			If !Empty(aFuncImp)
				If aScan(aFuncImp,  { |x|  X[1]+X[2]+X[3] == cEmpAux + cFilAux + cMatImp }) == 0
					aAdd(aFuncImp, {cEmpAux,cFilAux,cMatImp})
				EndIf
			Else
				aAdd(aFuncImp,{cEmpAux,cFilAux,cMatImp})
			EndIf
			lIncluiu := .F.
		EndIf
		
		If cTipo == "2"

			cVerbImp := aLinha[5] + Space(3-Len(aLinha[5]))
			
			If !SRV->(DbSeek(xFilial("SRV")+cVerbImp))
				If !Empty(aPDImp)
					If aScan(aPDImp,  { |x|  X[1]+X[2]+X[3] == cEmpAux + cFilAux + aLinha[5] }) == 0
						aAdd(aPDImp, {cEmpAux,cFilAux,aLinha[5]})
					EndIf
				Else
					aAdd(aPDImp,{cEmpAux,cFilAux,aLinha[5]})
				EndIf
				lIncluiu := .F.
			EndIf
		EndIf		
		
		If lIncluiu 
			
			If cTipo == "1"
//				aCampos := {}
				DbselectArea("SRH")
				RecLock("SRH",.T.)
				
				repl RH_FILIAL  with xFilial('SRH')
				repl RH_MAT     with cMatImp
				repl RH_DATABAS with CtoD(aLinha[5])
				repl RH_DBASEAT with CtoD(aLinha[6])
				repl RH_DFALTAS with fValidValue(aLinha[7])
				repl RH_DFERIAS with fValidValue(aLinha[8])
				repl RH_DABONPE with fValidValue(aLinha[9])
				repl RH_DATAINI with CtoD(aLinha[10])
				repl RH_DATAFIM with CtoD(aLinha[11])
				repl RH_TIPCAL  with aLinha[12]
				repl RH_PERC13S with fValidValue(aLinha[13])
				repl RH_DIALREM with fValidValue(aLinha[14])
				repl RH_DIALRE1 with fValidValue(aLinha[15])
				repl RH_SALMES  with fValidValue(aLinha[16])
				repl RH_SALDIA  with fValidValue(aLinha[17])
				repl RH_SALHRS  with fValidValue(aLinha[18])
				repl RH_DFERVEN with 0
				repl RH_DTRECIB with CtoD(aLinha[19])
				repl RH_DTAVISO with CtoD(aLinha[20])
				repl RH_MEDATU  with 'S'
				MsUnLock()
				DbselectArea("SRH")
				DbSeek(xFilial("SRH")+ cMatImp) //aCampos[nX,nY,2,2]))
				fGFerSR8( CtoD(aLinha[10]), CtoD(aLinha[11]) )
				
				
/*				aAdd(aCampos,{'RH_FILIAL',xFilial('SRH'),'SRH'})
				aAdd(aCampos,{'RH_MAT',cMatImp,'SRH'})
				aAdd(aCampos,{'RH_DATABAS',CtoD(aLinha[5]),'SRH'})
				aAdd(aCampos,{'RH_DBASEAT',CtoD(aLinha[6]),'SRH'})
				aAdd(aCampos,{'RH_DFALTAS',fValidValue(aLinha[7]),'SRH'})
				aAdd(aCampos,{'RH_DFERIAS',fValidValue(aLinha[8]),'SRH'})
				aAdd(aCampos,{'RH_DABONPE',fValidValue(aLinha[9]),'SRH'})
				aAdd(aCampos,{'RH_DATAINI',CtoD(aLinha[10]),'SRH'})
				aAdd(aCampos,{'RH_DATAFIM',CtoD(aLinha[11]),'SRH'})
				aAdd(aCampos,{'RH_TIPCAL',aLinha[12],'SRH'})
				aAdd(aCampos,{'RH_PERC13S',fValidValue(aLinha[13]),'SRH'})
				aAdd(aCampos,{'RH_DIALREM',fValidValue(aLinha[14]),'SRH'})
				aAdd(aCampos,{'RH_DIALRE1',fValidValue(aLinha[15]),'SRH'})
				aAdd(aCampos,{'RH_SALMES',fValidValue(aLinha[16]) ,'SRH'})
				aAdd(aCampos,{'RH_SALDIA',fValidValue(aLinha[17]) ,'SRH'})
				aAdd(aCampos,{'RH_SALHRS',fValidValue(aLinha[18]) ,'SRH'})
				aAdd(aCampos,{'RH_DFERVEN',0,'SRH'})
				aAdd(aCampos,{'RH_DTRECIB',CtoD(aLinha[19]),'SRH'}) 
				aAdd(aCampos,{'RH_DTAVISO',CtoD(aLinha[20]),'SRH'})				
				
				aAdd(aCampos,{'RH_MEDATU','S','SRH'})
				
				aAdd(aGrvCpo[1] , aCampos) */
				MsUnLock()
			ElseIf cTipo == "2"
	    		nSeqSRR := fFindSeqSRR(cFilAux,cVerbImp,cMatImp,dtos(ctod(aLinha[12])))		    
				If !(cVerbImp == "M09")
//					aCampos  := {}
					DbselectArea("SRR")
					RecLock("SRR",.T.)
				
					repl RR_FILIAL  with xFilial('SRR')	
					repl RR_MAT     with cMatImp
					repl RR_PD      with cVerbImp
					repl RR_TIPO1   with aLinha[8]
					repl RR_HORAS   with fValidValue(aLinha[9])
					repl RR_VALOR   with fValidValue(aLinha[10])
					repl RR_DATA    with CtoD(aLinha[12])	
					repl RR_DATAPAG with CtoD(aLinha[11])
					repl RR_CC      with aLinha[7]
					repl RR_ITEM    with aLinha[14]
					repl RR_TIPO2   with 'K'
					repl RR_TIPO3   with 'F'
					repl RR_SEQ     With AllTrim(STR(nSeqSRR))
									
/*					aAdd(aCampos,{'RR_FILIAL',xFilial('SRR'),'SRR'})
					aAdd(aCampos,{'RR_MAT',cMatImp,'SRR'})
					aAdd(aCampos,{'RR_PD',cVerbImp,'SRR'})
					aAdd(aCampos,{'RR_TIPO1',aLinha[8],'SRR'})
					aAdd(aCampos,{'RR_HORAS',fValidValue(aLinha[9]) ,'SRR'})
					aAdd(aCampos,{'RR_VALOR',fValidValue(aLinha[10]),'SRR'})
					aAdd(aCampos,{'RR_DATA',CtoD(aLinha[12]),'SRR'})
					aAdd(aCampos,{'RR_DATAPAG',CtoD(aLinha[11]),'SRR'})
					aAdd(aCampos,{'RR_CC',aLinha[7],'SRR'})
					aAdd(aCampos,{'RR_ITEM',aLinha[14],'SRR'})
					aAdd(aCampos,{'RR_TIPO2','K','SRR'})
					aAdd(aCampos,{'RR_TIPO3','F','SRR'})
					
					aAdd(aGrvCpo[2],aCampos) */
					MsUnLock()
				EndIf

			ElseIf cTipo == "3"
//				aCampos := {}
				
				DbselectArea("SRF")
				RecLock("SRF",.T.)
	
				repl RF_FILIAL    with xFilial('SRF')
				repl RF_MAT       with cMatImp	
//				repl RF_ADMISSA   with CtoD(aLinha[5])
				repl RF_DATABAS   with CtoD(aLinha[6])
				repl RF_DFERANT   with If(lPicFormat,Val(STRTRAN(aLinha[7],',','.')),Val(STRTRAN(aLinha[7],'.',',')))
				repl RF_PERC13S   with If(lPicFormat,Val(STRTRAN(aLinha[8],',','.')),Val(STRTRAN(aLinha[8],'.',',')))
				repl RF_TEMABPE   with aLinha[9]
				repl RF_DATAINI   with CtoD(aLinha[10])
				repl RF_DFEPRO1   with If(lPicFormat,Val(STRTRAN(aLinha[11],',','.')),Val(STRTRAN(aLinha[11],'.',',')))
				repl RF_DABPRO1   with If(lPicFormat,Val(STRTRAN(aLinha[12],',','.')),Val(STRTRAN(aLinha[12],'.',',')))
				
/*				aAdd(aCampos,{'RF_FILIAL',xFilial('SRF'),'SRF'})
				aAdd(aCampos,{'RF_MAT',cMatImp,'SRF'})
				aAdd(aCampos,{'RF_ADMISSA',CtoD(aLinha[5]),'SRF'})
				aAdd(aCampos,{'RF_DATABAS',CtoD(aLinha[6]),'SRF'})
				aAdd(aCampos,{'RF_DFERANT',If(lPicFormat,Val(STRTRAN(aLinha[7],',','.')),Val(STRTRAN(aLinha[7],'.',','))),'SRF'})
				aAdd(aCampos,{'RF_PERC13S',If(lPicFormat,Val(STRTRAN(aLinha[8],',','.')),Val(STRTRAN(aLinha[8],'.',','))),'SRF'})
				aAdd(aCampos,{'RF_TEMABPE',aLinha[9],'SRF'})
				aAdd(aCampos,{'RF_DATAINI',CtoD(aLinha[10]),'SRF'}) 
				aAdd(aCampos,{'RF_DFEPRO1',If(lPicFormat,Val(STRTRAN(aLinha[11],',','.')),Val(STRTRAN(aLinha[11],'.',','))),'SRF'})
				aAdd(aCampos,{'RF_DABPRO1',If(lPicFormat,Val(STRTRAN(aLinha[12],',','.')),Val(STRTRAN(aLinha[12],'.',','))),'SRF'})
				
				aAdd(aGrvCpo[3],aCampos) */
				
				MsUnLock() 
			EndIf
			
		EndIf

	EndIf
	
	IncProc()
	
	FT_FSKIP()
	
	cEmpOri  := cEmpAux
	cFilOri  := cFilAux
	
EndDo

/* If !Empty(aGrvCpo[1])
	fGrvFer(aGrvCpo)
EndIf */

If !Empty(aFuncImp)
	aSort( aFuncImp ,,, { |x,y| x[1]+x[2]+X[3] < y[1]+Y[2]+Y[3] } )
	For nCount := 1 to Len(aFuncImp)
		cDescErro := "F้rias: " + AllTrim(aFuncImp[nCount,1]) + '/' + AllTrim(aFuncImp[nCount,2]) + '/' + AllTrim(aFuncImp[nCount,3]) + " - Funcionแrio nใo encontrado. Registros de f้rias nใo foram importados."
		aAdd(aErro,cDescErro)
	Next nCount
EndIf

If !Empty(aPDImp)
	aSort( aPDImp ,,, { |x,y| x[1]+x[2]+X[3] < y[1]+Y[2]+Y[3] } )
	For nCount := 1 to Len(aPDImp)
		cDescErro := "F้rias: " + AllTrim(aPDImp[nCount,1]) + '/' + AllTrim(aPDImp[nCount,2]) + '/' + AllTrim(aPDImp[nCount,3]) + " - Verba nใo cadastrada."
		aAdd(aErro,cDescErro)
	Next nCount
EndIf

U_RIM01ERA(aErro)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Libera o arquivo                                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FT_FUSE()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณfGrvFer   บAutor  ณLeandro Drumond     บ Data ณ  08/12/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava os dados nas tabelas SRH, SRR e SRF                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fGrvFer(aCampos)
Local cAlias	:= ''
Local nX 		:= 0
Local nY		:= 0
Local nZ		:= 0

Begin Transaction
	
	For nX := 1 to Len(aCampos)
		If Len(aCampos[nX]) > 0
			cAlias := aCampos[nX,1,1,3]
			DbSelectArea(cAlias)
			
			For nY := 1 to Len(aCampos[nX])
				If cAlias == "SRR"
					DbSetOrder(RetOrdem(cAlias,"RR_FILIAL+RR_MAT+RR_TIPO3+DTOS(RR_DATA)+RR_PD+RR_CC"))
					If Dbseek(aCampos[nX,nY,1,2]+ aCampos[nX,nY,2,2]+aCampos[nX,nY,12,2]+DtoS(aCampos[nX,nY,7,2])+aCampos[nX,nY,3,2]+aCampos[nX,nY,9,2])
						RecLock(cAlias,.F.)
						RR_HORAS += aCampos[nX,nY,5,2]
						RR_VALOR += aCampos[nX,nY,6,2]
						MsUnLock()
						Loop
					EndIf
				EndIf
				RecLock(cAlias,.T.)
				For nZ := 1 to Len(aCampos[nX,nY])
					&(aCampos[nX,nY,nZ,1]) := aCampos[nX,nY,nZ,2]
				Next nZ
				MsUnLock()
				If cAlias == "SRH"
					SRA->(DbSeek(xFilial("SRA")+aCampos[nX,nY,2,2]))
					fGFerSR8(aCampos[nX,nY,8,2], aCampos[nX,nY,9,2])
				EndIf
			Next nY
		EndIf
	Next nX

End Transaction

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณfDelMov   บAutor  ณLeandro Drumond     บ Data ณ  21/11/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApaga os dados da SRG, SRR e SRF                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fDelMov(cAlias)
Local cQuery := ''

cQuery := " DELETE FROM " + InitSqlName(cAlias) + " "
If cAlias == "SRR"
	cQuery += " WHERE RR_TIPO2 = 'K' AND RR_FILIAL = '" + xFilial("SRR") + "' "
EndIf
If cAlias == "SRH"
	cQuery += " WHERE RH_FILIAL = '" + xFilial("SRH") + "' "
EndIf
If cAlias == "SRF"
	cQuery += " WHERE RF_FILIAL = '" + xFilial("SRF") + "' "
EndIf
			
TcSqlExec( cQuery )

TcRefresh( InitSqlName(cAlias) )

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณfDelMov   บAutor  ณEdna Dalfovo     บ Data ณ  08/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณIncrementa a sequencia da tabela SRD.                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fFindSeqSRR(cFilAux,cPdAux,cMatAux, cDtArqAx)
Local cAliasAux := "QTABAUX"
Local cWhere	:= ''
Local nRet 		:= 0

cWhere += "%"
cWhere += " SRR.RR_FILIAL     = 	'" + cFilAux    + "' "
cWhere += " AND SRR.RR_PD     = 	'" + cPdAux     + "' "
cWhere += " AND SRR.RR_MAT    = 	'" + cMatAux    + "' "
cWhere += " AND SRR.RR_DATA  = 	'" + cDtArqAx   + "' "
cWhere += "%"

BeginSql alias cAliasAux
	SELECT MAX(RR_SEQ) SEQMAX
	FROM %table:SRR% SRR
 	    WHERE 		%exp:cWhere% AND
					SRR.%NotDel%
EndSql

If Val((cAliasAux)->SEQMAX) > 0
	nRet := Val((cAliasAux)->SEQMAX) + 1
Else
	nRet := 1
EndIf

(cAliasAux)->(DbCloseArea())

Return nRet

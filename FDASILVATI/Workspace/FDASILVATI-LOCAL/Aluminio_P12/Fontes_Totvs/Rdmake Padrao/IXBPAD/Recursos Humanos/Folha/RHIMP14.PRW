#INCLUDE "TOTVS.CH"
#INCLUDE "TBICONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³RHIMP14          ºAutor  ³Leandro Drumond     º Data ³ 21/11/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Responsavel em Processar a Importacao das rescisoes (Dados de     º±±
±±º          ³rescisao e folha de rescisao )                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integracao do Modulo de RH dos Sistemas Logix X Protheus.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³fName  - Nome do Arquivo 						                   	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³                   Chamado:                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±27/12/201 3³ Daniel .A.Braga  ³TIEAUH ³ Acerto nos valores monetários			 ±±
±±                              ³       ³ Adicionando AllTrim no campo de Filial ±±
±±								³	   	³ dicionando mensagem quando não encontra±±
±±					      		³		³ A a emp/filial  						 ±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±15/06/2014  ³ Luis Trombini   ³  		 ³ Ajuste eSocial						 ±±
±±27/10/2014  ³ Gustavo M.	    ³  		 ³ Melhoria de Perfomance.				 ±±
±±³12/01/2015 ³L.Trombini       ³ TPK883 ³Ajustado tratamento de migração por   ³±±
±±³           ³                 ³        ³varios periodos  divididos em arquivos³±±
±±³           ³                 ³        ³anuais ou mensais de acordo com a gera³±±
±±³           ³                 ³        ³ção no sistema Logix                  ³±±
±±18/11/14 	  ³Luis Trombini	³  	     ³Melhoria de Perfomance e data geração ³±±
±±11/08/2015  ³ Luís Trombini   ³ TTBOQP ³ Nova carga dos fontes de integração 	 ±±
±±            ³                 ³        ³ Logix Protheus.						 ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function RHIMP14(fName)
Local aGrvCpo	 	:= Array(4,0)
Local aCampos		:= {}
Local aFuncImp		:= {}
Local aTpRescImp	:= {}
Local aPDImp		:= {}	
Local aFuncNot		:= {}
Local cBuffer       := ""
Local cEmpAux   	:= ""
Local cFilAux    	:= ""
Local cEmpSMO		:= ""
Local cFilSMO		:= ""
Local cMatImp		:= ""
Local cTpRescImp	:= ""
Local cTipo			:= ""
Local cDescErro		:= ""
Local cEmpOri    	:= "##"
Local cFilOri		:= "##"
Local lIncluiu 		:= .F.
Local nCount        := 0
Local nX			:= 0
Local nSeqSRD		:= 0

PRIVATE aErro := {}
Private lPicFormat  := 	(Upper(GetSrvProfString("PictFormat", "DEFAULT")) == "DEFAULT")
Private c_TPAVIS := " "    
Private dproj := CtoD("  /  /  ")
Private maviso := .F.

/*Ordem dos campos no array que sera montado com base na linha do TXT rescisao_logix.unl
01 - Tipo = 1
02 - * - Empresa Protheus
03 - RG_FILIAL 	- Filial Protheus
04 - RG_MAT 	- Matrícula
05 - RG_TIPORES	- Tipo de Rescisao
06 - RG_DATDEM 	- Data de Demissao
07 - RG_DATHOM	- Data de Homologacao
08 - RG_DTAVISO	- Data do Aviso Previo
09 - RG_DAVISO 	- Dias de Aviso Previo
10 - RG_NORMAL 	- Horas Normais de Trabalho
11 - RG_DESCANS - Horas de DSR
12 - RG_SALMES 	- Salario Mensal
13 - RG_SALHORA - Salario Hora
14 - RG_SALDIA 	- Salario Dia
15 - RG_TPAVISO	- Tipo Aviso de Demissao
16 - RG_DFERVEN	- Dias de Ferias Vencidas
17 - RG_DFERPRO	- Dias de Ferias Proporcionais
18 - RG_DTGERAR - Data Geração Rescisao

01 - Tipo = 2
02 - * - Empresa Protheus
03 - RD_FILIAL 	- Filial Protheus
04 - RD_MAT 	- Matrícula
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
*/

nCount := U_RIM01Line(fName)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Numero de registros a importar                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

 	dbSelectArea("SM0")
	
	If Empty(cFilAux)
		cFilAux := Space(Len(SM0->M0_CODFIL))
	EndIf
	

	If cEmpAux <> cEmpOri .or. cFilAux <> cFilOri

				
		aFuncNot := {}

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
			CHKFILE("SRG")
			CHKFILE("SRD")
			CHKFILE("SRC")
			CHKFILE("SRX")
			CHKFILE("SRR")
			CHKFILE("RFY")
			
			SRV->(DbSetOrder(1))
			If MsgYesNo("Apaga importação de Movimento Anterior?")
				fDelMov('SRR')	//Exclui todos os registros tipo R (RR_TIPO2) da SRR
				fDelMov('SRD')  //Exclui todos os registros tipo R (RD_TIPO2) da SRD
				fDelMov('SRG')	//Exclui todos os registros da SRG
				fDelMov('RFY')	//Exclui todos os registros da RFY
			Endif	
		Else
			lIncluiu := .F.
			cDescErro := "Recisões cujo código da empresa igual a " + AllTrim(cEmpAux)+'/'+ AllTrim(cFilAux)+" não foram importados."
			aAdd(aErro,cDescErro)
		EndIf
	EndIf

	If lExiste == .T.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Incrementa a regua                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

		If cTipo == "1"
			cTpRescImp := aLinha[5]
			If !(SRX->(dbSeek( xFilial( "SRX" ) + "32" + cTpRescImp )))
				If !Empty(aTpRescImp)
					If aScan(aTpRescImp,  { |x|  X[1]+X[2]+X[3] == cEmpAux + cFilAux + aLinha[5] }) == 0
						aAdd(aTpRescImp, {cEmpAux,cFilAux,aLinha[5]})
					EndIf
				Else
					aAdd(aTpRescImp,{cEmpAux,cFilAux,aLinha[5]})
				EndIf
				aAdd(aFuncNot,{cFilAux,cMatImp})
				lIncluiu := .F.
			EndIf
		Else

			If !(aScan(aFuncNot,  { |x|  X[1]+X[2] == cFilAux + cMatImp }) == 0)
				lIncluiu := .F.
			Else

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
		EndIf

		If lIncluiu
		
			If cTipo == "1"
			   
				DbSelectArea("SRG")
				RecLock("SRG",.T.)
				repl rg_filial with xFilial('SRG')
				repl rg_Mat with cMatImp
				repl rg_tipores with cTPrescImp
				repl rg_datadem with CtoD(aLinha[6])
				repl rg_datahom with CtoD(aLinha[7])
				repl rg_dtgerar with CtoD(aLinha[18])
				if CtoD(aLinha[8]) == Ctod("  /  /  ")
				  repl rg_dtaviso with CtoD(aLinha[6])
				else  
				  repl rg_dtaviso with CtoD(aLinha[8])
				Endif  
				repl rg_daviso  with fValidValue(aLinha[9])
				repl rg_normal  with fValidValue(aLinha[10])
				repl rg_descans with fValidValue(aLinha[11])
				repl rg_salmes  with fValidValue(aLinha[12])
				repl rg_salhora with fValidValue(aLinha[13])
				repl rg_saldia  with fValidValue(aLinha[14])
				repl rg_tpaviso with aLinha[15]
				repl rg_dferven with fValidValue(aLinha[16])
				repl rg_dferpro with fValidValue(aLinha[17])
				repl rg_medatu  With "S"
				repl rg_efetiva with "S"
				
				MsUnLock()
				
				c_TPAVIS := aLinha[15] 
				dproj := CtoD(aLinha[8])
	           	dProj := dproj + fValidValue(aLinha[9])
	           	
	           	IF C_TPAVIS $ "T,D" .and. !Empty(aLinha[8])
	            	
    	        	If c_tpavis == "T"
        	    	   c_tip:= "1"
            		Else
            		   c_tip:= "4"
            		Endif   

               		if CtoD(aLinha[8]) == Ctod("  /  /  ")
						MCHAVE := xFilial('RFY')+cMatImp+DTOS(CtoD(aLinha[6]))
					else  
                   		MCHAVE := xFilial('RFY')+cMatImp+DTOS(CtoD(aLinha[8]))
					Endif	
                    
                   	DbSelectArea("RFY")
				    
			    	if !dbseek(mchave)
						RecLock("RFY",.T.)
					
						repl rfy_filial with xFilial('RFY')
						repl rfy_mat    with cMatImp
						repl rfy_tpavis with c_tip
				    	if CtoD(aLinha[8]) == Ctod("  /  /  ")
					  		repl rfy_dtasvp with CtoD(aLinha[6])
						else  
							repl rfy_dtasvp with CtoD(aLinha[8])
						Endif		
						repl rfy_diasav with fValidValue(aLinha[9]) 
						
						if CtoD(aLinha[8]) == Ctod("  /  /  ")
							repl rfy_dtpjav with CtoD(aLinha[6])
						ELSE
							repl rfy_dtpjav with dproj
						Endif	
						MsUnLock()
					Endif

					C_TPAVIS := " "

				EndIf  
	           	
			Else

     			nSeqSRD := fFindSeqSRD(cFilAux,cVerbImp,cMatImp,aLinha[6])
 	            
				DbSelectArea("SRD")
				RecLock("SRD",.T.)
	            
	            repl rd_filial with xFilial('SRD')
	            repl rd_mat    with cMatImp
	            repl rd_pd     with cVerbImp
	            repl rd_datarq with aLinha[6]
	            repl rd_mes    with SubStr(aLinha[6],5,2)
	            repl rd_cc     with aLinha[7]
	            repl rd_tipo1  with aLinha[8]
	            repl rd_horas  with fValidValue(aLinha[9])
	            repl rd_valor  with fValidValue(aLinha[10])
	            repl rd_datpgt with CtoD(aLinha[11])
				repl rd_dtref  with CtoD(aLinha[12])
	            repl rd_depto  with aLinha[13]
	            repl rd_item   with aLinha[14]
	            repl rd_inss   with aLinha[15]
	            repl rd_ir     with aLinha[16]
	            repl rd_fgts   with aLinha[17]
	            repl rd_tipo2  with "R"
	            repl rd_seq    with AllTrim(STR(nSeqSRD))
	            
				MSUnLock()
	
				DbSelectArea("SRR")
				RecLock("SRR",.T.)
				
				repl rr_filial  with xFilial('SRR')
				repl rr_mat     with cMatImp
				repl rr_pd      with cVerbImp
				repl rr_tipo1   with aLinha[8]
				repl rr_horas   with fValidValue(aLinha[9])
				repl rr_valor   with fValidValue(aLinha[10])
				repl rr_data    with CtoD(aLinha[11])
				repl rr_datapag with CtoD(aLinha[12])
				repl rr_cc      with aLinha[7]
				repl rr_item    with aLinha[14]
				repl rr_tipo2   with "R"
				repl rr_tipo3   with "R"
				repl rr_seq     with AllTrim(STR(nSeqSRD))
			
				MsUnLock()

			EndIf

		EndIf

	EndIf

	MSUnLock()
	IncProc()

	FT_FSKIP()

	cEmpOri  := cEmpAux
	cFilOri  := cFilAux

EndDo


If !Empty(aTpRescImp)
	aSort( aTpRescImp ,,, { |x,y| x[1]+x[2]+X[3] < y[1]+Y[2]+Y[3] } )
	For nCount := 1 to Len(aTpRescImp)
		cDescErro := "Rescisão: " + AllTrim(aTpRescImp[nCount,1]) + '/' + AllTrim(aTpRescImp[nCount,2]) + '/' + AllTrim(aTpRescImp[nCount,3]) + " - Tipo de Rescisão " + AllTrim(aTpRescImp[nCount,3]) + " não cadastrado no sistema Protheus. Deverá incluir este código no parâmetro 32 - Tipos de Rescisão.
		//U_RIM01ERR(cDescErro)
		aAdd(aErro,cDescErro)
	Next nCount
EndIf

If !Empty(aFuncImp)
	aSort( aFuncImp ,,, { |x,y| x[1]+x[2]+X[3] < y[1]+Y[2]+Y[3] } )
	For nCount := 1 to Len(aFuncImp)
		cDescErro := "Rescisão: " + AllTrim(aFuncImp[nCount,1]) + '/' + AllTrim(aFuncImp[nCount,2]) + '/' + AllTrim(aFuncImp[nCount,3]) + " - Funcionário não encontrado. Registros da folha de pagamento não foram importados."
		//U_RIM01ERR(cDescErro)
		aAdd(aErro,cDescErro)
	Next nCount
EndIf

If !Empty(aPDImp)
	aSort( aPDImp ,,, { |x,y| x[1]+x[2]+X[3] < y[1]+Y[2]+Y[3] } )
	For nCount := 1 to Len(aPDImp)
		cDescErro := "Rescisão: " + AllTrim(aPDImp[nCount,1]) + '/' + AllTrim(aPDImp[nCount,2]) + '/' + AllTrim(aPDImp[nCount,3]) + " - Verba não cadastrada."
		//U_RIM01ERR(cDescErro)
		aAdd(aErro,cDescErro)
	Next nCount
EndIf
U_RIM01ERA(aErro)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Libera o arquivo                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FT_FUSE()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fGrvResc  ºAutor  ³Leandro Drumond     º Data ³  21/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava os dados nas tabelas SRG, SRR e SRD.                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*Static Function fGrvResc(aCampos)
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
				RecLock(cAlias,.T.)
				For nZ := 1 to Len(aCampos[nX,nY])
					&(aCampos[nX,nY,nZ,1]) := aCampos[nX,nY,nZ,2]
				Next nZ
				MsUnLock()
			Next nY
		EndIf
	Next nX

End Transaction

Return Nil */

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fDelMov   ºAutor  ³Leandro Drumond     º Data ³  21/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Apaga os dados da SRG, SRR e SRD.                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fDelMov(cAlias)
Local cQuery := ''

cQuery := " DELETE FROM " + InitSqlName(cAlias) + " "
If cAlias == "SRD"
	cQuery += " WHERE RD_TIPO2 = 'R' AND RD_FILIAL = '" + xFilial("SRD") + "' "
EndIf
If cAlias == "SRR"
	cQuery += " WHERE RR_TIPO2 = 'R' AND RR_FILIAL = '" + xFilial("SRR") + "' "
EndIf
If cAlias == "SRG"
	cQuery += " WHERE RG_FILIAL = '" + xFilial("SRG") + "' "
EndIf

If cAlias == "RFY"
	cQuery += " WHERE RFY_FILIAL = '" + xFilial("RFY") + "' "
EndIf

Alert('vai deletar resc ' + cAlias)

TcSqlExec( cQuery )

TcRefresh( InitSqlName(cAlias) )

Alert('deletou resc')

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fDelMov   ºAutor  ³Edna Dalfovo     º Data ³  08/05/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Incrementa a sequencia da tabela SRD.                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fFindSeqSRD(cFilAux,cPdAux,cMatAux, cDtArqAx)
Local cAliasAux := "QTABAUX"
Local cWhere	:= ''
Local nRet 		:= 0

cWhere += "%"
cWhere += " SRD.RD_FILIAL     = 	'" + cFilAux    + "' "
cWhere += " AND SRD.RD_PD     = 	'" + cPdAux     + "' "
cWhere += " AND SRD.RD_MAT    = 	'" + cMatAux    + "' "
cWhere += " AND SRD.RD_DATARQ = 	'" + cDtArqAx   + "' "
cWhere += "%"

BeginSql alias cAliasAux
	SELECT MAX(RD_SEQ) SEQMAX
	FROM %table:SRD% SRD
 	    WHERE 		%exp:cWhere% AND
					SRD.%NotDel%
EndSql

If Val((cAliasAux)->SEQMAX) > 0
	nRet := Val((cAliasAux)->SEQMAX) + 1
Else
	nRet := 1
EndIf

(cAliasAux)->(DbCloseArea())

Return nRet

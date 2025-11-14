#include "Protheus.ch" 
#include "Topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ  FFRetenc  บAutor  ณTiago Bizan		   บ      ณ    20/08/10 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina que faz a Query para os furmularios 01-146, 01-246,   บฑฑ
ฑฑบ          ณ 02-181 e 02-183(Reten็๕es)                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISCAL                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
User Function FFRetenc(aInf)
Local cQry1		:= ""
Local aStruRETC	:={} 
Local aStruRETN	:={}	
Local llErro	:= .T.
Local lConcept:= .F.
Local cArqTrabN	:=""
Local cArqTrabC	:="" 	
Local aArqTrab	:={}
Local aTRBRet1	:={}
Local aTRBRet2	:={}
Local clCGC		:=""
Local clLinha		:=""
Local clData		:="" 
Local cConcept	:=""
Local nI		:=0
Local nlLin		:=0
Local nValret := 0
Local nValBas := 0 
	
	If SubStr(dtos(MV_PAR01),1,6) <> SubStr(dtos(MV_PAR02),1,6) .or. (MV_PAR02 < MV_PAR01)  
		llErro := .F.			
	EndIF
	
	aadd(aArqTrab,llErro)
	//Formularios 01-146 e 01-246
	Aadd(aStruRETN,{"TIPDOCFIS" ,"C",02,0}) //Tipo Documento Responsavel FIscal
	Aadd(aStruRETN,{"PAISRESP"  ,"C",02,0}) //Pais do Responsavel
	Aadd(aStruRETN,{"DOCRESP"   ,"C",12,0}) //Documento do Responsavel
	Aadd(aStruRETN,{"FORMULARIO","C",05,0}) //Formulario
	Aadd(aStruRETN,{"PERDECLA"  ,"N",06,0}) //Periodo da Declaracao
	Aadd(aStruRETN,{"TIPDOCINF" ,"C",02,0}) //Tipo Documento Informado
	Aadd(aStruRETN,{"PAISINF"   ,"C",02,0}) //Pais Informado
	Aadd(aStruRETN,{"DOCINF"    ,"C",12,0}) //Documento de Informado
	Aadd(aStruRETN,{"DATAINF"   ,"N",06,0}) //Data da Informa็ใo
	Aadd(aStruRETN,{"LINHA"     ,"N",03,0}) //Linha
	Aadd(aStruRETN,{"IMPORTE"   ,"C",12,2}) //Importe

	cArqTrabN := CriaTrab(aStruRETN,.T.,'dbf')
	dbUseArea(.T.,"DBFCDX",cArqTrabN,'TRBRet1')	
	aAdd(aArqTrab,{cArqTrabN,'TRBRet1'})		
    
	//Formularios  02-183
	Aadd(aStruRETC,{"RUTINFANTE","C",12,0}) //RUT do Informante
	Aadd(aStruRETC,{"FORMULARIO","C",05,0}) //Formulario
	Aadd(aStruRETC,{"PERIODO"   ,"N",06,0}) //Periodo
	Aadd(aStruRETC,{"RUTINFADO" ,"C",12,2}) //RUT Informado
	Aadd(aStruRETC,{"FATURA"    ,"N",06,0}) //Factura
	Aadd(aStruRETC,{"LINHA"	    ,"N",03,0}) //Linha
	Aadd(aStruRETC,{"IMPORTE"   ,"C",12,2}) //Importe

	cArqTrabC := CriaTrab(aStruRETC,.T.,'dbf')
	dbUseArea(.T.,"DBFCDX",cArqTrabC,'TRBRet2')	
	aAdd(aArqTrab,{cArqTrabC,'TRBRet2'})		 
	
	If !llErro
		Alert("Verifique perํodo informado.")
	Else
		cQry1 := " Select A2_TP,A2_PAIS,A2_CGC,FE_RETENC,FE_TIPIMP,FE_CONCEPT,FE_VALBASE,FE_EMISSAO,FE_ESPECIE "
		cQry1 += " From " +RetSqlName("SFE")+" SFE "
		cQry1 += " Inner Join " +RetSqlName("SA2")+" SA2 "
		cQry1 += " ON SFE.FE_FORNECE = SA2.A2_COD "
		cQry1 += " AND SA2.D_E_L_E_T_ = '' " 
		cQry1 += " AND SA2.A2_FILIAL = '" +xFilial("SA2")+"' "
		cQry1 += " Where SFE.D_E_L_E_T_ = ''
		cQry1 += " AND SFE.FE_FILIAL = '" +xFilial("SFE")+"' "
		cQry1 += " AND SFE.FE_EMISSAO between '" + dtos(MV_PAR01) + "' and '" + dtos(MV_PAR02) + "'"
		IF aInf[1,1] == "02-183"
			cQry1 += " AND SFE.FE_TIPIMP IN ('IRA','RIV','RI2','PFI') "
        ElseIF aInf[1,1] == "01-146" 
	   		cQry1 += " AND SFE.FE_TIPIMP IN ('IRP') "		
		ElseIF aInf[1,1] == "01-246"		
			cQry1 += " AND SFE.FE_TIPIMP IN ('IRN') "
		EndIF
		cQry1 += " ORDER BY  A2_CGC,FE_CONCEPT,FE_EMISSAO "
		
		cQry1 := ChangeQuery(cQry1)
		
		TcQuery cQry1 New Alias "QRY1"	
		
		If aInf[1,1] == "01-146" .or. aInf[1,1] == "01-246"
			Qry1->(dbGotop())
			While Qry1->(!EOF())        
				If clCGC <> Qry1->A2_CGC .OR. clLinha <> Qry1->FE_CONCEPT .OR. SubStr(clData,1,6) <> SubStr(Qry1->FE_EMISSAO,1,6) 
				
					If (Qry1->FE_ESPECIE $ MVPAGANT + "/"+ MV_CPNEG)					
						nValret := (Qry1->FE_RETENC)* -1
					Else
						nValret := Qry1->FE_RETENC
					EndIf	
				
				  
					AADD(aTRBRet1,{aInf[1,2],aInf[1,3],aInf[1,4],SubStr(aInf[1,1],1,2) + ;
						SubStr(aInf[1,1],4,3),subStr(dtos(MV_PAR01),1,6),Iif(Qry1->A2_TP == "1","02","03"),;
						alltrim(Posicione("SYA",1,xFilial("SYA")+Qry1->A2_PAIS,"YA_SIGLA")),;
						Qry1->A2_CGC,subStr(dtos(MV_PAR01),1,6),Qry1->FE_CONCEPT,;
						nValret})
					
					Do Case
						Case AllTrim(Qry1->FE_CONCEPT) == '136'
							cConcept:= '336'
							lConcept:= .T.						
						Case AllTrim(Qry1->FE_CONCEPT) == '161'
							cConcept:= '361'
							lConcept:= .T.
						Case AllTrim(Qry1->FE_CONCEPT) == '171'
							cConcept:= '371'
							lConcept:= .T.
						otherwise
							lConcept:= .F.
					Endcase	
					
					If nlLin > 0
						nlLin:= len(aTRBRet1)
					Else
						nlLin +=1	
					EndIf	
					
					
					If (Qry1->FE_ESPECIE $ MVPAGANT + "/"+ MV_CPNEG)					
						nValBas := (Qry1->FE_VALBASE)* -1
					Else
						nValBas := Qry1->FE_VALBASE
					EndIf	
					
					
					If LConcept 	
						AADD(aTRBRet1,{aInf[1,2],aInf[1,3],aInf[1,4],SubStr(aInf[1,1],1,2) + ;
							SubStr(aInf[1,1],4,3),subStr(dtos(MV_PAR01),1,6),Iif(Qry1->A2_TP == "1","02","03"),;
							alltrim(Posicione("SYA",1,xFilial("SYA")+Qry1->A2_PAIS,"YA_SIGLA")),;
							Qry1->A2_CGC,subStr(dtos(MV_PAR01),1,6),cConcept,;
							nValBas})
					EndIf
				Else	
							
					If (Qry1->FE_ESPECIE $ MVPAGANT + "/"+ MV_CPNEG)					
						aTRBRet1[nlLin,11] -= Qry1->FE_RETENC
						If lConcept
							aTRBRet1[len(aTRBRet1),11] -= Qry1->FE_VALBASE
						EndIf
					Else
						aTRBRet1[nlLin,11] += Qry1->FE_RETENC
						If lConcept
							aTRBRet1[len(aTRBRet1),11] += Qry1->FE_VALBASE
						EndIf
					EndIf	
					
					
				EndIF
				clCGC	:= Qry1->A2_CGC 
				clLinha := Qry1->FE_CONCEPT
				clData	:= Qry1->FE_EMISSAO 
				Qry1->(DBSkip())
			EndDO
		ElseIF aInf[1,1] == "02-183" 
			Qry1->(dbGotop())
			While Qry1->(!EOF())
				If clCGC <> Qry1->A2_CGC .OR. clLinha <> Qry1->FE_CONCEPT .OR. SubStr(clData,1,6) <> SubStr(Qry1->FE_EMISSAO,1,6)   
					AADD(aTRBRet2,{aInf[1,4],SubStr(aInf[1,1],1,2) + SubStr(aInf[1,1],4,3),subStr(dtos(MV_PAR01),1,6),;
						Qry1->A2_CGC,subStr(dtos(MV_PAR01),1,6),Qry1->FE_CONCEPT,Qry1->FE_RETENC})
					nlLin +=1
				Else
					aTRBRet2[nlLin,7] += Qry1->FE_RETENC
				EndIF
				clCGC	:= Qry1->A2_CGC 
				clLinha := Qry1->FE_CONCEPT
				clData	:= Qry1->FE_EMISSAO 
				Qry1->(DBSkip())
			EndDO
		EndIF					
		If aInf[1,1] == "02-183" 
			For nI := 1 to len (aTRBRet2)
				If aTRBRet2[nI,7]>0
					dbSelectArea("TRBRet2")
					If RecLock("TRBRet2",.T.) 
						TRBRet2->RUTINFANTE := PadL(aTRBRet2[nI,1],12,"0")
						TRBRet2->FORMULARIO := aTRBRet2[nI,2]
						TRBRet2->PERIODO 	:= val(aTRBRet2[nI,3])
						TRBRet2->RUTINFADO	:= aTRBRet2[nI,4]
						TRBRet2->FATURA   	:= val(aTRBRet2[nI,5])
						TRBRet2->LINHA		:= val(aTRBRet2[nI,6])
						TRBRet2->IMPORTE	:= Padl(aTRBRet2[nI,7],12,"0")
					EndIf
				Endif
			Next nI				
		ElseIF aInf[1,1] == "01-146" .or. aInf[1,1] == "01-246"
			For nI := 1 to len (aTRBRet1)
					dbSelectArea("TRBRet1")
					If RecLock("TRBRet1",.T.)
						TRBRet1->TIPDOCFIS 	:= aTRBRet1[nI,1]'
						TRBRet1->PAISRESP  	:= aTRBRet1[nI,2]
						TRBRet1->DOCRESP 	:= PadL(aTRBRet1[nI,3],12,"0")
						TRBRet1->FORMULARIO	:= aTRBRet1[nI,4]
						TRBRet1->PERDECLA   := val(aTRBRet1[nI,5])
						TRBRet1->TIPDOCINF	:= aTRBRet1[nI,6]							
						TRBRet1->PAISINF	:= aTRBRet1[nI,7]			
						TRBRet1->DOCINF		:= Padl(aTRBRet1[nI,8],12,"0")
						TRBRet1->DATAINF 	:= val(aTRBRet1[nI,9])
						TRBRet1->LINHA		:= val(aTRBRet1[nI,10])
						TRBRet1->IMPORTE	:= Padl(aTRBRet1[nI,11],12," ") 
	            	EndIF
            	MsUnlock() 
     		Next nI
		EndIF				
	EndIF  	
Return(aArqTrab)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  FF218X  บAutor  ณTiago Bizan			               20/08/10 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina que faz a Query para os furmularios 02-181 e 02-183   บฑฑ
ฑฑบ          ณ (IVA's Percep็๕es)                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISCAL                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
User Function FF218X(aInf,alErro)	
	Local cQry2		:= ""
	Local aStruRETC	:={} 
	Local aStruRETN	:={}		
	Local clLivro	:=""
	Local cArqTrabC	:=""		
	Local cArqTrabN	:=""
	Local aArqTrab	:={}
	Local aTRBqry2	:={}
	Local aTRBqry1	:={}
	Local aImposto	:={}	
	Local clImposto	:=""
	Local nlLin		:=0
	Local nI			:=0
	Local nTotvalIt  := 0
	Local clCGC		:=""
	Local clCGC2		:=""
	Local cExIva		:= SuperGetMV("MV_DJ2181E",.T.,"504")
	Local nX 			:= 0
	Local ny 			:= 1
	Local aCampo    := {}
	Local aArea		:=getArea()
	
	DbSelectArea("SF3")
	RestArea(aArea)
		
	//Formularios 02-181 e 02-183
	Aadd(aStruRETC,{"RUTINFANTE","C",12,0}) //RUT do Informante
	Aadd(aStruRETC,{"FORMULARIO","C",05,0}) //Formulario
	Aadd(aStruRETC,{"PERIODO"   ,"N",06,0}) //Periodo
	Aadd(aStruRETC,{"RUTINFADO" ,"C",12,2}) //RUT Informado
	Aadd(aStruRETC,{"FATURA"    ,"N",06,0}) //Factura
	Aadd(aStruRETC,{"LINHA"	    ,"N",03,0}) //Linha
	Aadd(aStruRETC,{"IMPORTE"   ,"C",12,2}) //Importe
	
	cArqTrabC := CriaTrab(aStruRETC,.T.,'dbf')
	dbUseArea(.T.,"DBFCDX",cArqTrabC,'TRBqry2')	
	aAdd(aArqTrab,{cArqTrabC,'TRBqry2'})	
	
	//Formulario 02-176
	Aadd(aStruRETN,{"RUTCONTRIB"	,"C",12,0}) //RUT Contribuinte
	Aadd(aStruRETN,{"FORMULARIO"	,"C",04,0}) //Formulario
	Aadd(aStruRETN,{"PERIODO"   	,"N",06,0}) //Periodo
	Aadd(aStruRETN,{"LINHA"	    	,"C",12,0}) //Linha
	Aadd(aStruRETN,{"COMPLEMENT"	,"C",14,0}) //Complemento
	Aadd(aStruRETN,{"IMPORTE"   	,"C",22,5}) //Importe
	
	cArqTrabN := CriaTrab(aStruRETN,.T.,'dbf')
	dbUseArea(.T.,"DBFCDX",cArqTrabN,'TRBqry1')	
	aAdd(aArqTrab,{cArqTrabN,'TRBqry1'})
	
	If (alErro[1]) .AND. (aInf[1,1] == "02-181" .OR. aInf[1,1] == "02-176" )		
		aCampo:= U_VerCampo()
		cQry2 := " SELECT F3_EMISSAO,F3_TIPOMOV,F3_EXENTAS,F3_ESPECIE,"		
		For ny:=1 to Len(aCampo)
			If SF3->(FieldPos("F3_VALIMP"+ aCampo[ny]))> 0
				cQry2 += " F3_VALIMP"+ aCampo[ny] +","
			EndIf
		Next
		
		For ny:=1 to Len(aCampo)
			If SF3->(FieldPos("F3_CONCEP"+ aCampo[ny]))> 0
				cQry2 += " F3_CONCEP"+ aCampo[ny] +","
			EndIf
		Next		
		cQry2 += " A2_CGC,A2_TP,A2_PAIS,A2_TIPO,A1_TIPO,A1_TP,A1_CGC,F4_CALCIVA,F4_ATUATF, FC_IMPOSTO "		
		cQry2 += " FROM " +RetSqlName("SF3")+" SF3 "
		cQry2 += " INNER JOIN " +RetSqlName("SF4")+" SF4 "
		cQry2 += " ON F4_CODIGO=F3_TES "
		cQry2 += " AND F4_FILIAL = '" +xFilial("SF4")+"' "
		cQry2 += " AND SF4.D_E_L_E_T_='' "
		If aInf[1,1] == "02-181"
			cQry2 += " LEFT JOIN " +RetSqlName("SFC")+" SFC "
		Else
			cQry2 += " INNER JOIN " +RetSqlName("SFC")+" SFC "
		Endif 
		cQry2 += " ON  FC_TES=F3_TES "
		cQry2 += " AND FC_FILIAL = '" +xFilial("SFC")+"' "
	   	If aInf[1,1] == "02-181"
			cQry2 += " AND (SubString(FC_IMPOSTO,1,2) = 'IV' OR FC_IMPOSTO = 'PFR') "
			cQry2 += " AND FC_IMPOSTO <> 'IV6' "			
			cQry2 += " AND FC_IMPOSTO <> 'IV7' "			
			cQry2 += " AND FC_IMPOSTO <> 'IV8' "									
		ElseIF aInf[1,1] == "02-176"
			cQry2 += " AND FC_IMPOSTO = 'IV8' "	
		EndIF		
		cQry2 += " AND SFC.D_E_L_E_T_='' " 
		cQry2 += " Left JOIN " +RetSqlName("SA2")+" SA2 "
		cQry2 += " ON  A2_COD=F3_CLIEFOR "
		//Agrega MM
		cQry2 += " AND A2_LOJA=F3_LOJA "		
		//-
		cQry2 += " AND F3_TIPOMOV='C' "
		cQry2 += " AND A2_FILIAL = '" +xFilial("SA2")+"' "
		cQry2 += " AND SA2.D_E_L_E_T_='' "
		cQry2 += " Left JOIN " +RetSqlName("SA1")+" SA1 "
		cQry2 += " ON  A1_COD=F3_CLIEFOR "
		//Agrega MM
		cQry2 += " AND A1_LOJA=F3_LOJA "
		//--
		cQry2 += " AND F3_TIPOMOV='V' "
		cQry2 += " AND A1_FILIAL = '" +xFilial("SA1")+"' "
		cQry2 += " AND SA1.D_E_L_E_T_='' "
		cQry2 += " WHERE SF3.D_E_L_E_T_='' "
		If aInf[1,1] == "02-181"
			cQry2 += " AND (A2_TIPO = '1' "
			cQry2 += " OR A1_TIPO = '1') "	
		EndIF 	
		cQry2 += " AND F3_FILIAL = '" +xFilial("SF3")+"' "
		cQry2 += " AND F3_EMISSAO BETWEEN '" + dtos(MV_PAR01) + "' and '" + dtos(MV_PAR02) + "'"
		//Agrego MM
		cQry2 += " AND F3_SERIE <> 'E'
		cQry2 += " AND F3_DTCANC = ' '
		//--
		cQry2 += " ORDER BY 	F3_TIPOMOV,A2_CGC,A1_CGC,"
		For ny:=1 to Len(aCampo)
			If SF3->(FieldPos("F3_CONCEP"+ aCampo[ny]))> 0
				cQry2 += " F3_CONCEP"+ aCampo[ny] +","
			EndIf
		Next
		
		cQry2 += " F3_EMISSAO " 
		
		cQry2 := ChangeQuery(cQry2)
		
		TcQuery cQry2 New Alias "QRY2"
				
		QRY2->(dbGotop())		
		If aInf[1,1] == "02-181" .OR. aInf[1,1] == "02-176"  
			While QRY2->(!Eof())				
				If QRY2->F3_TIPOMOV == "C" 
					clCGC2 := QRY2->A2_CGC 
				ElseIF QRY2->F3_TIPOMOV == "V"
					clCGC2 := QRY2->A1_CGC 
				EndIF	
				clLivro := ""
				clLivro := Posicione("SFB",1,xFilial("SFB")+QRY2->FC_IMPOSTO,"FB_CPOLVRO")	
				nPosConc:= If (QRY2->F3_EXENTAS <> 0,0,ASCAN(aTRBqry2,{|x| X[4]==alltrim(clCGC2) .and. x[6]== &("QRY2->F3_CONCEP"+clLivro)  }))			
				
				If aInf[1,1] == "02-181" 
					If QRY2->F3_EXENTAS <> 0 .AND. QRY2->F3_TIPOMOV="C"
						nPosExe:= ASCAN(aTRBqry2,{|x| X[4]==alltrim(clCGC2)})
					
						If nPosExe == 0 .or. SubStr(clData,1,6) <> SubStr(QRY2->F3_EMISSAO,1,6) 
							AADD(aTRBqry2,{aInf[1,4],;
								SubStr(aInf[1,1],1,2) + SubStr(aInf[1,1],4,3),;
								subStr(dtos(MV_PAR01),1,6),;
								Iif(QRY2->F3_TIPOMOV="C",Padl(QRY2->A2_CGC,12,"0"),Padl(QRY2->A1_CGC,12,"0")),;
								subStr(dtos(MV_PAR01),1,6),;
								cExIva,;
								ROUND(QRY2->F3_EXENTAS,0)})
							nlLin +=1 
						Else 
							aTRBqry2[nPosExe,7] += Iif("NC"$QRY2->F3_ESPECIE,ROUND(QRY2->F3_EXENTAS*(-1),0),ROUND(QRY2->F3_EXENTAS,0))
						EndIf	
					
					ElseIf (nPosConc == 0 .Or.  SubStr(clData,1,6) <> SubStr(QRY2->F3_EMISSAO,1,6) ) .And.  !Empty(Alltrim(clLivro))   
						
								nTotvalIt:=Iif("NC"$QRY2->F3_ESPECIE,&("QRY2->F3_VALIMP"+clLivro)*(-1),&("QRY2->F3_VALIMP"+clLivro)) 
								AADD(aTRBqry2,{aInf[1,4],SubStr(aInf[1,1],1,2) + SubStr(aInf[1,1],4,3),;
								subStr(dtos(MV_PAR01),1,6),Iif(QRY2->F3_TIPOMOV="C",Padl(QRY2->A2_CGC,12,"0"),Padl(QRY2->A1_CGC,12,"0")),;
								subStr(dtos(MV_PAR01),1,6),&("QRY2->F3_CONCEP"+clLivro),ROUND(nTotvalIt,0)})
						
					ElseIf   !Empty(Alltrim(clLivro))   
									
							aTRBqry2[nPosConc,7] += Iif("NC"$QRY2->F3_ESPECIE,ROUND(&("QRY2->F3_VALIMP"+clLivro)*(-1),0),ROUND(&("QRY2->F3_VALIMP"+clLivro),0))
					EndIF				
					nlLin +=1
				ElseIF aInf[1,1] == "02-176"
					If clCGC <> clCGC2 .OR. Ascan(aImposto,{|x| x==Alltrim(QRY2->FC_IMPOSTO)}) == 0/* clLinha <> &("QRY2->F3_CONCEP"+clLivro)*/ .OR. SubStr(clData,1,6) <> SubStr(QRY2->F3_EMISSAO,1,6)   
						AADD(aTRBqry1,{aInf[1,4],SubStr(aInf[1,1],2,1) + SubStr(aInf[1,1],4,3),subStr(dtos(MV_PAR01),1,6),;
							Iif(QRY2->FC_IMPOSTO$"IV6/IV7/IV8","45","44"),"",&("QRY2->F3_VALIMP"+clLivro)})
						nlLin +=1
					Else
						aTRBqry1[nlLin,6] += Iif("NC"$QRY2->F3_ESPECIE,&("QRY2->F3_VALIMP"+clLivro)*(-1),&("QRY2->F3_VALIMP"+clLivro))
					EndIF 
				EndIF
				If QRY2->F3_TIPOMOV == "C"
					clCGC	:= QRY2->A2_CGC	
				ElseIF QRY2->F3_TIPOMOV == "V"
					clCGC	:= QRY2->A1_CGC
				EndIF

				aImposto:={}
				If QRY2->FC_IMPOSTO$"IV8" 					
					aadd(aImposto,"IV8")
				Else					
					aadd(aImposto,"IRP")
					aadd(aImposto,"IRN")
					aadd(aImposto,"IR2")
					aadd(aImposto,"RI2")
					aadd(aImposto,"IRA")
					aadd(aImposto,"PFI")
					aadd(aImposto,"PFR")
				EndIF
				
				If QRY2->F3_EXENTAS <> 0
					clLinha := cExIva
				Else 
					clLinha := &("QRY2->F3_CONCEP"+clLivro)
				Endif 
				
				clData	:= QRY2->F3_EMISSAO 
				Qry2->(DBSkip())
			EndDO		
	    EndIF	    
	    
	    If aInf[1,1] == "02-181"
	    
	    	//Le agrego para que agrupe el Array
			aARray2 := {}

			For nX := 1 to len(aTRBqry2)
			
			 nPosArray2 := aScan(aARray2,{|x| AllTrim(x[4])==ALLTRIM(aTRBqry2[nX][4]) .ANd. AllTrim(x[6])==ALLTRIM(aTRBqry2[nX][6]) })
			 If nPosArray2 == 0
			  AADD( aARray2, aTRBqry2[nX] )
			 Else
			  aARray2[nPosArray2][7] += aTRBqry2[nX][7]
			 Endif 
			 
			Next
			
			For nI:=1 to len(aARray2)
			If aARray2[nI,7] <> 0
				dbSelectArea("TRBqry2")			
				If RecLock("TRBqry2",.T.) 
					TRBqry2->RUTINFANTE := PadL(aARray2[nI,1],12,"0")
					TRBqry2->FORMULARIO := aARray2[nI,2]
					TRBqry2->PERIODO 	:= val(aARray2[nI,3])
					TRBqry2->RUTINFADO	:= aARray2[nI,4]
					TRBqry2->FATURA   	:= val(aARray2[nI,5])
					TRBqry2->LINHA		:= val(aARray2[nI,6])
					TRBqry2->IMPORTE	:= Padl(alltrim(str(aARray2[nI,7])),12," ")
				EndIf
				MsUnlock()	
			EndIf		
			Next nI			
		ElseIF aInf[1,1] == "02-176"
			For nI:=1 to len(aTRBqry1)
				dbSelectArea("TRBqry1")			
				If RecLock("TRBqry1",.T.) 
					TRBqry1->RUTCONTRIB		:= PadL(aTRBqry1[nI,1],12,"0")
					TRBqry1->FORMULARIO		:= aTRBqry1[nI,2]
					TRBqry1->PERIODO		:= val(aTRBqry1[nI,3])
					TRBqry1->LINHA			:= Padl(aTRBqry1[nI,4],12,"0")
					TRBqry1->COMPLEMENT		:= aTRBqry1[nI,5]
					TRBqry1->IMPORTE		:= alltrim(str(aTRBqry1[nI,6]))+Replicate(" ",19-len(alltrim(str(aTRBqry1[nI,6]))))
				EndIf
				MsUnlock()		
			Next nI
		EndIF	
	EndIF
Return(aArqTrab)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  DelDGI    บAutor  ณTiago Bizan			               25/08/10 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExclui  o arquivo temporario da system .DBF                   บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ		                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/         
User Function DelDGI(aArqTrab)
	
	Local nArq
	   
	For nArq:=1 To Len(aArqTrab)
		If File(aArqTrab[nArq,1]+GetDBExtension())
			dbSelectArea(aArqTrab[nArq,2])
			dbCloseArea()
			Ferase(aArqTrab[nArq,1]+GetDBExtension())
			Ferase(aArqTrab[nArq,1]+OrdBagExt())
		Endif	
	Next aArqTrab	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  DelDGI       บAutor  ณTotvs   			               15/06/16 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerificar campos existente na Base                            บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ		                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  

User Function VerCampo()

Local acampo:={}

aAdd(acampo,"1")
aAdd(acampo,"2")
aAdd(acampo,"3")
aAdd(acampo,"4")
aAdd(acampo,"5")
aAdd(acampo,"6")
aAdd(acampo,"7")
aAdd(acampo,"8")
aAdd(acampo,"9")
aAdd(acampo,"A")
aAdd(acampo,"B")
aAdd(acampo,"C")
aAdd(acampo,"D")
aAdd(acampo,"E")
aAdd(acampo,"F")
aAdd(acampo,"G")
aAdd(acampo,"H")
aAdd(acampo,"I")
aAdd(acampo,"J")
aAdd(acampo,"K")
aAdd(acampo,"L")
aAdd(acampo,"M")
aAdd(acampo,"N")
aAdd(acampo,"O")
aAdd(acampo,"P")
aAdd(acampo,"Q")
aAdd(acampo,"R")
aAdd(acampo,"S")
aAdd(acampo,"T")
aAdd(acampo,"U")
aAdd(acampo,"V")
aAdd(acampo,"W")
aAdd(acampo,"X")
aAdd(acampo,"Y")
aAdd(acampo,"Z")

Return(acampo)


#INCLUDE "ACAA515.ch"
#Include "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA515   º Autor ³ Fabiana Leal       º Data ³  05/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Renovação Automática de Bolsas.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAA515

Local lRenova := .F.
Local nItem := 0
Local dData1
Local dData2
Local nA := 0 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel utilizada para verificar se ja encontrou o período letivo anterior para o mesmo curso e ³
//³habilitacao em questao. Somente serao renovadas bolsas que tenham a data de validade dentro do   ³
//³periodo de aulas do periodo letivo anterior.                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lFlag := .T. 

Private cQuery  
Private cPerg  := "ACA515"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Ano Letivo                    					³
//³ mv_par02 - Período do Ano                					³
//³ mv_par03 - Curso Vigente de              					³
//³ mv_par04 - Curso Vigente até             					³
//³ mv_par05 - Curso Padrão de		       					    ³
//³ mv_par06 - Curso Padrão até      		                    ³
//³ mv_par07 - Unidade de                                       ³
//³ mv_par08 - Unidade até                                      ³
//³ mv_par09 - Turno de                                         ³
//³ mv_par10 - Turno até                                        ³
//³ mv_par11 - Tipo de bolsa de                                 ³
//³ mv_par12 - Tipo de bolsa até                                ³
//³ mv_par13 - Código da bolsa de                               ³
//³ mv_par14 - Código da bolsa até  							³
//³ mv_par15 - "Código do Tipo de Desconto de"                  ³
//³ mv_par16 - "Código do Tipo de Desconto até"			        ³
//³ mv_par17 - Número do Lote                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
AjustaSx1(cPerg)
		
If !Pergunte(cPerg, .T.)
	Return NIL
EndIf

If !AC515STATU()
	Return NIL
Endif

cQuery := "	SELECT JC5.JC5_NUMRA, JC5.JC5_TIPBOL, JC5.JC5_VERBOL, JC5.JC5_DTVAL1, JC5.JC5_DTVAL2, JBE.JBE_CODCUR, JBE.JBE_ANOLET, "
cQuery += "	       JBE.JBE_PERIOD, JBE.JBE_PERLET, JBE.JBE_HABILI, JC5.JC5_CHAPA, JC5.JC5_CHAIND, JC4.JC4_TPCONV, "
cQuery += "	       JC5.JC5_ITEM, JC5.JC5_CURSO, JC5.JC5_BOLSA, JC5.JC5_PERBOL, JC5.JC5_VLRBOL, JC5.JC5_PERDE, "
cQuery += "	       JC5.JC5_MEMO1, JC5.JC5_CLIENT, JC5.JC5_LOJA, JC5.JC5_MATR, JC5.JC5_PERRES, JC5.JC5_VLRRES, "
cQuery += "	       JC5.JC5_CURSO_, JC5.JC5_VERSAO, JC5.JC5_FORMA, JC5.JC5_NRLOTE, JC5.JC5_STABOL, JC5.JC5_TIPDES, "
cQuery += "	       JC5.JC5_USER, JC5.JC5_DTLIB, JC5.JC5_HORLIB, JC5.JC5_CODMOT, JC4.JC4_FUNPER "
cQuery += "	FROM " + RetSqlName("JBE") + " JBE "
cQuery += "	    JOIN " + RetSqlName("JAH") + " JAH "
cQuery += "	    ON JAH.JAH_CODIGO = JBE.JBE_CODCUR "
cQuery += "	    JOIN " + RetSqlName("JC5") + " JC5 "
cQuery += "	    ON JC5.JC5_NUMRA = JBE.JBE_NUMRA  AND JC5.JC5_CURSO = JBE.JBE_CODCUR "
cQuery += "	    JOIN " + RetSqlName("JC4") + " JC4 "
cQuery += "	    ON JC4.JC4_COD = JC5.JC5_TIPBOL AND JC4.JC4_VERSAO = JC5.JC5_VERBOL"	//Verificar codigo+versao da bolsa
cQuery += "	WHERE JBE.JBE_ANOLET = '" + mv_par01 + "' "
cQuery += "	    AND JBE.JBE_PERIOD = '" + mv_par02 + "' "
cQuery += "	    AND JBE.JBE_CODCUR BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
cQuery += "	    AND JAH.JAH_CURSO BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
cQuery += "	    AND JAH.JAH_UNIDAD BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' "
cQuery += "	    AND JAH.JAH_TURNO BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' "
cQuery += "	    AND JC4.JC4_TPCONV BETWEEN '" + cValtoChar(mv_par11) + "' AND '" + cValtoChar(mv_par12) + "' " 
cQuery += "	    AND JC5.JC5_TIPBOL BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "' "
cQuery += "	    AND JC5.JC5_TIPDES BETWEEN '" + mv_par15 + "' AND '" + mv_par16 + "' "
cQuery += "	    AND JC5.JC5_ITEM IN(SELECT MAX(JC5_ITEM) "
cQuery += "	    			        FROM " + RetSqlName("JC5") + " JC52 "
cQuery += "	                        WHERE JC5.JC5_NUMRA = JC52.JC5_NUMRA "
cQuery += "	                            AND JC5.JC5_TIPBOL = JC52.JC5_TIPBOL "
cQuery += "   							AND JC52.JC5_FILIAL = '" + xFilial("JC5") + "' AND JC52.D_E_L_E_T_ = ' ') "
cQuery += "	    AND JBE.JBE_ATIVO = '1' AND JBE.JBE_SITUAC = '2' "      
cQuery += "	    AND JC4.JC4_RENOVA = '1' "      
cQuery += "   	AND JBE.JBE_FILIAL = '" + xFilial("JBE") + "' "
cQuery += "   	AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
cQuery += "   	AND JC5.JC5_FILIAL = '" + xFilial("JC5") + "' "
cQuery += "   	AND JC4.JC4_FILIAL = '" + xFilial("JC4") + "' "
cQuery += "	    AND JBE.D_E_L_E_T_ = ' ' AND JAH.D_E_L_E_T_ = ' ' AND JC5.D_E_L_E_T_ = ' ' AND JC4.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .T.)

TCSetField("TMP", "JC5_DTVAL1", "D")
TCSetField("TMP", "JC5_DTVAL2", "D") 

While TMP->(!EOF())
    
    //Processamento de renovacao de bolsas para todos os itens            
	dbSelectArea("JAR")
	DbGoTop()
	dbSEtOrder(1) //JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
	
	If JAR->( dbSeek( xFilial("JAR")+TMP->JBE_CODCUR+TMP->JBE_PERLET+TMP->JBE_HABILI ) )     
	
 		//Guardar as datas referente a esse período letivo para poder cadastrar na JC5
		dData1 := JAR->JAR_DATA1
		dData2 := JAR->JAR_DATA2
				
		lRenova := .F.
		lFlag := .T.
				
		//Pegar o Periodo Letivo anterior para verificar se a bolsa esta no período de validade.                	
		//Ir pelo JAR decrescendo
		
		cQuery := "SELECT JAR.JAR_FILIAL, JAR.JAR_CODCUR, JAR.JAR_PERLET, JAR.JAR_HABILI, "
		cQuery += " JAR.JAR_DATA1, JAR.JAR_DATA2 "
		cQuery += " FROM  " + RetSqlName("JAR") + " JAR "
		cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial("JAR") + "' AND "
		cQuery += " JAR.D_E_L_E_T_ = ' ' AND "
		cQuery += " JAR.JAR_CODCUR = '" + TMP->JBE_CODCUR + "' AND "
		cQuery += " JAR.JAR_PERLET < '" + TMP->JBE_PERLET + "' AND "
		cQuery += " JAR.JAR_HABILI = '" + TMP->JBE_HABILI + "' "
		cQuery += " ORDER BY JAR_PERLET DESC"

		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

		TCSetField("TRB", "JAR_DATA1", "D")
		TCSetField("TRB", "JAR_DATA2", "D")

	    If !TRB->(JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI) == xFilial("JAR")+TMP->(JBE_CODCUR+JBE_PERLET+JBE_HABILI)
			If TRB->JAR_DATA1 <= TMP->JC5_DTVAL1 .And. TRB->JAR_DATA2 >= TMP->JC5_DTVAL2          
				lRenova := .T.					
			Else
				lRenova := .F.			      
			EndIf
		Else
			lRenova := .F.			      
		EndIf
					
	
	    If lRenova //Continuar Validacoes

			dbSelectArea("SRA")
			DbGoTop()
			dbSEtOrder(1) //RA_FILIAL+RA_MAT
		
			If TMP->JC4_TPCONV == "6" // Bolsa do tipo Funcionario
				If SRA->( dbSeek( xFilial("SRA")+TMP->JC5_CHAPA ) )
					If Trim(SRA->RA_SITFOLH) <> "" .and. TMP->JC4_FUNPER == "1"
						lRenova := .F.					
					EndIf
				Else
					lRenova := .F.
				EndIF
			ElseIf TMP->JC4_TPCONV == "7" //Bolsa do tipo Parente
				If SRA->( dbSeek( xFilial("SRA")+TMP->JC5_CHAIND ) )
					If Trim(SRA->RA_SITFOLH) <> "" .and. TMP->JC4_FUNPER == "1"
						lRenova := .F.					
					EndIf
				Else
					lRenova := .F.
				EndIf
			EndIf
		EndIf
	
		// Renovar automaticamente a bolsa	    
		// Caso a bolsa passe por todos os critérios acima, ela deve ser renovada
	    If lRenova     
            
			//******************************************************************************************************
			//Alterado Por: Flavia Monzano
			//Seleciona o Ultimo Item da Bolsa de Estudos para Incremetar + 1
			//******************************************************************************************************
			dbSelectArea("JC5")
			JC5->(dbSetOrder(3))   
			If	JC5->(dbSeek(xFilial("JC5") + TMP->JC5_NUMRA))			
				While JC5->(!EOF()) .and. JC5->JC5_FILIAL+JC5->JC5_NUMRA == xFilial("JC5")+TMP->JC5_NUMRA
            		nItem := JC5->JC5_ITEM
            		JC5->(dbSkip())
	            End   
	        Endif             

            //******************************************************************************************************
   			JC4->(dbSetOrder(5))
            Begin Transaction
            RecLock( "JC5", .T. )
            For nA := 1 TO JC5->( FCount() )
				If "FILIAL" $ Field(nA)
    				JC5->( FieldPut( nA, xFilial("JC5") ) )
	    		ElseIf "JC5_DTVAL1" $ Field(nA)
		    		JC5->( FieldPut( nA, dData1 ) )			    			
	    		ElseIf "JC5_DTVAL2" $ Field(nA)
					JC5->( FieldPut( nA, dData2 ) )		    			
	    		ElseIf "JC5_NRLOTE" $ Field(nA)
		    		JC5->( FieldPut( nA, mv_par17 ) )
	    		ElseIf "JC5_VERBOL" $ Field(nA)
	    			cBolsa := Posicione("JC4", 5,xFilial("JC4")+TMP->JC5_TIPBOL+ "1", "JC4_VERSAO") 
	    			If Empty(cBolsa)
	    				cBolsa := TMP->&(JC5->(FieldName(nA) ) )
	    			Endif
		    		JC5->( FieldPut( nA, cBolsa) )
		    	ElseIf "JC5_ITEM" $ Field(nA)
	        		nItem := Val(nItem) + 1
		    		JC5->( FieldPut( nA, StrZero(nItem,2) ) )
				ElseIf "JC5_PERBOL" $ Field(nA) .And. TMP->JC4_TPCONV == "5" //Indicacao // Caso a bolsa seja do tipo indicacao preencher o percentual da bolsa com 0
					JC5->( FieldPut( nA, 0 ) )
    			ElseIf "JC5_STABOL" $ Field(nA) .And. TMP->JC4_TPCONV == "3" .And. AcPercApro(TMP->JC5_NUMRA, TMP->JBE_CODCUR, TRB->JAR_PERLET, TMP->JBE_HABILI) < GETMV("MV_ACPAPRO") //FIES 
					JC5->( FieldPut( nA, "2" ) )  //Status: Fies/Percentual abaixo do minimo
    			Else
    				JC5->( FieldPut( nA, TMP->&(JC5->(FieldName(nA) ) ) ) )
           		EndIf
            Next nA
            JC5->( MsUnLock() )
            End Transaction
	    EndIf
		TRB->(dbCloseArea())    
	EndIf	    
    
	Tmp->(dbSkip())
EndDo

TMP->(DbCloseArea())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC515STATUº Autor ³ Fabiana Leal       º Data ³  21/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida se Lote selecionado tem status 1                    º±±
±±º          ³ (Aguardando Liberacao)           						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC515STATU()

Local lRet := .T.

DbSelectArea("JGW")
dbSetOrder(1) //JGW_FILIAL+JGW_NRLOTE
DbGoTop()   

If JGW->(Dbseek(xFilial("JGW")+mv_par17))  
	If JGW->JGW_STATUS <> "1"
		MsgAlert(STR0001,STR0002) //"Lote já esta Liberado. Favor selecionar um lote que esteja Aguardando Liberação."###"Aviso"
		lRet := .F.
	EndIf
Else
	MsgAlert(STR0003,STR0002) //"Problemas na localização do Lote. Favor verificar."###"Aviso"
	lRet := .F.
EndIf	       

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Fabiana Leal           ³ Data ³02/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1(cPerg)

PutSx1(cPerg,"01",STR0004 ," "," ","mv_ch1" ,"C",TamSX3("JAR_ANOLET")[1],0,0,"G",""         							  		   		,""   ,,,"mv_par01")  //"Ano Letivo"
PutSx1(cPerg,"02",STR0005 ," "," ","mv_ch2" ,"C",TamSX3("JAR_PERIOD")[1],0,0,"G",""  									  	   			,""   ,,,"mv_par02")  //"Período do Ano"
PutSx1(cPerg,"03",STR0006 ," "," ","mv_ch3" ,"C",TamSX3("JAH_CODIGO")[1],0,0,"G","Vazio() .Or. ExistCpo('JAH')"         	  			,"JAH" ,,,"mv_par03") //"Curso Vigente de"
PutSx1(cPerg,"04",STR0007 ," "," ","mv_ch4" ,"C",TamSX3("JAH_CODIGO")[1],0,0,"G","'Z' $ mv_par04 .Or. ExistCpo('JAH')"  	  			,"JAH" ,,,"mv_par04") //"Curso Vigente até"
PutSx1(cPerg,"05",STR0008 ," "," ","mv_ch5" ,"C",TamSX3("JAF_COD")[1],0,0,"G","Vazio() .OR. ExistCpo('JAF')"         	  			,"JAF" ,,,"mv_par05")  //"Curso Padrão de"
PutSx1(cPerg,"06",STR0009 ," "," ","mv_ch6" ,"C",TamSX3("JAF_COD")[1],0,0,"G","'Z' $ MV_PAR06 .OR. ExistCpo('JAF')"  	  			,"JAF" ,,,"mv_par06") //"Curso Padrão até"
PutSx1(cPerg,"07",STR0010 ," "," ","mv_ch7" ,"C",TamSX3("JA3_CODLOC")[1],0,0,"G","Vazio() .OR. ExistCpo('JA3')"         	  			,"JA3" ,,,"mv_par07")  //"Unidade de"
PutSx1(cPerg,"08",STR0011 ," "," ","mv_ch8" ,"C",TamSX3("JA3_CODLOC")[1],0,0,"G","'Z' $ MV_PAR08 .OR. ExistCpo('JA3')"  	   			,"JA3" ,,,"mv_par08") //"Unidade até"
PutSx1(cPerg,"09",STR0012 ," "," ","mv_ch9" ,"C",TamSX3("JAH_TURNO")[1],0,0,"G","Vazio() .Or. ExistCpo('SX5','F5'+ mv_par09)" 		    ,"F5"  ,,,"mv_par09") //"Turno de"
PutSx1(cPerg,"10",STR0013 ," "," ","mv_cha" ,"C",TamSX3("JAH_TURNO")[1],0,0,"G","'Z' $ mv_par10 .Or. ExistCpo('SX5','F5'+ mv_par10)"  ,"F5"   ,,,"mv_par10") //"Turno até"
PutSx1(cPerg,"11",STR0014 ," "," ","mv_chb" ,"C",TamSX3("JC4_TPCONV")[1],0,0,"G",'Pertence("1234567")'  				 				,""    ,,,"mv_par11",,,,,,,,,,,,,,,,,,,,".ACA515.") //"Tipo de bolsa de"
PutSx1(cPerg,"12",STR0015 ," "," ","mv_chc" ,"C",TamSX3("JC4_TPCONV")[1],0,0,"G",'Pertence("1234567")'                	 				,""	   ,,,"mv_par12",,,,,,,,,,,,,,,,,,,,".ACA515.") //"Tipo de bolsa até"
PutSx1(cPerg,"13",STR0016 ," "," ","mv_chd" ,"C",TamSX3("JC4_COD")[1],0,0,"G","Vazio() .Or. ExistCpo('JC4')"         				,"JC4005" ,,,"mv_par13") //"Código da bolsa de"
PutSx1(cPerg,"14",STR0017 ," "," ","mv_che" ,"C",TamSX3("JC4_COD")[1],0,0,"G","'Z' $ MV_PAR14 .OR. ExistCpo('JC4')"  				,"JC4005" ,,,"mv_par14") //"Código da bolsa até"
PutSx1(cPerg,"15",STR0018 ," "," ","mv_chf" ,"C",TamSX3("JGY_TIPDES")[1],0,0,"G","Vazio() .Or. ExistCpo('JGY')"         				,"JGY" ,,,"mv_par15") //"Código do Tipo de Desconto de"
PutSx1(cPerg,"16",STR0019 ," "," ","mv_chg" ,"C",TamSX3("JGY_TIPDES")[1],0,0,"G","'Z' $ MV_PAR16 .OR. ExistCpo('JGY')"  				,"JGY" ,,,"mv_par16") //"Código do Tipo de Desconto até"
PutSx1(cPerg,"17",STR0020 ," "," ","mv_chh" ,"C",TamSX3("JGW_NRLOTE")[1],0,0,"G","Vazio() .Or. ExistCpo('JGW') .AND. AC515STATU()"     ,"JGW" ,,,"mv_par17") //"Número do Lote"
	              
Return

#INCLUDE "PROTHEUS.CH" 
#include "fivewin.ch"
#INCLUDE "GPEM038.CH"
Static lUsaRRA

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    	³ GPEM038    ³ Autor ³ Marcia Moura							    ³ Data ³ 06/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao 	³ Funcoes para evento de pagamentos diversos - eSocial      			            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ GPEM038()                                                    	  		            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros   ³ cCompete  - Competencia para geracao dos eventos         						    ³±±
±±³             ³ aArrayFil - Array com as filiais selecionadas em tela       						³±±
±±³             ³ lRetific  - Integracao retificadora                          						³±±
±±³             ³ cIndic13  - Integracao tipo de folha 13/Normal               						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               			            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcia Moura |06/08/2014|                |   TQAUN9³Programa que contem a funcao para o S-1300   ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


Function fEfd1300(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13,aLogs)  

Local aArea			:= GetArea()
Local oModel  		:= Nil
Local cMsgLog		:= ""
Local cRespons		:= ""
Local cEvento		:= "S1300"
Local cTpFolha		:= IIF(lIndic13, "2", "1") //Tipo de folha 1 = Mensal / 2 = 13 Salario
Local nI			:= 0       
Local nP 			:= 0
Local nO 			:= 0
Local nL 			:= 0  
Local nM			:= 0
Local nQ			:= 0
Local nR			:= 0
Local nX			:= 1   
Local nX1			:= 1   

Local nN			:= 0
Local nIndex 		:= 4 
Local nOpc			:= 3
Local nOpc1			:= 3
Local nOpc2			:= 3
Local nOpc3			:= 3   
Local cFilArray		:= ""
Local aFilInTaf 	:= {}
Local aAbertura		:= {}
Local aChave  		:= {} 
Local aIncons		:= {}  
Local aTitle		:= {OemToAnsi(STR0001)} //#"Monitoramento Envio de Eventos - TAF"
Local aMes			:={}   
Local lGeraTAF		:= .F.
Local lFoun			:= .F.
Local nSRDOrd		:= RetOrdem( "SRD" , "RD_FILIAL+RD_MAT+RD_DATARQ+RD_CC+RD_PD" )      
Local cIdFunc		:= ""         
Local cIdRend		:= ""         
Local aArea4 		:= ""
Local cFilFun		:= ""
Local cMatFun		:= ""
Local nUltDia	:= 0
Local cQry2 := ""
Local aCPF		:= {}	// Array em que ficam armazendas toadas as matriculas do CPF que esta sendo processado

////
Local cFilAnterior
Local cMesPag
Local cMesRef
Local cVerifAdt 
Local dDtpgRes 	:= Ctod("")
Local aAdt		:= {}
Local nX
Local nX1

Local nA
Local nI
Local nAb		
Local nPercCpmf	:= 0
Local nField    := 0

Local aDedDpSem := {}
Local aDedDp13o := {}
Local aDedDepend13 := {}
Local aRhpFields   := RHP->( dbStruct() ) 
Local aRhsFields   := RHS->( dbStruct() ) 
Local cVerba
Local nPos 		:= 0
Local nPos1		:= 0  
Local nRhpFields:= Len( aRhpFields )
Local nRhsFields:= Len( aRhsFields )

Local cQuery        
Local cChave        
Local nMax 		:= 0     
Local nMin 		:= 0     
Local nPont 	:= 0    
Local cMat
Local cFil
Local cPutFilAnt:= cFilAnt          

Local cVbPFol   := ""
Local cMesAb 	:= ""
Local cCodAb 	:= ""
Local dDtBusFer	:= Ctod("")

Local cArqRHP		:= ""
Local cCposQuery    := ""
Local cCNPJCompl	:= ""
Local cCompDtArq	:= Substr(cCompete,3,4) + "12
Local dDtPesIHist	:= ctod( "  /  /  " )
Local dDtPesFHist	:= ctod( "  /  /  " )

//Local nUltDia:= f_UltDia("01/"+Substr(cCompete,1,2)+"/"+Substr(cCompete,3,4))   //Ultimo dia do Mes            
Local cGraupar      := ""
Local dDpNasc		:= ctod( "  /  /  " )
Local cIndKeyRCS	:= ""
Local cIndKeyRHP	:= ""
Local cTipDirf		:= ""

Private aInfo		:= {}
Private aCodFol		:= {}   // Matriz com Codigo da folha

Private aBenef	:= {}
Private aDependentes:= {}

Private aLog	:= {}                                                             
Private aTitle	:= {}
Private aTotRegs:= array(12)         

Private cAliasRHS	:= "RHS"
Private cAliasRHP	:= "RHP"

Private cAliasSRD	:= "SRD"
Private cAliasSRA	:= GetNextAlias()


Private nOrdRGE		:= RetOrdem( "RGE", "RGE_FILIAL+RGE_MAT+DTOS(RGE_DATAIN)+RGE_TIPOCO" )	// Define ordem da tab. RGE (Hist. contrato)

Private nPRca1 := 0
Private nPRca2 := 0 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis PRIVADAS DO PROGRAMA                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cInfOut		:= ""
Private cArqRCS		:= ""
Private cDescri		:= ""
PRivate nAMtd := 0

Private cCodRet		:= ""
Private cIdNif		:=""
Private cCodNif		:=""
Private cTpRend		:= ""
Private cFrmTrb		:= ""
Private cResExt		:=""
Private cCodRetRes	:= ""		// Qdo ha Historico de Contrato (RGE) para o Funcionario deve utilizar o CodRet do Contrato
Private aFunc		:= {}     
Private aInssFol	:= {}
Private aInssFer	:= {}
Private cAno		:= 	Substr(cCompete,3,4)
Private nTamCpf		:= TamSX3("RA_CIC")[1]
Private nIndexRCS	:= 0
Private nIndexRHP	:= 0
Private lRedutor13
Private cAliasRAS	:= "SRDRHS"+cEmpAnt	// Variavel para armazenar o nome do arquivo de Rateio de Assistencia Medica
Private lRatAssMed	:= .F. 				// Variavel para identificar se existe o arquivo de Rateio de Assistencia Medica

Private aAbono		:= {}
Private aDedInssF	:= {}
Private aCmplRRA 	:= {}
Private cArqCompl	:= "GPCMPL"+FwCodEmp("SRA")
Private lVersao101 	:= (GetRpoRelease("R1.1"))


//Cria periodos 
dDtPesIHist	:= CTOD("01/"+Substr(cCompete,1,2) + "/" +Substr(cCompete,3,4))
nUltDia:= f_UltDia(dDtPesIHist)   //Ultimo dia do Mes            
dDtPesFHist:= cTod(StrZero(nUltDia,2)+"/"+Substr(cCompete,1,2)+"/"+Substr(cCompete,3,4))
cDtPesqI := Substr(cCompete,3,4)+Substr(cCompete,1,2)+"01"
cDtPesqF := Substr(cCompete,3,4)+Substr(cCompete,1,2)+StrZero(nUltDia,2)

C8Y->(dbSetOrder(2)) //C8Y_FILIAL+C8Y_INDAPU+C8Y_PERAPU+C8Y_ATIVO+C8Y_STATUS
CUO->(dbSetOrder(2)) //CUO_FILIAL+CUO_INDAPU+CUO_PERAPU+CUO_ATIVO

fGp23Cons(aFilInTaf, aArrayFil)	


For nI := 1 To Len(aArrayFil)
    
	If C8Y->(MsSeek(aArrayFil[nI] + "1" + cCompete + "1")) // Se existir evento de Abertura
	
		If CUO->(MsSeek(aArrayFil[nI] + "1" + cCompete + "1")) // Se no mesmo mes ja estiver fechada e enviada, nao gera o registro e emite log
			if CUO_STATUS == "2" .OR. CUO_STATUS == "3" // Ja enviado
				cMsgLog := OemToAnsi(STR0002) + " " + aArrayFil[nI] + " - " + OemToAnsi(STR0003) + " " + OemToAnsi(cCompete) + " " + OemToAnsi(STR0004) //#"Filial 99999 Competencia 99999 Evento S-1300 Nao gerado, Evento de Encerramento ja enviado" 
				fGp23GrLog(aArrayFil[nI], cEvento, cMsgLog,"1")
				aAdd(aLogs, cMsgLog)	                                 
			endif	
	    else 
		  For nX := 1 to len(aFilInTaf[nI,3]) 
			    //Carrega id da folha
				If !FP_CODFOL(@aCodFol,aFilInTaf[nI,3,nX])
					Exit
				Endif        
		
				#IFDEF TOP
					If !ExeInAs400()
						//Query para buscar informacoes Trabalhadores		
						BeginSql alias cAliasSRA
							SELECT 
								RA_FILIAL, RA_MAT, RA_CIC, RA_PIS, RA_NOMECMP, RA_OCORREN, RA_NOME,
								RA_CATEFD, RA_CODRET, RA_RESEXT, RA_CATFUNC, RA_TIPOPGT, RA_CATEG, RA_MOLEST
							FROM 
								%table:SRA% SRA 			
							WHERE
								SRA.%notDel% AND
								SRA.RA_FILIAL IN (%exp:aFilInTaf[nI,3,nX]%) AND  
								SRA.RA_CIC <> %exp:" "% AND
								SRA.RA_PIS <> %exp:" "% AND
								SRA.RA_CC <> %exp:" "% 
							ORDER BY 
				   				SRA.RA_FILIAL, SRA.RA_MAT
						EndSql
							dbSelectArea(cAliasSRA)
					 EndIf
				#ELSE
					cAliasSRA := "SRA"
					dbSelectArea(cAliasSRA)
						lDataDBF := .T.		
				#ENDIF
		
				//Cria indice para pesquisar férias
				dbSelectArea( "SRH" )
				cIndCond	:=	"RH_FILIAL + RH_MAT + dTos(RH_DTRECIB)"
				cArqNtx  	:= CriaTrab(NIL,.f.)
				IndRegua("SRH",cArqNtx,cIndCond,,,"Selecionando Registros")  
		
		
				//Posiciona no inicio do arquivo
				dbSelectArea(cAliasSRA)
				(cAliasSRA)->(dbGoTop())
				nK := 0      
				cResExt :="2"                                                                                    
		
			While (cAliasSRA)->(!EOF())  

		
					SetMnemonicos(NIL,NIL,.T.)
			
				   	//	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//	³Faz leitura do RCA      ³
					//	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   	fLeRca()
				   
					cCodRet	:= If( (cAliasSRA)->RA_CODRET # Space(4), (cAliasSRA)->RA_CODRET, "0561" )
			
					aFunc := {}
					cVerifAdt := ""
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Tratamento do Adto. Para Quem Paga Fora do Mes               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If POSSRV(aCodFol[006,1],(cAliasSRA)->RA_FILIAL,"RV_DIRF") == "A " .Or.;
						POSSRV(aCodFol[007,1],(cAliasSRA)->RA_FILIAL,"RV_DIRF") == "A " 	
						cVerifAdt := "S"			
					ENDIF		
			        
					cResExt :="2"                                                                                    
					if (cAliasSRA)->RA_RESEXT == "1"
						aArea4 := GetArea()
						////Procura Contratos Exterior
						DbSelectArea( "RGE" )

						RGE->( DbSetOrder( nOrdRGE ) )						// RGE_FILIAL+RGE_MAT+DTOS(RGE_DATAIN)+RGE_TIPOCO
						RGE->( DbSeek( xFilial( "RGE" ) + (cAliasSRA)->RA_MAT ) )	// Verifica se ha algum contrato para o funcionario
						While RGE->( ! Eof() ) .and. ( RGE->(RGE_FILIAL + RGE_MAT) == (cAliasSRA)->RA_FILIAL +(cAliasSRA)->RA_MAT) 
						// Despreza se o Contrato for anterior ou posterior ao Ano da Dirf
								If ( ! Empty( RGE->RGE_DATAFI ) .and.  RGE->RGE_DATAFI  < dDtPesIHist ) .or.;
								   (  RGE->RGE_DATAIN  > dDtPesFHist )
									RGE->( DbSkip() )
									Loop
								EndIf
				
							// Carrega a Var referente ao CodRet do Funcionario com Historico de Contrato
							cCodRet := RGE->RGE_CODRET      
							cCodNif := RGE->RGE_CODNIF
							cResExt := "1"
							cIdNif := "1"
							If RGE_BEDINI == "1" // Dispensado
								cIdNif := "2"
							endif
							If RGE_PAEXNI == "2" // Dispensado
								cIdNif := "3"
							endif 
							cTpRend		:= RGE->RGE_TIPREN
							cFrmTrb		:= RGE->RGE_FRMTRB
							RGE->( DbSkip() )
						EndDo 
						RestArea( aArea4 )
					Endif
					
					///Query para ler os registros na SRD
					
					cMat := (cAliasSRA)->RA_MAT		
					cFil := (cAliasSRA)->RA_FILIAL
					(cAliasSRD)->(dbcloseArea())
			
					dbSelectArea("SRD")
					#IFDEF TOP
						If TcSrvType()<>"AS/400"
							lQuery 		:= .T.
							cAliasSRD 	:= "m038MontSRD"
							aStru  		:= SRD->(dbStruct())
							cQuery 		:= "SELECT * "		
							cQuery 		+= " FROM "+	RetSqlName("SRD")
							cQuery 		+= " WHERE RD_FILIAL  ='" + cFil + "'"
							cQuery 		+= " AND RD_MAT     = '" + cMat+ "'"
							cQuery 		+= " AND RD_DATPGT BETWEEN '"+cDtPesqI+"' AND '"+cDtPesqF+"'"
							cQuery 		+= " AND D_E_L_E_T_ = ' ' "
							cQuery 		+= "ORDER BY "+SqlOrder(SRD->(IndexKey(RetOrdem( "SRD" , "RD_FILIAL+RD_MAT+DTOS(RD_DATPGT)+RD_PD+RD_SEMANA+RD_SEQ+RD_CC" ))))
							cQuery := ChangeQuery(cQuery)
							dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSRD,.T.,.T.)
			
							For nx1 := 1 To len(aStru)
								If aStru[nX1][2] <> "C" .And. FieldPos(aStru[nX1][1])<>0
									TcSetField(cAliasSRD,aStru[nX1][1],aStru[nX1][2],aStru[nX1][3],aStru[nX1][4])
								EndIf
							Next nX1
							dbSelectArea(cAliasSRD)	
						Else
					#ENDIF
						(cAliasSRD)->(MsSeek((cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT+Substr(cCompete,3,4)+Substr(cCompete,1,2),.T.))
					#IFDEF TOP
						EndIf
					#ENDIF
			
				    aVerbaDupl := {}
					lRedutor13 := .F. //Controle para que seja utilizado apenas um redutor de 13o. no ano.
					(cAliasSRD)->(dbGoTop())
					
					While (cAliasSRD)->(!Eof()) .And. (cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT == (cAliasSRD)->RD_FILIAL+(cAliasSRD)->RD_MAT
			
						If (cAliasSRD)->RD_PD == aCodFol[164,1] .and. ( (cAliasSRD)->RD_TIPO2 $ "R*I*G*V" )
				       		Aadd( aDedInssF, {(cAliasSRD)->RD_DATPGT,(cAliasSRD)->RD_PD } )
						EndIf
			
						If (cAliasSRD)->RD_PD == aCodFol[168,1] .Or. (cAliasSRD)->RD_PD == aCodFol[060,1]
							nPos1 := Ascan(aDedInssF,{ |x| x[1] == (cAliasSRD)->RD_DATPGT .And. x[2] == aCodFol[164,1]})
							If !( (cAliasSRD)->RD_TIPO2 $ "K*R*I*G*C" )  .or. ( nPos1 > 0 .and. ( (cAliasSRD)->RD_TIPO2 $ "R#I#G#C" ) )
								(cAliasSRD)->( dbSkip() )
								Loop
							EndIf
						EndIf   
						
						If empty((cAliasSRD)->RD_PD)
							If aTotRegs[4] == 0
								cLog := STR0005 //"Lancamento com verba em branco no acumulado.    Filial/Matricula  Competencia            Valor "
								Aadd(aTitle,cLog)  
								Aadd(aLog,{})
								aTotRegs[4] := len(aLog)
							EndIf	      
							Aadd(aLog[aTotRegs[4]],space(49)+(cAliasSRD)->RD_FILIAL+"-"+(cAliasSRD)->RD_MAT+space(08)+substr((cAliasSRD)->RD_DATARQ,5,2)+"/"+substr((cAliasSRD)->RD_DATARQ,1,4) +space(04)+transform((cAliasSRD)->RD_VALOR,"@E 99,999,999,999.99") )
							(cAliasSRD)->( dbSkip() )
							Loop
						EndIf                      
			        
						If empty((cAliasSRD)->RD_DATARQ)
							If aTotRegs[5] == 0
								cLog := STR0006 //"Lancamento com competencia em branco no acumulado.   Filial/Matricula  Verba             Valor"
								Aadd(aTitle,cLog)  
								Aadd(aLog,{})
								aTotRegs[5] := len(aLog)
							EndIf	     
							Aadd(aLog[aTotRegs[5]],space(54)+(cAliasSRD)->RD_FILIAL+"-"+(cAliasSRD)->RD_MAT+space(09)+(cAliasSRD)->RD_PD+space(03)+transform((cAliasSRD)->RD_VALOR,"@E 99,999,999,999.99") )
							(cAliasSRD)->( dbSkip() )
							Loop
						EndIf
			
						If empty((cAliasSRD)->RD_DATPGT)
							If aTotRegs[6] == 0
								cLog := STR0007 //"Lancamento com data de pagamento em branco no acumulado."
								Aadd(aTitle,cLog)  
								Aadd(aLog,{})
								aTotRegs[6] := len(aLog)
							EndIf	             
							Aadd(aLog[aTotRegs[6]],(cAliasSRD)->RD_FILIAL+"-"+(cAliasSRD)->RD_MAT+"-"+(cAliasSRD)->RD_PD+"-" +transform((cAliasSRD)->RD_VALOR,"@E 99,999,999,999.99") )
							(cAliasSRD)->( dbSkip() )
							Loop
						EndIf
					
						If Ascan( aVerbaDupl,(cAliasSRD)->(RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC)) == 0
							Aadd(aVerbaDupl,(cAliasSRD)->(RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC))
						Else 
							If aTotRegs[8] == 0
								cLog := STR0008 //"Verba duplicada nos acumulados.    Filial/Matricula   Verba   Competencia             Valor"
								Aadd(aTitle,cLog)  
								Aadd(aLog,{})
								aTotRegs[8] := len(aLog)
							EndIf	             
							Aadd(aLog[aTotRegs[8]],SPACE(35)+(cAliasSRD)->RD_FILIAL+"-"+(cAliasSRD)->RD_MAT+SPACE(10)+(cAliasSRD)->RD_PD+SPACE(05)+substr((cAliasSRD)->RD_DATARQ,5,2)+"/"+substr((cAliasSRD)->RD_DATARQ,1,4)+SPACE(5)+ transform((cAliasSRD)->RD_VALOR,"@E 99,999,999,999.99") )
						EndIf		
			
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se deve tratar adiantamento e grava no array para ³
						//³tratamento posterior                                       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If cVerifAdt == "S" .And. (cAliasSRD)->RD_PD == aCodFol[007,1]
							cMesPag := STRZERO(MONTH((cAliasSRD)->RD_DATPGT),2)      
							cMesRef := substr((cAliasSRD)->RD_DATARQ,5,2)      
							GravaFun( cMesPag, "A", (cAliasSRD)->RD_VALOR, (cAliasSRD)->RD_DATPGT, substr((cAliasSRD)->RD_DATARQ,5,2)  )
				        Endif				
			
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica para que seja utilizada apenas uma verba ³
						//³de Deducao de Dependentes no Mes/Ano              ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						//-- Semanalistas ou Pagamento Semanal
						If ( (cAliasSRA)->RA_CATFUNC == "S" .Or. (cAliasSRA)->RA_TIPOPGT == "S" ) .And. (cAliasSRD)->RD_PD == aCodFol[059,1]
							If Ascan(aDedDpSem,{ |x| x[1] == (cAliasSRD)->RD_PD .And.;
							 		 x[2] == (cAliasSRD)->RD_DATPGT }) > 0
								(cAliasSRD)->( dbSkip() )
								Loop
							EndIf
			    	    	Aadd(aDedDpSem, { (cAliasSRD)->RD_PD, (cAliasSRD)->RD_DATPGT,;
				 	        			   (cAliasSRD)->RD_VALOR, (cAliasSRD)->RD_SEMANA })
						EndIf
						//-- Deducao de dependentes e Inss para 13o salario
						//-- Pode ocorrer uma rescisao de contrato apos o pagamento da 2a parcela do 13o salario
						//-- Neste caso nao devo considerar a mesma verba duas vezes, logo considero somente a ultima ocorrencia
						//-- da verba, que neste caso esta na folha do mes em que ocorreu a rescisao de trabalho.
						If !( (cAliasSRA)->RA_CATFUNC == "S" .Or. (cAliasSRA)->RA_TIPOPGT == "S" ) .And. ;
							( (cAliasSRD)->RD_PD == aCodFol[062,1] .Or. (cAliasSRD)->RD_PD == aCodFol[169,1] )
							If !( (cAliasSRD)->RD_PD == aCodFol[169,1] .And. (cAliasSRD)->RD_TIPO2 $"C*I" )
								If Ascan(aDedDp13o,{ |x| x[1] == (cAliasSRD)->RD_PD .And.;
								 		 x[2] == (cAliasSRD)->RD_DATPGT }) > 0
									(cAliasSRD)->( dbSkip() )
									Loop
								Endif
				        		Aadd(aDedDp13o, { (cAliasSRD)->RD_PD, (cAliasSRD)->RD_DATPGT })
							EndIf                                                                        
					
						EndIf
			
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se recebeu saldo de salario e gerada a data de pagamento³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If (cAliasSRD)->RD_PD == aCodFol[048,1] 
							dDtPgRes := (cAliasSRD)->RD_DATPGT
						Endif	         
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Esta função buscará os valores das verbas no acumulado,      ³
						//³e suas incidências, e as guardará no array afun              ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						f038MontaDados((cAliasSRD)->RD_PD,(cAliasSRD)->RD_FILIAL,"N", cAliasSRD,cCompete,cVerifAdt)
						
						(cAliasSRD)->( dbSkip())
					Enddo
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Trata a geracao das informacoes complementares referente    ³
					//³rateio do plano de saude.								   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					// Realiza busca na tabela de historico RHS dos planos de assistencia medica/odontologica
					aBenef	:= {}

					#IFDEF TOP
						If !ExeInAs400()
							cAliasRHS 	:= "QRHS"
							If ( Select( cAliasRHS ) > 0 )
								( cAliasRHS )->( dbCloseArea() )
							EndIf 
							cCposQuery := "% "
					  		For nField := 1 To nRhsFields
								cCposQuery += aRhsFields[ nField , 01 ] + ", "
							Next nField
							cCposQuery += "R_E_C_N_O_ RECNO %"
							cWhere		:=	" RHS.RHS_FILIAL = '" + (cAliasSRA)->RA_FILIAL + "' AND RHS.RHS_MAT = '" + (cAliasSRA)->RA_MAT + "' AND " +;
											" RHS.RHS_TPLAN = '1' AND RHS.RHS_DATPGT >= '" + cDtPesqI + "' AND RHS.RHS_DATPGT <= '" + cDtPesqF + "' AND RHS.RHS_VLRFUN > 0 "
							cWhere		:= "%" + cWhere + "%"
							
							BeginSql alias cAliasRHS
								SELECT %exp:cCposQuery%
								FROM %table:RHS% RHS
								WHERE  %exp:cWhere%
					   				   AND RHS.%notDel%
								ORDER BY RHS.RHS_FILIAL, RHS.RHS_MAT 
							EndSql
				
							For nField := 1 To nRhsFields
								IF !( aRhsFields[ nField , 02 ] == "C" )
									TcSetField(cAliasRHS,aRhsFields[nField,01],aRhsFields[nField,02],aRhsFields[nField,03],aRhsFields[nField,04])
								EndIF
							Next nField 
						Else
							dbSelectArea( cAliasRHS )
							( cAliasRHS )->( dbGoTop() )
							( cAliasRHS )->( dbSeek( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT ) ) 
						EndIf
					#Else
						dbSelectArea( cAliasRHS )
						( cAliasRHS )->( dbGoTop() )
						( cAliasRHS )->( dbSeek( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT) )  
					#ENDIF
				
					While (cAliasRHS)->(RHS_FILIAL + RHS_MAT) == (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT
						If (cAliasRHS)->RHS_TPLAN == "1" .And. dToS( (cAliasRHS)->RHS_DATPGT ) >= cDtPesqI .And. dToS( (cAliasRHS)->RHS_DATPGT ) <= cDtPesqF .And. (cAliasRHS)->RHS_VLRFUN > 0
							PosSrv( (cAliasRHS)->RHS_PD, (cAliasSRA)->RA_FILIAL )
							cDescri  := Alltrim( SRV->RV_DESC )
							cTipDirf := AllTrim( SRV->RV_DIRF )
							cSvDescri:= cDescri
							If cTipDirf == 'R'
								f038DescrAss(@cDescri,@cCNPJCompl,.T.,cAliasRAS,(cAliasRHS)->RHS_PD,@cGraupar, @dDpNasc, Nil, cAliasRHS)
								If ( nPos := aScan( aBenef, { |aBenef| aBenef[16] == cGraupar .And. aBenef[10] == (cAliasRHS)->RHS_PD .And. aBenef[1] == cDescri } ) ) == 0 
									aAdd(aBenef,{cDescri,cCNPJCompl,"","","","","","",(cAliasRHS)->RHS_VLRFUN,(cAliasRHS)->RHS_PD,cTipDirf,"",.F.,"","",cGraupar,dDpNasc,""})
								Else
									aBenef[nPos, 9] += (cAliasRHS)->RHS_VLRFUN
								EndIf
							EndIf
							//Reinicializa variaveis para nova busca 
				            cCNPJCompl	:= ""
				            cDescri		:= cSvDescri
				            cGraupar	:= ""
						EndIf
						(cAliasRHS)->(DBSkip())
					EndDo
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se tem algum funcionario de ferias em dezembro,    ³
					//³cujas férias serão pagas na folha de janeiro,  e a folha de ³
					//³janeiro ainda esta em aberto.                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("SRH")
					SRH->(dbSeek ( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT ))
					While SRH->(!eof()) .And. SRH->RH_FILIAL+SRH->RH_MAT == (cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT
						If SRH->RH_DTRECIB >= dDtPesIHist .AND. SRH->RH_DTRECIB <= dDtPesFHist	
							fBuscaFer_Res("F")                              
						EndIf			
						SRH->( dbSkip() )
					EndDo	


				
		        if len(afunc)<>0
					aAdd(aCPF,{	(cAliasSRA)->RA_CIC,	;	// 1 - CPF do funcionario
								cCodRet,	;	// 2 - Retencao
								cResExt,		;	//Estrangeiro  1=SIM 2 = NAO
								cIdnIF,		;	// NIF
								cCodNif,	;	// Codigo do NIF
								aFunc,		;	// Valores  
								(cAliasSRA)->RA_MOLEST,; // Molestia grave
								(cAliasSRA)->RA_FILIAL, ; //Filial   
								(cAliasSRA)->RA_MAT, ; //Matricula
								aBenef, ; //Beneficiarios 
	                    		cTpRend, ; // Tipo de Rendimento  
	                    		cFrmTrb  }) // Tipo de Rendimento  
				Endif	
				(cAliasSRA)->( dbSkip())
		    Enddo                           
		    cFilArray := aArrayFil[nI]
		    fGrv1300(aCPF,lIndic13,cCompete,cFilArray) // Grava registros do TAF
		    aCPF := {} // limpa aCPF
		   	(cAliasSRD)->(dbcloseArea())
			(cAliasSRA)->(dbcloseArea())
		  Next nX
        Endif
    Else
		cMsgLog := OemToAnsi(STR0002) + " " + aArrayFil[nI] + " - " + OemToAnsi(STR0003) + " " + OemToAnsi(cCompete) + " " + OemToAnsi(STR0009) //#"Filial 99999 Competencia 99999 Evento S-1380 Nao gerado, Nao existe Folha Aberta para Periodo" 
		fGp23GrLog(aArrayFil[nI], cEvento, cMsgLog,"1")
		aAdd(aLogs, cMsgLog)	                                 
    Endif
Next nI



SRH->( retIndex() )                   
                          

RHP->( retIndex() )                   


	
Return()                   
                                                            
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fBenefici   ³ autor ³ Marcia Moura        ³ Data ³ 02/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega array com informacoes do cadastro de beneficiarios ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fBenefic(aCodBenef,cFilFun,cMatFun,dDataCalc)
Local cAlias := ALIAS()
Local aAux   := {}


aCodBenef   := {}

dbSelectArea( "SRQ" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega array com dados do cadastro de beneficiarios	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dbSeek( cFilFun + cMatFun )
	nArray := 0
	While SRQ->RQ_FILIAL+SRQ->RQ_MAT == cFilFun + cMatFun
		
		If SRQ->(FieldPos('RQ_DTINI')) > 0 .and. SRQ->(FieldPos('RQ_DTFIM')) > 0 .and.;
			(!Empty(SRQ->RQ_DTINI) .or. !Empty(SRQ->RQ_DTFIM))
            
			If (!Empty(SRQ->RQ_DTINI) .and. dDataCalc < SRQ->RQ_DTINI) .or.;
	 		   (!Empty(SRQ->RQ_DTFIM) .and. dDataCalc > SRQ->RQ_DTFIM)
				dbSkip()
				Loop
			EndIf		
		EndIf
		aAux := { "", 0, 0, 0, "", .F., "", "", "", "", "", "", "", "" , "S", "", "", "" }
		
		aAux[1] := SRQ->RQ_VERBFOL
		aAux[2] :=0
		aAux[3] := SRQ->RQ_NASC
		aAux[4] := SRQ->RQ_NOME
	  	aAux[5] := SRQ->RQ_CIC //ADICIONANDO O NUMERO DO CPF DO BENEFICIARIO NO ARRAY
		Aadd(aCodBenef, aAux )
		dbSkip()
	EndDo
EndIf
dbSelectArea( cAlias )

Return .T.




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³f038MontaDadosºAutor  ³Microsiga       º Data ³  28/11/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca os valores das verbas no acumulado e suas incidências,º±±
±±º          ³e as guardará no array afun, para gravar posteriormente nas º±±
±±º          ³tabelas do TAF                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cPd       = Codigo da verba                                º±±
±±º          ³ cCodFil   = Codigo da Filial                               º±±
±±º          ³ cTipoCalc = "Normal","Rescisao", "Ferias"                  º±±
±±º          ³ cAliasDirf= Alias que esta sendo usado no momento          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function f038MontaDados( cPD, cCodFil, cTipoCalc, cAliasDirf,cCompete, cVerifAdt)

Local aArea2			:= GetArea()
Local cCNPJCompl	:= ""
Local cCNPJFAss		:= ""
Local cCodAsSau 	:= ""
Local cCodFAss		:= ""
Local cDescri		:= ""
Local cGraupar      := ""
Local cIdCalVb		:= ""
Local cMesPag
Local cNomeForn 	:= "" 
Local cTabForn  	:= ""
Local cTabPlano 	:= ""
Local cTipDirf		:= ""
Local cSvDescri		:= ""
Local cVbOdoT	    := "" 
Local dDtPgtAb		:= ctod( "  /  /  " )
Local dDtPesIHist	:= ctod( "  /  /  " )
Local dDtPesFHist	:= ctod( "  /  /  " )
Local lCondicao		:= .F.
Local lOdoSodp		:= .F.
Local lSeekRatAM	:= .F.							// Variavel para controlar se encontrou informacoes de Rateio no arquivo
Local nPos			:= 0   
Local nVerbaAb		:= 0
Local nValorAb		:= 0
Local aAreaAux		:= (cAliasSRD)->( GetArea() )
Local lVerbPlSau	:= .F.
Local nPerc1 := 0.40
Local nPerc2 := 0.60                                   
Local nUltDia := 0   
Local dPagtoMes := ctod( "  /  /  " )

dDtPesIHist	:= CTOD("01/"+Substr(cCompete,1,2) + "/" +Substr(cCompete,3,4))
nUltDia:= f_UltDia(dDtPesIHist)   //Ultimo dia do Mes            
dDtPesFHist:= cTod(StrZero(nUltDia,2)+"/"+Substr(cCompete,1,2)+"/"+Substr(cCompete,3,4))


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona a Verba no SRV³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PosSrv(cPd,cCodFil)
cTipDirf := AllTrim( SRV->RV_DIRF )
cDescri  := Alltrim( SRV->RV_DESC )
cSvDescri:= cDescri

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o funcionário tiver multiplos vinculos, garante que o valor³
//³da dedução de dependentes foi utilizado somente em uma        ³
//³das matriculas.                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPd $ aCodFol[059,1] + "*" + aCodFol[060,1] + "*" + aCodFol[061,1] + "*" + aCodFol[062,1]
	cAnoMesDep := If( cTipoCalc $ "R#F", MesAno(SRR->RR_DATA), MesAno((cAliasSRD)->RD_DATPGT) )
	If Ascan(aDependentes,{|x|X[1]==(cAliasSRA)->RA_CIC .And. X[2]==cAnoMesDep .And. X[3]==cPd .and. X[4] # (cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT} ) # 0 
		RestArea( aArea2 )
		Return
	Else
		AaDd(aDependentes,{(cAliasSRA)->RA_CIC,cAnoMesDep,cPd, (cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT } )
	EndIf
EndIf 

If cTipoCalc $ "N"             
	If SRV->( eof() ) .and. !empty( cPd )
		If aTotRegs[7] == 0
			cLog := STR0010 //"Verba consta nos acumulados, mas nao consta no cadastro de verbas.   Verba    Competencia             Valor"
			Aadd(aTitle,cLog)  
			Aadd(aLog,{})
			aTotRegs[7] := len(aLog)
		EndIf	     
		Aadd(aLog[aTotRegs[7]],space(70)+cPd+space(06)+substr((cAliasSRD)->RD_DATARQ,5,2)+"/"+substr((cAliasSRD)->RD_DATARQ,1,4) +space(04)+transform((cAliasSRD)->RD_VALOR,"@E 99,999,999,999.99") )
		RestArea( aArea2 )
		Return
	EndIf
EndIf

If SRV->RV_IR =="S" .and. empty(SRV->RV_DIRF)
	If aTotRegs[2] == 0
		cLog := STR0011 //"Verba com incidência para IR, mas sem configuração para DIRF."
		Aadd(aTitle,cLog)  
		Aadd(aLog,{})
		aTotRegs[2] := len(aLog)
	EndIf	             
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quando for codigo de Desc. de Adiantamento e estiver Incid. p/ ³
//³Rend. Tributavel ja considerado no tratamento de adiantamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cPd == aCodFol[031,1] .or. cPd == aCodFol[032,1]) .And. cVerifAdt == "S" .and. (POSSRV(aCodFol[031,1],(cAliasSRA)->RA_FILIAL,"RV_DIRF") == "A " .OR. POSSRV(aCodFol[032,1],(cAliasSRA)->RA_FILIAL,"RV_DIRF") == "A " )
			dPagtoMes := (cAliasSRD)->RD_DATPGT
			cVerifAdt := "N"
		   	#IFDEF TOP   
		   		If TcSrvType()<>"AS/400"
			   		nOldRec :=	(cAliasSRD)->R_E_C_N_O_
			   	Else                                 
			   		nOldRec :=	(cAliasSRD)->( Recno() )
			   	EndIf	
		   	#ELSE
		    	nOldRec :=	(cAliasSRD)->( Recno() )
			#ENDIF	 
			cMesAno := strzero(val(substr( (cAliasSRD)->RD_DATARQ, 1,4))-1,4)+"12"
		    cChave	:= (cAliasSRD)->RD_FILIAL+(cAliasSRD)->RD_MAT+(cAliasSRD)->RD_DATARQ+aCodfol[007,1]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Por nao poder utilizar o comando DbSeek quando utiliza-se uma query³
			//³estamos fazendo a busca diretamente na tabela.                     ³
			//³POR FAVOR NAO ALTERAR ESTE ALIAS.                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SRD")
		    SRD->( dbSetOrder(1) )
		    If SRD->( dbSeek(cChave))
					GravaFun( cMesPag, "A", SRD->RD_VALOR*(-1), dPagtoMes,  substr((cAliasSRD)->RD_DATARQ,5,2)  )
			EndIf
			(cAliasSRD)->( dbGoTo( nOldRec ) )	
	RestArea( aArea2 )
Endif			
      
If cTipoCalc == "N"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³COMPARA ANO DE PAGAMENTO COM ANO DE PROCESSAMENTO E PARA COMPLEMENTO DE 13o.³
	//³PAGO NO ANO SEGUINTE DEVE CONSIDERAR COMO DEZEMBRO DO ANO DE PROCESSAMENTO. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lCondicao := Year((cAliasSRD)->RD_DATPGT) == Year(dDtPesIHist) .and. Month((cAliasSRD)->RD_DATPGT) == Month(dDtPesIHist) .Or. ;
					 ( ( If(Len(cTipDirf)==1,cTipDirf $ "JxKxL",cTipDirf$ "B1xT1xC1xM1") .Or.;
						 SRV->RV_CODFOL == "0183") .And. (cAliasSRD)->RD_DATPGT  > dDtPesFHist)
				
ElseIf cTipoCalc $ "F"             
   	lCondicao	:= YEAR(SRH->RH_DTRECIB)+Month(SRH->RH_DTRECIB) ==YEAR(dDtPesIHist)+Month(dDtPesIHist)
ElseIf cTipoCalc $ "R"            
	lCondicao	:= YEAR(SRR->RR_DATA)+Month(SRR->RR_DATA) == YEAR(dDtPesIHist)+Month(dDtPesIHist)
ElseIf cTipoCalc $ "13"             
	lCondicao	:= YEAR(SRI->RI_DATA)+Month(SRI->RI_DATA) == YEAR(dDtPesIHist)+Month(dDtPesIHist)
EndIf	   
	
If lCondicao		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Mes de Pagamento para gravacao SR4³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipoCalc $ "N"             
		cMesPag := STRZERO(MONTH((cAliasSRD)->RD_DATPGT),2)      
		cMesRef := substr((cAliasSRD)->RD_DATARQ,5,2)      
		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Antecipacao no mes 12 indica que e uma rescisao e deve entrar na DIRF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 //	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 //	³Para rescisao antes da 2a parcela, esta gerando verba com id. 183, ³
	 //	³e nao pode ser abatido na DIRF.                                    ³
	 //	³So podera ter abatimento apos calculo da 2a parcela.               ³
	 //	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SRV->RV_CODFOL == "0183" .And. Right((cAliasSRD)->RD_DATARQ,2) = "12" .And.;
		   cMesPag $ "12/01" .And. cTipDirf == "N" 
		   	#IFDEF TOP   
		   		If TcSrvType()<>"AS/400"
			   		nOldRec :=	(cAliasSRD)->R_E_C_N_O_
			   	Else                                 
			   		nOldRec :=	(cAliasSRD)->( Recno() )
			   	EndIf	
		   	#ELSE
		    	nOldRec :=	(cAliasSRD)->( Recno() )
			#ENDIF			    	
    
		    cChave	:= (cAliasSRD)->RD_FILIAL+(cAliasSRD)->RD_MAT+(cAliasSRD)->RD_DATARQ+aCodfol[247,1]

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Por nao poder utilizar o comando DbSeek quando utiliza-se uma query³
			//³estamos fazendo a busca diretamente na tabela.                     ³
			//³POR FAVOR NAO ALTERAR ESTE ALIAS.                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    SRD->( dbSetOrder(1) )
		    If SRD->( dbSeek(cChave))
				cTipDirf := "J"
			EndIf
			(cAliasSRD)->( dbGoTo( nOldRec ) )	
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando o parâmetro MV_DINSSFM estiver com "Sim", o sistema  gera o                 ³
		//³valor do desconto do INSS ferias mes seguinte( Id. 232), quando as férias          ³
		//³são gozadas em mais de um mês.                                                     ³
		//³O tratamento abaixo foi feito para deduzir o valor do Inss férias no mês seguinte, ³
		//³para que os rendimento tributável fique correto.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cAliasSRD)->RD_PD == aCodFol[164,1]    
		   	#IFDEF TOP   
		   		If TcSrvType()<>"AS/400"
			   		nOldRec :=	(cAliasSRD)->R_E_C_N_O_
			   	Else                                 
			   		nOldRec :=	(cAliasSRD)->( Recno() )
			   	EndIf	
		   	#ELSE
		    	nOldRec :=	(cAliasSRD)->( Recno() )
			#ENDIF			    	

			nMes := val(substr( (cAliasSRD)->RD_DATARQ, 5,2)) -1

			If nMes < 1 
				cMesAno := strzero(val(substr( (cAliasSRD)->RD_DATARQ, 1,4))-1,4)+"12"
			Else                                                                        
				cMesAno := substr( (cAliasSRD)->RD_DATARQ, 1,4)+strzero(nMes,2)
			EndIf	 
			
			cChave	:= (cAliasSRD)->RD_FILIAL+(cAliasSRD)->RD_MAT+cMesAno+aCodfol[232,1]
			SRD->( dbSetOrder(1) )
		    If SRD->( dbSeek(cChave))   
		    	If Year((cAliasSRD)->RD_DATPGT)+MONTH((cAliasSRD)->RD_DATPGT) == cMesAno
					GravaFun( cMesPag, "A", SRD->RD_VALOR*(-1), (cAliasSRD)->RD_DATPGT,  substr((cAliasSRD)->RD_DATARQ,5,2)  )
				EndIf	
			EndIf	
			(cAliasSRD)->( dbGoTo( nOldRec ) )	
		EndIf	
  	
  	ElseIf cTipoCalc $ "R#F"             
		cMesPag := STRZERO(MONTH(If(cTipoCalc $ "R",SRR->RR_DATAPAG,SRH->RH_DTRECIB) ),2)

		If cTipoCalc $ "R" .AND. SRV->RV_CODFOL == "0183" .And. STRZERO(MONTH(SRR->RR_DATAPAG),2)=="12" .And.;
		   cMesPag $ "12/01" .And. cTipDirf == "N" 
    
	    	nOldRec :=	SRR->( Recno() )
    
		    cChave	:= SRR->RR_FILIAL+SRR->RR_MAT+"R"+dTos(SRR->RR_DATAPAG)+aCodfol[247,1]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Por nao poder utilizar o comando DbSeek quando utiliza-se uma query³
			//³estamos fazendo a busca diretamente na tabela.                     ³
			//³POR FAVOR NAO ALTERAR ESTE ALIAS.                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    SRR->( dbSetOrder(1) )
		    If SRR->( dbSeek(cChave))
				cTipDirf := "J"
			EndIf
			SRR->( dbGoTo( nOldRec ) )	
		EndIf

  	ElseIf cTipoCalc $ "13"             
		cMesPag := STRZERO(MONTH(SRI->RI_DATA),2)
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazenar valor do Abono mes seguinte (id 074 e 079), qdo a verba  ³
	//³estiver com codigo dirf = a "I", para podermos deduzir seu valor   ³
	//³do vlr dos isentos, qdo elas estiverem  mesmo mes que a verba 164  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (SRV->RV_CODFOL == "0164") .or.( ( SRV->RV_CODFOL == "0074" .or. SRV->RV_CODFOL == "0079") .and. cTipDirf == "0" )  	
        nVerbaAb := If( cTipoCalc $ "R#F", SRR->RR_PD		, If(cTipoCalc $ "13", SRI->RI_PD		,(cAliasSRD)->RD_PD		)	)
        nValorAb := If( cTipoCalc $ "R#F", SRR->RR_VALOR	, If(cTipoCalc $ "13", SRI->RI_VALOR	,(cAliasSRD)->RD_VALOR	)	)
		dDtPgtAb := If( cTipoCalc $ "R#F", SRR->RR_DATAPAG	, If(cTipoCalc $ "13", SRI->RI_DATA		,(cAliasSRD)->RD_DATPGT	)	)
		Aadd(aAbono, { cMesPag, SRV->RV_CODFOL, nVerbaAb, nValorAb, cTipDirf, dDtPgtAb } )
   	EndIf

	If !cTipDirf$ "Nx "
		If cTipoCalc $ "N"
			nVal		:= (cAliasSRD)->RD_VALOR
			dDtPagto	:= (cAliasSRD)->RD_DATPGT
		ElseIf cTipoCalc $ "R#F"             			
			nVal		:= SRR->RR_VALOR
			dDtPagto	:= SRR->RR_DATAPAG
	  	ElseIf cTipoCalc $ "13"             
			nVal		:= SRI->RI_VALOR
			dDtPagto	:= SRI->RI_DATA
		EndIf                     
		
		If cTipoCalc $ "N"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica Mes Para Saber Se e 13o  Muda a Letra               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Right((cAliasSRD)->RD_DATARQ,2) == "13" .And. cTipDirf == "A"
				cTipDirf := "J"
			ElseIf Right((cAliasSRD)->RD_DATARQ,2) == "13" .And. cTipDirf$ "B"
				cTipDirf := "B1"
			ElseIf Right((cAliasSRD)->RD_DATARQ,2) == "13" .And. cTipDirf$ "C"
				cTipDirf := "C1"
			ElseIf Right((cAliasSRD)->RD_DATARQ,2) == "13" .And. cTipDirf$ "T"
				cTipDirf := "T1"
			ElseIf Right((cAliasSRD)->RD_DATARQ,2) == "13" .And. cTipDirf$ "D"
				cTipDirf := "L"
			Endif

		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Desprezar verbas do complemento do 13o ano base anterior³
			//³ ou posterior ao ano de processamento                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (If(Len(cTipDirf)==1,cTipDirf$ "JxKxL",cTipDirf$ "B1xT1xC1xM1" )) 
				if  Year((cAliasSRD)->RD_DATPGT)+Month((cAliasSRD)->RD_DATPGT) > val(Substr(cCompete,3,4)+Substr(cCompete,1,2))
					if  Val(Substr((cAliasSRD)->RD_DATARQ,1,6)) # val(Substr(cCompete,3,4)+Substr(cCompete,1,2))
						RestArea( aArea2 )
						Return
					Endif
				Endif
			Endif	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Despreza Complemento 13o. pago em janeiro do ano seguinte³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( If(Len(cTipDirf)==1,cTipDirf$ "JxKxL",cTipDirf$ "B1xT1xC1xM1") ) .And. (Year((cAliasSRD)->RD_DATPGT)+Month((cAliasSRD)->RD_DATPGT) > val(Substr(cCompete,3,4)+Substr(cCompete,1,2)))
				RestArea( aArea2 )
				Return
			Endif	
		EndIf		
        	
		If cTipDirf $ 'AxExFxGxHxIxJxOxPxTxU'
        	If SRV->RV_TIPOCOD == "2" //Desconto
				nVal *= -1                                  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rendimento Tributavel sera 60 % decorrente do transporte de Passageiro. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf SRV->RV_TIPOCOD == "1" .and. cTipDirf$ "A" .and. SRV->RV_COD $ cTranspAp

                nPerc2 := 0.60
				if year(dDTpagto) > 2012
	                nPerc2 := nPRca2
				endif
				
				// Antes de mudar a base, deve lancar a diferenca como Rendimento Isento e Nao Tributavel (letra I)
				GravaFun( cMesPag, "I", (nVal-(nVal * nPerc2)), dDtPagto,  substr((cAliasSRD)->RD_DATARQ,5,2)  )

				cDescri   := STR0012	// "Prest.Serv.Transp.Passag."
				If AT(cDescri,cInfOut) = 0
					cInfOut += If( Len( cInfOut ) > 0, ", ", "" ) + cDescri
				Endif   

				nVal := nVal * nPerc2
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rendimento Tributavel para freteiro sera 40 % decorrente do transporte de carga. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf SRV->RV_TIPOCOD == "1" .and. cTipDirf$ "A" .and. (cAliasSRA)->RA_CATEG == "15"

			    nPerc1 := 0.40
			   	if year(dDTpagto) > 2012
	                nPerc1 := nPRca1
				endif

                             
				// Antes de mudar a base, deve lancar a diferenca como Rendimento Isento e Nao Tributavel (letra I)
				GravaFun( cMesPag, "I", (nVal-(nVal * nPerc1)), dDtPagto, substr((cAliasSRD)->RD_DATARQ,5,2)  )

				cDescri   := STR0013	// "Prest.Serv.Transp.Carga"
				If AT(cDescri,cInfOut) = 0
					cInfOut += If( Len( cInfOut ) > 0, ", ", "" ) + cDescri
				Endif   

				nVal := nVal * nPerc1
			Endif
   		Elseif cTipDirf$ 'D'
	    	If SRV->RV_TIPOCOD == "1" //Provento
            	nVal *= -1
			Endif
		Elseif cTipDirf$ 'BxCxKxLxQ'
	    	If SRV->RV_TIPOCOD $ "1*3" //Provento ou Base
				If !cTipDirf$ "KxBxC" 
					nVal *= -1
				Endif
				If cTipDirf == "C" .And. SRV->RV_TIPOCOD == "1" //Provento
					nVal *= -1
				Endif
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Implementa informacoes referente aos Beneficiarios³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Informacoes referentes a 13o³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTipDirf $ "K"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Pesquisa as verbas de 13 e acrescenta uma linha se elas existirem. ³
				//³Se encontrar mais alguma de 13 acumula os valores ( cTipDirf = K)  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			 	cVerba := cPD
			 	nPos := Ascan(aBenef,{|x| (x[6]=cVerba	.or. x[7] = cVerba)})
				If nPos > 0 
					If ! aBenef[nPos,13]
						aadd(aBenef,{	aBenef[nPos,01]+" Ref. a 13o"	,;  //1
										aBenef[nPos,02]					,;	//2
										aBenef[nPos,03]					,;	//3
										aBenef[nPos,04]					,;	//4
										aBenef[nPos,05]					,;	//5
										aBenef[nPos,06]					,;	//6
										aBenef[nPos,07]					,;	//7
										aBenef[nPos,08]					,;	//8
										nVal							,;	//9
										""								,; 	//10 VERBA
										cTipDirf						,; 	//11 TIPO RENDIMENTO
										aBenef[nPos,12]					,;	//12
										.T.  							,;	//13
										""                              ,;  //14
										""                              ,;  //15
										""								,;  //16 Grau Parentesco
										""								,; 	//17 Mes Pagto - utilizado na assit medica qdo tem rateio
										""								}) 	//18 Verba RRA
					Else 
						aBenef[nPos,09]	+= nVal
						aBenef[nPos,11] := cTipDirf
					EndIF
				EndIF					 	                           
			EndIF            
				
			If cTipDirf $ "C
			 	cVerba := cPd
			 	nPos := Ascan(aBenef,{|x| x[3]=cVerba 	.or. x[4] 	=cVerba .or.;
			 	                           x[5]=cVerba 	.or. x[6]	=cVerba .or.;
			 	                           x[7]=cVerba 	.or. x[8]	=cVerba .or.;
			 	                           x[12]=cVerba .or. x[14]	=cVerba	 .or.;
			 	                           x[15]=cVerba 	})
				If nPos > 0
					aBenef[nPos,09]	+= nVal
					aBenef[nPos,11] := cTipDirf
					aBenef[nPos,01] += If("Pensão" $ aBenef[nPos,01],""," Pensão")
				EndIF					 	                           
			EndIF
		
		ElseIf cTipDirf$ 'B1xC1xT1xM1'
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Implementa informacoes referente aos Beneficiarios³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Informacoes referentes a 13o³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Pesquisa as verbas de 13 e acrescenta uma linha se elas existirem. ³
			//³Se encontrar mais alguma de 13 acumula os valores ( cTipDirf = K)  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 	cVerba := cPD
		 	nPos := Ascan(aBenef,{|x| (x[6]=cVerba	.or. x[7] = cVerba)})
			If nPos > 0 
				If ! aBenef[nPos,13]
					aadd(aBenef,{	aBenef[nPos,01]+" Ref. a 13o"	,;  //1 Descricao
									aBenef[nPos,02]					,;	//2 CPF
									aBenef[nPos,03]					,;	//3 Vb Adiantamento
									aBenef[nPos,04]					,;	//4 Vb Folha
									aBenef[nPos,05]					,;	//5 Vb Ferias
									aBenef[nPos,06]					,;	//6 Vb 13 1a parc
									aBenef[nPos,07]					,;	//7 vb 13 2a Parc
									aBenef[nPos,08]					,;	//8 Vb PLR
									nVal							,;	//9 Valor
									""								,; 	//10 VERBA
									cTipDirf						,; 	//11 TIPO RENDIMENTO
									aBenef[nPos,12]					,;	//12
									.T.  							,;	//13 
									""                              ,;  //14
									""                              ,;  //15
									""								,;  //16 Grau Parentesco
									""								,; 	//17 Mes Pagto - utilizado na assit medica qdo tem rateio
									cVerba							}) 	//18 Verba RRA
				Else 
					aBenef[nPos,09]	+= nVal
					aBenef[nPos,11] := cTipDirf
				EndIF
			EndIF					 	                           
		Endif
		
		
		If cTipDirf $"W#2#Z#5#R"	//Informacoes complementares

			// Salva Area Oficial
			aAreaAux := (cAliasSRD)->( GetArea() )

			// Valida a Verba no Historico de Assist. Medica/Odontol. se nao encontrou no Cad. de Dependentes SRB
			DbSelectArea( "RHS" )
			RHS->( DbSetOrder( 1 ) )	// RHS_FILIAL+RHS_MAT+RHS_COMPPG+RHS_ORIGEM+RHS_CODIGO+RHS_TPLAN+RHS_TPFORN+RHS_CODFOR+RHS_TPPLAN+RHS_PLANO+RHS_PD
			RHS->( DBSeek( (cAliasSRD)->RD_FILIAL + (cAliasSRD)->RD_MAT ) )

			While RHS->( ! Eof() ) .and. RHS->( RHS_FILIAL + RHS_MAT ) == (cAliasSRD)->( RD_FILIAL + RD_MAT )
				If RHS->RHS_PD == (cAliasSRD)->RD_PD .And. Str(Year(RHS->RHS_DATA),4) == SubStr((cAliasSRD)->RD_DATARQ,1,4)
					lVerbPlSau := .T.
					Exit
				EndIf
				RHS->( DbSkip() )
			EndDo

			// Valida a Verba no Historico de Co-Participacao/Reembolso se nao encontrou no Cad. de Dependentes SRB
			If ! lVerbPlSau
				DbSelectArea( "RHP" )
				RHP->( DbSetOrder( 1 ) )	// RHP_FILIAL+RHP_MAT+DTOS(RHP_DTOCOR)
				RHP->( DBSeek( (cAliasSRD)->RD_FILIAL + (cAliasSRD)->RD_MAT ) )

				While RHP->( ! Eof() ) .and. RHP->( RHP_FILIAL + RHP_MAT ) == (cAliasSRD)->( RD_FILIAL + RD_MAT )
					If RHP->RHP_PD == (cAliasSRD)->RD_PD .And. SubStr(RHP->RHP_COMPPG,1,4) == SubStr((cAliasSRD)->RD_DATARQ,1,4)
						lVerbPlSau := .T.
						Exit
					EndIf
					RHP->( DbSkip() )
				EndDo
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Desconsiderar neste processamento:																		³
			//³	As Verbas encontradas nos historicos de assist. med./odontol., copartic. e reembolso (RHS e RHP)     	³
			//³ Pois as mesmas serao tratadas posteriormente em processamento especifico.								³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ! lVerbPlSau

				If ( nPos := Ascan( aBenef, {|x| x[10] == cPD } ) ) == 0 
					If cTipDirf == "R"	// Completa Descricao com CNPJ e Razao Social da Empresa Logada quando nao eh Assist. Med. ou Odontol.
						cDescri := cDescri + Space( 30 - Len( cDescri ) )
						cDescri += " / RAZAO SOCIAL: " + AllTrim( aInfo[3] ) + " / CNPJ: " + Transform(Left(aInfo[8],14),'@R ##.###.###/####-##')
						aadd(aBenef, { cDescri, aInfo[8]	, "", "", "", "", "", "", nVal, cPD, cTipDirf, "", .F., "", "", cGraupar, "", "" } )
					Else
						aadd(aBenef, { cDescri, cCNPJCompl	, "", "", "", "", "", "", nVal, cPD, cTipDirf, "", .F., "", "", cGraupar, "", "" } )
					EndIf
				Else
					aBenef[nPos,09] += nVal
				EndIf

			EndIf

			// Retorna para Area Oficial
			RestArea( aAreaAux )

		Endif

		If cTipDirf == "I" //Rendimentos isentos e nao tributaveis
			If at( cDescri, cInfOut ) == 0
				cInfOut += If( Len( cInfOut ) > 0, ", ", "" ) + cDescri
			Endif   
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Deduz redutor da Base de IR.							³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SRV->RV_CODFOL $ "0408/0410/0411"
			GravaFun( cMesPag, "A", nVal*(-1), dDtPagto, substr((cAliasSRD)->RD_DATARQ,5,2) )
		ElseIf SRV->RV_CODFOL == "0409"
			If !lRedutor13
				GravaFun( cMesPag, "J", nVal*(-1), dDtPagto,  substr((cAliasSRD)->RD_DATARQ,5,2)  )
				lRedutor13 := .T.
			Else
				dbSelectArea( cAliasDirf )
				RestArea( aArea2 )
				Return
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava no Arquivo de Movimento da DIRF SR4                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipDirf == "O1" .And. SRV->RV_TIPOCOD == "2"//O1 = Outros Rendimentos | 2 = Desconto
			GravaFun( cMesPag, cTipDirf, nVal*(-1), dDtPagto, substr((cAliasSRD)->RD_DATARQ,5,2)  )    
		Else
			if !empty(cTipDirf) .and. nVal <>0 
				GravaFun( cMesPag, cTipDirf, nVal, dDtPagto, substr((cAliasSRD)->RD_DATARQ,5,2)  )
			Endif
		EndIf
		lGravouAlgum := .T.
	Endif
Endif
	
RestArea( aArea2 )
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GravaFun  ºAutor  ³Microsiga           º Data ³  01/19/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Guarda os valores dos funcionarios, com suas incidencias,  º±±
±±º          ³ no array afunc, para posterior gravação no taf             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaFun( cMesPag, cTipDirf, nVal, dDtPagto, cMesRef )
Local nPos		:= 0
Local cTipo13 := ''    


       

if (If(Len(cTipDirf)==1,cTipDirf$ "JxKxL",cTipDirf$ "B1xT1xC1xM1" ))
	 cTipo13 := "1"
else             
	 cTipo13 := "2"
Endif

nPos := Ascan(aFunc,{ |x| x[1] = dDtPagto .And. x[2] == PADR(cTipDirf,2)})


If nPos > 0
	aFunc[nPos,3] += nVal
Else
	Aadd( aFunc, { dDtPagto, cTipo13,PADR( cTipDirf, 2 ), nVal, cMesPag, cMesRef } )
Endif

Return	

/*		
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³f038DescrAss  ºAutor  ³Adrianne Furtadoº Data ³  16/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a descricao da informação complementar de cada depen- º±±
±±º          ³dente de Assistencia Médica.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cDescri   = Descrição passada por referencia.              º±±
±±º          ³ cCNPJFAss = CNPJ Complementar passado por referencia para  º±±
±±º          ³             pegar o CNPJ do fornecedor de Assist. de Saude.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function f038DescrAss(cDescri,cCNPJFAss,lTemRateio,cAliasRAS,cVbaRAS,cGraupar,dDpNasc,lOdoSodp,cAliasHist,lReembolso)

Local cAliasPla := ""
Local cChave	:= ""
Local cCodForn	:= ""
Local cCompAMAO := ""
Local cCompDesc := ""
Local cCPFDeAg	:= ""
Local cNomeDeAg	:= ""
Local dDataNasc := ctod( "  /  /  " )
Local cNomeForn := "" 
Local cPrefix	:= ""
Local cTabPlano := ""
Local cTabForn  := ""
Local lAchou 	:= .F.            
Local lAltDescr := .F.
Local nTamCPl	:= TamSX3("RHN_PLANO")[1]
Local nTamTPl	:= TamSX3("RHN_TPPLAN")[1]

Default cAliasHist 	:= "SRDRHS"+cEmpAnt
Default lReembolso  := .F.
Default lTemRateio	:= .F.

cAliasPla := cAliasHist

//Monta o prefixo do campo pois o processo e' executado para as tabelas RHS e RHP
If cAliasHist == "SRDRHS"+cEmpAnt
	cPrefix	:= "RHS_"
ElseIf cAliasHist == "QRHS"
	cPrefix	:= "RHS_"
ElseIf cAliasHist == "QRHP"
	cPrefix	:= "RHP_"
Else  
	cPrefix	:= cAliasPla + "_"
EndIf		

//Verifica o tipo de fornecedor da assistencia/odonto
If (cAliasPla)->( &(cPrefix+"TPFORN") ) == "1"//Assistencia Medica
	cCompAMAO	:= "MED"
	cCompDesc	:= " - Ass.Medica - "
	cTabForn 	:= "S016"//Tabela do Fornecedor de Assistencia Medica
Else//Assistencia Odontologica
	cCompAMAO	:= "ODO"
	cCompDesc	:= " - Ass.Odontol. - "
	cTabForn 	:= "S017"//Tabela do Fornecedor de Assistencia Odontologica
EndIf

//Verifica a origem do lancamento da assistencia medica/odonto
If (cAliasPla)->( &(cPrefix+"ORIGEM") ) == "1"//E' o funcionario
	cCodForn	:= (cAliasPla)->( &(cPrefix+"CODFOR") )
	cGraupar 	:= "T" + cCompAMAO				
ElseIf (cAliasPla)->( &(cPrefix+"ORIGEM") ) == "2"//E' o dependente
	//primeiro verifica se existe o dependente no cadastro de dependente
	DbSelectArea("SRB")
	SRB->(DBSetOrder(1)) 
	SRB->(DBSeek((cAliasPla)->( ( &(cPrefix+"FILIAL") ) + ( &(cPrefix+"MAT") ) )))
	
	// posiciona no primeiro dependente desse funcionario
	While SRB->(RB_FILIAL+RB_MAT) == (cAliasPla)->( ( &(cPrefix+"FILIAL") ) + ( &(cPrefix+"MAT") ) )  .and. !lAchou
		If SRB->RB_COD == (cAliasPla)->( &(cPrefix+"CODIGO") )
			cCodForn	:= (cAliasPla)->( &(cPrefix+"CODFOR") )
			cCPFDeAg	:= SRB->RB_CIC
			cGraupar    := AllTrim(SRB->RB_GRAUPAR) + cCompAMAO 
			cGraupar    += SRB->RB_COD
			cNomeDeAg	:= SRB->RB_NOME
			dDpNasc := SRB->RB_DTNASC
			cVbaRAS		:= (cAliasPla)->( &(cPrefix+"PD") )
			lAchou 		:= .T.
			lAltDescr	:= .T.
		Else
			SRB->(DbSkip())								
		EndIf
	EndDo
ElseIf (cAliasPla)->( &(cPrefix+"ORIGEM") ) == "3"// E' o agregado
	//primeiro verifica se existe no cadastro novo de plano de saude
	DbSelectArea("RHM")
	DbSetOrder( RetOrdem( "RHM", "RHM_FILIAL+RHM_MAT+RHM_TPFORN+RHM_CODFOR+RHM_CODIGO" ) )
	If dbSeek( (cAliasPla)->( ( &(cPrefix+"FILIAL") ) + ( &(cPrefix+"MAT") ) + ( &(cPrefix+"TPFORN") ) + ( &(cPrefix+"CODFOR") ) + ( &(cPrefix+"CODIGO") ) ), .F. )
		cCodForn	:= (cAliasPla)->( &(cPrefix+"CODFOR") )
		cCPFDeAg	:= RHM->RHM_CPF
		cGraupar    := "A" + cCompAMAO 
		cGraupar    += RHM->RHM_CODIGO
		cNomeDeAg	:= RHM->RHM_NOME
		cVbaRAS		:= (cAliasPla)->( &(cPrefix+"PD") )
		lAchou 		:= .T.
		lAltDescr	:= .T.
	EndIf
    
	//se nao encontrar, procura o agregado no historico
	If !lAchou
		DbSelectArea("RHN")
		RHN->(DBSeek((cAliasPla)->( ( &(cPrefix+"FILIAL") ) + ( &(cPrefix+"MAT") ) )))
        If cAliasPla $ "QRHS*RHS"
       		cChave :=  "2" + "3" + (cAliasPla)->( &(cPrefix+"CODIGO") ) + (cAliasPla)->( &(cPrefix+"TPFORN") ) + (cAliasPla)->( &(cPrefix+"CODFOR") ) + (cAliasPla)->( &(cPrefix+"TPPLAN") ) + (cAliasPla)->( &(cPrefix+"PLANO") ) + (cAliasPla)->( &(cPrefix+"PD") )
        ElseIf cAliasPla $ "QRHP*RHP"
			cChave :=  "2" + "3" + (cAliasPla)->( &(cPrefix+"CODIGO") ) + (cAliasPla)->( &(cPrefix+"TPFORN") ) + (cAliasPla)->( &(cPrefix+"CODFOR") ) + Space(nTamTPl) + Space(nTamCPl) + (cAliasPla)->( &(cPrefix+"PD") )
        EndIf
		While RHN->(RHN_FILIAL+RHN_MAT) == (cAliasPla)->( ( &(cPrefix+"FILIAL") ) + ( &(cPrefix+"MAT") ) ) .and. !lAchou
			If RHN->RHN_OPERAC + RHN->RHN_ORIGEM + RHN->RHN_CODIGO + RHN->RHN_TPFORN + RHN->RHN_CODFOR + RHN->RHN_TPPLAN + RHN->RHN_PLANO + RHN->RHN_PDDAGR == cChave
				cCodForn	:= (cAliasPla)->( &(cPrefix+"CODFOR") )
				cGraupar    := "A" + cCompAMAO 
				cGraupar    += RHN->RHN_CODIGO
				cNomeDeAg	:= RHN->RHN_NOME
				cVbaRAS		:= (cAliasPla)->( &(cPrefix+"PD") )
				lAchou 		:= .T.
				lAltDescr	:= .T.
			Else
				RHN->(DbSkip())								
			EndIf
		EndDo
	EndIf

	//se nao encontrar, procura o agregado no cadastro de dependente
	If !lAchou
		DbSelectArea("SRB")
		SRB->(DBSetOrder(1)) 
		SRB->(DBSeek((cAliasPla)->( ( &(cPrefix+"FILIAL") ) + ( &(cPrefix+"MAT") ) )))
		
		// posiciona no primeiro dependente desse funcionario
		While SRB->(RB_FILIAL+RB_MAT) == (cAliasPla)->( ( &(cPrefix+"FILIAL") ) + ( &(cPrefix+"MAT") ) ) .and. !lAchou
			//verifica dependente com mesmo codigo do lancamento e que seja de grau de parentesto 'O'
			If SRB->RB_COD == (cAliasPla)->( &(cPrefix+"CODIGO") ) .And. AllTrim(SRB->RB_GRAUPAR) == "O"
				cCodForn	:= (cAliasPla)->( &(cPrefix+"CODFOR") )
				cCPFDeAg	:= SRB->RB_CIC
				cGraupar    := AllTrim(SRB->RB_GRAUPAR) + cCompAMAO 
				cGraupar    += SRB->RB_COD
				cNomeDeAg	:= SRB->RB_NOME
				cVbaRAS		:= (cAliasPla)->( &(cPrefix+"PD") )
				lAchou 		:= .T.
				lAltDescr	:= .T.
			Else
				SRB->(DbSkip())								
			EndIf
		EndDo
	EndIf
EndIf
	
If !Empty(cCodForn) .And. !lReembolso
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca os dados do Fornecedor de Assistencia Medica/Odonto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCNPJFAss 	:= fPosTab(cTabForn,cCodForn,"=",4,,,,6)
	cNomeForn 	:= AllTrim( fPosTab( cTabForn,cCodForn,"=",4,,,,5 ) )

	If lAltDescr// Se verdadeiro indica assistencia medica/odonto de DEPENDENTE/AGREGADO
		cDescri := cNomeDeAg + " / CPF: " + cCPFDeAg
		cDescri += cCompDesc
	Else// Caso contrario indica assistencia medica/odonto do TITULAR
		cDescri += Space( 30 - Len( cDescri ) ) + " - TITULAR - "
	EndIf

	// Completa a informacao da assistencia medica/odonto
	cDescri += cNomeForn + " - CNPJ: " + Transform(cCNPJFAss, "@R ##.###.###/####-##")
ElseIf lReembolso
	cCNPJFAss := SRL->RL_CGCFONT
	If lAltDescr// Se verdadeiro indica assistencia medica/odonto de DEPENDENTE/AGREGADO
		cDescri := cDescri + " - " + cNomeDeAg + " / CPF: " + CCPFDeAg
		cDescri += cCompDesc
	Else// Caso contrario indica assistencia medica/odonto do TITULAR
		cDescri += Space( 30 - Len( cDescri ) ) + " - TITULAR - " 
	EndIf	
	cDescri  += "REEMBOLSO - CNPJ: " + Transform(cCNPJFAss, "@R ##.###.###/####-##")
	cGraupar += "REEMBOLSO"
EndIf

Return
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fLeRCA    ºAutor  ³Marcia M 	 º Data ³  18/12/12           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Leitura dos mnemonicos                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fLeRCA()

Local aAreaRCA 	:= RCA->( GetArea() )

RCA->( dbSetOrder( 1 ) )      

nPRca1 := 0.10
If RCA->( dbSeek(xfilial("RCA", (cAliasSRA)->RA_FILIAL) + AllTrim('NPERBCIR1') ) )
	if VAL(RCA->RCA_CONTEU) <>0 
		nPRca1 := VAL(RCA->RCA_CONTEU)
	endif
Endif
           
nPRca2 := 0.60
If RCA->( dbSeek(xfilial("RCA", (cAliasSRA)->RA_FILIAL) + AllTrim('NPERBCIR2') ) )
	if VAL(RCA->RCA_CONTEU) <>0
		nPRca2 := VAL(RCA->RCA_CONTEU)
	endif
Endif

RestArea( aAreaRCA )

Return( nPRca1,nPRca2)
    

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fGrv1300       ³Autor³  Marcia Moura     ³ Data ³27/08/2014³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Gera o registro de 1300                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM038                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³Nil															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³Nil															³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */ 


Static Function fGrv1300(aCPF,lIndic13,cCompete,cFilArray)  

Local aArea3			:= GetArea()
Local oModel  		:= Nil
Local cMsgLog		:= ""
Local cRespons		:= ""
Local cEvento		:= "S1300"                                                            
Local cTpFolha		:= "1"
Local nA			:= 0 
Local nI			:= 0       
Local nP 			:= 0
Local nO 			:= 0
Local nL 			:= 0  
Local nM			:= 0
Local nQ			:= 0
Local nR			:= 0
Local nN			:= 0
Local nIndex 		:= 4 
Local nOpc			:= 3
Local nOpc1			:= 3
Local nOpc2			:= 3
Local nOpc3			:= 3
Local aLogs 		:= {}

Local aAbertura		:= {}
Local aChave  		:= {} 
Local aIncons		:= {}  
Local aTitle		:= {OemToAnsi(STR0001)} //#"Monitoramento Envio de Eventos - TAF"
Local cAno 			:= ""
Local aMes			:={}   
Local cAliasSRD     := "SRD"   
Local lGeraTAF		:= .F.
Local lFoun			:= .F.
Local nSRDOrd		:= RetOrdem( "SRD" , "RD_FILIAL+RD_MAT+RD_DATARQ+RD_CC+RD_PD" )      
Local cFilFun		:= ""
Local cMatFun		:= ""
Local nUltDia	:= 0   
Local lGravou := .F.
Local z1 := 0  
Local p1 := 0  
Local nRentri := 0
Local nPlSaude := 0

Local nTRentri := 0
Local nIrrf := 0
Local nIsenta := {0,0,0,0,0,0,0}
Local nDed := {0,0,0,0}        
Local nCodigo := 0

Private aCodBenef :={}
lGravou := .F. 
lDados := .F.
cCpf := ""
cCodRec := ""

For nA := 1 to len(aCPF)
	cIdFunc	:= FGetIdInt("cpfTrab", "matricula", aCpf[nA,1], aCpf[nA,8]+aCpf[nA,9]) //Id do funcionario
	If empty(cIdFunc)
		cMsgLog := 	OemToAnsi(STR0002) + " " + aCpf[nA,8]+aCpf[nA,9] + " - " + OemToAnsi(STR0003) + " " + OemToAnsi(cCompete) + " " + OemToAnsi(STR0010) //#"Evento S-1300 nao gerado. Funcionario 999999 nao existe no TAF" 
		fGp23GrLog(cFilArray, cEvento, cMsgLog,"2")
		aAdd(aLogs, cMsgLog)
	else
		if cCpf <> aCpf[nA,1] .or. cCodRec <> aCpf[nA,2] // gravando o cabecalho  
			if lDados // tem um funcionario a ser gravado
			   	FWFormCommit(oModel)	 						 			   
				oModel:DeActivate() 
				lGravou := .T.  									
				lDados := .F. // prepara para proximo
			Endif		
			cIdRend	:= 	FGetIdInt("codRendimento", "", aCPF[nA,2],"") //Id do Redimento
			
			aChave  := {} 
			Aadd(aChave, {"C", "CRW_INDAPU", cTpFolha, .T.}) 	//Indicador de apuracao	
			Aadd(aChave, {"C", "CRW_PERAPU", cCompete, .T.}) 	//Periodo de apuracao	
			Aadd(aChave, {"C", "CRW_IDREND", cIdRend,.T.}) 	//Rendimento
			Aadd(aChave, {"C", "CRW_TPINSC", "2",.T.}) 		//Tipo de Inscricao  
			Aadd(aChave, {"C", "CRW_NRINSC", aCPF[nA,1],.T.})	//Numero de Inscricao
			aBenef := aCPF[nA,10]			
			if len(aBenef)>0
					aEval(aBenef, {|aBenef| If( aBenef[9]<>0, nPlSaude += aBenef[9], ) } ) //Pago a plano de saide
			endif			
			If FTafVldOpe("CRW", 2, @nOpc, cFilArray, @aIncons, aChave, @oModel, "TAFA285", "", 2)
				If nOpc <> 5   
					nCodigo := 0         
					
					oModel:LoadValue("MODEL_CRW", "CRW_INDAPU", cTpFolha )   	//Indicador de apuracao		 	  
					oModel:LoadValue("MODEL_CRW", "CRW_PERAPU", cCompete )  //Periodo de apuracao 	  
					oModel:LoadValue("MODEL_CRW", "CRW_IDREND", cIdRend )  //Rendimento	 	  
					oModel:LoadValue("MODEL_CRW", "CRW_TPINSC", "2" )   //Tipo de Inscricao 	 	  
					oModel:LoadValue("MODEL_CRW", "CRW_NRINSC", aCPF[nA,1] )   	//Numero de Inscricao	 	  
				                                             
					if aCPF[nA,3] == "1" // residente no exterior
						oModel:LoadValue("MODEL_CRW", "CRW_TPNIF", aCPF[nA,4] )	   //Tipo de NIF
						oModel:LoadValue("MODEL_CRW", "CRW_NIF",SUBSTR(aCPF[nA,5],1,20) )   //Numero da NIF	 			
					Endif

					oModel:LoadValue("MODEL_CRW", "CRW_DTLAUD", aCPF[nA,7] )   //DE Molestia grave 
                    
                    // controle plano de saude
					aBenef := aCPF[nA,10]
					nPlSaude := 0			
					if len(aBenef)>0
						aEval(aBenef, {|aBenef| If( aBenef[9]<>0, nPlSaude += aBenef[9], ) } ) //Pago a plano de saide
						oModel:LoadValue("MODEL_CRW", "CRW_CNPJPS", aBenef[1,2] )  			//CNPJ do plano de saude   
						oModel:LoadValue("MODEL_CRW", "CRW_VLRTIT", nPlSaude)  		   	//Total pago pelo titular
					endif				 	  

	             	cCpf := aCpf[nA,1]
	             	cCodRec := aCpf[nA,2]                                                                                        
	             	lDados := .T.
						For nP := 1 To oModel:GetModel("MODEL_CRX"):Length()
						oModel:GetModel("MODEL_CRX"):GoLine(nP)
						oModel:GetModel("MODEL_CRX"):DeleteLine()
						For nO := 1 To oModel:GetModel("MODEL_CRY"):Length()
							oModel:GetModel("MODEL_CRY"):GoLine(nO)
							oModel:GetModel("MODEL_CRY"):DeleteLine() 
						Next nO
						For nL := 1 To oModel:GetModel("MODEL_CRZ"):Length()
								oModel:GetModel("MODEL_CRZ"):GoLine(nL)
								oModel:GetModel("MODEL_CRZ"):DeleteLine() 
							Next nL                                   
							For nM := 1 To oModel:GetModel("MODEL_CU2"):Length()
								oModel:GetModel("MODEL_CU2"):GoLine(nM)
								oModel:GetModel("MODEL_CU2"):DeleteLine() 
							Next nM                       
						Next nP
						For nQ := 1 To oModel:GetModel("MODEL_CU8"):Length()
							oModel:GetModel("MODEL_CU8"):GoLine(nQ)
							oModel:GetModel("MODEL_CU8"):DeleteLine()
						Next nQ                                      
						For nR := 1 To oModel:GetModel("MODEL_CU9"):Length()
							oModel:GetModel("MODEL_CU9"):GoLine(nR)
							oModel:GetModel("MODEL_CU9"):DeleteLine()
						Next nR									 
									
				Endif
			Endif
		Endif		

		// Limpa linhas das tabelas
		nL := 0
		nP := 0
		nO := 0    
		nM := 0 
		nS := 0
		nQ := 0
		
    
		aFunc := aCPF[nA,6]
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ordenamos o array aFunc						            ³
		//³ Ordem: Data+Tipo 										³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSort( aFunc ,,, { |x,y| dToS(x[1])+x[2] < dtos(y[1])+y[2] } )
					
		if aCPF[nA,3] == "1" // Exterior
			dPagto 	:= Ctod("")
			cTipo := ""
			For z1 := 1 to len(aFunc)
				if dPagto <> aFunc[z1,1] 
				 	oModel:GetModel( "MODEL_CU8" ):lValid:= .T.
				 	oModel:GetModel( "MODEL_CU8" ):AddLine()
					aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "A " == aFunc[3] , nRenTri += aFunc[4], ) } ) //Rend Tributavel
  					aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "D " == aFunc[3] , nIrrf += aFunc[4], ) } ) //Imposto De Renda
					oModel:LoadValue("MODEL_CU8", "CU8_DTPGTO", aFunc[z1,1] )  //Data de Pagamento
					oModel:LoadValue("MODEL_CU8", "CU8_IDTPRE", FGetIdInt("tpRendimento", "", aCpf[nA,11],"") ) // Tipo de Rendimento
					oModel:LoadValue("MODEL_CU8", "CU8_IDFTRI", FGetIdInt("formaTributacao", "", aCpf[nA,12],"")) // Forma de Tributacao
					oModel:LoadValue("MODEL_CU8", "CU8_VLRPGT", nRenTri ) // Rendimento Tributavel
					oModel:LoadValue("MODEL_CU8", "CU8_VLRIRR", nIrrf )   //Irrf
					dPagto := aFunc[z1,1]
				Endif
			Next z1                                                                          
		Else
			dPagto := Ctod("")
			cTipo := ""
			For z1 := 1 to len(aFunc)
				if dPagto <> aFunc[z1,1] .or. cTipo <> aFunc[z1,2] 
					nCodigo++
					nRenTri := 0
					nIrrf := 0
					nIsenta := {0,0,0,0,0,0,0,0}
					nDed := {0,0,0,0}
					dPagto := aFunc[z1,1]  
					cTipo := aFunc[z1,2]
					
				 	oModel:GetModel( "MODEL_CRX" ):lValid:= .T.
				 	oModel:GetModel( "MODEL_CRX" ):AddLine()
			
					oModel:LoadValue("MODEL_CRX", "CRX_CODIGO", STRZERO(nCodigo,2))  //Data de Pagamento	 	
					oModel:LoadValue("MODEL_CRX", "CRX_DATA", aFunc[z1,1] )  //Data de Pagamento
					oModel:LoadValue("MODEL_CRX", "CRX_EXISUS", "2" )       // Suspenso (fixo nao, nosso programa nao controla)
					oModel:LoadValue("MODEL_CRX", "CRX_DECTER", aFunc[z1,2] ) // Decimo terceiro    
					if aFunc[z1,2] == "1" // decimo terceiro   
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "J " == aFunc[3] , nRenTri += aFunc[4], ) } ) //Rend Tributavel
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "L " == aFunc[3] , nIrrf += aFunc[4], ) } ) //Imposto De Renda 
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "B1" == aFunc[3] , nDed[1] += aFunc[4], ) } ) //INSS
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "M1" == aFunc[3] , nDed[2] += aFunc[4], ) } ) //Prev Privada
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "C1" == aFunc[3] , nDed[3] += aFunc[4], ) } ) //Pensao
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "T1" == aFunc[3] , nDed[4] += aFunc[4], ) } ) //Dep
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "F1" == aFunc[3] , nIsenta[1] += aFunc[4], ) } ) //PArcela Isenta
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "H1" == aFunc[3] , nIsenta[7] += aFunc[4], ) } ) //Valores pagos a titulzar
					Else
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "A " == aFunc[3] , nRenTri += aFunc[4], ) } ) //Rend Tributavel
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "D " == aFunc[3] , nIrrf += aFunc[4], ) } ) //Imposto De Renda
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "B " == aFunc[3] , nDed[1] += aFunc[4], ) } ) //INSS
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "M " == aFunc[3] , nDed[2] += aFunc[4], ) } ) //Prev Privada
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "C " == aFunc[3] , nDed[3] += aFunc[4], ) } ) //Pensao
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "T " == aFunc[3] , nDed[4] += aFunc[4], ) } ) //Dep
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "F " == aFunc[3] , nIsenta[1] += aFunc[4], ) } ) //Parcela Isenta 65 anos
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "G " == aFunc[3] , nIsenta[2] += aFunc[4], ) } ) //Diaria e Ajuda de Custo
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "E " == aFunc[3] , nIsenta[3] += aFunc[4], ) } ) //Indenizacao
						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "O " == aFunc[3] , nIsenta[4] += aFunc[4], ) } ) //Abono pecuniario
						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "I " == aFunc[3] , nIsenta[5] += aFunc[4], ) } ) //Outros
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "P " == aFunc[3] , nIsenta[6]+= aFunc[4], ) } ) //Lucros e dividendos
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "U " == aFunc[3] , nIsenta[7] += aFunc[4], ) } ) //Valores pagos a titulzar
   						aEval(aFunc, {|aFunc| If( dPagto == aFunc[1] .and. cTipo == aFunc[2] .and. "H " == aFunc[3] , nIsenta[8] += aFunc[4], ) } ) //Pensao Molestia Grave
					Endif							   						
					oModel:LoadValue("MODEL_CRX", "CRX_VLRRTR", nRenTri )
					oModel:LoadValue("MODEL_CRX", "CRX_VLRIRR", nIrrf )
					dPagto := aFunc[z1,1]
					cTipo := aFunc[z1,2]       
						                           
						
	            	 //Gravando Deducoes
					For p1 := 1 to len(nDed) // gravando deduções
						if nDed[p1] <>0 
			               if nO > 0
							 	oModel:GetModel( "MODEL_CRY" ):lValid:= .T.
							 	oModel:GetModel( "MODEL_CRY" ):AddLine()
							Endif
							nO ++
							oModel:LoadValue("MODEL_CRY", "CRY_TPDEDU",Strzero(p1,1))  //Valor
							oModel:LoadValue("MODEL_CRY", "CRY_VLRDED",nDed[p1])  //Valor
						Endif
					Next p1
					
					oModel:LoadValue("MODEL_CRZ", "CRZ_PERREF",cTpFolha )	//Tipo de Folha         
					if aFunc[z1,2] == "1"  
						oModel:LoadValue("MODEL_CRZ", "CRZ_REFER",substr(cCompete,3,4))	//Periodo referencia
					else								
						oModel:LoadValue("MODEL_CRZ", "CRZ_REFER",aFunc[z1,6]+substr(cCompete,3,4))	//Periodo referencia
					endif
					oModel:LoadValue("MODEL_CRZ", "CRZ_RENTRI",nRenTri) 	//Valor     

									                                                                  
								
					//Isencoes
					For p1 := 1 to len(nIsenta) // gravando deduções
						if nIsenta[p1] <>0 
			                if nM > 0
							 	oModel:GetModel( "MODEL_CU2" ):lValid:= .T.
							 	oModel:GetModel( "MODEL_CU2" ):AddLine()
							Endif
							nM ++
							oModel:LoadValue("MODEL_CU2", "CU2_TPISEN",FGetIdInt("tpIsencao", "", Strzero(p1,6),""))  //Tipo de isencao   
							oModel:LoadValue("MODEL_CU2", "CU2_VLRISE",nIsenta[p1])  //Valor
						Endif
					Next p1          					         
					
					// Dependentes 
					if len(aBenef) > 1
						For p1 := 2 to len(aBenef) // gravando dependentes     
							if aBenef[p1,9] <>0 
							 	oModel:GetModel( "MODEL_CU9" ):lValid:= .T.
							 	oModel:GetModel( "MODEL_CU9" ):AddLine()       
						 		oModel:LoadValue("MODEL_CU9", "CU9_IDDEP",Strzero(p1,6))
								oModel:LoadValue("MODEL_CU9", "CU9_DTNASC",aBenef[p1,17])  //Data de Nascimento
								oModel:LoadValue("MODEL_CU9", "CU9_CPFDEP",substr(aBenef[p1,1],39,11))  //Cpf
								oModel:LoadValue("MODEL_CU9", "CU9_VLRPGT",aBenef[p1,9])  //Valor Pago
								oModel:LoadValue("MODEL_CU9", "CU9_NOMDEP",substr(aBenef[p1,1],1,30))  //Nome
								oModel:LoadValue("MODEL_CU9", "CU9_TPDEP",FGetIdInt("tpDep", "", aBenef[p1,11],""))  //Tipo      
							endif  
						Next p1          					         
					Endif
					aBenef	:= {}
                Endif
			Next z1					
		Endif
	Endif
Next nA						
if lDados // tem um funcionario a ser gravado
   	FWFormCommit(oModel)	 						 			   
	oModel:DeActivate() 
	lGravou := .T.  									
	lDados := .F. // prepara para proximo
Endif		

RestArea(aArea3)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao ³fBuscaFer_ResºAutor  ³Andreia dos Santos  º Data ³  11/11/06   º±±
±±ÌÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.  ³-Verifica se tem algum funcionario de ferias em dezembro, cujasº±±
±±º       ³férias serão pagas na folha de janeiro,  e a folha de janeiro  º±±
±±º       ³ainda esta em aberto.                               			  º±±
±±º       ³- Se o mês/Ano da demissão for igual a competência em aberto,  º±±
±±º       ³buscar nas tabelas de rescisão os valores para a DIRF.         º±±
±±º       ³Desta forma será possível gerar o informe de rendimentos para  º±±
±±º       ³funcionário demitido no mês, antes de fazer o fechamento mensalº±±
±±ÌÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso    ³ GPEM038                                                       º±±
±±ÈÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fBuscaFer_Res(cTipoBusca,cCompete)
Local cPerBusca :=	""
Local aArea		:= GetArea()                            
Local cFolMes	:= GetMv("MV_FOLMES")
Local lExistDtItens := If (Type("SRH->RH_DTITENS") # "U", .T.,.F.)   

If cTipoBusca=="F" //Ferias                                         
	If Type("SRH->RH_DTITENS") # "U"
		cPerBusca := DTOS(SRH->RH_DTITENS) 
	Else
		cPerBusca := DTOS(SRH->RH_DTRECIB)
	EndIF
ElseIf cTipoBusca=="R" //Rescisao
	cPerBusca := substr(cCompete,3,40)+substr(cCompete,1,2)+"01"
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a busca for de rescisoes e o ano pedido for diferente do ano   ³
//³em aberto, significa que o mes em que foi feita a rescisao ja esta³
//³fechado, entao nao ha necessidade de pesquisar no SRR pois        ³
//³as verbas ja estao no SRD.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SRR")
SRR->(dbSeek ( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT + cTipoBusca + cPerBusca,If(cTipoBusca=="R",.T.,.F. )))
If SRR->(Eof())
	Return
EndIf



If cTipoBusca == "F"   
	If !lExistDtItens .or. (lExistDtItens .and. Empty(SRH->RH_DTITENS) )
		SRH->(dbSeek ( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT  + dTos(SRR->RR_DATA) ))
		If  (SRH->RH_DATAINI > dDtPesIHist )
			Return
		EndIf
	Else
		If (SRH->RH_FILIAL + SRH->RH_MAT  + dTos(SRH->RH_DTITENS )) == ( SRR->RR_FILIAL + SRR->RR_MAT  + dTos(SRR->RR_DATA))
			If  ( SRH->RH_DATAINI > dDtPesIHist )
				Return
			EndIf
		EndIf
	EndIf	
EndIf	

If cTipoBusca=="R" 
	SRI->( dbSeek( (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT ) )
	While SRI->( !EOF()) .and. SRI->RI_FILIAL+SRI->RI_MAT == (cAliasSRA)->RA_FILIAL + (cAliasSRA)->RA_MAT

		f038MontaDados(SRI->RI_PD,SRI->RI_FILIAL,"13" , "SRI",cCompete,cVerifAdt)


		SRI->( dbSkip() )	
	EndDo
EndIf
	
While SRR->(!eof()) .And. SRR->RR_FILIAL + SRR->RR_MAT+SRR->RR_TIPO3 == (cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT+cTipoBusca .And. MesAno(SRR->RR_DATA) == substr(cPerBusca,1,6)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se encontrar a verba no SRD signfica que o fechamento ja ³
	//³ foi feito nao havendo necessidade de ler a verda no SRR.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipoBusca == "F"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Férias pagas em dezembro e gozadas em janeiro. O IR só entrara na folha    ³
		//³de janeiro com data de pagamento em dezembro.                              ³
		//³Como a folha ainda está aberta os valores de ferias não estão no acumulado.³
		//³Esta busca so sera usada se a DIRF tiver que ser entregue em janeiro, pois ³
		//³os dados das ferias estarao na folha de janeiro( que ainda estara aberta), ³
		//³mas a data de pagamento sera em dezembro, tendo que ser informada neste ano³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If SRD->( dbSeek((cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT+substr(cCompete,3,4)+substr(cCompete,1,2)+"01"+SRR->RR_PD ) )
			SRR->( dbSkip() )
			Loop
		EndIf
	ElseIf cTipoBusca == "R"
	    If SRD->( dbSeek((cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT+MesAno(SRR->RR_DATA)+SRR->RR_PD ) )
			SRR->( dbSkip() )
			Loop
		EndIf
	Endif 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca os valores das verbas no acumulado e suas incidências, ³
	//³e as guardará no array afun, para gravar posteriormente nas  ³
	//³tabelas SR4 e SRL.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	f038MontaDados(SRR->RR_PD,SRR->RR_FILIAL,cTipoBusca, "SRR",(If(lUsaRRA,SRR->RR_IDCMPL,'')))

	SRR->( dbSkip() )
EndDo	

RestArea( aArea )
Return      
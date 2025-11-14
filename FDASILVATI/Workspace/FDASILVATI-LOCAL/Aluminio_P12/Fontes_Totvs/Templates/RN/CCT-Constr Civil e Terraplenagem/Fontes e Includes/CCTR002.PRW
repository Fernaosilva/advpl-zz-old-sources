#INCLUDE "CCTR002.CH"
#INCLUDE "rwmake.ch"
#DEFINE CHRCOMP If(aReturn[4]==1,15,18)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTR002   ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 22/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Composicao Unitaria do Custo da Tarefa 			  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTR002()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea		:= GetArea()
Local lOk		:= .F.
Local lEnd
Local aOrd		:= {} //acertar - retirar

Private nLin	:= 80

T_CCTSx1Revisa("CCR002","03")

oPrint := PcoPrtIni(STR0003,,2,,@lOk,"CCR002")  //"Composicao Unitaria do Custo da Tarefa"
If lOk                                    
	RptStatus( {|lEnd| CCR002Imp(@lEnd,oPrint)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
Return

Static Function CCR002Imp(lEnd,oPrint)
Private cDesc   := ""
Private cNivel  := ""
Private aCusto  := {}
Private nI      := 0
Private lFirst  := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AF8")
dbSetOrder(1)
MsSeek(xFilial("AF8")+Mv_Par01,.T.)

SetRegua(AF8->(RecCount()))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Versao do Projeto.  			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRevisa:= IIf(Empty(Mv_Par03),AF8->AF8_REVISA,Mv_Par03)

PcoPrtCol({20,230,650,800,1100,1350,1600,1900,2250},.T.,2)
//STR0006 //"Tarefa       Descricao             UM Custo Material      Custo Mao de Obra   Custo Servico       Despesas            Total Unitario"
PcoPrtCab(oPrint)
nLin+=150
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Tarefa",oPrint,2,1,RGBConv(230,230,230),,)
PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao",oPrint,2,1,RGBConv(230,230,230),,)
PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"UM",oPrint,2,1,RGBConv(230,230,230),,)
PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Custo Material",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Custo Mao de Obra",oPrint,2,1,RGBConv(230,230,230),,)
PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Custo Servico",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Despesas",oPrint,2,1,RGBConv(230,230,230))
PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Custo Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
nLin+=50

PcoPrtCol({20,2250},.T.,1)
PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0009 + AF8->AF8_PROJET + " / " + cRevisa + " - " + AF8->AF8_DESCRI,oPrint,2,1,/*RGBConv(230,230,230)*/,,)
nLin+=50

If (xFilial("AF8") == AF8->AF8_FILIAL) .And. (AF8->AF8_PROJET >= Mv_Par01)
	While !Eof() .And. (xFilial("AF8") == AF8->AF8_FILIAL) .And. (AF8->AF8_PROJET >= Mv_Par01) .And. (AF8->AF8_PROJET <= Mv_Par02)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Verifica o cancelamento pelo usuario...                             ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lEnd
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,AF8->AF8_CODIGO,oPrint,4,2,/*RgbColor*/,STR0007)  //"*** CANCELADO PELO OPERADOR ***"
      	Exit
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula os valores.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCusto:= {}
		Processa({||CCR002Ini(@aCusto,cRevisa)},STR0008) //"Verificando valores..."
	
		If (Len(aCusto) > 0)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime as informacoes basicas.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If PcoPrtLim(nLin)
				nLin:= 80
				PcoPrtCol({20,230,650,800,1100,1350,1600,1900,2250},.T.,2)
				//STR0006 //"Tarefa       Descricao             UM Custo Material      Custo Mao de Obra   Custo Servico       Despesas            Total Unitario"
				PcoPrtCab(oPrint)
				nLin+=150
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Tarefa",oPrint,2,1,RGBConv(230,230,230),,)
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao",oPrint,2,1,RGBConv(230,230,230),,)
				PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"UM",oPrint,2,1,RGBConv(230,230,230),,)
				PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Custo Material",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Custo Mao de Obra",oPrint,2,1,RGBConv(230,230,230),,)
				PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Custo Servico",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Despesas",oPrint,2,1,RGBConv(230,230,230))
				PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Custo Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
				nLin+=50

				PcoPrtCol({20,2250},.T.,1)
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0009 + AF8->AF8_PROJET + " / " + cRevisa + " - " + AF8->AF8_DESCRI,oPrint,2,1,/*RGBConv(230,230,230)*/,,)
				nLin+=50
		    EndIf
		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime os valores dos custos por grupo de produtos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CCR002AFC(AF8->AF8_PROJET,cRevisa,AF8->AF8_PROJET,aCusto)
		EndIf
		IncRegua()
		dbSelectArea("AF8")
		dbSkip()     
	End
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCR002Ini ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 21/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna os valores de custo por grupo de produtos			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCR002Ini(aArray)			                       			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CCR002Ini(aCusto,cRevisa)

Local nPos     	:= 0
Local nPosEDT  	:= 0
Local cGrupo   	:= ""
Local nQuantAFA	:= 0
Local nValorAFB	:= 0
Local nMat     	:= 0
Local nServ    	:= 0
Local nMDO     	:= 0
Local nDesp    	:= 0
Local nDecCst 	:= TamSX3("AF9_CUSTO")[2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verifica se o projeto usa composicoes aux   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AF8ComAJT( AF8->AF8_PROJET )
	dbSelectArea( "AF9" )
	AF9->( DbSetOrder( 1 ) )
	If AF9->( DbSeek( xFilial( "AF9" ) + AF8->AF8_PROJET + cRevisa ) )
		While AF9->( !Eof() ) .And. xFilial( "AF9" ) + AF8->AF8_PROJET + cRevisa == AF9->AF9_FILIAL + AF9->AF9_PROJET + AF9->AF9_REVISA
			nMat     := 0
			nServ    := 0
			nMDO     := 0
			nDesp    := 0

			If AF9->AF9_GRPCOM >= mv_par06 .And. AF9->AF9_GRPCOM <= mv_par07 
				nPos:= aScan(aCusto,{|x| x[1]+x[2] == "T" + AF9->AF9_TAREFA})
				If (nPos == 0)
					aAdd(aCusto,{"T",AF9->AF9_TAREFA,AF9->AF9_DESCRI,AF9->AF9_UM,AF9->AF9_NIVEL,0,0,0,0,0})
				EndIf

				DbSelectArea( "AEL" )
				AEL->( DbSetOrder( 1 ) )
				If AEL->( DbSeek( xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
					While AEL->( !Eof() ) .AND. xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA )

						// Insumos do Projeto
						DbSelectArea( "AJY" )
						AJY->( DbSetOrder( 1 ) )
						If AJY->( DbSeek( xFilial( "AJY" ) + AEL->( AEL_PROJET + AEL_REVISA + AEL_INSUMO ) ) )
							cGrupo:= AJY->AJY_GRORGA
				
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Verifica a quantidade da tarefa.³                        
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If ExistTemplate( "CCTAF3QUANT" ) .AND. ( GetMV( "MV_PMSCCT" ) == "2" )
								nQuantAFA := ExecTemplate( "CCTAFAQUANT",.F.,.F.,{AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,AJY->AJY_PRODUT,AF9->AF9_QUANT,AEL->AEL_QUANT})
							Else
								nQuantAFA := IIf( GetMV( "MV_PMSCCT" ) == "1", AEL->AEL_QUANT, AEL->AEL_QUANT * AF9->AF9_QUANT )
							EndIf
								
							Do Case
								Case cGrupo == "E" //Material
									aCusto[Len(aCusto),6]+= NoRound(AJY->AJY_CUSTD * nQuantAFA,nDecCst)
				                    
								Case cGrupo == "B" //Mao de Obra
									aCusto[Len(aCusto),7]+= NoRound(AJY->AJY_CUSTD * nQuantAFA,nDecCst)
			
								Otherwise //Servicos
									aCusto[Len(aCusto),8]+= NoRound(AJY->AJY_CUSTD * nQuantAFA,nDecCst)
							EndCase					
						EndIf

						AEL->( DbSkip() )
					End
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica as despesas.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea( "AJV" )
				AJV->( DbSetOrder( 2 ) )
				If AJV->( DbSeek( xFilial( "AJV" ) + AF9->AF9_PROJET + AF9->AF9_REVISA + AF9->AF9_COMPUN ) )
					While AJV->( !Eof() ) .And. ( xFilial( "AJV" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_COMPUN ) == AJV->( AJV_FILIAL + AJV_PROJET + AJV_REVISA + AJV_COMPUN ) )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica o valor da despesa.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ExistTemplate("CCTAFBVLR") .And. (GetMV("MV_PMSCCT") == "2")
							nValorAFB := ExecTemplate("CCTAFBVLR",.F.,.F.,{AF9->AF9_QUANT,AJV->AJV_VALOR,.F.})
						Else
							nValorAFB := IIf( GetMV("MV_PMSCUST") == "1", AJV->AJV_VALOR, AF9->AF9_QUANT * AJV->AJV_VALOR )
						EndIf

						aCusto[Len(aCusto),9]+= NoRound(nValorAFB,nDecCst)
				
						AJV->( DbSkip() )
						IncProc()
					End
				EndIf
	
				aCusto[Len(aCusto),10] := aCusto[Len(aCusto),6] + aCusto[Len(aCusto),7] + aCusto[Len(aCusto),8] + aCusto[Len(aCusto),9]
				nMat  += aCusto[Len(aCusto),6]
				nMDO  += aCusto[Len(aCusto),7]
				nServ += aCusto[Len(aCusto),8]
				nDesp += aCusto[Len(aCusto),9]
			EndIf

			// atualiza as EDTs das respectivas tarefas
			CCR002AEDT(aCusto,cRevisa,AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_EDTPAI,{nMat,nMDO,nServ,nDesp})

			AF9->( DbSkip() )
			IncProc()
		End
    EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida a permissao do usuario na Tarefa.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("AF9")
	dbSetOrder(2)
	If MsSeek(xFilial("AF9") + AF8->AF8_PROJET + cRevisa )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica os custos diretos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While !Eof() .And. (xFilial("AF9") + AF8->AF8_PROJET + cRevisa == AF9->AF9_FILIAL + AF9->AF9_PROJET + AF9->AF9_REVISA ) .And.;
																			(AF9->AF9_TAREFA >= Mv_Par04) .And. (AF9->AF9_TAREFA <= Mv_Par05)
			nMat     := 0
			nServ    := 0
			nMDO     := 0
			nDesp    := 0
			If AF9->AF9_GRPCOM >= mv_par06 .And. AF9->AF9_GRPCOM <= mv_par07 
				nPos:= aScan(aCusto,{|x| x[1]+x[2] == "T" + AF9->AF9_TAREFA})
				If (nPos == 0)
					aAdd(aCusto,{"T",AF9->AF9_TAREFA,AF9->AF9_DESCRI,AF9->AF9_UM,AF9->AF9_NIVEL,0,0,0,0,0})
				EndIf
					
				dbSelectArea("AFA")
				dbSetOrder(1)
				
				If MsSeek(xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
					While !Eof() .And. (xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)
				
						cGrupo:= AFA->AFA_GRORGA
			
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica a quantidade da tarefa.³                        
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT)
							
						Do Case
							Case cGrupo == "E" //Material
								aCusto[Len(aCusto),6]+= NoRound(AFA->AFA_CUSTD * nQuantAFA,nDecCst)
			                    
							Case cGrupo == "B" //Mao de Obra
								aCusto[Len(aCusto),7]+= NoRound(AFA->AFA_CUSTD * nQuantAFA,nDecCst)
		
							Otherwise //Servicos
								aCusto[Len(aCusto),8]+= NoRound(AFA->AFA_CUSTD * nQuantAFA,nDecCst)
						EndCase					
								
						dbSelectArea("AFA")
						dbSkip()
						IncProc()
					End
				EndIf
						
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica as despesas.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("AFB")
				dbSetOrder(1)
				If MsSeek(xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
					While !Eof() .And. (xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFB->AFB_FILIAL+AFB->AFB_PROJET+AFB->AFB_REVISA+AFB->AFB_TAREFA)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica o valor da despesa.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nValorAFB:= PmsAFBValor(AF9->AF9_QUANT,AFB->AFB_VALOR)
							
						aCusto[Len(aCusto),9]+= NoRound(nValorAFB,nDecCst)
				
						dbSelectArea("AFB")
						dbSkip()
						IncProc()
					End
				EndIf
				
				aCusto[Len(aCusto),10]:= aCusto[Len(aCusto),6] + aCusto[Len(aCusto),7] + aCusto[Len(aCusto),8] + aCusto[Len(aCusto),9]
			    nMat += aCusto[Len(aCusto),6]
			    nMDO += aCusto[Len(aCusto),7]
			    nServ+= aCusto[Len(aCusto),8]
			    nDesp+= aCusto[Len(aCusto),9]
			EndIf
			dbSelectArea("AF9")
			CCR002AEDT(aCusto,cRevisa,AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_EDTPAI,{nMat,nMDO,nServ,nDesp})
			dbSkip()
			IncProc()
		End
	EndIf	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCR002AEDT³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 07/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que totaliza os custos nas EDTS superiores           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CCR002AEDT(aCusto,cRevisa,cChave,aSoma)

Local aArea		:= GetArea()
Local aAreaAFC	:= AFC->(GetArea())
Local nPosEDT	:= 0

AFC->(dbSetOrder(1))
If AFC->(dbSeek(xFilial()+cChave))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a EDT ja foi incluida no relatorio.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosEDT:= aScan(aCusto,{|x| x[1]+x[2] == "E" + AFC->AFC_EDT})
	If (nPosEDT == 0)
		aAdd(aCusto,{"E",AFC->AFC_EDT,AFC->AFC_DESCRI,AFC->AFC_UM,AFC->AFC_NIVEL,0,0,0,0,0})
		nPosEDT:= Len(aCusto)
	EndIf
	aCusto[nPosEDT,6]  += aSoma[1]
	aCusto[nPosEDT,7]  += aSoma[2]
	aCusto[nPosEDT,8]  += aSoma[3]
	aCusto[nPosEDT,9]  += aSoma[4]
	aCusto[nPosEDT,10] += aSoma[1] + aSoma[2] + aSoma[3] + aSoma[4]
	CCR002AEDT(aCusto,cRevisa,AFC->AFC_PROJET+AFC->AFC_REVISA+AFC->AFC_EDTPAI,aSoma)
EndIf	
RestArea(aAreaAFC)
RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR002AFC   ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe AFC.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR002AFC()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CCR002AFC(cProjeto,cRevisa,cEDT,aCusto)
Local aArea		:= GetArea()
Local aAreaAFC	:= AFC->(GetArea())
Local aAreaAF9	:= AF9->(GetArea())
Local nPercAtu
Local ni	
Local cDesc
Local cNivel

dbSelectArea("AFC")
dbSetOrder(1)
dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
cProjeto	:= AFC->AFC_PROJET
cRevisa	:= AFC->AFC_REVISA
cEDT		:= AFC->AFC_EDT
ni			:= aScan(aCusto,{|x| x[1]+x[2] == "E" + AFC->AFC_EDT })

If ni > 0 .And. PmsChkUser(AFC->AFC_PROJET,,AFC->AFC_EDT,AFC->AFC_EDTPAI,1,"ESTRUT",cRevisa)
	If PcoPrtLim(nLin)
		nLin:= 80
		PcoPrtCol({20,230,650,800,1100,1350,1600,1900,2250},.T.,2)
		//STR0006 //"Tarefa       Descricao             UM Custo Material      Custo Mao de Obra   Custo Servico       Despesas            Total Unitario"
		PcoPrtCab(oPrint)
		nLin+=150
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,"Tarefa",oPrint,2,1,RGBConv(230,230,230),,)
		PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),30,"Descricao",oPrint,2,1,RGBConv(230,230,230),,)
		PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),30,"UM",oPrint,2,1,RGBConv(230,230,230),,)
		PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),30,"Custo Material",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),30,"Custo Mao de Obra",oPrint,2,1,RGBConv(230,230,230),,.T.)
		PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),30,"Custo Servico",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),30,"Despesas",oPrint,2,1,RGBConv(230,230,230))
		PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),30,"Custo Total",oPrint,2,1,RGBConv(230,230,230),,.T.)
		nLin+=50

		PcoPrtCol({20,2250},.T.,1)
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0009 + AF8->AF8_PROJET + " / " + cRevisa + " - " + AF8->AF8_DESCRI,oPrint,2,1,/*RGBConv(230,230,230)*/,,)
		nLin+=50
   EndIf

	cDesc := Left(aCusto[nI,3],55)
	cNivel:= aCusto[nI,5]
	PcoPrtCol({20,230,650,800,1100,1350,1600,1900,2250},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aCusto[nI,2],oPrint,1,2,,,,) //"EDT/TAREFA"
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,Repli(".",Val(cNivel)-1)+Substr(cDesc,1,75-Val(cNivel)-1),oPrint,1,2,,,,) //"DESCRICAO"
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aCusto[nI,4],oPrint,1,2,,,,) //"UM"
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aCusto[nI,6],oPrint,1,2,,,.T.,"AFA_CUSTD")//Material
	PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aCusto[nI,7],oPrint,1,2,,,,"AFA_CUSTD")//Mao de Obra
	PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aCusto[nI,8],oPrint,1,2,,,.T.,"AFA_CUSTD")//Servicos
	PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aCusto[nI,9],oPrint,1,2,,,.T.,"AFA_CUSTD")//Despesas
	PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,aCusto[nI,10],oPrint,1,2,,,.T.,"AFA_CUSTD")//Total
	nLin+=32
EndIf
dbSelectArea("AF9")
dbSetOrder(2)
dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
While !Eof() .And. xFilial()+cProjeto+cRevisa+cEDT==AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_EDTPAI
	PmsIncProc()
	CCR002AF9(AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,aCusto)
	dbSkip()
End
dbSelectArea("AFC")
dbSetOrder(2)
dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
While !Eof() .And. xFilial()+cProjeto+cRevisa+cEDT==AFC->AFC_FILIAL+AFC->AFC_PROJET+AFC->AFC_REVISA+AFC->AFC_EDTPAI
	PmsIncProc()
	CCR002AFC(AFC->AFC_PROJET,AFC->AFC_REVISA,AFC->AFC_EDT,aCusto)
	dbSelectArea("AFC")
	dbSkip()
End
RestArea(aAreaAF9)
RestArea(aAreaAFC)
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ CCR002AF9   ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe AF9.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR060AF9()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CCR002AF9(cProjeto,cRevisa,cTarefa,aCusto)
Local aArea		:= GetArea()
Local aAreaAF9	:= AF9->(GetArea())
Local ni			:= aScan(aCusto,{|x| x[1]+x[2] == "T" + AF9->AF9_TAREFA})
Local nPercAtu
Local cDesc
Local cNivel

If ni > 0 .And. PmsChkUser(AF9->AF9_PROJET,AF9->AF9_TAREFA,,AF9->AF9_EDTPAI,1,"ESTRUT",cRevisa)
	cDesc := Left(aCusto[nI,3],55)
	cNivel:= aCusto[nI,5]	
	PcoPrtCol({20,230,650,800,1100,1350,1600,1900,2250},.T.,2)
	PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aCusto[nI,2],oPrint,1,2,,,,) //"EDT/TAREFA"
	PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,Repli(".",Val(cNivel)-1)+Substr(cDesc,1,75-Val(cNivel)-1),oPrint,1,2,,,,) //"DESCRICAO"
	PcoPrtCell(PcoPrtPos(3),nLin,PcoPrtTam(3),60,aCusto[nI,4],oPrint,1,2,,,,) //"UM"
	PcoPrtCell(PcoPrtPos(4),nLin,PcoPrtTam(4),60,aCusto[nI,6],oPrint,1,2,,,.T.,"AFA_CUSTD")//Material
	PcoPrtCell(PcoPrtPos(5),nLin,PcoPrtTam(5),60,aCusto[nI,7],oPrint,1,2,,,,"AFA_CUSTD")//Mao de Obra
	PcoPrtCell(PcoPrtPos(6),nLin,PcoPrtTam(6),60,aCusto[nI,8],oPrint,1,2,,,.T.,"AFA_CUSTD")//Servicos
	PcoPrtCell(PcoPrtPos(7),nLin,PcoPrtTam(7),60,aCusto[nI,9],oPrint,1,2,,,.T.,"AFA_CUSTD")//Despesas
	PcoPrtCell(PcoPrtPos(8),nLin,PcoPrtTam(8),60,aCusto[nI,10],oPrint,1,2,,,.T.,"AFA_CUSTD")//Total
	nLin+=32
EndIf
	
RestArea(aAreaAF9)
RestArea(aArea)
Return
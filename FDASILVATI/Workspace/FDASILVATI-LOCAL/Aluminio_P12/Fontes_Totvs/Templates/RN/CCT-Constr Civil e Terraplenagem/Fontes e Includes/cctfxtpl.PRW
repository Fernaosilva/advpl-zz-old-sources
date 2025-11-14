#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_PMA110Geraº Autor ³Fabio Rogerio Pereiraº Data ³  15/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada para a gravacao do AF8_OPORTU			     º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT												     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function PMA110Gera()

ChkTemplate("CCT") 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava os campos de Licitacao e Oportunidade de Vendas.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AF8")
RecLock("AF8",.F.)
Replace AF8->AF8_OPORTU With AF1->AF1_OPORTU
Replace AF8->AF8_LICITA With AF1->AF1_LICITA
Replace AF8->AF8_BDI    With AF1->AF1_BDI
Replace AF8->AF8_VALBDI With AF1->AF1_VALBDI
Replace AF8->AF8_CONDPG With AF1->AF1_CONDPG
Replace AF8->AF8_EMPREI With AF1->AF1_EMPREI
Replace AF8->AF8_ENCARG With AF1->AF1_ENCARG
Replace AF8->AF8_SALBAS With AF1->AF1_SALBAS
MsUnLock()
IncProc()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava os campos para a utilizacao da composicao por producao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AFC")
dbSetOrder(1)
If MsSeek(xFilial("AFC")+AF8->AF8_PROJET+AF8->AF8_REVISA)
	While !Eof() .And. (xFilial("AFC")+AF8->AF8_PROJET+AF8->AF8_REVISA == AFC->AFC_FILIAL+AFC->AFC_PROJET+AFC->AFC_REVISA)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava o custo da edt e bdi.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("AF5")
		dbSetOrder(1)
		If MsSeek(xFilial("AF5") + AF1->AF1_ORCAME + AFC->AFC_EDT)
			dbSelectArea("AFC")
			RecLock("AFC",.F.)
			Replace AFC->AFC_CUSTO  With AF5->AF5_CUSTO
			Replace AFC->AFC_VALBDI With AF5->AF5_VALBDI
			Replace AFC->AFC_TOTAL  With AF5->AF5_TOTAL
	
			Replace AFC->AFC_ENCARG With AF5->AF5_ENCARG
			MsUnLock()
		EndIf

		dbSelectArea("AF9")
		dbSetOrder(2)
		If MsSeek(xFilial("AF9")+AFC->AFC_PROJET+AFC->AFC_REVISA+AFC->AFC_EDT)
			While !Eof() .And. (xFilial("AF9")+AFC->AFC_PROJET+AFC->AFC_REVISA+AFC->AFC_EDT == AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_EDTPAI)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava o custo da tarefa e bdi.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("AF2")
				dbSetOrder(1)
				If MsSeek(xFilial("AF2") + AF1->AF1_ORCAME + AF9->AF9_TAREFA)
					dbSelectArea("AF9")
					RecLock("AF9",.F.)
					Replace AF9->AF9_TIPO   With AF2->AF2_TIPO
					Replace AF9->AF9_PRODUC With AF2->AF2_PRODUC
					Replace AF9->AF9_CUSTO  With AF2->AF2_CUSTO
					Replace AF9->AF9_BDI    With AF2->AF2_BDI
					Replace AF9->AF9_VALBDI With AF2->AF2_VALBDI
					Replace AF9->AF9_TOTAL  With AF2->AF2_TOTAL
					Replace AF9->AF9_TPPRDE	With AF2->AF2_TPPRDE
					Replace AF9->AF9_ENCARG With AF2->AF2_ENCARG
					MsUnLock()
				EndIf
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Pesquisa todos os produtos.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("AFA")
				dbSetOrder(1)
				If MsSeek(xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
					While !Eof() .And. (xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)
		
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Pesquisa se existe o produto no orcamento.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("AF3")
						dbSetOrder(1)
						If MsSeek(xFilial("AF3") + AF1->AF1_ORCAME + AFA->AFA_TAREFA + AFA->AFA_ITEM)
		
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Atualiza os dados dos produtos do projeto com os dados do orcamento.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RecLock("AFA",.F.)
							Replace AFA->AFA_HRPROD With AF3->AF3_HRPROD
							Replace AFA->AFA_HRIMPR With AF3->AF3_HRIMPR
							Replace AFA->AFA_CUSIMP With AF3->AF3_CUSIMP
							Replace AFA->AFA_CUSPRD With AF3->AF3_CUSPRD
							Replace AFA->AFA_VALENC With AF3->AF3_VALENC
							Replace AFA->AFA_AQUISI With AF3->AF3_AQUISI
							Replace AFA->AFA_COEFMA With AF3->AF3_COEFMA
							Replace AFA->AFA_COMBUS With AF3->AF3_COMBUS
							Replace AFA->AFA_DEPREC With AF3->AF3_DEPREC
							Replace AFA->AFA_HORANO With AF3->AF3_HORANO
							Replace AFA->AFA_JUROS  With AF3->AF3_JUROS
							Replace AFA->AFA_MANUT  With AF3->AF3_MANUT
							Replace AFA->AFA_MATERI With AF3->AF3_MATERI
							Replace AFA->AFA_MDO    With AF3->AF3_MDO
							Replace AFA->AFA_POTENC With AF3->AF3_POTENC
							Replace AFA->AFA_RESIDU With AF3->AF3_RESIDU
							Replace AFA->AFA_VALCOM With AF3->AF3_VALCOM
							Replace AFA->AFA_VIDAUT With AF3->AF3_VIDAUT
							Replace AFA->AFA_GRORGA With AF3->AF3_GRORGA
							Replace AFA->AFA_PADSAL With AF3->AF3_PADSAL
							Replace AFA->AFA_EMPOLA	With AF3->AF3_EMPOLA
							MsUnLock()
		                EndIf
		                
						dbSelectArea("AFA")	
						dbSkip()
						IncProc()
					End
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Pesquisa todos as despesas.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("AFB")
				dbSetOrder(1)
				If MsSeek(xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
					While !Eof() .And. (xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFB->AFB_FILIAL+AFB->AFB_PROJET+AFB->AFB_REVISA+AFB->AFB_TAREFA)
		
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Pesquisa se existe o produto no orcamento.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("AF4")
						dbSetOrder(1)
						If MsSeek(xFilial("AF4") + AF1->AF1_ORCAME + AFB->AFB_TAREFA + AFB->AFB_ITEM)
		
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Atualiza os dados dos produtos do projeto com os dados do orcamento.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RecLock("AFB",.F.)
							Replace AFB->AFB_DMTT    With AF4->AF4_DMTT
							Replace AFB->AFB_DMTP    With AF4->AF4_DMTP
							Replace AFB->AFB_DMT     With AF4->AF4_DMT
							Replace AFB->AFB_CONSUM  With AF4->AF4_CONSUM
							Replace AFB->AFB_CUSTO   With AF4->AF4_CUSTO
							MsUnLock()
            			EndIf
		                
						dbSelectArea("AFB")	
						dbSkip()
						IncProc()
					End
				EndIf
				
				dbSelectArea("AF9")
				dbSkip()
				IncProc()
		    End
		EndIf
	
		dbSelectArea("AFC")
		dbSkip()
	End
EndIf
Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_CCT101_0ºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCT101_0()
ChkTemplate("CCT")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava a producao da equipe.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Replace AF2->AF2_BCOMPO	With AE1->AE1_BCOMPO
Replace AF2->AF2_PRODUC With AE1->AE1_PRODUC
Replace AF2->AF2_PRODUN With AE1->AE1_PRODUN
Replace AF2->AF2_QTDEQP With AE1->AE1_QTDEQP
Replace AF2->AF2_TIPO   With AE1->AE1_TIPO
Replace AF2->AF2_TPPRDE	With AE1->AE1_TPPRDE
Replace AF2->AF2_FIX	With "1"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for uma composicao e esta for por producao de equipe         ³
//³Calcula a duracao estimada da tarefa.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("AF2",.F.)
Replace AF2->AF2_HDURAC With AF2->AF2_QUANT / AF2->AF2_PRODUC

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_CCT101_1ºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCT101_1()

Local nNumEqp   := 0
Local nSB1Recno := 0
Local nValor    := 0
Local cOrgao    := ""
Local lSub      := .F.

If Len(PARAMIXB)==2
	lSub	:=	PARAMIXB[2]
Endif

If !Empty(AF3->AF3_RECURS)
	dbSelectArea("AE8")
	dbSetOrder(1)
	dbSeek(xFilial()+AF3->AF3_RECURS)
EndIf

Replace AF3->AF3_CAPM3	 With AE2->AE2_CAPM3
Replace AF3->AF3_DMTX    With AE2->AE2_DMTX
Replace AF3->AF3_EMPOLA  With AE2->AE2_EMPOLA
Replace AF3->AF3_MT      With AE2->AE2_MT
Replace AF3->AF3_PHM3    With AE2->AE2_PHM3
Replace AF3->AF3_PRODUC  With AE2->AE2_PRODUC
Replace AF3->AF3_TCDM    With AE2->AE2_TCDM
Replace AF3->AF3_TPERC   With AE2->AE2_TPERC
Replace AF3->AF3_TPTOT   With AE2->AE2_TPTOT
Replace AF3->AF3_VELO    With AE2->AE2_VELO
Replace AF3->AF3_HRIMPR  With AE2->AE2_HRIMPR
Replace AF3->AF3_HRPROD  With AE2->AE2_HRPROD
If !Empty(AF3->AF3_RECURS)
	Replace AF3->AF3_CUSIMP  With AE8->AE8_CUSTIM
	If AE8->AE8_VALOR >0
		nValor := AE8->AE8_VALOR
	Else   
		nSB1Recno := SB1->(Recno())
		If AE8->AE8_PRODUT == AE2->AE2_PRODUT
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial()+AE8->AE8_PRODUT))
			nValor := SB1->B1_CUSTD
		Else
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial()+AE2->AE2_PRODUT))
			nValor := SB1->B1_CUSTD
		EndIf
		SB1->(dbGoto(nSB1Recno))
	EndIf
	Replace AF3->AF3_CUSPRD  With nValor
	Replace AF3->AF3_GRORGA  With AE8->AE8_GRORGA
	cOrgao	:= AE8->AE8_GRORGA
Else
	Replace AF3->AF3_CUSIMP  With SB1->B1_CUSTIMP
	Replace AF3->AF3_CUSPRD  With SB1->B1_CUSTD
	Replace AF3->AF3_AQUISI  With SB1->B1_AQUISI
	Replace AF3->AF3_COEFMA  With SB1->B1_COEFMAN
	Replace AF3->AF3_COMBUS  With SB1->B1_COMBUST
	Replace AF3->AF3_DEPREC  With SB1->B1_DEPREC
	Replace AF3->AF3_HORANO  With SB1->B1_HORANO
	Replace AF3->AF3_JUROS   With SB1->B1_JUROS
	Replace AF3->AF3_MANUT   With SB1->B1_MANUT
	Replace AF3->AF3_MATERI  With SB1->B1_MATERI
	Replace AF3->AF3_MDO     With SB1->B1_MDO
	Replace AF3->AF3_POTENC  With SB1->B1_POTENC
	Replace AF3->AF3_RESIDU  With SB1->B1_RESIDUO
	Replace AF3->AF3_VALCOM  With SB1->B1_VALCOMB
	Replace AF3->AF3_VIDAUT  With SB1->B1_VIDAUT
	Replace AF3->AF3_GRORGA  With SB1->B1_GRORGAO
	cOrgao	:= SB1->B1_GRORGAO
EndIf
//A Subcomposicao tem producao por equipe, ajustar quantidade
If lSub
	If cOrgao $ 'AB' .Or. (cOrgao=="E" .And. AF2->AF2_TPPRDE == "2")
		//A Tarefa eh producao por equipe eh subcomposicao tambem, ajustar indice
		If	AE1->AE1_TIPO == "2" .And. AF2->AF2_TIPO == "2" 
			AF3->AF3_QUANT	:=	(AF3->AF3_QUANT/AE2->AE2_QUANT)*(AF2->AF2_PRODUC/AE1->AE1_PRODUC)*AF3->AF3_QUANT*(AE4->AE4_QUANT)
		ElseIf AE1->AE1_TIPO == "2" .And. AF2->AF2_TIPO <> "2"                                                           
			AF3->AF3_QUANT	:=	(AF3->AF3_QUANT/AE4->AE4_QUANT)* ;//Quantidade
									(1/AE1->AE1_PRODUC)*; //De equipe para unitaria 
									(AE2->AE2_QUANT*AE4->AE4_QUANT) // proporcionalizacao subcomposicao com composicao
		Endif
	Endif
Endif

Replace AF3->AF3_VALENC  With IIf(ExistTemplate("CCTAF3ENCARG"),ExecTemplate("CCTAF3ENCARG"),0)
Replace AF3->AF3_CUSTD   With IIf(ExistTemplate("CCTAF3CUSTD"),ExecTemplate("CCTAF3CUSTD"),0)
Replace AF3->AF3_PADSAL  With (AF3->AF3_CUSTD-AF3->AF3_VALENC) / AF1->AF1_SALBAS
Replace AF3->AF3_QTOT 	 With PmsAF3Quant(	AF3->AF3_ORCAME,;
											AF3->AF3_TAREFA,;
											AF3->AF3_PRODUT,;
											AF2->AF2_QUANT,;
											AF3->AF3_QUANT,;
											AF2->AF2_HDURAC)

Do Case 
	Case cOrgao$"AB"
	
		nNumEqp := AF3->AF3_QTOT/AF2->AF2_HDURAC
		If INT(nNumEqp) > 0
			If MOD(nNumEqp, INT(nNumEqp)) > 0
				nNumEqp := INT(nNumEqp)+1
			EndIf
		Else
			nNumEqp := 1
		EndIf
	
	Case Empty(AF3->AF3_RECURS) .And. cOrgao =="F" .And. SB1->B1_CALCTRP $ "23"
	
		nNumEqp := CalcTrans2(	AF3_DMTX  ,;
								AF3_TCDM,;
								AF3_CSTUNI,;
								AF3_CAPM3,;
								AF3_VELO,;
								AF3_TPERC,;
								AF3_TPTOT,;
								AF3_MT,;
								AF3_PHM3,;
								AF3_NUMEQ,;
								AF3_MT*AF3_CSTUNI,;
								AF3_QUANT,;
								AF3->AF3_EMPOLA,;
								AF2->AF2_HDURAC,;
								AF2->AF2_QUANT,;
								AF2->AF2_PRODUC)

EndCase

Replace AF3->AF3_NUMEQ With nNumEqp
	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_CCT101C_ºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCT101C_2()

Replace AF4->AF4_DMTT    With AE3->AE3_DMTT
Replace AF4->AF4_DMTP    With AE3->AE3_DMTP
Replace AF4->AF4_DMT     With AE3->AE3_DMT
Replace AF4->AF4_CONSUM  With AE3->AE3_CONSUM
Replace AF4->AF4_CUSTO   With AE3->AE3_CUSTO

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_PMA103BTº Autor ³Fabio Rogerio Pereiraº Data ³  06/09/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de Entrada para a inclusao de botoes de usuario na	  º±±
±±º          ³ tela de tarefas.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function PMA103BTN
Local aButtons:= ParamIXB[1]

ChkTemplate("CCT")

AAdd( aButtons, { "BUDGETY"   , { || ExecTemplate("CCTANALISE",.F.,.F.,{"AF3"}) },"Gráfico de Custos por Grupo", "Custos" } )
AAdd( aButtons, { "CCTCALC"   , { || ExecTemplate("CCTAF2Calc",.F.,.F.,{oFolder:nOption}) }, "Atualizar custos da tarefa","Atualizar" } )

Return(aButtons)                              


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_CCT200_0ºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCT200_0()

ChkTemplate("CCT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava a producao da equipe.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Replace AF9->AF9_BCOMPO	With AE1->AE1_BCOMPO
Replace AF9->AF9_GRPCOM	With AE1->AE1_GRPCOM
Replace AF9->AF9_PRODUC With AE1->AE1_PRODUC
Replace AF9->AF9_PRODUN With AE1->AE1_PRODUN
Replace AF9->AF9_QTDEQP With AE1->AE1_QTDEQP

Replace AF9->AF9_TIPO   With AE1->AE1_TIPO
Replace AF9->AF9_TPPRDE	With AE1->AE1_TPPRDE
Replace AF9->AF9_FIX	With "1"
Replace AF9->AF9_HDURAC With AF9->AF9_QUANT / AF9->AF9_PRODUC

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_CCT200_1ºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCT200_1()

Local nNumEqp	:= 0
Local nSB1Recno := 0
Local nValor    := 0
Local cOrgao	:= ""
Local lSub      := .F.

If Len(PARAMIXB)==2
	lSub	:=	PARAMIXB[2]
Endif

If !Empty(AFA->AFA_RECURS)
	dbSelectArea("AE8")
	dbSetOrder(1)
	dbSeek(xFilial()+AFA->AFA_RECURS)
EndIf

Replace AFA->AFA_PRODUC	With AE2->AE2_PRODUC
Replace AFA->AFA_HRIMPR With AE2->AE2_HRIMPR
Replace AFA->AFA_HRPROD With AE2->AE2_HRPROD
If !Empty(AFA->AFA_RECURS)
	Replace AFA->AFA_CUSIMP  With AE8->AE8_CUSTIM
	
	If AE8->AE8_VALOR >0 
		nValor := AE8->AE8_VALOR
	Else
		nSB1Recno := SB1->(Recno())
		If AE8->AE8_PRODUT == AE2->AE2_PRODUT
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial()+AE8->AE8_PRODUT))
			nValor := SB1->B1_CUSTD	
		Else
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial()+AE2->AE2_PRODUT))
			nValor := SB1->B1_CUSTD
		EndIf
		SB1->(dbGoto(nSB1Recno))
	EndIf
	Replace AFA->AFA_CUSPRD  With nValor
	Replace AFA->AFA_GRORGA  With AE8->AE8_GRORGA
	cOrgao	:= AE8->AE8_GRORGA
Else
	Replace AFA->AFA_CUSIMP With SB1->B1_CUSTIMP
	Replace AFA->AFA_CUSPRD With SB1->B1_CUSTD
	Replace AFA->AFA_AQUISI With SB1->B1_AQUISI
	Replace AFA->AFA_COEFMA With SB1->B1_COEFMAN
	Replace AFA->AFA_COMBUS With SB1->B1_COMBUST
	Replace AFA->AFA_DEPREC With SB1->B1_DEPREC
	Replace AFA->AFA_HORANO With SB1->B1_HORANO
	Replace AFA->AFA_JUROS  With SB1->B1_JUROS
	Replace AFA->AFA_MANUT  With SB1->B1_MANUT
	Replace AFA->AFA_MATERI With SB1->B1_MATERI
	Replace AFA->AFA_MDO    With SB1->B1_MDO
	Replace AFA->AFA_POTENC With SB1->B1_POTENC
	Replace AFA->AFA_RESIDU With SB1->B1_RESIDUO
	Replace AFA->AFA_VALCOM With SB1->B1_VALCOMB
	Replace AFA->AFA_VIDAUT With SB1->B1_VIDAUT
	Replace AFA->AFA_GRORGA With SB1->B1_GRORGAO
	cOrgao	:= SB1->B1_GRORGAO
EndIf
If AFA->(FieldPos("AFA_FIX")) > 0 
	Replace AFA->AFA_FIX   With "2"
Endif

//A Subcomposicao tem producao por equipe, ajustar quantidade
If lSub
	If cOrgao $ 'AB' .Or. (cOrgao=="E" .And. AF9->AF9_TPPRDE == "2")
		//A Tarefa eh producao por equipe eh subcomposicao tambem, ajustar indice
		If	AE1->AE1_TIPO == "2" .And. AF9->AF9_TIPO == "2" 
			AFA->AFA_QUANT	:=	(AFA->AFA_QUANT/AE2->AE2_QUANT)*(AF9->AF9_PRODUC/AE1->AE1_PRODUC)*AFA->AFA_QUANT*(AE4->AE4_QUANT)
		ElseIf AE1->AE1_TIPO == "2" .And. AF9->AF9_TIPO <> "2"                                                           
			AFA->AFA_QUANT	:=	(AFA->AFA_QUANT/AE4->AE4_QUANT)*;//Quantidade
									(1/AE1->AE1_PRODUC)*; //De equipe para unitaria
									(AE2->AE2_QUANT*AE4->AE4_QUANT) //proporcionalizacao subcomposicao com composicao
		Endif
	Endif
Endif

Replace AFA->AFA_VALENC With IIf(ExistTemplate("CCTAFAENCARG"),ExecTemplate("CCTAFAENCARG"),0)
Replace AFA->AFA_CUSTD  With IIf(ExistTemplate("CCTAFACUSTD"),ExecTemplate("CCTAFACUSTD"),0)
Replace AFA->AFA_PADSAL With (AFA->AFA_CUSTD-AFA->AFA_VALENC) / AF8->AF8_SALBAS
Replace AFA->AFA_DMTX	With AE2->AE2_DMTX
Replace AFA->AFA_CAPM3	With AE2->AE2_CAPM3
Replace AFA->AFA_VELO	With AE2->AE2_VELO
Replace AFA->AFA_TCDM	With AE2->AE2_TCDM
Replace AFA->AFA_TPERC	With AE2->AE2_TPERC
Replace AFA->AFA_TPTOT	With AE2->AE2_TPTOT
Replace AFA->AFA_PHM3	With AE2->AE2_PHM3
Replace AFA->AFA_MT		With AE2->AE2_MT
Replace AFA->AFA_EMPOLA	With AE2->AE2_EMPOLA
Replace AFA->AFA_QTOT 	With PmsAFAQuant(	AFA->AFA_PROJET,;
											AFA->AFA_REVISA,;
											AFA->AFA_TAREFA,;
											AFA->AFA_PRODUT,;
											AF9->AF9_QUANT,;
											AFA->AFA_QUANT,;
											AF9->AF9_HDURAC)

Do Case 
	Case cOrgao$"AB" .And. AF9->AF9_TIPO == "2"
	
		nNumEqp := AFA->AFA_QTOT/AF9->AF9_HDURAC
		If INT(nNumEqp) > 0
			If MOD(nNumEqp, INT(nNumEqp)) > 0
				nNumEqp := INT(nNumEqp)+1
			EndIf
		Else
			nNumEqp := 1
		EndIf
	
	Case Empty(AFA->AFA_RECURS).And.cOrgao=="F" .And. SB1->B1_CALCTRP $ "23"
	
		nNumEqp := CalcTransp(	AFA_DMTX  ,;
								AFA_TCDM,;
								AFA_CSTUNI,;
								AFA_CAPM3,;
								AFA_VELO,;
								AFA_TPERC,;
								AFA_TPTOT,;
								AFA_MT,;
								AFA_PHM3,;
								AFA_NUMEQ,;
								AFA_MT*AFA_CSTUNI,;
								AFA_QUANT,;
								AFA->AFA_EMPOLA,;
								AF9->AF9_HDURAC,;
								AF9->AF9_QUANT,;
								AF9->AF9_PRODUC)

EndCase

Replace AFA->AFA_NUMEQ With nNumEqp

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_CCT200_2ºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCT200_2()

Replace AFB->AFB_DMTT    With AE3->AE3_DMTT
Replace AFB->AFB_DMTP    With AE3->AE3_DMTP
Replace AFB->AFB_DMT     With AE3->AE3_DMT
Replace AFB->AFB_CONSUM  With AE3->AE3_CONSUM
Replace AFB->AFB_CUSTO   With AE3->AE3_CUSTO

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_PMA203BTº Autor ³Fabio Rogerio Pereiraº Data ³  06/09/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de Entrada para a inclusao de botoes de usuario na	  º±±
±±º          ³ tela de tarefas.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function PMA203BTN
Local aButtons:= ParamIXB[1]

ChkTemplate("CCT")

If ExistTemplate("CCTA030")
	aAdd(aButtons,{"BPMSRECA",  { || ExecTemplate("CCTA030",.F.,.F.,{"AFA"}) },"Frentes de trabalho", "Frentes"} )
EndIf
AAdd( aButtons, { "BUDGETY"   , { || ExecTemplate("CCTANALISE",.F.,.F.,{"AFA"}) },"Gráfico de Custos por Grupo" ,"Custos" } )

AAdd( aButtons, { "CCTCALC"   , { || ExecTemplate("CCTAF9Calc",.F.,.F.,{oFolder:nOption}) },"Atualizar custos da tarefa", "Atualizar" } )

AAdd( aButtons, { "PRODUTO"   , { || If(PMS200Rev(), ( PA205Dlg2( AF8->AF8_PROJET, AF8->AF8_REVISA, bReCalc, AF9->AF9_TAREFA ), PMA203Rfr() ), Nil) },"Subcomposicoes da tarefa", "Subcomp." } )
Return(aButtons)


Static Function PMA203Rfr()
	Local nPSub
	Local nPQuant
	Local nPCustD
	Local nPCustI
	Local nX
	Local nDecCst	:= TamSX3("AF9_CUSTO")[2]
	Local nGet		:= IIf(Type("oFolder")="O",oFolder:nOption,1)

	If nGet == 3
		nPSub   := aScan(aHeader,{|x| AllTrim(x[2]) == "AEN_SUBCOM"})
		nPQuant := aScan(aHeader,{|x| AllTrim(x[2]) == "AEN_QUANT"})
		nPCustD := aScan(aHeader,{|x| AllTrim(x[2]) == "AEN_CUSTO"})
		nPCustI := aScan(aHeader,{|x| AllTrim(x[2]) == "AEN_CUSIT"})

		If (nPSub > 0) .And. (nPQuant > 0) .And. (nPCustD > 0) .And. (nPCustI > 0)
			For nX:= 1 To Len(aCols)
				aCols[nX][nPCustI] := PmsCusAJT(AF8->AF8_PROJET, AF8->AF8_REVISA, aCols[nX][nPSub], aCols[nX][nPQuant], nDecCst)
				aCols[nX][nPCustD] := PmsCusAJT(AF8->AF8_PROJET, AF8->AF8_REVISA, aCols[nX][nPSub], 1, nDecCst)
			Next nX
		EndIf
	Else
		nPSub   := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AEN_SUBCOM"})
		nPQuant := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AEN_QUANT"})
		nPCustD := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AEN_CUSTO"})
		nPCustI := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AEN_CUSIT"})

		If (nPSub > 0) .And. (nPQuant > 0) .And. (nPCustD > 0) .And. (nPCustI > 0)
			For nX:= 1 To Len(aColsSV[3])
				aColsSV[3][nX][nPCustI] := PmsCusAJT(AF8->AF8_PROJET, AF8->AF8_REVISA, aColsSV[3][nX][nPSub], aColsSV[3][nX][nPQuant], nDecCst)
				aColsSV[3][nX][nPCustD] := PmsCusAJT(AF8->AF8_PROJET, AF8->AF8_REVISA, aColsSV[3][nX][nPSub], 1, nDecCst)
			Next nX
		EndIf
	EndIf
	
	A203GdCalcCust()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_PMA320CSºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function PMA320CST()
Local nQuant  := PARAMIXB[1]
Local nQtImp  := IIf(Type("ParamIxb[2]") == "U",If(l320,M->AFU_QTIMP,aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_QTIMP"})]),ParamIxb[2])
Local nQtProd := IIf(Type("ParamIxb[3]") == "U",If(l320,M->AFU_QTPROD,aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_QTPROD"})]),ParamIxb[3])

If AE8->AE8_TPREAL $"23" 
	If l320
		If nQTImp == 0 .And. nQtProd == 0
			M->AFU_COD		:= AE8->AE8_PRDREA
			M->AFU_CUSTO1	:= AE8->AE8_CUSFIX*nQuant
			M->AFU_CUSTO2	:= xMoeda(M->AFU_CUSTO1	,1,2,M->AFU_DATA)
			M->AFU_CUSTO3	:= xMoeda(M->AFU_CUSTO1	,1,3,M->AFU_DATA)
			M->AFU_CUSTO4	:= xMoeda(M->AFU_CUSTO1	,1,4,M->AFU_DATA)
			M->AFU_CUSTO5	:= xMoeda(M->AFU_CUSTO1,1,5,M->AFU_DATA)
		Else
			M->AFU_COD		:= AE8->AE8_PRDREA
			M->AFU_CUSTO1	:= (AE8->AE8_CUSFIX*nQtProd)+(AE8->AE8_IMPFIX*nQTImp)
			M->AFU_CUSTO2	:= xMoeda(M->AFU_CUSTO1	,1,2,M->AFU_DATA)
			M->AFU_CUSTO3	:= xMoeda(M->AFU_CUSTO1	,1,3,M->AFU_DATA)
			M->AFU_CUSTO4	:= xMoeda(M->AFU_CUSTO1	,1,4,M->AFU_DATA)
			M->AFU_CUSTO5	:= xMoeda(M->AFU_CUSTO1,1,5,M->AFU_DATA)
		EndIf
	Else
		If nQTImp == 0 .And. nQtProd == 0
			aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_COD"})] := AE8->AE8_PRDREA
			aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO1"})] := AE8->AE8_CUSFIX*nQuant
			aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO2"})] := xMoeda(aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO1"})],1,2,aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_DATA"})])
			aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO3"})] := xMoeda(aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO1"})],1,3,aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_DATA"})])
			aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO4"})] := xMoeda(aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO1"})],1,4,aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_DATA"})])
			aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO5"})] := xMoeda(aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO1"})],1,5,aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_DATA"})])
		Else
			aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_COD"})] := AE8->AE8_PRDREA
			aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO1"})] := (AE8->AE8_CUSFIX*nQtProd)+(AE8->AE8_IMPFIX*nQTImp)
			aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO2"})] := xMoeda(aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO1"})],1,2,aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_DATA"})])
			aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO3"})] := xMoeda(aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO1"})],1,3,aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_DATA"})])
			aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO4"})] := xMoeda(aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO1"})],1,4,aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_DATA"})])
			aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO5"})] := xMoeda(aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_CUSTO1"})],1,5,aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_DATA"})])
		EndIf
	EndIf
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_PMA320QTºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function PMA320QT()
Local lRet := .T.
Local nCampo := PARAMIXB[1]

If l320
	If M->AFU_HQUANT < M->AFU_QTPROD+M->AFU_QTIMP
		lRet := .F.
	Else
		ExecTemplate("PMA320CST",.F.,.F.,{M->AFU_HQUANT,M->AFU_QTIMP,M->AFU_QTPROD})
	EndIf
Else
	If nCampo == 1
		If aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_HQUANT"})] < aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_QTPROD"})] + M->AFU_QTIMP
			lRet := .F.
		Else
			ExecTemplate("PMA320CST",.F.,.F.,{aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_HQUANT"})],M->AFU_QTIMP,aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_QTPROD"})]})
		EndIf
	Else
		If aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_HQUANT"})] < aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_QTIMP"})] + M->AFU_QTPROD
			lRet := .F.
		Else
			ExecTemplate("PMA320CST",.F.,.F.,{aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_HQUANT"})],aCols[n,aScan(aHeader,{|x| AllTrim(x[2])=="AFU_QTIMP"})],M->AFU_QTPROD})
		EndIf
	EndIf
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_PMA400CSºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function PMA400CST()
Local aAreaAE8	:= AE8->(GetArea())

If (AFU->AFU_QTIMP <> 0 .Or. AFU->AFU_QTPROD <> 0 )
	AE8->(dbSetOrder(1))
	AE8->(MsSeek(xFilial()+AFU->AFU_RECURS))
	If AE8->AE8_TPREAL == "2" 
		RecLock("AFU",.F.)
		AFU->AFU_CUSTO1	:= (AE8->AE8_CUSFIX*AFU->AFU_QTPROD)+(AE8->AE8_IMPFIX*AFU->AFU_QTIMP)
		AFU->AFU_CUSTO2	:= xMoeda(AFU->AFU_CUSTO1	,1,2,AFU->AFU_DATA)
		AFU->AFU_CUSTO3	:= xMoeda(AFU->AFU_CUSTO1	,1,3,AFU->AFU_DATA)
		AFU->AFU_CUSTO4	:= xMoeda(AFU->AFU_CUSTO1	,1,4,AFU->AFU_DATA)
		AFU->AFU_CUSTO5	:= xMoeda(AFU->AFU_CUSTO1,1,5,AFU->AFU_DATA)
		MsUnlock()
	EndIf
EndIf

RestArea(aAreaAE8)
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³t_PMAAF2CEDT³ Autor ³Fabio Rogerio Pereira   ³ Data ³ 10/05/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de atualizacao do custo das EDT's na estrutura de uma     ³±±
±±³          ³Tarefa.                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Template CCT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function PMAAF2CEDT()
Local aArea	   := GetArea()
Local aAreaTrf := AF2->(GetArea())
Local aAreaEDT := AF5->(GetArea())
Local aAreaAF1 := AF1->(GetArea())
Local nCusto   := 0
Local nValBDI  := 0
Local cOrcame  := IIf(ParamIxb[1] == Nil,AF2->AF2_ORCAME,ParamIxb[1])
Local cEDTPai  := IIf(ParamIxb[2] == Nil,AF2->AF2_EDTPAI,ParamIxb[2])
Local cTrunca  := ""
Local nPercBDI	:=	0
Local nTotalCost := 0

ChkTemplate("CCT")

If ! Empty(cEDTPai)
	dbSelectArea("AF1")
	dbSetOrder(1)
	MsSeek(xFilial("AF1")+cOrcame)
	If AF1->(FieldPos("AF1_TRUNCA")) > 0
		cTrunca := AF1->AF1_TRUNCA
	EndIf
	If Empty(cTrunca)
		cTrunca := "1"
	EndIf
	
	dbSelectArea("AF5")
	dbSetOrder(2)
	If MsSeek(xFilial("AF5") + cOrcame + cEDTPai)
		While !Eof() .And. (xFilial("AF5") + cOrcame + cEDTPai == AF5->AF5_FILIAL + AF5->AF5_ORCAME + AF5->AF5_EDTPAI)
			nCusto += AF5->AF5_CUSTO
			nValBDI+= AF5->AF5_VALBDI
			
			If GetNewPar("MV_CCTBDIU", "1") == "2"
				nTotalCost += AF5->AF5_TOTAL
			EndIf
			dbSkip()
		End
	EndIf
	
	dbSelectArea("AF2")
	dbSetOrder(2)
	If MsSeek(xFilial("AF2") + cOrcame + cEDTPai)
		
		While !Eof() .And. (xFilial("AF2") + cOrcame + cEDTPai == AF2->AF2_FILIAL + AF2->AF2_ORCAME + AF2->AF2_EDTPAI)
		
			nPercBDI	:=	If(AF2->AF2_BDI<>0,AF2->AF2_BDI,PmsGetBDIPad('AF2',AF2->AF2_ORCAME,,AF2->AF2_EDTPAI,iIf(AF2->(fieldpos('AF2_UTIBDI'))>0,AF2->AF2_UTIBDI,"1")))/100
			nPercBDI    := NoRound(nPercBDI,TamSX3("AF2_BDI")[2])
			
			RecLock("AF2",.F.)
			If GetMv('MV_PMSCUST') == '2' .And. GetNewPar('MV_CCTUNIT','1')	== '2'
				If GetNewPar("MV_CCTBDIU", "1") == "1"			
					AF2->AF2_VALBDI := If( nPercBDI # 0, PmsTrunca(cTrunca,( AF2->AF2_UNIT *  nPercBdi ),TamSX3("AF2_VALBDI")[2] ), 0 )* AF2->AF2_QUANT
					AF2->AF2_TOTAL  := PmsTrunca(cTrunca, AF2->AF2_CUSTO + AF2->AF2_VALBDI, TamSX3("AF2_TOTAL")[2]) 
					AF2->AF2_UNIBDI := PmsTrunca(cTrunca, (AF2->AF2_UNIT * (1 + nPercBdi)), TamSX3("AF2_UNIBDI")[2])
				Else
					AF2->AF2_VALBDI := PmsTrunca(cTrunca, PMSAF22ValBdi(AF2->AF2_ORCAME, AF2->AF2_TAREFA, nPercBDI), TamSX3("AF2_VALBDI")[2])
					AF2->AF2_TOTAL  := PmsTrunca(cTrunca, PmsAF22Total(AF2->AF2_ORCAME, AF2->AF2_TAREFA, nPercBDI), TamSX3("AF2_TOTAL")[2])
					AF2->AF2_UNIBDI := PmsTrunca(cTrunca, AF2->AF2_TOTAL / AF2->AF2_QUANT, TamSX3("AF2_UNIBDI")[2])
				EndIf
			Else
				If GetNewPar("MV_CCTBDIU", "1") == "1"
					AF2->AF2_VALBDI := If(nPercBDI # 0,  PmsTrunca(cTrunca,(AF2->AF2_CUSTO * nPercBDI),TamSX3("AF2_VALBDI")[2] ), 0 )
					AF2->AF2_TOTAL  := PmsTrunca(cTrunca, AF2->AF2_CUSTO + AF2->AF2_VALBDI, TamSX3("AF2_TOTAL")[2])
					AF2->AF2_UNIBDI := PmsTrunca(cTrunca, (AF2->AF2_CUSTO + AF2->AF2_VALBDI) / AF2->AF2_QUANT, TamSX3("AF2_UNIBDI")[2])					
				Else
					AF2->AF2_VALBDI := PmsTrunca(cTrunca, PMSAF22ValBdi(AF2->AF2_ORCAME, AF2->AF2_TAREFA, nPercBDI), TamSX3("AF2_VALBDI")[2])
					AF2->AF2_TOTAL  := PmsTrunca(cTrunca, PmsAF22Total(AF2->AF2_ORCAME,  AF2->AF2_TAREFA, nPercBDI), TamSX3("AF2_TOTAL")[2])
					AF2->AF2_UNIBDI := PmsTrunca(cTrunca, AF2->AF2_TOTAL / AF2->AF2_QUANT, TamSX3("AF2_UNIBDI")[2])									
				EndIf
			EndIf
			MsUnLock()

		 	nCusto  += AF2->AF2_CUSTO 
			nValBDI += AF2->AF2_VALBDI

			If GetNewPar("MV_CCTBDIU", "1") == "2"
				nTotalCost += AF2->AF2_TOTAL
			EndIf
			
			AF2->(dbSkip())
		End
	EndIf
	
	dbSelectArea("AF5")
	dbSetOrder(1)
	If MsSeek(xFilial("AF5") + cOrcame + cEDTPai)
		If (AF5->AF5_NIVEL == "001") //Adiciona o BDI do Projeto
			nValBDI+= IIf(AF1->AF1_VALBDI <> 0, AF1->AF1_VALBDI, nCusto * AF1->AF1_BDI / 100)
		EndIf
		RecLock("AF5",.F.)
		AF5->AF5_CUSTO := nCusto
		AF5->AF5_VALBDI:= nValBDI

		If GetNewPar("MV_CCTBDIU", "1") == "2"
			AF5->AF5_TOTAL := nTotalCost	
		Else
			AF5->AF5_TOTAL := nCusto + nValBDI	
		EndIf
		
		MsUnlock()
		ExecTemplate("PMAAF2CEDT",.F.,.F.,{AF5->AF5_ORCAME,AF5->AF5_EDTPAI})
	EndIf
EndIf

RestArea(aAreaAF1)
RestArea(aAreaTrf)
RestArea(aAreaEDT)
RestArea(aArea)
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³t_PMAAF2CTrf³ Autor ³Reynaldo T. Miyashita   ³ Data ³ 08.03.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de atualizacao do custo da tarefa de um orcamento         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Template CCT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function PMAAF2CTrf()

Local cTrunca	:= ""
Local aArea    := GetArea()
Local aAreaAF3 := AF3->(GetArea())
Local aAreaAF2 := AF2->(GetArea())
Local aAreaAF1 := AF1->(GetArea())
Local nQuantAF3

Local cOrcame  := IIf(ParamIxb[1] == Nil,AF2->AF2_ORCAME,ParamIxb[1])
Local cTarefa  := IIf(ParamIxb[2] == Nil,AF2->AF2_TAREFA,ParamIxb[2])
Local nDecCst  := TamSX3("AF2_CUSTO")[2]                                        
Local nPercBDI	:=	0

ChkTemplate("CCT")

dbSelectArea("AF2")
dbSetOrder(1)
If MsSeek(xFilial("AF2") + cOrcame + cTarefa)
	dbSelectArea("AF1")
	dbSetOrder(1)
	MsSeek(xFilial("AF1")+cOrcame)
	If AF1->(FieldPos("AF1_TRUNCA")) > 0
		cTrunca := AF1->AF1_TRUNCA
	EndIf
	If Empty(cTrunca)
		cTrunca := "1"
	EndIf

	nPercBDI	:=	IIf(AF2->AF2_BDI<>0,AF2->AF2_BDI,PmsGetBDIPad('AF2',AF2->AF2_ORCAME,,AF2->AF2_EDTPAI,iIf(AF2->(fieldpos('AF2_UTIBDI'))>0,AF2->AF2_UTIBDI,"1")))/100
	nPercBDI    := NoRound(nPercBDI,TamSX3("AF2_BDI")[2])

	If GetMv('MV_PMSCUST') == '2' .And. GetNewPar('MV_CCTUNIT','1')	== '2'
		nQuantTmp	:=	AF2->AF2_QUANT
		RecLock("AF2",.F.)
		Replace AF2->AF2_QUANT  With 1
	  	MsUnLock()
		aRetCus	:= PmsAF2CusTrf(0,cOrcame,cTarefa, /*AF2->AF2_PRODUC # 0*/)
		RecLock("AF2",.F.)
		Replace AF2->AF2_QUANT  With nQuantTmp
		Replace AF2->AF2_CUSTO  With aRetCus[1] * nQuantTmp
		Replace AF2->AF2_CUSTO2 With aRetCus[2]	* nQuantTmp
		Replace AF2->AF2_CUSTO3 With aRetCus[3]	* nQuantTmp
		Replace AF2->AF2_CUSTO4 With aRetCus[4]	* nQuantTmp
		Replace AF2->AF2_CUSTO5 With aRetCus[5] * nQuantTmp
		AF2->AF2_UNIT := PmsTrunca(cTrunca,aRetCus[1] ,TamSX3("AF2_UNIT")[2])
	
		If GetNewPar("MV_CCTBDIU", "1") == "1"			
			AF2->AF2_VALBDI := If( nPercBDI # 0, PmsTrunca(cTrunca,( AF2->AF2_UNIT *  nPercBdi ),TamSX3("AF2_VALBDI")[2] ), 0 )* AF2->AF2_QUANT
			AF2->AF2_TOTAL  := PmsTrunca(cTrunca, AF2->AF2_CUSTO + AF2->AF2_VALBDI, TamSX3("AF2_TOTAL")[2]) 
			AF2->AF2_UNIBDI := PmsTrunca(cTrunca, (AF2->AF2_UNIT * (1 + nPercBdi)), TamSX3("AF2_UNIBDI")[2])
		Else
			AF2->AF2_VALBDI := PmsTrunca(cTrunca, PMSAF22ValBdi(AF2->AF2_ORCAME, AF2->AF2_TAREFA, nPercBDI), TamSX3("AF2_VALBDI")[2])
			AF2->AF2_TOTAL  := PmsTrunca(cTrunca, PmsAF22Total(AF2->AF2_ORCAME, AF2->AF2_TAREFA, nPercBDI), TamSX3("AF2_TOTAL")[2])
			AF2->AF2_UNIBDI := PmsTrunca(cTrunca, AF2->AF2_TOTAL / AF2->AF2_QUANT, TamSX3("AF2_UNIBDI")[2])
		EndIf
		
		MsUnLock()
	Else
		aRetCus	:= PmsAF2CusTrf(0,cOrcame,cTarefa, /*AF2->AF2_PRODUC # 0*/)
		RecLock("AF2",.F.)
		Replace AF2->AF2_CUSTO  With aRetCus[1]
		Replace AF2->AF2_CUSTO2 With aRetCus[2]	
		Replace AF2->AF2_CUSTO3 With aRetCus[3]	
		Replace AF2->AF2_CUSTO4 With aRetCus[4]
		Replace AF2->AF2_CUSTO5 With aRetCus[5]	
		
		//
		// TODO:
		//		
		AF2->AF2_UNIT := PmsTrunca(cTrunca, aRetCus[1] / AF2->AF2_QUANT, TamSX3("AF2_UNIT")[2])
		
		If GetNewPar("MV_CCTBDIU", "1") == "1"
			AF2->AF2_VALBDI := If(nPercBDI # 0,  PmsTrunca(cTrunca,(AF2->AF2_CUSTO * nPercBDI),TamSX3("AF2_VALBDI")[2] ), 0 )
			AF2->AF2_TOTAL  := PmsTrunca(cTrunca, AF2->AF2_CUSTO + AF2->AF2_VALBDI, TamSX3("AF2_TOTAL")[2])
			AF2->AF2_UNIBDI := PmsTrunca(cTrunca, (AF2->AF2_CUSTO + AF2->AF2_VALBDI) / AF2->AF2_QUANT, TamSX3("AF2_UNIBDI")[2])					
		Else
			AF2->AF2_VALBDI := PmsTrunca(cTrunca, PMSAF22ValBdi(AF2->AF2_ORCAME, AF2->AF2_TAREFA, nPerCBDI), TamSX3("AF2_VALBDI")[2])
			AF2->AF2_TOTAL  := PmsTrunca(cTrunca, PmsAF22Total(AF2->AF2_ORCAME,  AF2->AF2_TAREFA, nPerCBDI), TamSX3("AF2_TOTAL")[2])
			AF2->AF2_UNIBDI := PmsTrunca(cTrunca, AF2->AF2_TOTAL / AF2->AF2_QUANT, TamSX3("AF2_UNIBDI")[2])									
		EndIf
						
		MsUnLock()
	Endif  	


	// Regrava o Valor do Item
  	dbSelecTArea("AF3")
  	dbSetOrder(1)
  	dbSeek(xFilial()+AF2->AF2_ORCAME+AF2->AF2_TAREFA)
  	While !Eof() .And. xFilial()+AF2->AF2_ORCAME+AF2->AF2_TAREFA==AF3->AF3_FILIAL+AF3->AF3_ORCAME+AF3->AF3_TAREFA
		nQuantAF3:= PmsAF3Quant(AF3->AF3_ORCAME,AF3->AF3_TAREFA,AF3->AF3_PRODUT,AF2->AF2_QUANT,AF3->AF3_QUANT,AF2->AF2_HDURAC)
		RecLock("AF3",.F.)
		AF3->AF3_CUSIT := xMoeda(PmsTrunca(cTrunca,AF3->AF3_CUSTD * nQuantAF3,nDecCst,AF2->AF2_QUANT),AF3->AF3_MOEDA,1,If(!Empty(AF1->AF1_DTCONV),AF1->AF1_DTCONV,Nil),4)
		MsUnlock()
	  	dbSelecTArea("AF3")
  		dbSkip()
  	End
   	
EndIf  

restArea( aAreaAF1 )
restArea( aAreaAF2 )
restArea( aAreaAF3 )
restArea( aArea )

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³t_PMAAF9CEDT³ Autor ³Fabio Rogerio Pereira   ³ Data ³ 09/05/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de atualizacao do custo das EDT's na estrutura de uma     ³±±
±±³          ³Tarefa.                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Template CCT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function PMAAF9CEDT()
Local aArea		:= GetArea()
Local aAreaTrf	:= AF9->(GetArea())
Local aAreaEDT	:= AFC->(GetArea())
Local nCusto	:= 0
Local nValBDI	:= 0
Local cProjeto := IIf(ParamIxb[1] == Nil,AF9->AF9_PROJET,ParamIxb[1])
Local cRevisa  := IIf(ParamIxb[2] == Nil,AF9->AF9_REVISA,ParamIxb[2])
Local cEDTPai  := IIf(ParamIxb[3] == Nil,AF9->AF9_EDTPAI,ParamIxb[3])
Local cTrunca  := ""
Local nPercBDI	:=	0
Local nTotalCost := 0

If ! Empty(cEdtPai)
	dbSelectArea("AF8")
	dbSetOrder(1)
	MsSeek(xFilial("AF8")+cProjeto)
	If AF8->(FieldPos("AF8_TRUNCA")) > 0
		cTrunca := AF8->AF8_TRUNCA
	EndIf
	If Empty(cTrunca)
		cTrunca := "1"
	EndIf
	
	dbSelectArea("AFC")
	dbSetOrder(2)
	If MsSeek(xFilial("AFC") + cProjeto + cRevisa + cEDTPai)
		While !Eof() .And. (xFilial("AFC") + cProjeto + cRevisa + cEDTPai == AFC->AFC_FILIAL + AFC->AFC_PROJET + AFC_REVISA + AFC->AFC_EDTPAI)
			nCusto += AFC->AFC_CUSTO
			nValBDI+= AFC->AFC_VALBDI
			
			If GetNewPar("MV_CCTBDIU", "1") == "2"
				nTotalCost += AFC->AFC_TOTAL			
			EndIf
			
			dbSkip()
		End
	EndIf
	
	dbSelectArea("AF9")
	dbSetOrder(2)
	If MsSeek(xFilial("AF9") + cProjeto + cRevisa + cEDTPai)
		While !AF9->(Eof()) .And. (xFilial("AF9") + cProjeto + cRevisa + cEDTPai == AF9->AF9_FILIAL + AF9->AF9_PROJET + AF9->AF9_REVISA + AF9->AF9_EDTPAI)
	
			nPercBDI	:=	If(AF9->AF9_BDI<>0,AF9->AF9_BDI,PmsGetBDIPad('AFC',AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_EDTPAI,If(AF9->(FieldPos('AF9_UTIBDI')) > 0, AF9->AF9_UTIBDI, "1")))/100
	
			RecLock("AF9",.F.)
			If GetMv('MV_PMSCUST') == '2' .And. GetNewPar('MV_CCTUNIT','1')	== '2'
			
				If GetNewPar("MV_CCTBDIU", "1") == "1"
					AF9->AF9_VALBDI := If(nPercBDI # 0, PmsTrunca(cTrunca,( AF9->AF9_UNIT *  nPercBdi ),TamSX3("AF9_VALBDI")[2] ), 0 )* AF9->AF9_QUANT
					AF9->AF9_TOTAL  := PmsTrunca(cTrunca,AF9->AF9_CUSTO + AF9->AF9_VALBDI,TamSX3("AF9_TOTAL")[2])
					AF9->AF9_UNIBDI := PmsTrunca(cTrunca, (AF9->AF9_UNIT * (1+nPercBdi)),TamSX3("AF9_UNIBDI")[2])					
				Else
					AF9->AF9_VALBDI := PmsTrunca(cTrunca, PMSAF92ValBdi(AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, nPercBDI), TamSX3("AF9_VALBDI")[2])
					AF9->AF9_TOTAL  := PmsTrunca(cTrunca, PmsAF92Total(AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, nPercBDI), TamSX3("AF9_TOTAL")[2])
					AF9->AF9_UNIBDI := PmsTrunca(cTrunca, AF9->AF9_TOTAL / AF9->AF9_QUANT, TamSX3("AF9_UNIBDI")[2])					
				EndIf
			Else
				If GetNewPar("MV_CCTBDIU", "1") == "1"
					AF9->AF9_VALBDI := If(nPercBDI # 0,  PmsTrunca(cTrunca,(AF9->AF9_CUSTO * nPercBDI),TamSX3("AF9_VALBDI")[2] ), 0 )
					AF9->AF9_TOTAL  := PmsTrunca(cTrunca, AF9->AF9_CUSTO + AF9->AF9_VALBDI,TamSX3("AF9_TOTAL")[2])
					AF9->AF9_UNIBDI := PmsTrunca(cTrunca, (AF9->AF9_CUSTO + AF9->AF9_VALBDI) / AF9->AF9_QUANT, TamSX3("AF9_UNIBDI")[2])
				Else
					AF9->AF9_VALBDI := PmsTrunca(cTrunca, PMSAF92ValBdi(AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, nPercBDI), TamSX3("AF9_VALBDI")[2])
					AF9->AF9_TOTAL  := PmsTrunca(cTrunca, PmsAF92Total(AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, nPercBDI), TamSX3("AF9_TOTAL")[2])
					AF9->AF9_UNIBDI := PmsTrunca(cTrunca, AF9->AF9_TOTAL / AF9->AF9_QUANT, TamSX3("AF9_UNIBDI")[2])
				EndIf
			Endif

			dbSelectArea("AF9")
			MsUnLock()
			
			nCusto += AF9->AF9_CUSTO 
			nValBDI+= AF9->AF9_VALBDI
			
			If GetNewPar("MV_CCTBDIU", "1") == "2"
				nTotalCost += AF9->AF9_TOTAL
			EndIf
			
			AF9->(dbSkip())
		End
	EndIf
	
	dbSelectArea("AFC")
	dbSetOrder(1)
	If MsSeek(xFilial("AFC") + cProjeto + cRevisa + cEDTPai)
		If (AFC->AFC_NIVEL == "001") //Adiciona o BDI do Projeto
			nValBDI+= IIf(AF8->AF8_VALBDI <> 0, AF8->AF8_VALBDI, nCusto * AF8->AF8_BDI / 100)
		EndIf
	
		RecLock("AFC",.F.)
		AFC->AFC_CUSTO := nCusto
		AFC->AFC_VALBDI:= nValBDI

		If GetNewPar("MV_CCTBDIU", "1") == "2"
			AFC->AFC_TOTAL := nTotalCost
		Else
			AFC->AFC_TOTAL := nCusto + nValBDI
		EndIf

		MsUnlock()
		ExecTemplate("PMAAF9CEDT",.F.,.F.,{AFC->AFC_PROJET,AFC->AFC_REVISA,AFC->AFC_EDTPAI})
	EndIf
EndIf

RestArea(aAreaTrf)
RestArea(aAreaEDT)
RestArea(aArea)
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³t_PMAAF9CTrf³ Autor ³Reynaldo T. Miyashita   ³ Data ³ 08.03.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de atualizacao do custo da tarefa de um projeto           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Template CCT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function PMAAF9CTrf()

Local aArea    := GetArea()
Local aAreaAF9 := AF9->(GetArea())
Local aAreaAF8 := AF8->(GetArea())
Local aAreaAFA := AFA->(GetArea())

Local cProjeto := IIf(ParamIxb[1] == Nil,AF8->AF8_PROJET,ParamIxb[1])
Local cRevisa  := IIf(ParamIxb[2] == Nil,AF8->AF8_TAREFA,ParamIxb[2])
Local cTarefa  := IIf(ParamIxb[2] == Nil,AF8->AF8_TAREFA,ParamIxb[3])
Local cTrunca  := ""
Local nQuantAFA  
Local aTX2M		:= {0,0,0,0,0}
Local nPercBDI	:=	0

ChkTemplate("CCT")

dbSelectArea("AF9")
dbSetOrder(1)
If MsSeek(xFilial("AF9") + cProjeto + cRevisa + cTarefa)
	If FieldPos("AF9_TXMO2") > 0
		aTX2M[1]:=1
		aTX2M[2]:=AF9->AF9_TXMO2
		aTX2M[3]:=AF9->AF9_TXMO3
		aTX2M[4]:=AF9->AF9_TXMO4
		aTX2M[5]:=AF9->AF9_TXMO5
	Else
		aTX2M[1]:=1
		aTX2M[2]:=0
		aTX2M[3]:=0
		aTX2M[4]:=0
		aTX2M[5]:=0
	EndIf

	dbSelectArea("AF8")
	dbSetOrder(1)
	MsSeek(xFilial("AF8") + cProjeto )
	If AF8->(FieldPos("AF8_TRUNCA")) > 0
		cTrunca := AF8->AF8_TRUNCA
	EndIf
	If Empty(cTrunca)
		cTrunca := "1"
	EndIf           

	nPercBDI	:=	If(AF9->AF9_BDI<>0,AF9->AF9_BDI,PmsGetBDIPad('AFC',AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_EDTPAI,If(AF9->(FieldPos('AF9_UTIBDI')) > 0, AF9->AF9_UTIBDI, "1")))/100

	If GetMv('MV_PMSCUST') == '2' .And. GetNewPar('MV_CCTUNIT','1')	== '2'
		nQuantTmp	:=	AF9->AF9_QUANT
		RecLock("AF9",.F.)
		Replace AF9->AF9_QUANT  With 1
	  	MsUnLock()
		aRetCus		:= PmsAF9CusTrf(0,cProjeto ,cRevisa ,cTarefa)
		RecLock("AF9",.F.)
		Replace AF9->AF9_QUANT  With nQuantTmp
		Replace AF9->AF9_CUSTO  With aRetCus[1] * nQuantTmp
		Replace AF9->AF9_CUSTO2 With aRetCus[2]	* nQuantTmp
		Replace AF9->AF9_CUSTO3 With aRetCus[3]	* nQuantTmp
		Replace AF9->AF9_CUSTO4 With aRetCus[4]	* nQuantTmp
		Replace AF9->AF9_CUSTO5 With aRetCus[5] * nQuantTmp
		AF9->AF9_UNIT   := PmsTrunca(cTrunca,aRetCus[1] ,TamSX3("AF9_UNIT")[2])

		If GetNewPar("MV_CCTBDIU", "1") == "1"
			AF9->AF9_VALBDI := If(nPercBDI # 0, PmsTrunca(cTrunca,( AF9->AF9_UNIT *  nPercBdi ),TamSX3("AF9_VALBDI")[2] ), 0 )* AF9->AF9_QUANT
			AF9->AF9_TOTAL  := PmsTrunca(cTrunca,AF9->AF9_CUSTO + AF9->AF9_VALBDI,TamSX3("AF9_TOTAL")[2])
			AF9->AF9_UNIBDI := PmsTrunca(cTrunca, (AF9->AF9_UNIT * (1+nPercBdi)),TamSX3("AF9_UNIBDI")[2])					
		Else
			AF9->AF9_VALBDI := PmsTrunca(cTrunca, PMSAF92ValBdi(AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, nPercBDI), TamSX3("AF9_VALBDI")[2])
			AF9->AF9_TOTAL  := PmsTrunca(cTrunca, PmsAF92Total(AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, nPercBDI), TamSX3("AF9_TOTAL")[2])
			AF9->AF9_UNIBDI := PmsTrunca(cTrunca, AF9->AF9_TOTAL / AF9->AF9_QUANT, TamSX3("AF9_UNIBDI")[2])					
		EndIf	 
	 
  		MsUnLock()
	 
	Else
		aRetCus	:= PmsAF9CusTrf(0,cProjeto ,cRevisa ,cTarefa)
		RecLock("AF9",.F.)
		Replace AF9->AF9_CUSTO  With aRetCus[1]
		Replace AF9->AF9_CUSTO2 With aRetCus[2]	
		Replace AF9->AF9_CUSTO3 With aRetCus[3]	
		Replace AF9->AF9_CUSTO4 With aRetCus[4]						
		Replace AF9->AF9_CUSTO5 With aRetCus[5]
		AF9->AF9_UNIT   := PmsTrunca(cTrunca,aRetCus[1] / AF9->AF9_QUANT,TamSX3("AF9_UNIT")[2])

		If GetNewPar("MV_CCTBDIU", "1") == "1"
			AF9->AF9_VALBDI := If(nPercBDI # 0,  PmsTrunca(cTrunca,(AF9->AF9_CUSTO * nPercBDI),TamSX3("AF9_VALBDI")[2] ), 0 )
			AF9->AF9_TOTAL  := PmsTrunca(cTrunca, AF9->AF9_CUSTO + AF9->AF9_VALBDI,TamSX3("AF9_TOTAL")[2])
			AF9->AF9_UNIBDI := PmsTrunca(cTrunca, (AF9->AF9_CUSTO + AF9->AF9_VALBDI) / AF9->AF9_QUANT, TamSX3("AF9_UNIBDI")[2])
		Else
			AF9->AF9_VALBDI := PmsTrunca(cTrunca, PMSAF92ValBdi(AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, nPercBDI), TamSX3("AF9_VALBDI")[2])
			AF9->AF9_TOTAL  := PmsTrunca(cTrunca, PmsAF92Total(AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, nPercBDI), TamSX3("AF9_TOTAL")[2])
			AF9->AF9_UNIBDI := PmsTrunca(cTrunca, AF9->AF9_TOTAL / AF9->AF9_QUANT, TamSX3("AF9_UNIBDI")[2])
		EndIf		
				
	  	MsUnLock()
	
	Endif
	
    If !AF8ComAJT(AF8->AF8_PROJET)
		// Regrava o Valor do Item
	  	dbSelectArea("AFA")
	  	dbSetOrder(1)
	  	dbSeek(xFilial()+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
	  	While !Eof() .And. xFilial()+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA==AFA_FILIAL+AFA_PROJET+AFA_REVISA+AFA_TAREFA
			nQuantAFA	:=  PmsAFAQuant(AFA_PROJET,AFA_REVISA,AFA_TAREFA,AFA_PRODUT,AF9->AF9_QUANT,AFA_QUANT,AF9->AF9_HDURAC)
			RecLock("AFA",.F.)
			AFA->AFA_CUSIT := PmsConvCus((AFA->AFA_CUSTD * nQuantAFA),AFA->AFA_MOEDA,AF9->AF9_CNVPRV,AF9->AF9_DTCONV,AF9->AF9_START,AF9->AF9_FINISH,{0,0,0,0,0},aTX2M,cTrunca,AF9->AF9_QUANT)[1]
			MsUnlock()
		  	dbSelectArea("AFA")
	  		dbSkip()
	  	End
	  EndIf
   	
EndIf

restArea( aAreaAFA )
restArea( aAreaAF8 )
restArea( aAreaAF9 )
restArea( aArea )

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_PMS100A2º Autor ³Fabio Rogerio Pereiraº Data ³  21/08/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualiza os custos das tarefas em funcao do encargo social º±±
±±º          ³ ou salario base                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function PMS100A2()
Local aArea    := GetArea()
Local nCusto   := 0
Local nEncargo := 0
Local cOrgao   := ""

ChkTemplate("CCT")

dbSelectArea("AF3")
dbSetOrder(1)
If MsSeek(xFilial("AF3")+AF1->AF1_ORCAME)
	While !Eof() .And. (xFilial("AF3")+AF1->AF1_ORCAME == AF3->AF3_FILIAL+AF3->AF3_ORCAME)

		If !Empty(AF3->AF3_RECURS)
			AE8->(dbSetOrder(1))
			AE8->(dbSeek(xFilial()+AF3->AF3_RECURS))
			cOrgao := AE8->AE8_GRORGA
		Else
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial()+AF3->AF3_PRODUT))
			cOrgao := SB1->B1_GRORGAO
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza somente os produtos MAO DE OBRA.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cOrgao == "B") //Mao de Obra
			nCusto  := (AF3->AF3_HRIMPR * AF3->AF3_CUSIMP) + (AF3->AF3_HRPROD * AF3->AF3_CUSPRD)
			nEncargo:= (nCusto * GetEncOrc(AF3->AF3_ORCAME, AF3->AF3_TAREFA) / 100)

			RecLock("AF3",.F.)
			Replace AF3->AF3_VALENC With nEncargo
			Replace AF3->AF3_CUSTD  With nCusto + nEncargo
			Replace AF3->AF3_PADSAL With nCusto / AF1->AF1_SALBAS
			MsUnLock()
		EndIf
		
		dbSkip()
	End

EndIf

RestArea(aArea)
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³t_Pms100AC³ Autor ³Edson Maricate          ³ Data ³17-09-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que altera os custos do ORCAMEo.			            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function PMS100AC()
Local aParam	:= {}
Local aTipos    := {"Atualizar do Cadastro","Aplicar Fator no custo","Aplicar Fator na quantidade"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o evento de alteracao no Fase atual.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !PmsVldFase("AF1",AF1->AF1_ORCAME,"11").Or.;
   !ParamBox( {	{3,"Tipo de Reajuste",1,aTipos,130,"",.F.},;     
				{7,"Filtro Tarefas","AF2",""},;
				{7,"Filtro Produtos","SB1",""},;
				{7,"Filtro Recursos","AE8",""} },"Reajuste de custos",@aParam)  

	Return(.F.)
EndIf

Do Case
	Case aParam[1] == 1
		Processa({||lRet:= AtuCad1(aParam)},"Atualizando custos. Aguarde...")
	Case aParam[1] == 2
		Processa({||lRet:= AtuPerc1(aParam)},"Atualizando custos. Aguarde...")
	Case aParam[1] == 3
		Processa({||lRet:= AtuQuant1(aParam)},"Atualizando quantidades unitarias. Aguarde...")
EndCase
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza os custos das tarefas e das edts.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PMS100ReCalc()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuCad1   ºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuCad1(aParam)
Local nSB1Recno := 0

dbSelectArea("AF3")
dbSetOrder(1)
dbSeek(xFilial()+AF1->AF1_ORCAME)
While !Eof() .And. AF3->AF3_FILIAL+AF3->AF3_ORCAME==xFilial("AF3")+AF1->AF1_ORCAME
	dbSelectArea("AF2")
	dbSetOrder(1)
	MsSeek(xFilial()+AF3->AF3_ORCAME+AF3->AF3_TAREFA)
	If !Empty(aParam[2]) .And. !&(aParam[2])
		dbSelectArea("AF3")
		dbSkip()
		Loop
	EndIf
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	MsSeek(xFilial()+AF3->AF3_PRODUT)
	If !Empty(aParam[3]) .And. !&(aParam[3])
		dbSelectArea("AF3")
		dbSkip()
		Loop
	EndIf
	
	If !Empty(AF3->AF3_RECURS)
		dbSelectArea("AE8")
		dbSetOrder(1)
		MsSeek(xFilial()+AF3->AF3_RECURS)
		If !Empty(aParam[4]) .And. !&(aParam[4])
			dbSelectArea("AF3")
			dbSkip()
			Loop
		EndIf
	EndIf
	
	If AF3->(FieldPos("AF3_RECALC")) <=	0 .or. (AF3->(FieldPos("AF3_RECALC")) >	0 .And. AF3->AF3_RECALC != "2")

		RecLock("AF3",.F.)

		If !Empty(AF3->AF3_RECURS)
			Replace AF3->AF3_CUSIMP  With AE8->AE8_CUSTIM
			If AE8->AE8_VALOR >0
				Replace AF3->AF3_CUSPRD  With AE8->AE8_VALOR
			Else
				nSB1Recno := SB1->(Recno())
				SB1->(dbSetOrder(1))
				If SB1->(dbSeek(xFilial()+AE8->AE8_PRODUT))
					Replace AF3->AF3_CUSPRD With SB1->B1_CUSTD
				Else
					Replace AF3->AF3_CUSPRD With 0
				EndIf
				SB1->(dbGoto(nSB1Recno))
			EndIf
			Replace AF3->AF3_GRORGA  With AE8->AE8_GRORGA
			cOrgao	:= AE8->AE8_GRORGA
		Else
			Replace AF3->AF3_CUSIMP With SB1->B1_CUSTIMP
			Replace AF3->AF3_CUSPRD With SB1->B1_CUSTD
			Replace AF3->AF3_AQUISI With SB1->B1_AQUISI
			Replace AF3->AF3_COEFMA With SB1->B1_COEFMAN
			Replace AF3->AF3_COMBUS With SB1->B1_COMBUST
			Replace AF3->AF3_DEPREC With SB1->B1_DEPREC
			Replace AF3->AF3_HORANO With SB1->B1_HORANO
			Replace AF3->AF3_JUROS  With SB1->B1_JUROS
			Replace AF3->AF3_MANUT  With SB1->B1_MANUT
			Replace AF3->AF3_MATERI With SB1->B1_MATERI
			Replace AF3->AF3_MDO    With SB1->B1_MDO
			Replace AF3->AF3_POTENC With SB1->B1_POTENC
			Replace AF3->AF3_RESIDU With SB1->B1_RESIDUO
			Replace AF3->AF3_VALCOM With SB1->B1_VALCOMB
			Replace AF3->AF3_VIDAUT With SB1->B1_VIDAUT
			Replace AF3->AF3_GRORGA With SB1->B1_GRORGAO
			cOrgao	:= SB1->B1_GRORGAO
		EndIf
		Replace AF3->AF3_VALENC  With IIf(ExistTemplate("CCTAF3ENCARG"),ExecTemplate("CCTAF3ENCARG"),0)
		Replace AF3->AF3_CUSTD   With IIf(ExistTemplate("CCTAF3CUSTD"),ExecTemplate("CCTAF3CUSTD"),0)
		Replace AF3->AF3_PADSAL With (AF3->AF3_CUSTD-AF3->AF3_VALENC) / AF1->AF1_SALBAS
		
		MsUnlock()

	EndIf
	PmsIncProc(.T.)
	
	dbSelectArea("AF3")
	dbSkip()
End

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuPerc1  ºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuPerc1(aParam)

Local aTpCalc	:= {}

If ParamBox( {  {3,"Opção",1,{"Multiplicar","Dividir"} ,100,"",.T.},;  
		        {1,"Fator",1,"99.99999999","Mv_Par02 > 0","","",100,.T.},;
				{3,"Considerar despesas da tarefa ",1,{"Sim","Nao"} ,80,"",.F.},;
				{7,"Filtro Despesas da Tarefa","AF4",""}    },"Parametros do fator",aTpCalc)
	
	dbSelectArea("AF3")
	dbSetOrder(1)
	dbSeek(xFilial()+AF1->AF1_ORCAME)
	While !Eof() .And. AF3->AF3_FILIAL+AF3->AF3_ORCAME==xFilial("AF3")+AF1->AF1_ORCAME
		dbSelectArea("AF2")
		dbSetOrder(1)
		MsSeek(xFilial()+AF3->AF3_ORCAME+AF3->AF3_TAREFA)
		If !Empty(aParam[2]) .And. !&(aParam[2])
			dbSelectArea("AF3")
			dbSkip()
			Loop
		EndIf
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		MsSeek(xFilial()+AF3->AF3_PRODUT)
		If !Empty(aParam[3]) .And. !&(aParam[3])
			dbSelectArea("AF3")
			dbSkip()
			Loop
		EndIf
		
		
		If !Empty(AF3->AF3_RECURS)
			dbSelectArea("AE8")
			dbSetOrder(1)
			MsSeek(xFilial()+AF3->AF3_RECURS)
			If !Empty(aParam[4]) .And. !&(aParam[4])
				dbSelectArea("AF3")
				dbSkip()
				Loop
			EndIf
		EndIf
		
		If AF3->(FieldPos("AF3_RECALC")) <=	0 .or. (AF3->(FieldPos("AF3_RECALC")) >	0 .And. AF3->AF3_RECALC != "2")
	
			RecLock("AF3",.F.)
	
			If aTpCalc[1]==1
				Replace AF3->AF3_CUSIMP  With (AF3->AF3_CUSIMP * aTpCalc[2] )
				Replace AF3->AF3_CUSPRD  With (AF3->AF3_CUSPRD * aTpCalc[2] )
			Else
				Replace AF3->AF3_CUSIMP  With (AF3->AF3_CUSIMP / aTpCalc[2] )
				Replace AF3->AF3_CUSPRD  With (AF3->AF3_CUSPRD / aTpCalc[2] )
			EndIf
			cOrgao	:= AF3->AF3_GRORGA
			Replace AF3->AF3_VALENC With ExecTemplate("CCTAF3ENCARG")
			Replace AF3->AF3_CUSTD  With ExecTemplate("CCTAF3CUSTD")
			Replace AF3->AF3_PADSAL With (AF3->AF3_CUSTD-AF3->AF3_VALENC) / AF1->AF1_SALBAS
			
			MsUnlock()
		
		EndIf
		PmsIncProc(.T.)
		
		dbSelectArea("AF3")
		dbSkip()
	End

	If aTPCalc[3] == 1

		dbSelectArea("AF4")
		dbSetOrder(1)
		dbSeek(xFilial()+AF1->AF1_ORCAME)
		While !Eof() .And. AF4->AF4_FILIAL+AF4->AF4_ORCAME==xFilial("AF4")+AF1->AF1_ORCAME

			If !Empty(aTpCalc[4]) .And. !&(aParam[4])
				dbSelectArea("AF4")
				dbSkip()
				Loop
			EndIf

			dbSelectArea("AF2")
			dbSetOrder(1)
			MsSeek(xFilial()+AF4->AF4_ORCAME+AF4->AF4_TAREFA)
			If !Empty(aParam[2]) .And. !&(aParam[2])
				dbSelectArea("AF4")
				dbSkip()
				Loop
			EndIf
			
			RecLock("AF4",.F.)
		
			If aTpCalc[1]==1
				Replace AF4->AF4_VALOR  With (AF4->AF4_VALOR * aTpCalc[2] )
			Else
				Replace AF4->AF4_VALOR  With (AF4->AF4_VALOR / aTpCalc[2] )
			EndIf

			MsUnlock()
		
			PmsIncProc(.T.)
			
			dbSelectArea("AF4")
			dbSkip()
		End
	EndIf
EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuQuant1 ºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuQuant1(aParam)
	
Local aTpCalc	:= {}
Local nNumEqp	:= 0

If ParamBox( { {3,"Opção",1,{"Multiplicar","Dividir"} ,100,"",.T.},;  
		       {1,"Fator",1,"99.99999999","Mv_Par02 > 0","","",100,.T.}},"Parametros do fator",aTpCalc)  
		
	dbSelectArea("AF3")
	dbSetOrder(1)
	dbSeek(xFilial()+AF1->AF1_ORCAME)
	While !Eof() .And. AF3->AF3_FILIAL+AF3->AF3_ORCAME==xFilial("AF3")+AF1->AF1_ORCAME
		dbSelectArea("AF2")
		dbSetOrder(1)
		MsSeek(xFilial()+AF3->AF3_ORCAME+AF3->AF3_TAREFA)
		If !Empty(aParam[2]) .And. !&(aParam[2])
			dbSelectArea("AF3")
			dbSkip()
			Loop
		EndIf
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		MsSeek(xFilial()+AF3->AF3_PRODUT)
		If !Empty(aParam[3]) .And. !&(aParam[3])
			dbSelectArea("AF3")
			dbSkip()
			Loop
		EndIf
		
		If !Empty(AF3->AF3_RECURS)
			dbSelectArea("AE8")
			dbSetOrder(1)
			MsSeek(xFilial()+AF3->AF3_RECURS)
			If !Empty(aParam[4]) .And. !&(aParam[4])
				dbSelectArea("AF3")
				dbSkip()
				Loop
			EndIf
		EndIf
		
		If AF3->(FieldPos("AF3_RECALC")) <=	0 .or. (AF3->(FieldPos("AF3_RECALC")) >	0 .And. AF3->AF3_RECALC != "2")
				RecLock("AF3",.F.)

				AF3->AF3_PRODUC := 	0
				If aTpCalc[1]==1
					Replace AF3->AF3_QUANT  With (AF3->AF3_QUANT * aTpCalc[2] )
				Else
					Replace AF3->AF3_QUANT  With (AF3->AF3_QUANT / aTpCalc[2] )
				EndIf

				If !Empty(AF3->AF3_RECURS)
					cOrgao	:= AE8->AE8_GRORGA
				Else
					cOrgao	:= SB1->B1_GRORGAO
				EndIf

				Replace AF3->AF3_QTOT 	 With PmsAF3Quant(	AF3->AF3_ORCAME,;
										AF3->AF3_TAREFA,;
										AF3->AF3_PRODUT,;
										AF2->AF2_QUANT,;
										AF3->AF3_QUANT,;
										AF2->AF2_HDURAC)

				Do Case 
					Case cOrgao$"AB"
					
						AF3->AF3_PRODUC := AF2->AF2_PRODUC / AF3->AF3_QUANT
					
						nNumEqp := AF3->AF3_QTOT/AF2->AF2_HDURAC
						If INT(nNumEqp) > 0
							If MOD(nNumEqp, INT(nNumEqp)) > 0
								nNumEqp := INT(nNumEqp)+1
							EndIf
						Else
							nNumEqp := 1
						EndIf
					
					Case Empty(AF3->AF3_RECURS) .And. cOrgao =="F" .And. SB1->B1_CALCTRP $ "23"
					
						nNumEqp := CalcTrans2(	AF3_DMTX  ,;
												AF3_TCDM,;
												AF3_CSTUNI,;
												AF3_CAPM3,;
												AF3_VELO,;
												AF3_TPERC,;
												AF3_TPTOT,;
												AF3_MT,;
												AF3_PHM3,;
												AF3_NUMEQ,;
												AF3_MT*AF3_CSTUNI,;
												AF3_QUANT,;
												AF3->AF3_EMPOLA,;
												AF2->AF2_HDURAC,;
												AF2->AF2_QUANT,;
												AF2->AF2_PRODUC)
												
				EndCase
				
				Replace AF3->AF3_NUMEQ With nNumEqp
			
			MsUnlock()
	
		EndIf
		PmsIncProc(.T.)
		
		dbSelectArea("AF3")
		dbSkip()
	End
EndIf
	
Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_PMS200A2º Autor ³Fabio Rogerio Pereiraº Data ³  21/08/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualiza os custos das tarefas em funcao do encargo social º±±
±±º          ³ ou salario base                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function PMS200A2()
Local aArea    := GetArea()
Local nCusto   := 0
Local nEncargo := 0
Local cOrgao   := ""

ChkTemplate("CCT")

If (AF8->(FieldPos("AF8_RECALC"))>0.And.AF8->AF8_RECALC=="1") .Or.AF8->(FieldPos("AF8_RECALC"))<=0
	dbSelectArea("AFA")
	dbSetOrder(1)
	If MsSeek(xFilial("AFA")+AF8->AF8_PROJET+AF8->AF8_REVISA)
		While !Eof() .And. (xFilial("AFA")+AF8->AF8_PROJET+AF8->AF8_REVISA == AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA)
	
			If !Empty(AFA->AFA_RECURS)
				AE8->(dbSetOrder(1))
				AE8->(dbSeek(xFilial()+AFA->AFA_RECURS))
				cOrgao := AE8->AE8_GRORGA
			Else
				SB1->(dbSetOrder(1))
				SB1->(dbSeek(xFilial()+AFA->AFA_PRODUT))
				cOrgao := SB1->B1_GRORGAO
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza somente os produtos MAO DE OBRA.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (cOrgao == "B") //Mao de Obra
				nCusto  := (AFA->AFA_HRIMPR * AFA->AFA_CUSIMP) + (AFA->AFA_HRPROD * AFA->AFA_CUSPRD)
				
				nEncargo:= (nCusto * GetEncProj(AFA->AFA_PROJET, AFA->AFA_TAREFA) / 100)
	
				RecLock("AFA",.F.)
				Replace AFA->AFA_VALENC With nEncargo
				Replace AFA->AFA_CUSTD  With nCusto + nEncargo
				Replace AFA->AFA_PADSAL With nCusto / AF8->AF8_SALBAS
				MsUnLock()
			EndIf
			
			dbSkip()
		End
	
	EndIf
EndIf

RestArea(aArea)
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³t_Pms200AC³ Autor ³Edson Maricate          ³ Data ³17-09-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que altera os custos do projeto.			            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function PMS200AC()
Local aParam	:= {}
Local aTipos    := {"Atualizar do Cadastro","Aplicar Fator no custo","Aplicar Fator na quantidade"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o evento de alteracao no Fase atual.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !PmsVldFase("AF8",AF8->AF8_PROJET+AF8->AF8_REVISA,"11") .Or.;
   !ParamBox( {	{3,"Tipo de Reajuste",1,aTipos,130,"",.F.},;
				{7,"Filtro Tarefas","AF9",""},;
				{7,"Filtro Produtos","SB1",""},;
				{7,"Filtro Recursos","AE8",""} },"Reajuste de custos",@aParam)

	Return(.F.)
EndIf

Do Case
	Case aParam[1] == 1
		Processa({||lRet:= AtuCad2(aParam)},"Atualizando custos. Aguarde...")
	Case aParam[1] == 2
		Processa({||lRet:= AtuPerc2(aParam)},"Atualizando custos. Aguarde...")
	Case aParam[1] == 3
		Processa({||lRet:= AtuQuant2(aParam)},"Atualizando quantidades unitarias. Aguarde...")
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza os custos das tarefas e das edts.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PMS200ReCalc()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuCad2   ºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuCad2(aParam)
Local nSB1Recno := 0

If PMS200Rev()
	dbSelectArea("AFA")
	dbSetOrder(1)
	dbSeek(xFilial()+AF8->AF8_PROJET+cRevisa)
	While !Eof() .And. AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA==xFilial("AFA")+AF8->AF8_PROJET+cRevisa
		dbSelectArea("AF9")
		dbSetOrder(1)
		MsSeek(xFilial()+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)
		If !Empty(aParam[2]) .And. !&(aParam[2])
			dbSelectArea("AFA")
			dbSkip()
			Loop
		EndIf
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		MsSeek(xFilial()+AFA->AFA_PRODUT)
		If !Empty(aParam[3]) .And. !&(aParam[3])
			dbSelectArea("AFA")
			dbSkip()
			Loop
		EndIf
		
		If !Empty(AFA->AFA_RECURS)
			dbSelectArea("AE8")
			dbSetOrder(1)
			MsSeek(xFilial()+AFA->AFA_RECURS)
			If !Empty(aParam[4]) .And. !&(aParam[4])
				dbSelectArea("AFA")
				dbSkip()
				Loop
			EndIf
		EndIf
		
		If AFA->(FieldPos("AFA_RECALC")) <=	0 .or. (AFA->(FieldPos("AFA_RECALC")) >	0 .And. AFA->AFA_RECALC != "2")
	
			PmsAvalAFA("AFA",2)
			RecLock("AFA",.F.)
			
			If !Empty(AFA->AFA_RECURS)
				Replace AFA->AFA_CUSIMP  With AE8->AE8_CUSTIM
				If AE8->AE8_VALOR > 0
					Replace AFA->AFA_CUSPRD  With AE8->AE8_VALOR
				Else
					nSB1Recno := SB1->(Recno())
					SB1->(dbSetOrder(1))
					If SB1->(dbSeek(xFilial()+AE8->AE8_PRODUT))
						Replace AFA->AFA_CUSPRD With SB1->B1_CUSTD
					Else                                          
						Replace AFA->AFA_CUSPRD With 0
					EndIf
					SB1->(dbGoto(nSB1Recno))
				EndIf
				Replace AFA->AFA_GRORGA  With AE8->AE8_GRORGA
				cOrgao	:= AE8->AE8_GRORGA
			Else
				Replace AFA->AFA_CUSIMP With SB1->B1_CUSTIMP
				Replace AFA->AFA_CUSPRD With SB1->B1_CUSTD
				Replace AFA->AFA_AQUISI With SB1->B1_AQUISI
				Replace AFA->AFA_COEFMA With SB1->B1_COEFMAN
				Replace AFA->AFA_COMBUS With SB1->B1_COMBUST
				Replace AFA->AFA_DEPREC With SB1->B1_DEPREC
				Replace AFA->AFA_HORANO With SB1->B1_HORANO
				Replace AFA->AFA_JUROS  With SB1->B1_JUROS
				Replace AFA->AFA_MANUT  With SB1->B1_MANUT
				Replace AFA->AFA_MATERI With SB1->B1_MATERI
				Replace AFA->AFA_MDO    With SB1->B1_MDO
				Replace AFA->AFA_POTENC With SB1->B1_POTENC
				Replace AFA->AFA_RESIDU With SB1->B1_RESIDUO
				Replace AFA->AFA_VALCOM With SB1->B1_VALCOMB
				Replace AFA->AFA_VIDAUT With SB1->B1_VIDAUT
				Replace AFA->AFA_GRORGA With SB1->B1_GRORGAO
				cOrgao	:= SB1->B1_GRORGAO
			EndIf
			Replace AFA->AFA_VALENC With ExecTemplate("CCTAFAENCARG")
			Replace AFA->AFA_CUSTD  With ExecTemplate("CCTAFACUSTD")
			Replace AFA->AFA_PADSAL With (AFA->AFA_CUSTD-AFA->AFA_VALENC) / AF8->AF8_SALBAS
			
			MsUnlock()

			PmsAvalAFA("AFA",1)	
		EndIf
		PmsIncProc(.T.)
		
		dbSelectArea("AFA")
		dbSkip()
	End
	
EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuPerc2  ºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuPerc2(aParam)
	
Local aTpCalc	:= {}

If ParamBox( {  {3,"Opção",1,{"Multiplicar","Dividir"} ,100,"",.T.},;  
		        {1,"Fator",1,"99.99999999","Mv_Par02 > 0","","",100,.T.},;
				{3,"Considerar despesas da tarefa ",1,{"Sim","Nao"} ,80,"",.F.},;
				{7,"Filtro Despesas da Tarefa","AFB",""}    },"Parametros do fator",aTpCalc)
	
	If PMS200Rev()
		dbSelectArea("AFA")
		dbSetOrder(1)
		dbSeek(xFilial()+AF8->AF8_PROJET+cRevisa)
		While !Eof() .And. AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA==xFilial("AFA")+AF8->AF8_PROJET+cRevisa
			dbSelectArea("AF9")
			dbSetOrder(1)
			MsSeek(xFilial()+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)
			If !Empty(aParam[2]) .And. !&(aParam[2])
				dbSelectArea("AFA")
				dbSkip()
				Loop
			EndIf
			
			dbSelectArea("SB1")
			dbSetOrder(1)
			MsSeek(xFilial()+AFA->AFA_PRODUT)
			If !Empty(aParam[3]) .And. !&(aParam[3])
				dbSelectArea("AFA")
				dbSkip()
				Loop
			EndIf
			
			If !Empty(AFA->AFA_RECURS)
				dbSelectArea("AE8")
				dbSetOrder(1)
				MsSeek(xFilial()+AFA->AFA_RECURS)
				If !Empty(aParam[4]) .And. !&(aParam[4])
					dbSelectArea("AFA")
					dbSkip()
					Loop
				EndIf
			EndIf
			
			If AFA->(FieldPos("AFA_RECALC")) <= 0 .or. (AFA->(FieldPos("AFA_RECALC")) >	0 .And. AFA->AFA_RECALC != "2")
			
				PmsAvalAFA("AFA",2)
				RecLock("AFA",.F.)
		
				If aTpCalc[1]==1
					Replace AFA->AFA_CUSIMP  With (AFA->AFA_CUSIMP * aTpCalc[2] )
					Replace AFA->AFA_CUSPRD  With (AFA->AFA_CUSPRD * aTpCalc[2] )
				Else
					Replace AFA->AFA_CUSIMP  With (AFA->AFA_CUSIMP / aTpCalc[2] )
					Replace AFA->AFA_CUSPRD  With (AFA->AFA_CUSPRD / aTpCalc[2] )
				EndIf
				cOrgao	:= AFA->AFA_GRORGA
				Replace AFA->AFA_VALENC With ExecTemplate("CCTAFAENCARG")
				Replace AFA->AFA_CUSTD  With ExecTemplate("CCTAFACUSTD")
				Replace AFA->AFA_PADSAL With (AFA->AFA_CUSTD-AFA->AFA_VALENC) / AF8->AF8_SALBAS
				
				MsUnlock()
		
			EndIf
			PmsIncProc(.T.)
			PmsAvalAFA("AFA",1)	
			dbSelectArea("AFA")
			dbSkip()
		End
	
		If aTPCalc[3] == 1

			dbSelectArea("AFB")
			dbSetOrder(1)
			dbSeek(xFilial()+AF8->AF8_PROJET+cRevisa)
			While !Eof() .And. AFB->AFB_FILIAL+AFB->AFB_PROJET+AFB->AFB_REVISA==xFilial("AFB")+AF8->AF8_PROJET+cRevisa

				If !Empty(aTpCalc[4]) .And. !&(aParam[4])
					dbSelectArea("AFB")
					dbSkip()
					Loop
				EndIf

				dbSelectArea("AF9")
				dbSetOrder(1)
				MsSeek(xFilial()+AFB->AFB_PROJET+AFB->AFB_REVISA+AFB->AFB_TAREFA)
				If !Empty(aParam[2]) .And. !&(aParam[2])
					dbSelectArea("AFB")
					dbSkip()
					Loop
				EndIf
				
				RecLock("AFB",.F.)
			
				If aTpCalc[1]==1
					Replace AFB->AFB_VALOR  With (AFB->AFB_VALOR * aTpCalc[2] )
				Else
					Replace AFB->AFB_VALOR  With (AFB->AFB_VALOR / aTpCalc[2] )
				EndIf
	
				MsUnlock()
			
				PmsIncProc(.T.)
						
				dbSelectArea("AFB")
				dbSkip()
			End
	
		EndIf
	EndIf
EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuQuant2 ºAutor  ³                    º Data ³    .  .     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuQuant2(aParam)

Local aTpCalc	:= {}
Local nNumEqp	:= 0

If ParamBox( { {3,"Opção",1,{"Multiplicar","Dividir"} ,100,"",.T.},;  
		       {1,"Fator",1,"99.99999999","Mv_Par02 > 0","","",100,.T.}},"Parametros do fator",aTpCalc)
	
	If PMS200Rev()
		dbSelectArea("AFA")
		dbSetOrder(1)
		dbSeek(xFilial()+AF8->AF8_PROJET+cRevisa)
		While !Eof() .And. AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA==xFilial("AFA")+AF8->AF8_PROJET+cRevisa
			dbSelectArea("AF9")
			dbSetOrder(1)
			MsSeek(xFilial()+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)
			If !Empty(aParam[2]) .And. !&(aParam[2])
				dbSelectArea("AFA")
				dbSkip()
				Loop
			EndIf
			
			dbSelectArea("SB1")
			dbSetOrder(1)
			MsSeek(xFilial()+AFA->AFA_PRODUT)
			If !Empty(aParam[3]) .And. !&(aParam[3])
				dbSelectArea("AFA")
				dbSkip()
				Loop
			EndIf
			
			If !Empty(AFA->AFA_RECURS)
				dbSelectArea("AE8")
				dbSetOrder(1)
				MsSeek(xFilial()+AFA->AFA_RECURS)
				If !Empty(aParam[4]) .And. !&(aParam[4])
					dbSelectArea("AFA")
					dbSkip()
					Loop
				EndIf
			EndIf
			
			If AFA->(FieldPos("AFA_RECALC")) <= 0 .or. (AFA->(FieldPos("AFA_RECALC")) >	0 .And. AFA->AFA_RECALC != "2")
			
				PmsAvalAFA("AFA",2)
				RecLock("AFA",.F.)
				AFA->AFA_PRODUC := 0
		
				If aTpCalc[1]==1
					Replace AFA->AFA_QUANT  With (AFA->AFA_QUANT * aTpCalc[2] )
				Else
					Replace AFA->AFA_QUANT  With (AFA->AFA_QUANT / aTpCalc[2] )
				EndIf
				Replace AFA->AFA_QTOT 	With PmsAFAQuant(	AFA->AFA_PROJET,;
															AFA->AFA_REVISA,;
															AFA->AFA_TAREFA,;
															AFA->AFA_PRODUT,;
															AF9->AF9_QUANT,;
															AFA->AFA_QUANT,;
															AF9->AF9_HDURAC)
				
				If !Empty(AFA->AFA_RECURS)
					cOrgao	:= AE8->AE8_GRORGA
				Else
					cOrgao	:= SB1->B1_GRORGAO
				EndIf
				
				Do Case 
					Case cOrgao$"AB"
						AFA->AFA_PRODUC := AF9->AF9_PRODUC / AFA->AFA_QUANT
					
						nNumEqp := AFA->AFA_QTOT/AF9->AF9_HDURAC
						If INT(nNumEqp) > 0
							If MOD(nNumEqp, INT(nNumEqp)) > 0
								nNumEqp := INT(nNumEqp)+1
							EndIf
						Else
							nNumEqp := 1
						EndIf
					
					Case Empty(AFA->AFA_RECURS).And.cOrgao=="F" .And. SB1->B1_CALCTRP $ "23"
					
						nNumEqp := CalcTransp(	AFA_DMTX  ,;
												AFA_TCDM,;
												AFA_CSTUNI,;
												AFA_CAPM3,;
												AFA_VELO,;
												AFA_TPERC,;
												AFA_TPTOT,;
												AFA_MT,;
												AFA_PHM3,;
												AFA_NUMEQ,;
												AFA_MT*AFA_CSTUNI,;
												AFA_QUANT,;
												AFA->AFA_EMPOLA,;
												AF9->AF9_HDURAC,;
												AF9->AF9_QUANT,;
												AF9->AF9_PRODUC)
				
				EndCase
				
				Replace AFA->AFA_NUMEQ With nNumEqp
				If AFA->(FieldPos("AFA_FIX")) > 0 
					AFA->AFA_FIX := "2"
				EndIf
				
				MsUnlock()
				PmsAvalAFA("AFA",1)
				
			EndIf
			PmsIncProc(.T.)
			
			dbSelectArea("AFA")
			dbSkip()
		End
	EndIf
EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_Pms410MeºAutor  ³Edson Maricate      º Data ³  06/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada para manipulacao do menu no PMSA410 - Alt.º±±
±±º          ³ de estrutura                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function PMA410MENU()

	If ExistBlock("PMA200MENU")   // ponto de entrada concebido originalmente para 
		ExecBlock("PMA200MENU",.F.,.F.) // manipular array aMenu - Alt.Estrutura PMSA410
	EndIf

Return .T. 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_CCT100_0ºAutor  ³ Reynaldo Miyashita º Data ³  09.03.2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que "carrega" os campos restantes do produto/recursoº±±
±±º          ³ da tarefa do orcamento .                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCT100_0()
Local aArea     := GetArea()
Local aAreaAE8  := AE8->(GetArea())
Local aAreaSB1  := SB1->(GetArea())
Local nNumEqp   := 0
Local nSB1Recno := 0
Local nValor    := 0
Local cOrgao    := ""

If !Empty(AF3->AF3_RECURS)

	dbSelectArea("AE8")
	dbSetOrder(1)
	If MSSeek(xFilial("AE8")+AF3->AF3_RECURS)
		Replace AF3->AF3_CUSIMP  With AE8->AE8_CUSTIM
		If AE8->AE8_VALOR >0
			nValor := AE8->AE8_VALOR
		Else   
			nSB1Recno := SB1->(Recno())
			SB1->(dbSetOrder(1))
			If SB1->(MSSeek(xFilial("SB1")+AF3->AF3_PRODUT))
				nValor := SB1->B1_CUSTD
			Else
				nValor := 0
			EndIf
			SB1->(dbGoto(nSB1Recno))
		EndIf
		Replace AF3->AF3_CUSPRD  With nValor
		Replace AF3->AF3_GRORGA  With AE8->AE8_GRORGA
		cOrgao	:= AE8->AE8_GRORGA
	EndIf
	
Else
	dbSelectArea("SB1")
	dbSetOrder(1)
	If MSSeek(xFilial("SB1")+AF3->AF3_PRODUT)
		Replace AF3->AF3_CUSIMP  With SB1->B1_CUSTIMP
		Replace AF3->AF3_CUSPRD  With SB1->B1_CUSTD
		Replace AF3->AF3_AQUISI  With SB1->B1_AQUISI
		Replace AF3->AF3_COEFMA  With SB1->B1_COEFMAN
		Replace AF3->AF3_COMBUS  With SB1->B1_COMBUST
		Replace AF3->AF3_DEPREC  With SB1->B1_DEPREC
		Replace AF3->AF3_HORANO  With SB1->B1_HORANO
		Replace AF3->AF3_JUROS   With SB1->B1_JUROS
		Replace AF3->AF3_MANUT   With SB1->B1_MANUT
		Replace AF3->AF3_MATERI  With SB1->B1_MATERI
		Replace AF3->AF3_MDO     With SB1->B1_MDO
		Replace AF3->AF3_POTENC  With SB1->B1_POTENC
		Replace AF3->AF3_RESIDU  With SB1->B1_RESIDUO
		Replace AF3->AF3_VALCOM  With SB1->B1_VALCOMB
		Replace AF3->AF3_VIDAUT  With SB1->B1_VIDAUT
		Replace AF3->AF3_GRORGA  With SB1->B1_GRORGAO
		cOrgao	:= SB1->B1_GRORGAO
	EndIf
EndIf

Replace AF3->AF3_VALENC  With IIf(ExistTemplate("CCTAF3ENCARG"),ExecTemplate("CCTAF3ENCARG"),0)
Replace AF3->AF3_CUSTD   With IIf(ExistTemplate("CCTAF3CUSTD"),ExecTemplate("CCTAF3CUSTD"),0)
Replace AF3->AF3_PADSAL  With (AF3->AF3_CUSTD-AF3->AF3_VALENC) / AF1->AF1_SALBAS
Replace AF3->AF3_QTOT 	 With PmsAF3Quant(	AF3->AF3_ORCAME,;
											AF3->AF3_TAREFA,;
											AF3->AF3_PRODUT,;
											AF2->AF2_QUANT,;
											AF3->AF3_QUANT,;
											AF2->AF2_HDURAC)

Do Case 
	Case cOrgao$"AB"
	
		nNumEqp := AF3->AF3_QTOT/AF2->AF2_HDURAC
		If INT(nNumEqp) > 0
			If MOD(nNumEqp, INT(nNumEqp)) > 0
				nNumEqp := INT(nNumEqp)+1
			EndIf
		Else
			nNumEqp := 1
		EndIf
	
	Case Empty(AF3->AF3_RECURS) .And. cOrgao =="F" .And. SB1->B1_CALCTRP $ "23"
	
		nNumEqp := CalcTrans2(	AF3_DMTX  ,;
								AF3_TCDM,;
								AF3_CSTUNI,;
								AF3_CAPM3,;
								AF3_VELO,;
								AF3_TPERC,;
								AF3_TPTOT,;
								AF3_MT,;
								AF3_PHM3,;
								AF3_NUMEQ,;
								AF3_MT*AF3_CSTUNI,;
								AF3_QUANT,;
								AF3->AF3_EMPOLA,;
								AF2->AF2_HDURAC,;
								AF2->AF2_QUANT,;
								AF2->AF2_PRODUC)

EndCase

Replace AF3->AF3_NUMEQ With nNumEqp

RestArea(aAreaSB1)
RestArea(aAreaAE8)
RestArea(aArea)
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³t_CCT200_3ºAutor  ³ Reynaldo Miyashita º Data ³  09.03.2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que "carrega" os campos restantes do produto/recursoº±±
±±º          ³ da tarefa do projeto.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCT200_3()
Local aAreaAE8  := AE8->(GetArea())
Local aAreaSB1  := SB1->(GetArea())
Local nNumEqp	:= 0
Local nSB1Recno := 0
Local nValor    := 0
Local cOrgao	:= ""

If !Empty(AFA->AFA_RECURS)
	dbSelectArea("AE8")
	dbSetOrder(1)
	If dbSeek(xFilial("AE8")+AFA->AFA_RECURS)
		Replace AFA->AFA_CUSIMP With AE8->AE8_CUSTIM
		
		If AE8->AE8_VALOR >0 
			nValor := AE8->AE8_VALOR
		Else
			If !Empty(AE8->AE8_PRODUT)
				nSB1Recno := SB1->(Recno())
				SB1->(dbSetOrder(1))
				If SB1->(dbSeek(xFilial("SB1")+AE8->AE8_PRODUT))
					nValor := SB1->B1_CUSTD	
				EndIf
				SB1->(dbGoto(nSB1Recno))
			EndIf
		EndIf
		Replace AFA->AFA_CUSPRD  With nValor
		Replace AFA->AFA_GRORGA  With AE8->AE8_GRORGA
		cOrgao	:= AE8->AE8_GRORGA
	Else
		AFA->AFA_CUSIMP := 0
		AFA->AFA_CUSPRD := 0
		AFA->AFA_GRORGA := ""
		cOrgao := ""
	EndIf
Else
	dbSelectArea("SB1")
	dbSetOrder(1)
	If MSSeek(xFilial("SB1")+AFA->AFA_PRODUT)
		Replace AFA->AFA_CUSIMP With SB1->B1_CUSTIMP
		Replace AFA->AFA_CUSPRD With SB1->B1_CUSTD
		Replace AFA->AFA_AQUISI With SB1->B1_AQUISI
		Replace AFA->AFA_COEFMA With SB1->B1_COEFMAN
		Replace AFA->AFA_COMBUS With SB1->B1_COMBUST
		Replace AFA->AFA_DEPREC With SB1->B1_DEPREC
		Replace AFA->AFA_HORANO With SB1->B1_HORANO
		Replace AFA->AFA_JUROS  With SB1->B1_JUROS
		Replace AFA->AFA_MANUT  With SB1->B1_MANUT
		Replace AFA->AFA_MATERI With SB1->B1_MATERI
		Replace AFA->AFA_MDO    With SB1->B1_MDO
		Replace AFA->AFA_POTENC With SB1->B1_POTENC
		Replace AFA->AFA_RESIDU With SB1->B1_RESIDUO
		Replace AFA->AFA_VALCOM With SB1->B1_VALCOMB
		Replace AFA->AFA_VIDAUT With SB1->B1_VIDAUT
		Replace AFA->AFA_GRORGA With SB1->B1_GRORGAO
		cOrgao	:= SB1->B1_GRORGAO
	EndIf
EndIf
If AFA->(FieldPos("AFA_FIX")) > 0 
	Replace AFA->AFA_FIX With "2"
Endif

Replace AFA->AFA_VALENC With IIf(ExistTemplate("CCTAFAENCARG"),ExecTemplate("CCTAFAENCARG"),0)
Replace AFA->AFA_CUSTD  With IIf(ExistTemplate("CCTAFACUSTD"),ExecTemplate("CCTAFACUSTD"),0)
Replace AFA->AFA_PADSAL With (AFA->AFA_CUSTD-AFA->AFA_VALENC) / AF8->AF8_SALBAS
Replace AFA->AFA_QTOT 	With PmsAFAQuant(	AFA->AFA_PROJET,;
											AFA->AFA_REVISA,;
											AFA->AFA_TAREFA,;
											AFA->AFA_PRODUT,;
											AF9->AF9_QUANT,;
											AFA->AFA_QUANT,;
											AF9->AF9_HDURAC)

Do Case 
	Case cOrgao$"AB" .And. AF9->AF9_TIPO == "2"
	
		nNumEqp := AFA->AFA_QTOT/AF9->AF9_HDURAC
		If INT(nNumEqp) > 0
			If MOD(nNumEqp, INT(nNumEqp)) > 0
				nNumEqp := INT(nNumEqp)+1
			EndIf
		Else
			nNumEqp := 1
		EndIf
	
	Case Empty(AFA->AFA_RECURS).And.cOrgao=="F" .And. SB1->B1_CALCTRP $ "23"
	
		nNumEqp := CalcTransp(	AFA_DMTX  ,;
								AFA_TCDM,;
								AFA_CSTUNI,;
								AFA_CAPM3,;
								AFA_VELO,;
								AFA_TPERC,;
								AFA_TPTOT,;
								AFA_MT,;
								AFA_PHM3,;
								AFA_NUMEQ,;
								AFA_MT*AFA_CSTUNI,;
								AFA_QUANT,;
								AFA->AFA_EMPOLA,;
								AF9->AF9_HDURAC,;
								AF9->AF9_QUANT,;
								AF9->AF9_PRODUC)

EndCase

Replace AFA->AFA_NUMEQ With nNumEqp

RestArea(aAreaSB1)
RestArea(aAreaAE8)
Return( .T. )

Template Function PMA310MENU()
Local lVisual := ParamIXB[1]

ChkTemplate("CCT") 

	If ExistTemplate("CCTA040")
		aAdd(aMenu,{"Apontamento de Frentes", {|| ExecTemplate("CCTA040",.F.,.F.,{lVisual}) }, "BPMSRECA", "Apt. Frentes"} )
	EndIf
	
Return( .T. )

Template Function PMS311INIC()
Local lInclui   := ParamIXB[1]
Local lAltera   := ParamIXB[2]
Local lExclui   := ParamIXB[3]
Local lRetorno  := .T.
Local lContinua := .F.

ChkTemplate("CCT") 

	If lInclui .OR. lAltera .OR. lExclui
	
		dbSelectArea("SX3")
		dbSetOrder(1)
		If dbSeek("LL1")
			lContinua := .T.
		EndIf
		
		If lContinua 
			dbSelectArea("LL1")
			dbSetOrder(1)
			If dbSeek(xFilial()+M->AFF_PROJET+M->AFF_REVISA+M->AFF_TAREFA)
				msgAlert("Existem frentes para esta tarefa. Deve ser utilizado o Apontamento por frente.")
				lRetorno := .F.
			EndIf
		EndIf
	EndIf	
Return( lRetorno )

Template Function PMA203FM()
Local lInclui := ParamIXB[1]
//Local lAltera := ParamIXB[2]
//Local lExclui := ParamIXB[3]
Local lOk        := ParamIXB[4]
Local lContinua  := .F.

Local cProjeto := PadR(M->AF9_PROJET ,TamSX3("AF9_PROJET")[1] )
Local cRevisa  := PadR(M->AF9_REVISA ,TamSX3("AF9_REVISA")[1] )
Local cTarefa  := PadR(M->AF9_TAREFA ,TamSX3("AF9_TAREFA")[1] )

ChkTemplate("CCT") 

	If lInclui .AND. !lOk  
	
		dbSelectArea("SX3")
		dbSetOrder(1)
		If dbSeek("LL1")
			lContinua := .T.
		EndIf
		
		If lContinua 
			dbSelectArea("LL1")
			dbSetOrder(1)
			dbSeek(xFilial()+cProjeto+cRevisa+cTarefa)
			While !Eof() .And. LL1->LL1_FILIAL+LL1->LL1_PROJET+LL1_REVISA+LL1->LL1_TAREFA ;
			      ==xFilial("LL1")+cProjeto+cRevisa+cTarefa
			      
				RecLock("LL1",.F.,.T.)
				dbDelete()
				MsUnlock()
				dbSkip()
			
			EndDo
		EndIf
	
	EndIf

Return( .T. )

Template Function PMSDelAF9()
Local cProjeto := PadR(ParamIXB[1] ,TamSX3("AF9_PROJET")[1] )
Local cRevisa  := PadR(ParamIXB[2] ,TamSX3("AF9_REVISA")[1] )
Local cTarefa  := PadR(ParamIXB[3] ,TamSX3("AF9_TAREFA")[1] )
Local aArea    := GetArea()
Local aAreaLL1 := {}
Local aAreaLL2 := {}
Local lContinua  := .F.

	dbSelectArea("SX3")
	dbSetOrder(1)
	If dbSeek("LL1")
		If dbSeek("LL2")
			lContinua := .T.
		EndIf
	EndIf
	
	If lContinua 
		aAreaLL1 := LL1->(GetArea())
		aAreaLL2 := LL2->(GetArea())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a existencia de registros no LL1 e efetua a exclusao   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("LL1")
		dbSetOrder(1)
		MsSeek(xFilial()+cProjeto+cRevisa+cTarefa)
		While !Eof() .And. xFilial("LL1")+cProjeto+cRevisa+cTarefa==;
			LL1->LL1_FILIAL+LL1->LL1_PROJET+LL1->LL1_REVISA+LL1->LL1_TAREFA
			RecLock("LL1",.F.,.T.)
			dbDelete()
			MsUnlock()
			dbSkip()
		EndDo
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a existencia de registros no LL2 e efetua a exclusao   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("LL2")
		dbSetOrder(3)
		MsSeek(xFilial()+cProjeto+cRevisa+cTarefa)
		While !Eof() .And. xFilial("LL2")+cProjeto+cRevisa+cTarefa==;
			LL2->LL2_FILIAL+LL2->LL2_PROJET+LL2->LL2_REVISA+LL2->LL2_TAREFA
			RecLock("LL2",.F.,.T.)
			dbDelete()
			MsUnlock()
			dbSkip()
		EndDo

		RestArea(aAreaLL2)
		RestArea(aAreaLL1)
	EndIf
	
RestArea(aArea)

Return( .T. )


Template Function PMSREVISA()
Local nEvento   := ParamIXB[1]
Local cVerAtu   := ParamIXB[2]
Local cNextVer  := ParamIXB[3]
Local aArea     := GetArea()
Local aAreaSX3  := SX3->(GetArea())
Local aAreaLL1  := {} 
Local aAreaLL2  := {} 
Local lContinua := .F.
Local nX        := 0
Local aAuxCpy   := {}

	dbSelectArea("SX3")
	dbSetOrder(1)
	If dbSeek("LL1")
		If dbSeek("LL2")
			lContinua := .T.
		EndIf
	EndIf
	
	If lContinua 
		aAreaLL1 := LL1->(GetArea())
		aAreaLL2 := LL2->(GetArea())
		Do Case
			Case nEvento == 1 .Or. nEvento == 2
				ProcRegua(4)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica a deleta os registros no LL1 da proxima versao         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("LL1")
				dbSetOrder(1)
				MsSeek(xFilial()+AF8->AF8_PROJET+cNextVer)
				While !Eof() .And. xFilial("LL1")+AF8->AF8_PROJET+cNextVer==;
					LL1->LL1_FILIAL+LL1->LL1_PROJET+LL1->LL1_REVISA
					RecLock("LL1",.F.,.T.)
					dbDelete()
					MsUnlock()
					dbSkip()
				EndDo
				IncProc()
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica a deleta os registros no LL2 da proxima versao         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("LL2")
				dbSetOrder(3)
				MsSeek(xFilial()+AF8->AF8_PROJET+cNextVer)
				While !Eof() .And. xFilial("LL2")+AF8->AF8_PROJET+cNextVer==;
					LL2->LL2_FILIAL+LL2->LL2_PROJET+LL2->LL2_REVISA
					RecLock("LL2",.F.,.T.)
					dbDelete()
					MsUnlock()
					dbSkip()
				EndDo
				IncProc()
	
				aAuxCpy := {}
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cria os registros no LL1 da nova versao                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("LL1")
				dbSetOrder(1)
				MsSeek(xFilial()+AF8->AF8_PROJET+cVerAtu)
				While !Eof() .And. xFilial("LL1")+AF8->AF8_PROJET+cVerAtu==;
					LL1->LL1_FILIAL+LL1->LL1_PROJET+LL1->LL1_REVISA
					aAdd(aAuxCpy,LL1->(RecNo()))
					dbSkip()
				EndDo
				For nx := 1 to Len(aAuxCpy)
					PmsCopyReg("LL1",aAuxCpy[nx],{{"LL1_REVISA",cNextVer}})
				Next nX
				IncProc()
			
				aAuxCpy := {}
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cria os registros no LL2 da nova versao                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("LL2")
				dbSetOrder(3)
				MsSeek(xFilial()+AF8->AF8_PROJET+cVerAtu)
				While !Eof() .And. xFilial("LL2")+AF8->AF8_PROJET+cVerAtu==;
					LL2->LL2_FILIAL+LL2->LL2_PROJET+LL2->LL2_REVISA
						aAdd(aAuxCpy,LL2->(RecNo()))
						dbSkip()
				EndDo
				For nx := 1 to Len(aAuxCpy)
					PmsCopyReg("LL2",aAuxCpy[nx],{{"LL2_REVISA",cNextVer}})
				Next nX
				IncProc()
				
			Case nEvento == 3 
			
				ProcRegua(2)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica a deleta os registros no LL1 da versao                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("LL1")
				dbSetOrder(1)
				MsSeek(xFilial()+AF8->AF8_PROJET+cVerAtu)
				While !Eof() .And. xFilial("LL1")+AF8->AF8_PROJET+cVerAtu==;
					LL1->LL1_FILIAL+LL1->LL1_PROJET+LL1->LL1_REVISA
					RecLock("LL1",.F.,.T.)
					dbDelete()
					MsUnlock()
					dbSkip()
				EndDo
				IncProc()
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica a deleta os registros no LL2 da proxima versao         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("LL2")
				dbSetOrder(3)
				MsSeek(xFilial()+AF8->AF8_PROJET+cVerAtu)
				While !Eof() .And. xFilial("LL2")+AF8->AF8_PROJET+cVerAtu==;
					LL2->LL2_FILIAL+LL2->LL2_PROJET+LL2->LL2_REVISA
					RecLock("LL2",.F.,.T.)
					dbDelete()
					MsUnlock()
					dbSkip()
				EndDo
				IncProc()
		EndCase
		RestArea(aAreaLL2)
		RestArea(aAreaLL1)
	EndIf		
	
RestArea(aAreaSX3)
RestArea(aArea)

Return( .T. )

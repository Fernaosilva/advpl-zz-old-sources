#include "rwmake.ch"
#include "apvt100.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CRC110   ³ Autor ³ Henrique Gomes Oikawa ³ Data ³ 14/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida se os enderecos informados pelo usuario (RF/Protheus)³±±
±±³			 ³sao exclusivos por produto. Caso sejam somente permite o en-³±±
±±³Sintaxe   ³derecamento se o endereco nao possuir um produto enderecado.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaACD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³18042006³Foi criada mais uma opcao no campo BE_ENDEXCL (2)³±±
±±³			   ³		³e qdo o endereco estiver com 2 nesse campo nao   ³±±
±±³			   ³		³ira permitir que seja enderecado, apenas permite ³±±
±±³			   ³		³saida do endereco.					 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³31/10/13³ PROJETO A027/13 - ARUMA TERESINA - FASE II      ³±±
±±³            ³		³CHAMADO: 284710 - Tratamentos para nova filial   ³±±
±±³            ³        ³ARUMA Teresina.Valida se ja foi digitada etiqueta³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Alex Borges ³02/02/15³313976 Não permite endereçar um pallet fracionado³±±                       
±±³            ³        ³em uma rua normal, precisa ser em rua especifico ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Alex Borges ³10/06/15³324218. Projeto A003/15. Pallet fracionados.     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Alex Borges ³30/06/15³325477. Correção do endereçamento de sucata.     ³±±                     
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alex Borges³11/08/15³328540³Projeto A016/15. Permitir enderecamento de³±±
±±³            ³        ³      ³de pallet fracionado no almox. 01         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alex Borges³16/10/15³332825³Validar se o material de embalagem está   ³±±
±±³            ³        ³      ³preenchido no cadastro de produto SB1     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges³04/11/15³332825 ³Validar material de embalagem somente para³±±
±±³            ³        ³      ³lata.                                     ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function CRC110()
Local lRet		 := .T.
Local lRF        := Upper(AllTrim(FunName())) == "T_ACDV060"
Local nX
Local lMultPrds  := .F.
Local cProdEnd   := Space(TamSx3("CB0_CODPRO")[1])
Local cArm
Local cEnd
Local cProd
Local aAreaSBE   := GetArea("SBE")
Local aAreaSBF   := GetArea("SBF")

SBE->(DbSetOrder(1))
SBF->(DbSetOrder(1))
If lRF
	SBE->(DbSeek(xFilial("SBE")+CB0->(CB0_LOCAL+CB0_LOCALI)))
		
	//Alex Borges 02/02/2015 - Chamado 313976 
	// Verifica se o endereço permite pallets fracionados
	nQtdProd := 0
	nQtdPall := 0
	lContFrac := GETMV("CE_CONTFRA")// Parametro que diz se a filial controla endereço com pallets fracionados
	cEndFrac  := GETMV("CE_ENDFRAC")// Lista dos enderecos de pallets fracionados
	

	// Alex Borges - 10/06/2015 - Chamado 324218
	//lLibFrac := GetNewPar("CE_LIBFRAC",".F.")// Parametro que permite retornar pallet fracionado no almoxarifado 01. 
	
	//Alex Borges - 10/08/15 - Chamado 328540
	If (Alltrim(GetAdvFVal("SB1","B1_A_LFRAC",XFILIAL("SB1")+aDist[1][2],1,"")) = 'S')
		lLibFrac := .T.	
	Else
		lLibFrac := .F.	
	End
	
	If !lLibFrac
		// Identifica os pallets
		For i:= 1 To Len(aDist[1][5])
			// Busca a quantidade de latas do produto e do pallet
			nQtdProd := Posicione("SB5",1,xFilial("SB5")+aDist[1][2],"B5_QPA")
			nQtdPall := aDist[1][5][i][2]
			
			//Alex Borges - 30/06/15 - Chamado 325477
			cTipo:= Alltrim(Posicione("SB1",1,XFILIAL("SB1")+aDist[1][2],"B1_TIPO"))
			
			If cTipo = "PA" //Alex Borges - 30/06/15 - Chamado 325477
				If nQtdProd <> nQtdPall
					VTALERT("Nao é possivel movimentar pallet fracionado!" )
					lZeraArray := .T.
		   		   	lRet := .F.
					Return lRet		
				EndIf
			EndIf
			
		Next i
	
    EndIf

	//Alterado por Felipe - 18/04/2006
	If SBE->BE_ENDEXCL = "2"   //So pode ter saida desse endereco
		CBAlert("O endereco "+AllTrim(CB0->CB0_LOCALI)+" esta bloqueado para distribuicao. Utilize os novos enderecos!","Aviso",.T.,4000,2)
		RestArea(aAreaSBF)
		RestArea(aAreaSBE)
		lRet := .F.
		Return lRet
	Endif
	
	If SBE->BE_ENDEXCL != "1"  //NAO eh exclusivo por produto
		RestArea(aAreaSBF)
		RestArea(aAreaSBE)
		Return lRet
	Endif

	//Alex Borges - 16/10/15 - Chamado 332825
    _cFilLata := GetMv("CE_FILLATA")
	If SM0->M0_CODIGO+SM0->M0_CODFIL $ _cFilLata  //Alex Borges - 04/11/15 - Chamado 332825
	    _cMatEmb:= GetAdvFVal("SB1","B1_A_TPEMB",XFILIAL("SB1")+aDist[1][2],1,"")
	    dbSelectArea("PBZ")
		If !Dbseek(xfilial("PBZ")+_cMatEmb)
			VtBeep(3)
			VtAlert("Cod. Mat. embalagem invalido no cadastro de produto.","Aviso",.t.,6000)
			VtKeyboard(Chr(20))
			Return .F.
		EndIf
	EndIf
	
	//Felipe - 31/10/13 - Valida se ja foi digitado o codigo da etiqueta antes de informar o endereco
	If Len(aHisEti) > 0

		cFirstProd := aHisEti[1,2]
		For nX:=1 to Len(aHisEti)
			If cFirstProd != aHisEti[nX,2]
				lMultPrds := .T.
			Endif
		Next
		If lMultPrds
			CBAlert("O endereco "+AllTrim(CB0->CB0_LOCALI)+" e exclusivo para um unico produto!","Aviso",.T.,4000,2)
			lRet := .F.
		Else
			If SBF->(dbSeek(xFilial("SBF") + CB0->(CB0_LOCAL + CB0_LOCALI)) )
				While SBF->(!Eof()) .AND. xFilial("SBF") == SBF->BF_FILIAL .AND. CB0->(CB0_LOCAL + CB0_LOCALI) == SBF->BF_LOCAL + SBF->BF_LOCALIZ
					If SBF->BF_QUANT > 0
						cProdEnd := SBF->BF_PRODUTO
						If ( !Empty(cProdEnd) .AND. cProdEnd != cFirstProd )
							CBAlert("O endereco " + AllTrim(CB0->CB0_LOCALI) + " esta alocado exclusivamente para o produto " + AllTrim(cProdEnd) + "!","Aviso",.T.,4000,2)
							lRet := .F.
							Exit
						Endif
					Else
						SBF->(Reclock("SBF",.F.))
						SBF->(dbDelete())
						SBF->(MsUnlock())
					EndIf
					SBF->(dbSkip())
				End
			EndIf
		Endif
    
    Else
		CBAlert("Informe primeiro o código da etiqueta!","Aviso",.T.,4000,2)
		lRet := .F.
    EndIf
	
Else
	cArm  := M->DA_LOCAL
	cProd := M->DA_PRODUTO
    cEnd  := M->DB_LOCALIZ
	If !SBE->(DbSeek(xFilial("SBE")+cArm+cEnd)) 
		RestArea(aAreaSBF)
		RestArea(aAreaSBE)
		lRet := .F.
		Return lRet
	Endif

	If SBE->BE_ENDEXCL = "2"   //So pode ter saida desse endereco
		CBAlert("O endereco "+AllTrim(cEnd)+" esta bloqueado para distribuicao. Utilize os novos enderecos!","Aviso",.T.,4000,2)
		RestArea(aAreaSBF)
		RestArea(aAreaSBE)
		lRet := .F.
		Return lRet
	Endif
	
	If SBE->BE_ENDEXCL != "1"  //NAO eh exclusivo por produto
		RestArea(aAreaSBF)
		RestArea(aAreaSBE)
		Return lRet
	Endif
	
	If SBF->(dbSeek(xFilial("SBF") + cArm + cEnd ) )
		While SBF->(!Eof()) .AND. xFilial("SBF") == SBF->BF_FILIAL .AND. cArm == SBF->BF_LOCAL .AND. cEnd == SBF->BF_LOCALIZ
			If SBF->BF_QUANT > 0
				cProdEnd := SBF->BF_PRODUTO
			   	If ( !Empty(cProdEnd) .AND. cProdEnd != cProd )
					CBAlert("O endereco "+AllTrim(cEnd)+" esta alocado exclusivamente para o produto "+AllTrim(cProdEnd)+"!","Aviso",.T.,4000,2)
					lRet := .F.
					Exit
				Endif
			Else
				SBF->(Reclock("SBF",.F.))
				SBF->(dbDelete())
				SBF->(MsUnlock())
			EndIf
			SBF->(dbSkip())
		End
	EndIf

Endif



RestArea(aAreaSBF)
RestArea(aAreaSBE)

Return lRet
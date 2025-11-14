#INCLUDE "Protheus.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MA035INC ³ Autor ³ Felipe Geraldo        ³ Data ³ 23/07/2014  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ PE que replica inclusao de um grupo de produto de PA para	 ³±±
±±³			 ³ as demais plantas										     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A018/13 Tabela Precos Compartilhada - Chamado 296733  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista         ³  Data   ³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³William Rodrigues ³ 05/12/17³ 370032 -  Incluido regra para gravar o      ³±±
±±³                  ³         ³ campo M3 Camada, e Contas Contabeis quando  ³±±
±±³                  ³         ³ for replicado para outras filiais           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MA035INC()

//Variaveis locais
Local _aAreaAnt := GetArea()
Local _aEmpFil  := {}
Local _aNewGrp  := {}
Local _cAlsSBM  := GetNextAlias()
Local _cModo    := ""

//Apenas para produto acabado
If Alltrim(SBM->BM_TIPGRU) <> "PA"
	RestArea(_aAreaAnt)
	Return
EndIf

//Adiciona os campos do registro atual no array
aAdd(_aNewGrp,SBM->BM_GRUPO)
aAdd(_aNewGrp,SBM->BM_DESC)
aAdd(_aNewGrp,SBM->BM_TIPGRU)
aAdd(_aNewGrp,SBM->BM_STATUS)
aAdd(_aNewGrp,SBM->BM_GRUREL)
aAdd(_aNewGrp,SBM->BM_MARKUP)
aAdd(_aNewGrp,SBM->BM_PICPAD)
aAdd(_aNewGrp,SBM->BM_PRECO)
aAdd(_aNewGrp,SBM->BM_PROORI)
aAdd(_aNewGrp,SBM->BM_CODMAR)
aAdd(_aNewGrp,SBM->BM_LENREL)
aAdd(_aNewGrp,SBM->BM_TIPMOV)
aAdd(_aNewGrp,SBM->BM_CDESPES)
aAdd(_aNewGrp,SBM->BM_CCPV)
aAdd(_aNewGrp,SBM->BM_CTAEST)
aAdd(_aNewGrp,SBM->BM_LIMITE)
aAdd(_aNewGrp,SBM->BM_PTOCTSC)
aAdd(_aNewGrp,SBM->BM_VALTOR)
aAdd(_aNewGrp,SBM->BM_A_TIPO)
aAdd(_aNewGrp,SBM->BM_A_PCPTA)
aAdd(_aNewGrp,SBM->BM_A_TAM)
aAdd(_aNewGrp,SBM->BM_A_SUBG)
aAdd(_aNewGrp,SBM->BM_A_ORIG)
aAdd(_aNewGrp,SBM->BM_A_STIPO)
aAdd(_aNewGrp,SBM->BM_A_LANC)
aAdd(_aNewGrp,SBM->BM_A_REIP)
aAdd(_aNewGrp,SBM->BM_A_RECOP)
aAdd(_aNewGrp,SBM->BM_A_QTDCA)
aAdd(_aNewGrp,SBM->BM_CLASGRU)
aAdd(_aNewGrp,SBM->BM_FORMUL)
aAdd(_aNewGrp,SBM->BM_A_GAPR)
aAdd(_aNewGrp,SBM->BM_A_MODAL)
aAdd(_aNewGrp,SBM->BM_A_QTCAR)
aAdd(_aNewGrp,SBM->BM_MSBLQL)
aAdd(_aNewGrp,SBM->BM_A_M3CAM)	// #370032.n
aAdd(_aNewGrp,SBM->BM_CTA_ICM)	// #370032.n
aAdd(_aNewGrp,SBM->BM_CTA_IPI)	// #370032.n
aAdd(_aNewGrp,SBM->BM_CTA_PIS)	// #370032.n
aAdd(_aNewGrp,SBM->BM_CTA_COF)	// #370032.n
aAdd(_aNewGrp,SBM->BM_CTA_TER)	// #370032.n
aAdd(_aNewGrp,SBM->BM_CTA_VD)	// #370032.n

//Array de empresas
dbSelectArea("PCB")
dbSetOrder(1)
PCB->(dbGoTop())
While PCB->(!Eof())
	If PCB->PCB_EMP + PCB->PCB_FIL <> "0101"
		aAdd(_aEmpFil,{PCB->PCB_EMP,PCB->PCB_FIL})
	EndIf
	PCB->(dbSkip())
End

//Abre a SBM030
If !EmpOpenFile(_cAlsSBM,"SBM",1,.T.,"03",@_cModo)
	MsgInfo( "Grupo cadastrado não foi copiado para as demais filiais. Favor ajustar manualmente!!!" , "Ajustar" )
	Return
EndIf

BeginTran() //Abre a transacao

For _ni:=1 To(Len(_aEmpFil))

	If _aEmpFil[_ni,1] == "01"
	
		dbSelectArea("SBM")
		dbSetOrder(1)
		If dbSeek( _aEmpFil[_ni,2] + _aNewGrp[1] )
			MsgInfo( "Grupo ja existe na empresa/filial CEMA/" + _aEmpFil[_ni,2] + ". Verifique as possiveis inconsistências no cadastro entre as filiais!!" , "Já Existe" )
		Else
			Reclock("SBM",.T.)
			SBM->BM_FILIAL  := _aEmpFil[_ni,2]
			SBM->BM_GRUPO   := _aNewGrp[1]
			SBM->BM_DESC    := _aNewGrp[2]
			SBM->BM_TIPGRU  := _aNewGrp[3]
			SBM->BM_STATUS  := _aNewGrp[4]
			SBM->BM_GRUREL  := _aNewGrp[5]
			SBM->BM_MARKUP  := _aNewGrp[6]
			SBM->BM_PICPAD  := _aNewGrp[7]
			SBM->BM_PRECO   := _aNewGrp[8]
			SBM->BM_PROORI  := _aNewGrp[9]
			SBM->BM_CODMAR  := _aNewGrp[10]
			SBM->BM_LENREL  := _aNewGrp[11]
			SBM->BM_TIPMOV  := _aNewGrp[12]
			SBM->BM_CDESPES := _aNewGrp[13]
			SBM->BM_CCPV    := _aNewGrp[14]
			SBM->BM_CTAEST  := _aNewGrp[15]
			SBM->BM_LIMITE  := _aNewGrp[16]
			SBM->BM_PTOCTSC := _aNewGrp[17]
			SBM->BM_VALTOR  := _aNewGrp[18]
			SBM->BM_A_TIPO  := _aNewGrp[19]
			SBM->BM_A_PCPTA := _aNewGrp[20]
			SBM->BM_A_TAM   := _aNewGrp[21]
			SBM->BM_A_SUBG  := _aNewGrp[22]
			SBM->BM_A_ORIG  := _aNewGrp[23]
			SBM->BM_A_STIPO := _aNewGrp[24]
			SBM->BM_A_LANC  := _aNewGrp[25]
			SBM->BM_A_REIP  := _aNewGrp[26]
			SBM->BM_A_RECOP := _aNewGrp[27]
			SBM->BM_A_QTDCA := _aNewGrp[28]
			SBM->BM_CLASGRU := _aNewGrp[29]
			SBM->BM_FORMUL  := _aNewGrp[30]
			SBM->BM_A_GAPR  := _aNewGrp[31]
			SBM->BM_A_MODAL := _aNewGrp[32]
			SBM->BM_A_QTCAR := _aNewGrp[33]
			SBM->BM_MSBLQL  := _aNewGrp[34]
			SBM->BM_A_M3CAM := _aNewGrp[35]	// #370032.n
			SBM->BM_CTA_ICM	:= _aNewGrp[36]	// #370032.n
			SBM->BM_CTA_IPI := _aNewGrp[37]	// #370032.n
			SBM->BM_CTA_PIS := _aNewGrp[38]	// #370032.n
			SBM->BM_CTA_COF := _aNewGrp[39]	// #370032.n
			SBM->BM_CTA_TER := _aNewGrp[40]	// #370032.n
			SBM->BM_CTA_VD 	:= _aNewGrp[41]	// #370032.n
			SBM->(MsUnlock())
		EndIf    
	
	ElseIf _aEmpFil[_ni,1] == "03"

		dbSelectArea(_cAlsSBM)
		dbSetOrder(1)
		If dbSeek( _aEmpFil[_ni,2] + _aNewGrp[1] )
			MsgInfo( "Grupo ja existe na empresa/filial ARUMÃ/" + _aEmpFil[_ni,2] + ". Verifique as possiveis inconsistências no cadastro entre as filiais!!" , "Já Existe" )
		Else		
			Reclock((_cAlsSBM),.T.)
			(_cAlsSBM)->(BM_FILIAL)  := _aEmpFil[_ni,2]
			(_cAlsSBM)->(BM_GRUPO)   := _aNewGrp[1]
			(_cAlsSBM)->(BM_DESC)    := _aNewGrp[2]
			(_cAlsSBM)->(BM_TIPGRU)  := _aNewGrp[3]
			(_cAlsSBM)->(BM_STATUS)  := _aNewGrp[4]
			(_cAlsSBM)->(BM_GRUREL)  := _aNewGrp[5]
			(_cAlsSBM)->(BM_MARKUP)  := _aNewGrp[6]
			(_cAlsSBM)->(BM_PICPAD)  := _aNewGrp[7]
			(_cAlsSBM)->(BM_PRECO)   := _aNewGrp[8]
			(_cAlsSBM)->(BM_PROORI)  := _aNewGrp[9]
			(_cAlsSBM)->(BM_CODMAR)  := _aNewGrp[10]
			(_cAlsSBM)->(BM_LENREL)  := _aNewGrp[11]
			(_cAlsSBM)->(BM_TIPMOV)  := _aNewGrp[12]
			(_cAlsSBM)->(BM_CDESPES) := _aNewGrp[13]
			(_cAlsSBM)->(BM_CCPV)    := _aNewGrp[14]
			(_cAlsSBM)->(BM_CTAEST)  := _aNewGrp[15]
			(_cAlsSBM)->(BM_LIMITE)  := _aNewGrp[16]
			(_cAlsSBM)->(BM_PTOCTSC) := _aNewGrp[17]
			(_cAlsSBM)->(BM_VALTOR)  := _aNewGrp[18]
			(_cAlsSBM)->(BM_A_TIPO)  := _aNewGrp[19]
			(_cAlsSBM)->(BM_A_PCPTA) := _aNewGrp[20]
			(_cAlsSBM)->(BM_A_TAM)   := _aNewGrp[21]
			(_cAlsSBM)->(BM_A_SUBG)  := _aNewGrp[22]
			(_cAlsSBM)->(BM_A_ORIG)  := _aNewGrp[23]
			(_cAlsSBM)->(BM_A_STIPO) := _aNewGrp[24]
			(_cAlsSBM)->(BM_A_LANC)  := _aNewGrp[25]
			(_cAlsSBM)->(BM_A_REIP)  := _aNewGrp[26]
			(_cAlsSBM)->(BM_A_RECOP) := _aNewGrp[27]
			(_cAlsSBM)->(BM_A_QTDCA) := _aNewGrp[28]
			(_cAlsSBM)->(BM_CLASGRU) := _aNewGrp[29]
			(_cAlsSBM)->(BM_FORMUL)  := _aNewGrp[30]
			(_cAlsSBM)->(BM_A_GAPR)  := _aNewGrp[31]
			(_cAlsSBM)->(BM_A_MODAL) := _aNewGrp[32]
			(_cAlsSBM)->(BM_A_QTCAR) := _aNewGrp[33]
			(_cAlsSBM)->(BM_MSBLQL)  := _aNewGrp[34]
			(_cAlsSBM)->(BM_A_M3CAM) := _aNewGrp[35] // #370032.n		
			(_cAlsSBM)->(BM_CTA_ICM) := _aNewGrp[36] // #370032.n
			(_cAlsSBM)->(BM_CTA_IPI) := _aNewGrp[37] // #370032.n
			(_cAlsSBM)->(BM_CTA_PIS) := _aNewGrp[38] // #370032.n
			(_cAlsSBM)->(BM_CTA_COF) := _aNewGrp[39] // #370032.n
			(_cAlsSBM)->(BM_CTA_TER) := _aNewGrp[40] // #370032.n
			(_cAlsSBM)->(BM_CTA_VD)  := _aNewGrp[41] // #370032.n	
			(_cAlsSBM)->(MsUnlock())
		EndIf
	
	EndIf

Next

EndTran() //Finaliza a transacao e grava os registros
MsUnlockAll() //Libera todos os registros lockados		

RestArea(_aAreaAnt)

Return
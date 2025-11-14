#INCLUDE "Protheus.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MA035DEL ³ Autor ³ Felipe Geraldo        ³ Data ³ 23/07/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ PE que replica a exclusao do grupo de produto de PA para     ³±±
±±³			 ³ as demais plantas										    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A018/13 Tabela Precos Compartilhada - Chamado 296733 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Leonardo ³23/05/18³333700 ³ Esse PE é utilzado na alteração também. al- ³±±
±±³          ³        ³       ³ terado para não deletar quando estiver alte-³±±
±±³          ³        ³       ³ rando.										³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MA035DEL()

//Variaveis locais
Local _aAreaAnt := GetArea()
Local _aEmpFil  := {}
Local _cCodGrp  := SBM->BM_GRUPO
Local _cAlsSBM  := GetNextAlias()
Local _cModo    := ""

If DELETE()  //Leonardo 23/05/18 333700

//Apenas para produto acabado
If Alltrim(SBM->BM_TIPGRU) <> "PA"
	RestArea(_aAreaAnt)
	Return
EndIf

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
	MsgInfo( "A exclusão efetuada não foi migrada para o cadastro das demais filiais. Favor ajustar manualmente!!!" , "Ajustar" )
	Return
EndIf

BeginTran() //Abre a transacao

For _ni:=1 To(Len(_aEmpFil))

	If _aEmpFil[_ni,1] == "01"
	
		dbSelectArea("SBM")
		dbSetOrder(1)
		If !dbSeek( _aEmpFil[_ni,2] + _cCodGrp )
			MsgInfo( "Grupo de produtos não localizado na empresa/filial CEMA/" + _aEmpFil[_ni,2] + ". Verifique as possiveis inconsistências no cadastro entre as filiais!!" , "Já Existe" )
		Else
			Reclock("SBM",.F.)
			SBM->(dbDelete())
			SBM->(MsUnlock())
		EndIf    
	
	ElseIf _aEmpFil[_ni,1] == "03"

		dbSelectArea(_cAlsSBM)
		dbSetOrder(1)
		If !dbSeek( _aEmpFil[_ni,2] + _cCodGrp )		
			MsgInfo( "Grupo de produtos não localizado na empresa/filial ARUMÃ/" + _aEmpFil[_ni,2] + ". Verifique as possiveis inconsistências no cadastro entre as filiais!!" , "Já Existe" )			
		Else
			Reclock((_cAlsSBM),.F.)
			(_cAlsSBM)->(dbDelete())
			(_cAlsSBM)->(MsUnlock())
		EndIf
	
	EndIf

Next

EndTran() //Finaliza a transacao e grava os registros
MsUnlockAll() //Libera todos os registros lockados		

RestArea(_aAreaAnt)

END IF

Return
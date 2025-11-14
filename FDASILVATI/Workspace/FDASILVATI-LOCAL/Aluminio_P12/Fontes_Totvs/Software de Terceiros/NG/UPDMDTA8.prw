#INCLUDE "Protheus.ch"

#define UPDVERSAO 1//Versao do update

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTA8
UPDATE que tem a finalidade de resolve problema de base referente
ao campo TNY_INDDEV, na migração da base da V10 para a V11.

@author Guilherme Freudenburg
@since 27/08/2014
  
@return 
/*/
//---------------------------------------------------------------------
User Function UPDMDTA8()

Local cModulo := "MDT" 
Local bPrepar := {|| UPDINDDEV() }
Local nVersao := UPDVERSAO
NGCriaUpd(cModulo,bPrepar,nVersao)

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDINDDEV
Função responsavel para efetuar o preenchimento do campo TNF_INDDEV, 
quando este campo estiver vazio. 

@author Guilherme Freudenburg
@since 27/08/2014
  
@return 
/*/
//---------------------------------------------------------------------
Static Function UPDINDDEV() 
      
Local cEstoque:= AllTrim(GetMv("MV_NGMDTES"))//Informa se há integração com o Estoque
Local lMdtGerSA  := If( SuperGetMv("MV_NG2SA",.F.,"N") == "S", .t. , .f. )//Verifica se há solicitação ao armazem
Local aAreaTNF // Salva a area
      
	dbSelectArea("TNF")      
	dbGoTop()  
	While TNF->(!EOF())
		If Empty(TNF->TNF_INDDEV)  //Verifica se o campo esta vazio
			If !Empty(TNF->TNF_DTDEVO) //Verificase campo de Devolução esta vazio
				Reclock('TNF',.F.)
			 	TNF->TNF_INDDEV:= "1"  //Epi Devolvido
			 	TNF->(MsUnLock())      
			Else  
				If cEstoque == "S" .And. lMdtGerSA .And. Empty(TNF->TNF_NUMSEQ)//Há integração com o estoque
					aAreaTNF:= TNF->(GetArea())//Salva a area do registro posicionada
					dbSelectArea("SCP")   
					dbSetOrder(1)
					If dbSeek(xFilial("SCP")+TNF->TNF_NUMSA+TNF->TNF_ITEMSA+DTOS(TNF->TNF_DTRECI)) .And. SCP->CP_PREREQU == "S"// Verifica se existe pré-requisição
						RestArea(aAreaTNF)
						Reclock('TNF',.F.)
						TNF->TNF_INDDEV:= "4" // Solicitação ao Armazem com Pré-Requisição
						TNF->(MsUnLock())
					Else
						Reclock('TNF',.F.)  
						TNF->TNF_INDDEV:= "3"//Solicitação ao Armazem     
						TNF->(MsUnLock())  
					Endif  
				Else // Caso nao tenha integração com Estoque
				 	Reclock('TNF',.F.)
			 		TNF->TNF_INDDEV:= "2" //Epi Entregue
			 		TNF->(MsUnLock())
				Endif   
			EndIf
		EndIf   
		TNF->(dbSkip())    
	End   
Return    

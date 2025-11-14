#Include "Protheus.ch"
#Include "SDIC.ch"
#INCLUDE "PARMTYPE.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} FTUPDFilias
Este fonte tem por finalidade  a migração das tabelas no formato Filial (2)
para filial(4). Por conta da implementação do gestao de Grupo de Filiais

@author Rodrigo Antonio
@since 22/07/2010
@version P11 R11.5
/*/
//-------------------------------------------------------------------


//-------------------------------------------------------------------
/*/{Protheus.doc} FTUPDFilias
Função de entrada para efetuar a migração dos dados

@param aTables   Array com a lista de todas as tabelas do sistema.
@result oStruct Estrutura da classe 
								
@author Rodrigo Antonio
@since 22/06/2010
@version P10 R1.4
/*/
//-------------------------------------------------------------------
User Function TstIMP()
Local aTable

aTable := FAllTables()             
SetSmallEnv()
FWFilManut()                  
FTUPDFilias(aTable)
return

Function FTUPDFilias(aTables)
Local nX
Local cRet := ""            
Local cTable   
Local aStruct                        
Local nPosFil
Local cCpsFiliais := "A6_FILORIG|E1_FILORIG|E2_FILORIG|E3_FILORIG|E5_FILORIG|C7_FILENT|C7_FILCOB|EA_FILORIG|EN_FILORIG|ER_FILORIG|AZ_FILORIG"
Local nPosOther
                
ProcRegua(Len(aTables))
//--------------------------------
//Ajusta as tabelas de Dados
//--------------------------------
For nX := 1 to Len (aTables)   
	IncProc()
	If IsTableFileCreate(aTables[nX])
		cTable := aTables[nX]
//		Chkfile(cTable)
		DbSelectArea(cTable)
		DbSetOrder(0)
		aStruct := (cTable)->(DbStruct())
		nPosFil := aScan (aStruct, {|x|"FILIAL" $ x[1] })
		If nPosFil > 0             			
			(cTable)->(DbGotop())  
			nPosOther := aScan (aStruct,{|x|Alltrim(x[1]) $ cCpsFiliais}) 
			While (cTable)->(!Eof())
				xValue := Alltrim( (cTable)->(FieldGet(nPosFil)) )
				If Empty(xValue)
					xValue := space(2)
				Endif
				(cTable)->(RecLock(cTable,.F.))
				(cTable)->(FieldPut(nPosFil,"01" + xValue  ))				
				If nPosOther >0
					xValue := Alltrim( (cTable)->(FieldGet(nPosOther)) )
					If Empty(xValue)
						xValue := space(2)
					Endif
					(cTable)->(FieldPut(nPosOther,"01" + xValue  ))								
				Endif
				(cTable)->(MsUnlock())
				(cTable)->(DBSkip())

			End
		Endif		
		DbCloseArea()
	Endif

Next nX                          


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} IsTableFileCreate
Verifica se a tabela existe/pode ser aberta

@param cAlias   Alias da tabela
@result lReturn se .T. tabela esta criada
								
@author Rodrigo Antonio
@since 22/06/2010
@version P10 R1.4
/*/
//-------------------------------------------------------------------
Static Function IsTableFileCreate(cAlias)
Local cArquivo
Local cDriver := __cRDD
cArquivo := SDPath(cAlias) + cAlias
cArquivo := RetArq(cDriver,cArquivo,.t.)

return MSFile(cArquivo,,cDriver)


//-------------------------------------------------------------------
/*/{Protheus.doc} FWModeAccess
Retorna o modo de compartilhamento da tabela.

@param   cAlias Indica o alias em que o modo de compartilhamento deve ser avaliado
@return  cRet  Retorna "E" para Exclusivo e "C" para compartilhado.
@author  Rodrigo Antonio
@since   26/07/2010
@version 10.1.1.4
/*/
//-------------------------------------------------------------------
Function FWModeAccess(cAlias)
PARAMTYPE 0 VAR cAlias      AS CHARACTER OPTIONAL DEFAULT Alias()
Return Iif(Empty(SubStr(xFilial(cAlias),3)),"C","E")

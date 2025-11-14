#Include 'Protheus.ch'
/*/
*------------------------------------------------------------------------------*
* Função: JA096VldUsr() Autor: Julio de Paula Paz     Data 02/12/2013          *
*------------------------------------------------------------------------------*
* Descrição: Validar a inclusão de casos que possuem desconto linear diferente *
*            do desconto do contrato. Apenas uma mensagem deve ser exibida     *
*            para o usuário e o desconto do contrato deve ser copiado para o   *
*            do desconto linear do caso.                                       *
*                                                                              *              
*------------------------------------------------------------------------------*
* Sintaxe:  JA070VldUsr(cCampo)                                      *
*------------------------------------------------------------------------------*
* Uso:  SIGAPFS - Especifico PNA - JURA096                                     *
*------------------------------------------------------------------------------*
/*/

Static aDadosCasos := {}

User Function JA096VldUsr(cCampo)
Local lRet := .T.
Local aOrd := SaveOrd({"NVE","NUT","NT0"})
Local cCliente  
Local cLojaCli   
Local cNumCaso  
Local cContrato 
Local lIsInclusao
Local lIsAlteracao 
Local nLinhaGrid
Local nI
Local nValDesc
Local oModel := FwModelActive()

Begin Sequence
   Do Case
      Case cCampo == "NVE_DESPAD"
            // Este trecho é executado a partir da validação de usuário do campo "NVE_DESPAD".       
            nValDesc     := oModel:GetModel( "NT0MASTER" ):GetValue('NT0_DESPAD')
            cCliente     := oModel:GetModel( "NUTDETAIL" ):GetValue('NUT_CCLIEN')
            cLojaCli     := oModel:GetModel( "NUTDETAIL" ):GetValue('NUT_CLOJA') 
            cNumCaso     := oModel:GetModel( "NUTDETAIL" ):GetValue('NUT_CCASO')
            cContrato    := oModel:GetModel( "NUTDETAIL" ):GetValue('NUT_CCONTR')
            lIsInclusao  := oModel:GetModel( "NUTDETAIL" ):IsInserted()            
            lIsAlteracao := oModel:GetModel( "NUTDETAIL" ):IsUpdated()
            If Empty(cCliente) .Or. Empty(cLojaCli) .Or. Empty(cNumCaso)
               JurMsgErro("O preechimento dos campos Cliente, Loja do Cliente e Numero do Caso são obrigatórios.")
               lRet := .F.
               Break
            ElseIf lIsInclusao .Or. lIsAlteracao //  É uma inclusão ou alteração de caso. 
               //CHAVE 5 => NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS+NVE_ENCHON
               NVE->(DbSetOrder(5))
               If NVE->(DbSeek(xFilial("NVE")+cCliente+cLojaCli+cNumCaso))
                  If NVE->NVE_DESPAD <> nValDesc
                     MsgInfo("O valor de percentual de desconto do caso ["+Transform(NVE->NVE_DESPAD,"@E 9,999.99999999")+"],"+;
                              " não pode ser diferente do percentual de desconto do contrato."+;
                              " O valor de desconto do contrato será copiado automaticamente para o caso. ","Atenção")
                     nLinhaGrid := oModel:GetModel( "NUTDETAIL" ):GetLine()     
                     nI := Ascan(aDadosCasos , {|x| x[1] == nLinhaGrid})
                     If nI == 0
                        Aadd(aDadosCasos,{nLinhaGrid, nValDesc, NVE->(Recno())})  // Este array será utilizado para atualizar os casos com o desconto do contrato na gravação do contrato.
                     ElseIf aDadosCasos[nI,3] <> NVE->(Recno())
                        aDadosCasos[nI,2] := nValDesc // Para manter o valor de desconto do contrato sempre atualizado.
                        aDadosCasos[nI,3] := NVE->(Recno()) // Para atualizar o ponteiro de registro caso o usuário mude o numero do caso.
                     Else
                        aDadosCasos[nI,2] := nValDesc // Para manter o valor de desconto do contrato sempre atualizado.
                     EndIf
                  EndIf   
               EndIf
            EndIf
            
      Case cCampo == "NVE_DESPAD"
            // Este trecho é executado a partir da validação de usuário do campo 'NT0_DESPAD'
            U_JA96GrvDesc("ATUALIZA_VALOR_DESCONTO_DO_ARRAY")
            
   EndCase

End Sequence

RestOrd(aOrd)

Return lRet

/*/
*------------------------------------------------------------------------------*
* Função: JA96GrvDesc() Autor: Julio de Paula Paz     Data 03/12/2013          *
*------------------------------------------------------------------------------*
* Descrição: Preparar e gravar o percentual de desconto do contrato, nos novos *
*            casos inseridos pelo usuário.                                     *
*                                                                              *
*                                                                              *
*                                                                              *              
*------------------------------------------------------------------------------*
* Sintaxe:  JA96GrvDesc(cAcao,aParam)                                                 *
*------------------------------------------------------------------------------*
* Uso:  SIGAPFS - Especifico PNA - JURA096                                     *
*------------------------------------------------------------------------------*
/*/

User Function JA96GrvDesc(cAcao,aParam)
Local lRet
Local nLinhaGrid
Local nI
Local aOrd := SaveOrd({"NVE"})
Local nTamaho
Local oModel := FwModelActive()
Local nValDesc
Local lExclusao

Begin Sequence
   Do Case
      Case cAcao == "INICIALIZA"
            aDadosCasos := {}   // Limpa o conteúdo da variável statica aDadosCasos para iniciar uma nova manutenção.
      
      Case cAcao == "VER_ITENS_EXCLUIDOS_DO_GRID"
            // Ler os dados do grid e se existir algum registro excluido no array excluir antes da gravação.
            /* aParam: 
              Antes da gravação da tabela do formulário.
                  Parâmetros Recebidos:
                  1     O        Objeto do formulário ou do modelo, conforme o caso
                  2     C        ID do local de execução do ponto de entrada
                  3     C        ID do formulário
                  4     L        Se .T. indica novo registro (Inclusão) se .F. registro já existente (Alteração / Exclusão) 
              Retorno:
                  Não espera retorno
           */ 
             If AllTrim(aParam[3]) == "NUTDETAIL" .And. aParam[4] 
                // Se for um item excluido remove do Array.              
                nLinhaGrid := oModel:GetModel( "NUTDETAIL" ):GetLine()
                lExclusao  := oModel:GetModel( "NUTDETAIL" ):IsDeleted()
                If ! lExclusao
                   Break
                EndIf
                nTamaho := Len(aDadosCasos)
                For nI := 1 To nTamaho
                    If aDadosCasos[nI,1] == nLinhaGrid
                       ADel(aDadosCasos,nI)  // Exclui da array aDadosCasos, o item excluido no grid. 
                       ASize(aDadosCasos,nTamaho-1) // Ajusta o tamanho do array eliminando a posição vazia.
                       Exit 
                    EndIf
                Next
             EndIf
                                    
      Case cAcao == "GRAVA"
            // Atualiza a tabela NVE com as informações do Array().
            /* aParam:                                                           
             Após a gravação da tabela do formulário.
             Parâmetros Recebidos:
                1     O        Objeto do formulário ou do modelo, conforme o caso
                2     C        ID do local de execução do ponto de entrada
                3     C        ID do formulário
                4     L        Se .T. indica novo registro (Inclusão) se .F. registro já existente (Alteração / Exclusão)
             Retorno:
                Não espera retorno
          */
            // Atualiza o Array antes da gravação da tabela NVE e antes da gravação do Grid.
            If oModel:GetId() == 'JURA096'        
	            nValDesc := oModel:GetModel( "NT0MASTER" ):GetValue('NT0_DESPAD')
	            For nI := 1 To Len(aDadosCasos)
	                aDadosCasos[nI,2] := nValDesc // Atualiza com valor de despesa informada para o contrato. 
	            Next
	          
	          	// Atualiza Tabela NVE
	            If AllTrim(aParam[3]) == "NUTDETAIL"
	               nLinhaGrid := oModel:GetModel( "NUTDETAIL" ):GetLine()                
	               For nI := 1 To Len(aDadosCasos)
	                   If aDadosCasos[nI,1] == nLinhaGrid
	                       NVE->(DbGoTo(aDadosCasos[nI,3]))  // Posiciona no registro da tabela NVE, para atualização de registros. 
	                       NVE->(RecLock("NVE",.F.))
	                       NVE->NVE_DESPAD := aDadosCasos[nI,2] // Atualiza com valor de despesa informada para o contrato. 
	                       NVE->(MsUnlock())
	                       Exit
	                   EndIf
	               Next          
	            EndIf
			EndIf 
      
      Case cAcao == "ATUALIZA_VALOR_DESCONTO_DO_ARRAY" // Após a gravação total do modelo e dentro da transação.
            // Atualiza o Array antes da gravação da tabela NVE e antes da gravação do Grid.
            //nValDesc     := oModel:GetModel( "NT0MASTER" ):GetValue('NT0_DESPAD')
            //For nI := 1 To Len(aDadosCasos)
            //    aDadosCasos[nI,2] := nValDesc // Atualiza com valor de despesa informada para o contrato. 
            //Next
   EndCase


End Sequence

RestOrd(aOrd)

Return lRet


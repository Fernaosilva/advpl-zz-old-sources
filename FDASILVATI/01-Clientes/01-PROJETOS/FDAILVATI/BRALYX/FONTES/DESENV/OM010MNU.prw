#include 'protheus.ch'
#include 'parmtype.ch'

user function OM010MNU()
aadd(aRotina,{'Atualiza Tab Preço','U_BRYATTP' , 0 , 3,0,NIL})   
/*ONDE:
Parâmetros do array a Rotina:
1. Nome a aparecer no cabecalho
2. Nome da Rotina associada   
3. Reservado                       
4. Tipo de Transação a ser efetuada:     
	1 - Pesquisa e Posiciona em um Banco de Dados     
	2 - Simplesmente Mostra os Campos                 
	3 - Inclui registros no Bancos de Dados            
	4 - Altera o registro corrente                     
	5 - Remove o registro corrente do Banco de Dados
5. Nível de acesso                                  
6. Habilita Menu Funcional	*/
return
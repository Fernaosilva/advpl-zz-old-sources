#INCLUDE "rwmake.ch"
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa : EMP650													   																																							±±
±± Autor	: Prima Soluções Precisas Em Gestão Empresarial										   						±±
±± Data		: 30/05/16   												   																																						±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Ponto de entrada para alterar o armazem dos empenhos         ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso		: PCP - Nitere  em atendimento a Custom                            ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±

Não recebe parâmetros, porém neste momento o array aCols que é apresentado na alteração de empenhos quando se abre uma Ordem de Produção está disponível para alterações.
O aCols apresenta neste momento as linhas e colunas preenchidas, de acordo com o empenho padrão a ser efetuado no Sistema.
Basta alterar ou incluir o conteúdo deste array para alterar as informações dos empenhos. A estrutura básica do array aCols é apresentada da seguinte forma na versão 2.07/5.08:

aCols[n,x] - Onde o n e o  número da linha  e x pode ser:
[1] Código do Produto a ser empenhado
[2] Quantidade do empenho
[3] Almoxarifado do empenho
[4] Sequência do componente na estrutura (Campo G1_TRT)
[5] Sub-Lote utilizado no empenho (Somente deve ser preenchido se o produto utilizar rastreabilidade do tipo "S")
[6] Lote utilizado no empenho (Somente deve ser preenchido se o produto utilizar rastreabilidade)
[7] Data de validade do Lote (Somente deve ser preenchido se o  produto utilizar rastreabilidade)
[8] Localização utilizada no empenho (Somente deve ser preenchido se o produto utilizar controle de localização física) 
[9] Número de Série (Somente deve ser preenchido se o produto utilizar controle de localização física)
[10] 1a. Unidade de Medida do Produto
[11] Quantidade do Empenho na 2a. Unidade de Medida
[12] 2a. Unidade de Medida do Produto
[13] Coluna com valor lógico que indica se a linha está deletada (.T.) ou não (.F.)

Vale ressaltar que as colunas que não forem preenchidas, devem ser inicializadas com a função Criavar dos respectivos campos. Basta pesquisar qual o campo tomado como base para criação das colunas.

Neste ponto está disponível também o Array aColsDele, que indica quais linhas do array aCols estão deletadas através de seu conteúdo numérico.
Variáveis
Nome			Tipo			Escopo			Pode Alterar			descrição	
Array of Record			Global			Não			



*/                       
User Function EMP650()
Local aArea		:= GetArea()

F100ATrataEmepnhos()

restarea(aArea)
Return


Static Function F100ATrataEmepnhos()

/*
Parametros da função
1234567890
MV_SD4100A	- Incluir Ordem Produção Processa Ponto Entrada EMP650() , logico .T.= sim .F. Nao
MV_SD4100B	- Incluir Ordem Produção Transporta Empenhos para Armazem de Processo
MV_SD4100C	- Incluir Ordem Produção Codigo Armazem de Processo
MV_SD4100D	- Incluir Ordem Produção Tipo que não podem ser enviados ao Processo
MV_SD4100E	- Incluir Ordem Produção Grupo que não podem ser enviados ao Processo




Trata Empenho. Altera para que o empenho seja gerado no armazem de processo
aCols[n,x] - Onde o n e o  número da linha  e x pode ser:
[1] Código do Produto a ser empenhado
[2] Quantidade do empenho
[3] Almoxarifado do empenho
[4] Sequência do componente na estrutura (Campo G1_TRT)
[5] Sub-Lote utilizado no empenho (Somente deve ser preenchido se o produto utilizar rastreabilidade do tipo "S")
[6] Lote utilizado no empenho (Somente deve ser preenchido se o produto utilizar rastreabilidade)
[7] Data de validade do Lote (Somente deve ser preenchido se o  produto utilizar rastreabilidade)
[8] Localização utilizada no empenho (Somente deve ser preenchido se o produto utilizar controle de localização física) 
[9] Número de Série (Somente deve ser preenchido se o produto utilizar controle de localização física)
[10] 1a. Unidade de Medida do Produto
[11] Quantidade do Empenho na 2a. Unidade de Medida
[12] 2a. Unidade de Medida do Produto
[13] Coluna com valor lógico que indica se a linha está deletada (.T.) ou não (.F.)
*/


Local cPar10AlmoxProcesso					:= ""
Local cPar10BTipoMaterial					:= ""
Local cPar10CGrupoMaterial				:= ""
Local nPar20AContador									:= 0

Local MVSD4100A	:= .F.		//  - Incluir Ordem Produção Processa Ponto Entrada EMP650() , logico .T.= sim .F. Nao
Local MVSD4100B	:= .F. 	//  - Incluir Ordem Produção Transporta Empenhos para Armazem de Processo, logico .T.= sim .F. Nao
Local MVSD4100C	:= ""			//  - Incluir Ordem Produção Codigo Armazem de Processo
Local MVSD4100D	:= ""			//  - Incluir Ordem Produção Tipo que não podem ser enviados ao Processo
Local MVSD4100E	:= ""			//  - Incluir Ordem Produção Grupo que não podem ser enviados ao Processo

MVSD4100A	:= GETMV("MV_SD4100A")		//  - Incluir Ordem Produção Processa Ponto Entrada EMP650() , logico .T.= sim .F. Nao
MVSD4100B	:= GETMV("MV_SD4100B")		//  - Incluir Ordem Produção Transporta Empenhos para Armazem de Processo, logico .T.= sim .F. Nao
MVSD4100C	:= GETMV("MV_SD4100C")		//  - Incluir Ordem Produção Codigo Armazem de Processo
MVSD4100D	:= GETMV("MV_SD4100D")		//  - Incluir Ordem Produção Tipo que não podem ser enviados ao Processo
MVSD4100E	:= GETMV("MV_SD4100E")		//  - Incluir Ordem Produção Grupo que não podem ser enviados ao Processo

If MVSD4100A	= .F.		//  - Incluir Ordem Produção Processa Ponto Entrada EMP650() , logico .T.= sim .F. Nao
   Return()
Endif   
If MVSD4100B	= .F.		//  - Incluir Ordem Produção Transporta Empenhos para Armazem de Processo
   Return()
Endif   

cPar10AlmoxProcesso					:= MVSD4100C

// MsgBox("Inicio alteração de armazem de Processo" + cPar10AlmoxProcesso)

For nPar20AContador	:= 1 To Len(aCols)
				// [1] Código do Produto a ser empenhado   -   MVSD4100D	:= GETMV("MV_SD4100D")		//  - Incluir Ordem Produção Tipo que não podem ser enviados ao Processo
				cPar10BTipoMaterial					:= POSICIONE("SB1",1,xFILIAL("SB1")+aCols[nPar20AContador][01],"SB1->B1_TIPO")
				cPar10CGrupoMaterial				:= POSICIONE("SB1",1,xFILIAL("SB1")+aCols[nPar20AContador][01],"SB1->B1_GRUPO")

				If !Empty(MVSD4100D) // Incluir Ordem Produção Tipo que não podem ser enviados ao Processo
							If cPar10BTipoMaterial $ MVSD4100D
										lOOP		// Nao processsa o codigo
							Endif
				Endif
				If !Empty(MVSD4100E) // Incluir Ordem Produção Grupo que não podem ser enviados ao Processo
							If cPar10CGrupoMaterial $ MVSD4100E
										lOOP		// Nao processsa o codigo
							Endif
				Endif

				// Processa Transferencia
				aCols[nPar20AContador][03]		:= cPar10AlmoxProcesso		// [3] Almoxarifado do empenho
Next nPar20AContador

Return()


#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ALUCFG05 บ Autor ณ Fernando Avelar    บ Data ณ  03/01/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica a qtd de usuarios existentes no sistema filtrando บฑฑ
ฑฑบ          ณ os colaboradores MR e os usuarios com nivel 2. Traz um to- บฑฑ
ฑฑบ          ณ tal por usuarios bloqueados e ativos. Chamado 234946       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGACFG                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function alucfg05()

Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := "de acordo com os parametros informados pelo usuario."
Local cDesc3         := "USUARIOS PROTHEUS CROWN"
Local cPict          := ""
Local titulo         := "ARRAY ALLUSERS"
Local nLin           := 80
Local Cabec1         := "Usuario            Nome Completo                      Inclusao  Ult. Alt. Blq"
Local Cabec2         := ""
Local imprime        := .T.
Local aOrd           := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 80
Private tamanho      := "P"
Private nomeprog     := "USUARIOS PROTHEUS CROWN" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "USUARIOS PROTHEUS CROWN" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString := "SA1"

wnrel := SetPrint(cString,NomeProg," ",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ  Fernando Avelar   บ Data ณ  03/01/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local _aRet := AllUsers(.F.)
Local _aUltLog := {}
Local _nI
Local _nCountTot := 0
Local _nCountblq := 0
SetRegua(RecCount())

If lAbortPrint
	@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
Endif

Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
nLin := 8

// --- Trabalhando com ordena็ใo de matrizes ------
//ASORT(_aRet,,, { |x,y| x[3,10] < y[3,10] }) // Tem que achar qual o valor para classificar por DT INCLUSAO e DT ALTERACAO
//-------------------------------------------------

For _nI := 1 to Len(_aRet)
	IF !("mrconsultoria.com.br" $ (_aRet[_nI][1][14]))
		IF !("N2" $ (_aRet[_nI][1][2]))
			IF !("Administrador" $ (_aRet[_nI][1][2]))
				
				@nLin,00 PSAY (_aRet[_nI][1][2])  //C    Nome do usuแrio
				@nLin,20 PSAY (_aRet[_nI][1][4])  //C    Nome completo do usuแrio
				@nLin,55 PSAY (_aRet[_nI][1][24]) //D    Data de inclusใo no sistema
				@nLin,65 PSAY (_aRet[_nI][1][16]) //D    Data da ๚ltima altera็ใo
				@nLin,75 PSAY (_aRet[_nI][1][17]) //L    Usuแrio bloqueado
				
				_nCountTot = _nCountTot + 1
				
				IF (_aRet[_nI][1][17])
					_nCountBlq = _nCountblq + 1
				EndIF
				nLin := nLin + 1 //Avanca a linha de impressao
			EndIf
		EndIF
	EndIf
	
	If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
Next

nLin := nLin + 3 //Avanca a linha de impressao
@nLin,00 PSAY "Usuแrios Ativos     : " + ALLTRIM(STR((_nCountTot - _nCountblq)))
nLin := nLin + 1 //Avanca a linha de impressao
@nLin,00 PSAY "Usuแrios Bloqueados : " + ALLTRIM(STR(_nCountblq))
nLin := nLin + 2 //Avanca a linha de impressao
@nLin,00 PSAY "Total de usuแrios   : " + ALLTRIM(STR(_nCountTot))

//MONTA E ABRE EXCEL COM ULTIMO LOGIN DOS USUARIOS ATIVOS
_aUltLog := CFG05LOG(_aRet)
If Len(_aUltLog) > 0
	CFG05EXC(_aUltLog)
EndIf

SET DEVICE TO SCREEN

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

/*
[n][1][1]  C    N๚mero de identifica็ใo seqüencial com o tamanho de 6 caracteres
[n][1][2]  C    Nome do usuแrio
[n][1][3]  C    Senha (criptografada)
[n][1][4]  C    Nome completo do usuแrio
[n][1][5]  A    Vetor contendo as ๚ltimas n senhas do usuแrio
[n][1][6]  D    Data de validade
[n][1][7]  N    N๚mero de dias para expirar
[n][1][8]  L    Autoriza็ใo para alterar a senha
[n][1][9]  L    Alterar a senha no pr๓ximo logon
[n][1][10] A    Vetor com os grupos
[n][1][11] C    N๚mero de identifica็ใo do superior
[n][1][12] C    Departamento
[n][1][13] C    Cargo
[n][1][14] C    E-mail
[n][1][15] N    N๚mero de acessos simultโneos
[n][1][16] D    Data da ๚ltima altera็ใo
[n][1][17] L    Usuแrio bloqueado
[n][1][18] N    N๚mero de dํgitos para o ano
[n][1][19] L    Listner de liga็๕es
[n][1][20] C    Ramal
[n][1][21] C    Log de opera็๕es
[n][1][22] C    Empresa, filial e matricula
[n][1][23] A    Informa็๕es do sistema
[n][1][23][1] L Permite alterar database do sistema
[n][1][23][1] N Dias a retroceder
[n][1][23][1] N Dias a avan็ar
[n][1][24] D    Data de inclusใo no sistema
[n][1][25] C    Nํvel global de campo
[n][1][26] U    Nใo usado
[n][2][1]  A    Vetor contendo os horแrios dos acessos. Cada elemento do vetor corresponde a um dia da semana com a hora inicial e final.
[n][2][2]  N    Uso interno
[n][2][3]  C    Caminho para impressใo em disco
[n][2][4]  C    Driver para impressใo direto na porta. Ex: EPSON.DRV
[n][2][5]  C    Acessos
[n][2][6]  A    Vetor contendo as empresas, cada elemento contem a empresa e a filial. Ex:"9901", se existir "@@@@" significa acesso a todas as empresas
[n][2][7]  C    Elemento alimentado pelo ponto de entrada USERACS
[n][2][8]  N    Tipo de impressใo: 1 - em disco, 2 - via Windows e 3 direto na porta
[n][2][9]  N    Formato da pแgina: 1 – retrato, 2 - paisagem
[n][2][10] N    Tipo de Ambiente: 1 – servidor, 2 - cliente
[n][2][11] L    Priorizar configura็ใo do grupo
[n][2][12] C    Op็ใo de impressใo
[n][2][13] L    Acessar outros diret๓rios de impressใo */

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ CFG05LOG บ Autor ณ  Felipe Geraldo	 บ Data ณ  07/07/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Retorna array com a informacao de ultimo login dos usuariosบฑฑ
ฑฑบ          ณ ativos										              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function CFG05LOG(_aDadosUsr)

Local _aRetULog := {}
Local _aRetorno := {}

For _nJ:=1 To Len(_aDadosUsr)

	If !_aDadosUsr[_nJ,1,17] //Se usuario nao esta bloqueado
		_aRetorno := {}
		_aRetorno := FWUsrUltLog(_aDadosUsr[_nJ,1,1])
		If Len(_aRetorno) > 0 
			aAdd(_aRetULog, {_aDadosUsr[_nJ,1,2] , _aDadosUsr[_nJ,1,4] , _aRetorno[1] , _aRetorno[2] })
		EndIf
	EndIf

Next

Return _aRetULog

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ CFG05EXC ณ Autor ณ Felipe Geraldo        ณ Data ณ 17/07/2014 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Exporta dados para MSExcel								    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ Nenhum                                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ Nenhum                     									ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function CFG05EXC(_aUltLog)

//Variaveis locais
Local _aCabec := {}

//Valida se MSExcel esta instalado
If !ApOleClient("MSExcel")
   	MsgAlert("Microsoft Excel nใo instalado!")
	Return Nil
EndIf
	
//Monta o cabecalho
_aCabec := { "Login Name" , "Nome do Usuario" , "Ultimo Login" , "Hora Ult. Login" }

//Abre MSExcel com os dados
DlgToExcel({ { "ARRAY" , , _aCabec , _aUltLog } }) 

Return
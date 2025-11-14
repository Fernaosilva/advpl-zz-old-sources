#INCLUDE "ACAR585.ch"
#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAR585   บ Autor ณ Rodrigo Gomes      บ Data ณ  05/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Imprime rela็ใo de candidatos que ja tem matricula na      บฑฑ
ฑฑบ          ณ Universida                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function ACAR585()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local cDesc1        := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3        := STR0003 //"Rela็ใo de inscri็๕es com CPF contendo matrํcula associada"
Local cPict         := ""
Local titulo        := STR0003 //"Rela็ใo de inscri็๕es com CPF contendo matrํcula associada"
Local nLin          := 80
Local Cabec1        := ""
Local Cabec2        := ""
Local imprime       := .T.
Local aOrd := {STR0004,; //"Pr. Seletivo + Cod.Inscric."
			    STR0005,; //"Pr. Seletivo + Nome"
			    STR0006,; //"Cod. Cidade + Cod.Inscric."
			    STR0007} //"Cod. Cidade + Nome"

Private lEnd        := .F.
Private lAbortPrint := .F.
Private limite      := 220
Private tamanho     := "G"
Private nomeprog    := "ACAR585" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { STR0008, 1, STR0009, 2, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey    := 0
Private cPerg       := "ACR585"
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "ACAR585" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cAliasQry   := "" // Veriavel que define a area da query
Private cString     := "JA1"

dbSelectArea("JA1")
dbSetOrder(1)

// -- Monta arquivo de pergunta (SX1)
ACARSx1()

Pergunte(cPerg,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|lEnd| ACARGer(@lEnd,Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณACARGer   บ Autor ณ Rodrigo Gomes      บ Data ณ  05/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function ACARGer(lEnd,Cabec1,Cabec2,Titulo,nLin)

Local cCabec   := ""
Local bWhile   := {|| .T. } //Macro-execucao para Loop
Local cProcSel := ""
Local cCodCid  := ""
Local aJBE	   := {}
Local cAcao  := ""

//                     1         2         3         4         5         6         7         8         9         100       110       120       130       140       150       160
//           01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
cCabec :=   STR0010 //"Inscri็ใo   Nome                                      CPF             Matrํcula        Nome"
//			 XXXX10XXXX  XXXXXXXXXXXXXXXXXX40XXXXXXXXXXXXXXXXXXXX  XXXXXX14XXXXXX  XXXXXXX15XXXXXX  XXXXXXXXXXXXXXXXXX40XXXXXXXXXXXXXXXXXXXX 

// -- Monta a query para trazer os dados para impressao
ACARQry()

While (cAliasQry)->(!EOF())
	
	cProcSel := (cAliasQry)->JA1_PROSEL
	cCodCid  := (cAliasQry)->JA6_CODCID
	
	// -- O relatorio sera quebrado dependendo da ordem a qual o usuario escolher
	// -- podendo ser verificado atraves do array aReturn[8]
	If aReturn[8] == 1 .Or. aReturn[8] == 2
		bWhile := {|| (cAliasQry)->JA1_FILIAL + (cAliasQry)->JA1_PROSEL == xFilial( "JA1" ) + cProcSel }
	ElseIf aReturn[8] == 3 .Or. aReturn[8] == 4
		bWhile := {|| (cAliasQry)->JA6_FILIAL + (cAliasQry)->JA6_CODCID == xFilial( "JA6" ) + cCodCid }
	EndIf
	
	While (cAliasQry)->(!EOF()) .And. Eval( bWhile )
		
		cProcSel := (cAliasQry)->JA1_PROSEL
		cCodCid  := (cAliasQry)->JA6_CODCID
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica o cancelamento pelo usuario...                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If lEnd
			@nLin,00 PSAY STR0011 //"*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Impressao do cabecalho do relatorio. . .                            ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			
			nLin := 6
			
			// -- Chama a funcao responsavel por fazer a quebra de pagina
			nLin := ACR585Queb(nLin)
			
			@ nLin,000 PSAY cCabec
			
			nLin+=2
		Endif
		
		// -- Impressao dos campos
		@ nLin,000 PSAY (cAliasQry)->JA1_CODINS
		@ nLin,012 PSAY AllTrim((cAliasQry)->NOME1)
		@ nLin,054 PSAY (cAliasQry)->JA1_CPF
		@ nLin,070 PSAY (cAliasQry)->JA2_NUMRA
		@ nLin,087 PSAY AllTrim((cAliasQry)->NOME2)
		nLin++
		
		// -- Imprime o nome do curso e o periodo do mesmo
		@ nLin,012 PSAY STR0012 //"1บ Op็ใo: "
		@ nLin,022 PSAY (cAliasQry)->DESCUR + (cAliasQry)->DESPER
		nLin++

        // -- Imprime o local do curso
		@ nLin,012 PSAY AllTrim((cAliasQry)->JA3_DESLOC)
        
		aJBE := ACARSit()
        
        // -- Chama a funcao para verificar se existem titulos em aberto para o aluno
        cAcao := ACARSe1(.F.)
        
		// -- Caso o aluno tenha uma acao judicial incremente a variavel notificando
		If (cAliasQry)->JA2_ACAOJU == "1"
			cAcao += STR0013  //" (Jurํdico)"
		EndIf

		@ nLin,070 PSAY STR0014 //"Situa็ใo: "
		@ nLin,087 PSAY AllTrim(aJBE[1,1])
		@ nLin,129 PSAY STR0015 //"ฺltimo Perํodo: "
		@ nLin,145 PSAY aJBE[1,2] + "/" + aJBE[1,3]

		nLin ++

		@ nLin,070 PSAY STR0016 //"D้bito(s): "
		@ nLin,087 PSAY AllTrim(cAcao)
		@ nLin,129 PSAY STR0017 //"Cheque(s) Pendente(s): "
		@ nLin,152 PSAY ACARSe1(.T.)

		nLin ++		

		// -- Desenha uma linha simples
		@ nLin,000 PSAY __PrtThinLine()
		nLin ++
		
		(cAliasQry)->(DbSkip())
		
	EndDo
	
	// -- Quando quebrar de o relatorio chama a funcao responsavel por fazer a quebra
	If (cAliasQry)->(!EOF())
		nLin := ACR585Queb(nLin)
	EndIf
	
EndDo

// -- Fecha a area da query
(cAliasQry)->(dbCloseArea())

// -- Imprime o radape
If nLin != 80
	Roda(0, "", tamanho)
	nLin := 100
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACR585Quebบ Autor ณ Rodrigo Gomes      บ Data ณ  05/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Define o grupo de perguntas                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function ACR585Queb(nLin)

Local nLinha := nLin

@ nLinha,018 PSAY STR0018 //"Processo Seletivo: "
@ nLinha,039 PSAY (cAliasQry)->JA1_PROSEL
@ nLinha,048 PSAY STR0019 //"Descri็ใo do Processo Seletivo: "
@ nLinha,081 PSAY (cAliasQry)->JA6_DESC
nLinha+=2

// -- Se o codigo do municipio nao estiver vazio imprime dados do municipio
If !Empty((cAliasQry)->JA6_CODCID)
	nLinha--
	@ nLinha,018 PSAY STR0020 //"C๓digo do Municํpio: "
	@ nLinha,039 PSAY (cAliasQry)->JA6_CODCID
	@ nLinha,048 PSAY STR0021 //"Nome do Municํpio: "
	@ nLinha,081 PSAY (cAliasQry)->JA6_DESC
	nLinha+=2
EndIf

Return(nLinha)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACARSit   บ Autor ณ Rodrigo Gomes      บ Data ณ  05/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica a situacao do candidato                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function ACARSit()

Local aArea    := GetArea()
Local cQuery   := ""
Local cAreaQry := GetNextAlias()
Local aRetBox1 := {}
Local aRet     := {}

cQuery := " SELECT JBE_ATIVO,JBE_ANOLET,JBE_PERIOD FROM " + RetSqlName("JBE") + " JBE "
cQuery += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += " AND JBE_NUMRA = '"+(cAliasQry)->JA2_NUMRA+"' "
cQuery += " AND JBE_CODCUR = '"+(cAliasQry)->JAX_CODCUR+"' "
cQuery += " AND JBE.D_E_L_E_T_ = ' '
cQuery += " ORDER BY CONCAT(JBE_ANOLET,JBE_PERIOD) DESC "
 
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAreaQry, .F., .T.)
           
If (cAreaQry)->(!EOF())
	While (cAreaQry)->(!EOF())
		AADD(aRet,{(cAreaQry)->JBE_ATIVO,(cAreaQry)->JBE_PERIOD,(cAreaQry)->JBE_ANOLET})
		Exit
		(cAreaQry)->(!EOF())	
	EndDo
	
	If aRet[1,1] == "1"
		aRet[1,1] := "Ativo"
	ElseIf aRet[1,1] == "2"
		aRet[1,1] := "Inativo"
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณEsse array traz todas as descricoes existentes no ComboBox do campo PBE_ATIVO .ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aRetBox1   := RetSx3Box( Posicione('SX3', 2, 'JBE_ATIVO', 'X3CBox()' ),,, 1 )
		
		aRet[1,1] := AllTrim( aRetBox1[ Ascan( aRetBox1, { |x| x[ 2 ] == aRet[1,1] } ) , 3 ] )
	EndIf
Else
	AADD(aRet,{"Nใo matriculado","",""})
EndIf

// -- Fecha a area da query
(cAreaQry)->(dbCloseArea())

RestArea(aArea)

Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACARSe1   บ Autor ณ Rodrigo Gomes      บ Data ณ  05/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Define o grupo de perguntas                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function ACARSe1(lCheque)

Local aArea    := GetArea()
Local cQuery   := ""
Local cAreaQry := GetNextAlias()
Local cAreaSe1 := GetNextAlias()
Local cNrDoc   := ""
Local cRet     := "Nใo"

cQuery := " SELECT JBE_CODCUR,JBE_PERLET FROM " + RetSqlName("JBE") + " JBE "
cQuery += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += " AND JBE_NUMRA = '"+(cAliasQry)->JA2_NUMRA+"' "
cQuery += " AND JBE_CODCUR = '"+(cAliasQry)->JAX_CODCUR+"' "
cQuery += " AND JBE.D_E_L_E_T_ = ' '
cQuery += " ORDER BY CONCAT(JBE_ANOLET,JBE_PERIOD) DESC "
 
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAreaQry, .F., .T.)

If (cAreaQry)->(!EOF())
	
	cNrDoc := (cAreaQry)->JBE_CODCUR + (cAreaQry)->JBE_PERLET 
	
	// -- Verifica se o existe algum titulo em aberto para o aluno
	cQuery := " SELECT E1_FILIAL FROM " + RetSqlName("SE1") + " SE1 "
	cQuery += " WHERE E1_FILIAL = '"+xFilial("SE1")+"' "
    cQuery += " AND E1_NUMRA = '"+(cAliasQry)->JA2_NUMRA+"' "
	cQuery += " AND E1_NRDOC LIKE '" + cNrDoc + "%' "
    cQuery += " AND E1_SALDO <> 0 "
    cQuery += " AND E1_VENCTO < '"+DTOS(dDataBase)+"' "  
    
    // -- Verifica se existem cheques pendentes para esse aluno
    If lCheque
    	cQuery += " AND E1_TIPO = 'CH' "	
    EndIf
    
    cQuery += " AND SE1.D_E_L_E_T_ = ' ' "
    
    cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAreaSe1, .F., .T.)
	
	If (cAreaSe1)->(!EOF())
		cRet := STR0022 //"Sim"
	Else
		cRet := STR0023 //"Nใo"
	EndIf
	
	// -- Fecha a area da query
	(cAreaSe1)->(dbCloseArea())
	
EndIf

// -- Fecha a area da query
(cAreaQry)->(dbCloseArea())

RestArea(aArea)

Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACARSx1   บ Autor ณ Rodrigo Gomes      บ Data ณ  05/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Define o grupo de perguntas                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function ACARSx1()

// -- Define o Grupo de Perguntas
PutSx1( cPerg, "01",STR0024,STR0025,STR0025,"mv_ch1","C",6,0,0,"G","","JA6001","","","mv_par01") //"Processo Seletivo de?"###"Processo Seletivo de ?"###"Processo Seletivo de ?"
PutSx1( cPerg, "02",STR0026,STR0026,STR0026,"mv_ch2","C",6,0,0,"G","","JA6001","","","mv_par02")  //"Processo Seletivo ate?"###"Processo Seletivo ate?"###"Processo Seletivo ate?"
PutSx1( cPerg, "03",STR0027,STR0027,STR0027,"mv_ch3","C",6,0,0,"G","","JA3","","","mv_par03") //"Unidade de?"###"Unidade de?"###"Unidade de?"
PutSx1( cPerg, "04",STR0028,STR0028,STR0028,"mv_ch4","C",6,0,0,"G","","JA3","","","mv_par04")  //"Unidade ate?"###"Unidade ate?"###"Unidade ate?"

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACARQry   บ Autor ณ Rodrigo Gomes      บ Data ณ  05/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Executa query com os dados utilizados para impressao       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function ACARQry()

// Definicoes de variaveis 
Local cQuery := ""
Local cOrder := ""

cAliasQry := GetNextAlias()

If aReturn[8]== 1
	cOrder += " JA1_PROSEL, JA1_CODINS "
ElseIf aReturn[8]== 2 
	cOrder += " JA1_PROSEL, JA1_NOME "
ElseIf aReturn[8]== 3 
	cOrder += " JA6_CODCID, JA1_CODINS "
ElseIf aReturn[8]== 4 
	cOrder += " JA6_CODCID, JA1_NOME "
Endif

// -- Executa a query para trazer os dados referentes a inscricoes com CPF contendo
// -- matricula associada
cQuery := " SELECT JA1_CODINS, JA1_CPF, Left(JA1_NOME,40) NOME1, "
cQuery += " JA1_PROSEL,JA1_CODINS,JA2_NUMRA,Left(JA2_NOME,40) NOME2,JA2_ACAOJU, "
cQuery += " JAX_CODCUR, JAH_DESC DESCUR, Left(X5_DESCRI,30) DESPER, JAH_UNIDAD, "
cQuery += " JA3_DESLOC, JA6_CODCID,JA6_DESC, JA1_FILIAL, JA6_FILIAL,JA2_ACAOJU "

// -- Clausula from da query 
cQuery += " FROM " + RetSqlName("JA1") + " JA1, " + RetSqlName("JA2") + " JA2, " 
cQuery += RetSqlName("JAX") + " JAX, " + RetSqlName("JAH") + " JAH, "
cQuery += RetSqlName("SX5") + " SX5, " + RetSqlName("JA3") + " JA3, "
cQuery += RetSqlName("JA6") + " JA6 "

// -- Utiliza conceito de xFilial para as tabelas envolvidas
cQuery += " WHERE JA1_FILIAL = '"+xFilial("JA1")+"' "
cQuery += "   AND JA2_FILIAL = '"+xFilial("JA2")+"' "
cQuery += "   AND JAX_FILIAL = '"+xFilial("JAX")+"' "
cQuery += "   AND JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery += "   AND X5_FILIAL  = '"+xFilial("SX5")+"' "
cQuery += "   AND JA3_FILIAL = '"+xFilial("JA3")+"' "
cQuery += "   AND JA6_FILIAL = '"+xFilial("JA6")+"' "

// -- Filtro da query segundo os parametros informados pelo usuario
cQuery += " AND JA1_PROSEL BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cQuery += " AND JAH_UNIDAD BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "

// -- Amarracao das tabelas
cQuery += " AND JA1_CPF    =  JA2_CPF "
cQuery += " AND JA2_CODINS <> JA1_CODINS "
cQuery += " AND JA1_CODINS =  JAX_CODCAN "
cQuery += " AND JAX_ITEM   =  '01' "
cQuery += " AND JAX_CODCUR =  JAH_CODIGO "
cQuery += " AND X5_TABELA  =  'F5' " 
cQuery += " AND JAH_TURNO  =  X5_CHAVE "
cQuery += " AND JAH_UNIDAD =  JA3_CODLOC "
cQuery += " AND JA6_CODIGO =  JA1_PROSEL "

// -- Verifica se as tabelas amarradas nao estao deletadas
cQuery += " AND JA1.D_E_L_E_T_ = ' ' "
cQuery += " AND JA2.D_E_L_E_T_ = ' ' "
cQuery += " AND JAX.D_E_L_E_T_ = ' ' "
cQuery += " AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " AND SX5.D_E_L_E_T_ = ' ' "
cQuery += " AND JA3.D_E_L_E_T_ = ' ' "
cQuery += " AND JA6.D_E_L_E_T_ = ' ' "

cQuery += " ORDER BY " + cOrder

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

Return Nil
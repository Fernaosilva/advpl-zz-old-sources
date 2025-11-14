#INCLUDE "TERLMC1.ch"
#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTERLMC    บ Autor ณ Rodolpho G. Soares บ Data ณ  21/06/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Imprime Termo de Abertura e de Encerramento para Livro     บฑฑ
ฑฑบ          ณ Fiscal LMC (Livro de Movimentacao de Combustivel           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CUSTOMIZACAO SIGA LOJA                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Template Function TERLMC1()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cString              := ""
aOrd                 := {}
CbTxt                := ""
cDesc1	 	         := STR0001 //"Este programa tem como objetivo imprimir relatorio "
cDesc2               := STR0002 //"de acordo com os parametros informados pelo usuario."
cDesc3               := STR0003 //"Termo de Abertura/Termo de Encerramento"
cPict                := ""
lEnd                 := .F.
lAbortPrint          := .F.
limite   	         := 80
tamanho		         := "P"
nomeprog  	         := "TERLMC" // Coloque aqui o nome do programa para impressao no cabecalho
nTipo	             := 18
aReturn    	         := { STR0004, 1, STR0005, 2, 2, 1, "", 1} //"Zebrado"###"Administracao"
nLastKey   	         := 0
cPerg 		         := "TERLMC"
titulo   		     := STR0006 //"Termo de Abertura / Termo de Encerramento"
nLin 	             := 80


Cabec1    		     := ""
Cabec2    		     := ""
cbtxt     		     := Space(10)
cbcont  			 := 00
CONTFL   			 := 01
m_pag  			     := 01
imprime      		 := .T.
wnrel  			     := "TERLMC" 

cString := "LF1"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("PCL")

dbSelectArea("LF1")
dbSetOrder(1)

pergunte(cPerg,.F.)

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

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP5 IDE            บ Data ณ  21/06/01   บฑฑ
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

Local __cDist  := ""

// Para encontrar a Distribuidora com a qual opera

DbSelectArea("SX5")
DbSetOrder(1)
If DbSeek(xFilial("SX5")+"IN"+MV_PAR04)
	__cDist := SX5->X5_DESCRI
Endif	

dbSelectArea(cString)
dbSetOrder(1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SetRegua(RecCount())

dbGoTop()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Impressao do cabecalho do relatorio. . .                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 8
Endif

mes01     := Array(12)
mes01[01] := STR0007 //"Janeiro"
mes01[02] := STR0008 //"Fevereiro"
mes01[03] := STR0009 //"Marco"
mes01[04] := STR0010 //"Abril"
mes01[05] := STR0011 //"Maio"
mes01[06] := STR0012 //"Junho"
mes01[07] := STR0013 //"Julho"
mes01[08] := STR0014 //"Agosto"
mes01[09] := STR0015 //"Setembro"
mes01[10] := STR0016 //"Outubro"
mes01[11] := STR0017 //"Novembro"
mes01[12] := STR0018 //"Dezembro"


Do While .T.
	
	@ nLin       , 25 Psay STR0019 //"T E R M O   D E   A B E R T U R A"
	
	
	@ Prow() + 2 , 14 Psay STR0020 + StrZero(MV_PAR03,6) + STR0021 //"Contem este Livro " ###  " folhas numeradas tipograficamente, de "
	            
	@ Prow() + 2 , 14 Psay STR0022 + StrZero(MV_PAR03,6) + STR0023  //"nro. 000001 ao nro. "######" ###" e servirแ para o lan็amento das "
	
	@ Prow() + 2 , 14 Psay STR0024 //"opera็๕es pr๓prias do estabelecimento do contribuinte abaixo "
	
	@ Prow() + 2 , 14 Psay STR0025 //"identificado: "
	
	@ Prow() + 2 , 14 Psay STR0027 + AllTrim(SM0->M0_NOMECOM) //"Nome do Estabelecimento.."
	
	@ Prow() + 2 , 14 Psay STR0028 + AllTrim(SM0->M0_ENDENT) //"Endereco do Estabelecimento.."
	
	@ Prow() + 2 , 14 Psay 	IF(!Empty(SM0->M0_COMPENT), STR0029 +Alltrim(SM0->M0_COMPENT)+ STR0030 +Alltrim(SM0->M0_BAIRENT)+ " - " +Alltrim(SM0->M0_CIDENT)+ " - " +Alltrim(SM0->M0_ESTENT), STR0030 +Alltrim(SM0->M0_BAIRENT)+ " - " +Alltrim(SM0->M0_CIDENT)+ " - " +Alltrim(SM0->M0_ESTENT))// "Compl.: " ### "Bairro: "
	
	@ Prow() + 2 , 14 Psay STR0032 +Substr(SM0->M0_CGC,1,2)+ "." +Substr(SM0->M0_CGC,3,3)+ "." +Substr(SM0->M0_CGC,6,3)+ "/" +Substr(SM0->M0_CGC,9,4)+ "-" +Substr(SM0->M0_CGC,13,2)  //"C.G.C.M.F. nบ."
	
	@ Prow() + 2 , 14 Psay STR0033 + AllTrim(SM0->M0_INSC) //"Inscricao Estadual nบ."
	
	@ Prow() + 2 , 14 Psay STR0034 + IF(!EMPTY(MV_PAR06), Alltrim(MV_PAR06), "")//"Inscricao Municipal (ISS) nบ:................................."
	
	@ Prow() + 2 , 14 Psay STR0035 + __cDist //"Distribuidora com a qual opera: "
	
	@ Prow() + 2 , 14 Psay STR0036 //"Capacidade nominal de armazenamento: "

	@ Prow() , 50 Psay MV_PAR05 PICTURE "@E 999,999,999" 
							
	__Mes := Val(Substr(Dtoc(MV_PAR01),4,2))
	
	@ Prow() + 2 , 18 Psay Alltrim(SM0->M0_CIDENT) + ", " + Substr(Dtoc(MV_PAR01),1,2) + " " + STR0037 + " " + mes01[__Mes] + STR0038 + Substr(Dtoc(MV_PAR01),7,2) //"de"###"..de....20"
	
	@ Prow() + 4 , 18 Psay "_________________________________________________________"
	
	@ Prow() + 2 , 22 Psay STR0039 //"(ASSINATURA DO REPRESENTANTE LEGAL DA EMPRESA)"
	
	********************************************************************************************************************************************************************
	********************************************************************************************************************************************************************
	********************************************************************************************************************************************************************
	
	nLin := 56
	
	If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
	
	@ nLin     , 25 Psay STR0040 //"T E R M O   D E   E N C E R R A M E N T O"
	
	@ Prow() + 2 , 14 Psay STR0020 + StrZero(MV_PAR03,6) + STR0021 //"Contem este Livro " ###  " folhas numeradas tipograficamente, de "
	            
	@ Prow() + 2 , 14 Psay STR0022 + StrZero(MV_PAR03,6) + STR0023  //"nro. 000001 ao nro. "######" ###" e servirแ para o lan็amento das "
	
	@ Prow() + 2 , 14 Psay STR0024 //"opera็๕es pr๓prias do estabelecimento do contribuinte abaixo "
	
	@ Prow() + 2 , 14 Psay STR0025 //"identificado: "
	
	@ Prow() + 2 , 14 Psay STR0027 + AllTrim(SM0->M0_NOMECOM) //"Nome do Estabelecimento.."
	
	@ Prow() + 2 , 14 Psay STR0028 + AllTrim(SM0->M0_ENDENT) //"Endereco do Estabelecimento.."//"Endereco do Estabelecimento.."
    
    @ Prow() + 2 , 14 Psay 	IF(!Empty(SM0->M0_COMPENT), STR0029 +Alltrim(SM0->M0_COMPENT)+ STR0030 +Alltrim(SM0->M0_BAIRENT)+ " - " +Alltrim(SM0->M0_CIDENT)+ " - " +Alltrim(SM0->M0_ESTENT), STR0030 +Alltrim(SM0->M0_BAIRENT)+ " - " +Alltrim(SM0->M0_CIDENT)+ " - " +Alltrim(SM0->M0_ESTENT))// "Compl.: " ### "Bairro: "
	
	@ Prow() + 2 , 14 Psay STR0032 +Substr(SM0->M0_CGC,1,2)+ "." +Substr(SM0->M0_CGC,3,3)+ "." +Substr(SM0->M0_CGC,6,3)+ "/" +Substr(SM0->M0_CGC,9,4)+ "-" +Substr(SM0->M0_CGC,13,2)//"C.G.C.M.F. nบ."
	
	@ Prow() + 2 , 14 Psay STR0033 + AllTrim(SM0->M0_INSC) //"Inscricao Estadual nบ."
	
	@ Prow() + 2 , 14 Psay STR0034 + IF(!EMPTY(MV_PAR06), Alltrim(MV_PAR06), "" )//"Inscricao Municipal (ISS) nบ:................................."
	
	@ Prow() + 2 , 14 Psay STR0035 + __cDist //"Distribuidora com a qual opera: "
	
	@ Prow() + 2 , 14 Psay STR0036 //"Capacidade nominal de armazenamento: "

	@ Prow() , 50 Psay MV_PAR05 PICTURE "@E 999,999,999"

	__Mes := Val(Substr(Dtoc(MV_PAR02),4,2))
	
	@ Prow() + 2 , 18 Psay Alltrim(SM0->M0_CIDENT) + ", " + Substr(Dtoc(MV_PAR02),1,2) + " " + STR0037 + " " + mes01[__Mes] + STR0038 + Substr(Dtoc(MV_PAR02),7,2) //"de"###"..de....20"
	
	@ Prow() + 4 , 18 Psay "_________________________________________________________"
	
	@ Prow() + 2 , 22 Psay STR0039 //"(ASSINATURA DO REPRESENTANTE LEGAL DA EMPRESA)"
	
	nLin := 8
	
	If nLin = 8
		Exit
	Endif
	
Enddo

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

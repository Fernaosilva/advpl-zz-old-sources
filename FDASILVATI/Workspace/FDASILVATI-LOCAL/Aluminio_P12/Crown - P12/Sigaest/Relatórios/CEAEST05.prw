#include "rwmake.ch"

User Function CEAEST05()

SetPrvt("TITULO,CDESC1,CDESC2,CDESC3,CSTRING,AORD")
SetPrvt("WNREL,ARETURN,NLASTKEY,CPERG,TAMANHO,NTIPO")
SetPrvt("CRODATXT,NCNTIMPR,CNOMARQ,CCOND,LI,M_PAG")
SetPrvt("APROD,NACMPRO,NACMLIB,NACMDIF,M->ZZ6_DATA,NPRODUC")
SetPrvt("NLIBER,NDIFER,I,")

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё CEAEST05 Ё Autor ЁMarion                 Ё Data Ё03/05/2006Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Producao x Liberacao diaria - CEA                          Ё╠╠
╠╠Ё          Ё Baseado no CCRLPRO.prw                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAEST                                                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁAlteraГЦo Ё Alterado o programa pelo Analista Alexandre J. Conselvan   Ё╠╠
╠╠Ё          Ё Troca o comando Set Print, alterado o caracters especiais  Ё╠╠
╠╠Ё          Ё para o anterlaime.                                         Ё╠╠
╠╠Ё          Ё Retirado comando IFDEF WINDOWS do programa .               Ё╠╠
╠╠Ё          Ё Estas alteraГЦo foi feita dia 25.11.2002.                  Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis obrigatorias dos programas de relatorio            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
titulo   := "Producao x Liberacao Diaria"
cDesc1   := " Emite listagem com a quantidade total produzida e liberada para  "
cDesc2   := " estoque.                                                         "
cDesc3   := "Rotina e RDMAKE."
cString  := "ZZ6"
aOrd     := 2
wnrel    := "CEAEST05"
aord 	 := {}
tamanho  := "M"
limite 	 := 132

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis padrao de todos os relatorios         				  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aReturn:= { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nLastKey:= 0
cPerg := "CCRDPR"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica as perguntas selecionadas                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para parametros                         Ё
//Ё mv_par01     // Mes/Ano De            			 Ё
//Ё mv_par02     // Mes/Ano Ate 				 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
pergunte(cPerg,.f.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Envia controle para a funcao SETPRINT                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,2,.T.,"M")
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
nLastKey:=IIf(LastKey()==27,27,nLastKey)
If nLastKey == 27
	Return
Endif
SetDefault(aReturn,cString)
nLastKey:=IIf(LastKey()==27,27,nLastKey)
If nLastKey == 27
	Return
Endif

RptStatus({|| C885Imp()})

Return(nil)


Static FUNCTION C885Imp()

/*

эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё C885IMP  Ё Autor Ё Rodrigo de A. SartorioЁ Data Ё 13/01/97 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Chamada do Relatorio                                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё CRWCRI   			                          Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis locais exclusivas deste programa                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Tamanho  := "G"
nTipo    := 18
cRodaTxt := "REGISTRO(S)"
nCntImpr := 18

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pega o nome do arquivo de indice de trabalho             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cNomArq := CriaTrab("",.F.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria o indice de trabalho                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//dbSelectArea("ZZ5")
//IndRegua("ZZ5",cNomArq,"ZZ5_FILIAL+DTOS(ZZ5_DATA)+ZZ5_TURNO+ZZ5_MAQ",,,"Selecionando Registros...")
//dbGoTop()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Condicao de Filtragem do SX5                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

cCond := 'ZZ5_FILIAL=="'+xFilial("ZZ5") //+'.And.'
//cCond :=cCond+ 'X5_TABELA=="'+"02 "

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis para controlar cursor de progressao     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//SetRegua(LastRec())

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa os codigos de caracter Comprimido/Normal da impressora Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nTipo  := 18 //IIF(aReturn[4]==1,18,15)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Contadores de linha e pagina                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
li := 80
m_pag := 1

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona o Arquivo de Cadastro Generico de Produtos na ordem correta.  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды


dbSelectArea("SD3")
dbSetOrder(6)

dbSelectArea("ZZ6")
dbGoTop()
dbSetOrder(1)

//-*
aPROD   := { }
nACMPRO := 0
nACMLIB := 0
nACMDIF := 0

//ALTERADO POR MARCOS CиSAR - CONCEITO EMPRESA FILIAL
_cFilial := ZZ6->ZZ6_FILIAL         
Do While !Eof() .AND. ZZ6->ZZ6_FILIAL = _cFilial  //Do While !Eof()
	If Subs(DTOC(ZZ6->ZZ6_DATA),4,5)>=mv_par01 .And. Subs(DTOC(ZZ6->ZZ6_DATA),4,5)<=mv_par02
		M->ZZ6_DATA := ZZ6->ZZ6_DATA
		nPRODUC := 0
		nLIBER  := 0
		nDIFER  := 0
		//-*
		Do While ZZ6->ZZ6_DATA == M->ZZ6_DATA
			nPRODUC := nPRODUC + ZZ6->ZZ6_QUANT
			DbSkip()
		Enddo
		//-*
		dbSelectArea("SD3")
		If DbSeek(xFilial("SD3")+DTOS(M->ZZ6_DATA))
			Do While SD3->D3_EMISSAO == M->ZZ6_DATA
  	           If SD3->D3_CF == "PR0" .AND. EMPTY(D3_ESTORNO)			
				 If EMPTY(SD3->D3_OP)
					DbSkip()
					Loop
				 Endif
				 //-*
				 nLIBER  := nLIBER + (SD3->D3_QUANT*1000)
			   Endif	 
		 	   DbSkip()
			Enddo
		Endif
		dbSelectArea("ZZ6")
		//-*
		nDIFER  := nPRODUC - nLIBER
		nACMPRO := nACMPRO + nPRODUC
		nACMLIB := nACMLIB + nLIBER
		nACMDIF := nACMDIF + nDIFER
		//-*
		AADD(aPROD,{STRZERO(DAY(M->ZZ6_DATA),2),nPRODUC,nACMPRO,nLIBER,nACMLIB,nDIFER,nACMDIF})
		//-*
	Else
		Dbskip()
	Endif
Enddo
//-*
If !Empty(aPROD)
	fCabec()
Endif

For I := 1 To Len(aPROD)
	If li >= 55
		@ li,001 PSay "______________________________________________________________________________________________"
		Eject
		fCabec()
	Endif
	//-*
	@ li,001 PSay "╨  "+aPROD[I,1]+" ╨ "+TRANSFORM(aPROD[I,2],"@E 999,999,999")+" ╨  "+TRANSFORM(aPROD[I,3],"@E 999,999,999")+" ╨ "+TRANSFORM(aPROD[I,4],"@E 999,999,999")+" ╨  "+TRANSFORM(aPROD[I,5],"@E 999,999,999")+" ╨ "+TRANSFORM(aPROD[I,6],"@E 999,999,999")+" ╨  "+TRANSFORM(aPROD[I,7],"@E 999,999,999")+" ╨"
	li:=li+1
Next
@ li,001 PSay "______________________________________________________________________________________________"
Eject

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Devolve as ordens originais do arquivo                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RetIndex("ZZ6")
//RetIndex("SZM")
Set Filter to

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Apaga indice de trabalho                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cNomArq :=cNomArq+ OrdBagExt()
Delete File &(cNomArq)

Set Device to Screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()


Return(nil)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cabecalho                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
// Substituido pelo assistente de conversao do AP6 IDE em 31/10/02 ==> Function fCabec
Static Function fCabec()
li:=0
@ li,001 PSay AVALIMP(80)
li:=li+1
@ li,001 PSay PADC("CROWN EMBALAGENS DA AMAZONIA LTDA.",80)
li:=li+2
If mv_par01 == mv_par02
	@ li,001 PSay PADC("CONTROLE DE PRODUCAO E LIBERACAO - MES: "+mv_par01,80)
Else
	@ li,001 PSay PADC("CONTROLE DE PRODUCAO E LIBERACAO - DE MES: "+mv_par01+" ATE MES: "+mv_par02,80)
Endif
li:=li+1
@ li,001 PSay "______________________________________________________________________________________________"
li:=li+1
@ li,001 PSay "╨ DIA ╨   PRODUCAO  ╨ PRODUCAO YTD ╨  LIBERACAO  ╨LIBERACAO YTD ╨  DIFERENCA  ╨DIFERENCA YTD ╨"
li:=li+1
@ li,001 PSay "______________________________________________________________________________________________"
li:=li+1
Return(nil)

//         1         2         3         4         5         6         7         8         9
//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//имммммкмммммммммммммкммммммммммммммкмммммммммммммкммммммммммммммкмммммммммммммкмммммммммммммм╩
//╨ DIA ╨   PRODUCAO  ╨ PRODUCAO YTD ╨  LIBERACAO  ╨LIBERACAO YTD ╨  DIFERENCA  ╨DIFERENCA YTD ╨
//лмммммнмммммммммммммнммммммммммммммнмммммммммммммнммммммммммммммнмммммммммммммнмммммммммммммм╧
//╨  XX ╨ 999.999.999 ╨  999.999.999 ╨ 999.999.999 ╨  999.999.999 ╨ 999.999.999 ╨  999.999.999 ╨
//хмммммймммммммммммммйммммммммммммммймммммммммммммйммммммммммммммймммммммммммммймммммммммммммм╪

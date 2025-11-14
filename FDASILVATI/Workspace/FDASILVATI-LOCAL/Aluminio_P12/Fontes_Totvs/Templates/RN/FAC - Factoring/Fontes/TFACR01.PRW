/*/ 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TFACR01  ³ Autor ³  Jose Choite Kita Jr  ³ Data ³ 03/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Termo aditivo + Nota Promissoria + Recibo de Quitacao      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Projeto Factoring                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function TFACR01()
ChkTemplate("FAC")



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros usados na rotina                   ³
//³ mv_par01         numero da operacao           ³
//³ mv_par02         Copias                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerg := "TFCR01"
GeraX1()
IF !Pergunte(cPerg,.T.)
	return
ENDIF



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString   	:= "LC8"
cTitulo		:= "Recibo, Termo aditivo e Bordero"
Wnrel		:= "TFACR01"
cDesc1  	:= "Emite Recibo, Termo aditivo e Bordero"
cDesc2  	:= ""
cDesc3  	:= ""
lHabilDict	:= .F.    // habilita dicionario
aOrdemIndex := NIL    // array ordem de indexacao
lHabilCompr := .T.    // habilita compressao
cTamRelato  := "P"    // "P"=80, "M"=132, "G"=220

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o Set Default                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aReturn                 := { "Branco ", 1,"Factoring", 2, 2, 1, "",1}
nLastKey                := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o Cabe‡alho do Relatorio                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCabec1		:= ""
cCabec2		:= ""
NomeProg	:= "TFACR01"
nTipo		:= 15
nLin 		:= 80
m_pag      	:= 01
lAbortPrint := .F.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia Controle Para a Funcao SETPRINT                             ³
//³   nome arq. = arq.principal / nome relat / perg. / 4 x descr.rel .³
//³   dicionario / compr.rel./tamanho                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WNREL := SetPrint(cString,NomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lHabilDict,aOrdemIndex,lHabilCompr,cTamRelato)

If nLastKey == 27
	Set Device to Screen
	Return
Endif

SetDefault(aReturn,cString)


If nLastKey == 27
	Set Device to Screen
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| CImp()},cTitulo)
Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ cImp     ³ Autor ³  Jose Choite Kita Jr  ³ Data ³ 02/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CImp()
Local RR :=0

IF aReturn[5]==1  // TELA
	cImpG   := space(5)
	cImpN   := ""
	cImpM   := ""
	cImpC   := ""
	
	cImpRet := ""
	cImpPai := ""
	cEject  := ""
	cImpNor := ""
	cImpN1  := ""
	cImpN0  := ""
ELSE
	//  MATRICIAL
	cImpG   := chr(18)+CHR(14)+chr(27)+CHR(69)
	cImpN   := chr(18)+CHR(20)+chr(27)+CHR(77)+chr(27)+CHR(70)
	cImpM   := chr(18)+chr(27)+CHR(80)+chr(15)
	cImpC   := chr(18)+chr(27)+CHR(80)+chr(15)
	
	cImpRet :=  ""
	cImpPai :=  ""
	cEject  :=  ""
	cImpNor := ""
	cImpN1  := chr(27)+CHR(69)
	cImpN0  := chr(27)+CHR(70)
ENDIF




dbSelectArea("LC8")
dbSetOrder(1)
if !dbSeek(xFilial("LC8")+MV_PAR01)
	MsgStop(OemToAnsi("Numero de Operacao não encontrada!"))
	Return
EndIf
DbSelectArea("SA2")
dbSetOrder(1)
dbSeek(xFilial("SA2")+LC8->LC8_CODCLI+LC8->LC8_LOJA)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ RECIBO DE QUITACAO                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nTotal := 0
cExtensot  :=  Extenso(LC8->LC8_VALOPE)+Replicate("*",208)
cExtensot1 :=  subs(cExtensot,001,75)
cExtensot2 :=  subs(cExtensot,076,75)
cExtensot3 :=  subs(cExtensot,11,75)
cExtensol  :=  Extenso(LC8->LC8_LIQPAG)+Replicate("*",208)
cExtensol1 :=  subs(cExtensol,001,75)
cExtensol2 :=  subs(cExtensol,076,75)
cExtensol3 :=  subs(cExtensol,151,75)


FOR RR := 1 TO mv_par02
	
	nLin := 0
	SETPRC(0,0)
	@nLin,00 PSAY " "
	
	nLin := 3
	
	@nLin++,00 PSAY cImpG+padc("RECIBO DE QUITACAO",44)
	nLin+=5
	@nLin++,000 PSAY cImpN+padl("R$ " + transform(LC8->LC8_LIQPAG,"@E 9,999,999.99" ),88)
	nLin+=6
	
	@nLin,00  PSAY "Recebemos de " + alltrim(SM0->M0_NOME)
	nLin+=2
	@nLin,00     PSAY "Importancia de "
	@nLin+=2,015 PSAY cExtensol1
	@nLin+=2,015 PSAY cExtensol2
	@nLin+=2,015 PSAY cExtensol3
	@nLin+=3,00  PSAY "correspondente ao liquido da operacao de Factoring por nos realizada, conforme Contrato de"
	@nLin+=2,00  PSAY "Fomento Mercantil e Aditivo em  anexo  pelo que da a Contratante a Contratada, plena, rasa"
	@nLin+=2,00  PSAY "e geral quitacao."
	nLin+=4
	@nLin++,00  PSAY PADl(alltrim(SM0->M0_CIDCOB) + "  " + Str(Day(ddatabase),2) + " de " + alltrim(MesExtenso(Month(ddatabase)))+" de "+alltrim(Str(Year(ddatabase))),88)
	nLin+=4
	@nLin++,000 PSAY PADC("________________________________________",88)
	@nLin++,000 PSAY PADC(alltrim(SA2->A2_NOME),88)
	nLin+=3
	
	@nLin++,000 PSAY PADC("________________________________________",88)
	@nLin++,000 PSAY PADC(alltrim("Testemunha"),88)
	nLin+=3
	
	@nLin++,000 PSAY PADC("________________________________________",88)
	@nLin++,000 PSAY PADC(alltrim("Testemunha"),88)
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ TERMO ADITIVO                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLin := 3
	@nLin++,00 PSAY cImpN+cImpN1+padc("Termo Aditivo ao contrato de fomento mercantil n. " + alltrim(SA2->A2_NUMCONT) +;
	" firmado em " + dtoc(SA2->A2_DATACON),88)
	@nLin++,00 PSAY cImpN+cImpN1+padc("do qual passa a fazer parte integrante",88)
	@nLin++,00 PSAY cImpN+cImpN1+padc("COMPRA DE CREDITOS. PAGAMENTO A VISTA",88)
	nLin+=2
	@nLin++,00 PSAY cImpN+cImpN1+"Vendedora - Contratante: " + SA2->A2_NOME
	@nLin++,00 PSAY cImpN+cImpN1+"Compradora - Contratada: " + SM0->M0_NOME
	nLin+=4
	@nLin,00 PSAY cImpN+cImpN0+"Titulos Discriminados no Bordero n. " + LC8->LC8_NUMOPE
	nLin+=2
	@nLin,00 PSAY "Quantidade de titulos: " + alltrim(STR(LC8->LC8_QTDDOC))
	nLin++
	@nLin,00 PSAY "Valor de face dos titulos"
	@nLin,47 PSAY transform(LC8->LC8_VALOPE,"@E 999,999,999.99")
	nLin++
	@nLin,00 PSAY "Valor de Compra"
	@nLin,47 PSAY transform(LC8->LC8_DSPATV,"@E 999,999,999.99")
	nLin++
	@nLin,00 PSAY "Valor de Ad-Valorem"
	@nLin,47 PSAY transform(LC8->LC8_VALADV,"@E 999,999,999.99")
	nLin++
	@nLin,00 PSAY "Valor de ISS"
	@nLin,47 PSAY transform(LC8->LC8_VALISS,"@E 999,999,999.99")
	nLin++
	@nLin,00 PSAY "Valor de IOF"
	@nLin,47 PSAY transform(LC8->LC8_VALIOF,"@E 999,999,999.99")
	nLin++
	@nLin,00 PSAY "Valor Adic. de IOF"
	@nLin,47 PSAY transform(LC8->LC8_VADIOF,"@E 999,999,999.99")
	nLin++
	@nLin,00 PSAY "Despesas"
	@nLin,47 PSAY transform(LC8->LC8_VALDSP+LC8->LC8_VALCPM,"@E 999,999,999.99")
	nLin++
	@nLin,00 PSAY "Valor do Liquido a Pagar a Contratante"
	@nLin,47 PSAY transform(LC8->LC8_LIQPAG,"@E 999,999,999.99")
	nLin+=2
	
	@nLin++,00 PSAY cExtensol1
	@nLin++,00 PSAY cExtensol2
	@nLin++,00 PSAY cExtensol3
	nLin+=2
	
	@nLin++,00 PSAY "O presente Instrumento Particular de Fomento Mercantil e formalizado ao amparo dos arts."
	@nLin++,00 PSAY "191 a 220, do Código Comercial e do art.1216 e seguintes do Codigo Civil e de acordo com"
	@nLin++,00 PSAY "as condicoes gerais estipuladas  no CONTRATO DE FOMENTO MERCANTIL CONVENCIONAL n. " + alltrim(SA2->A2_NUMCONT)
	@nLin++,00 PSAY "firmado  em  " + dtoc(SA2->A2_DATACON) + "  e no REGULAMENTO GERAL DAS OPERACOES"
	@nLin++,00 PSAY "DE FOMENTO MERCANTIL registrado no 1. cartorio de Títulos  e  Documentos - Brasilia  sob"
	@nLin++,00 PSAY "n.40762, em 22/03/2001, e depositadona  Secretaria  de Direito Economico  do  Ministerio"
	@nLin++,00 PSAY "da  Justiça, protocola MJ n. 08003000227199-22,  os quais a  CONTRATANTE  e a CONTRATADA"
	@nLin++,00 PSAY "ratificam em sua plenitude."
	@nLin++,00 PSAY "A CONTRATADA recebe,  neste ato,  a documentação  referente  aos titulos relacionados no"
	@nLin++,00 PSAY "preâmbulo deste instrumento,  responsabilizando-se  a  CONTRATANTE por sua legitimidade,"
	@nLin++,00 PSAY "legalidade e veracidade e ainda pela  recompra  de qualquer  dos títulos, ora negociados"
	@nLin++,00 PSAY "de acordo  com as clausulas  9, 10 e 12 do contrato acima referido."
	@nLin++,00 PSAY "Por este instrumento acertam a remuneração pelos serviços que a  CONTRATADA deve prestar"
	@nLin++,00 PSAY "à CONTRATANTE, conforme se demonstra a seguir:"
	nLin+=3
	@nLin++,00 PSAY PADl(alltrim(SM0->M0_CIDCOB) + "  " + Str(Day(ddatabase),2) + " de " + alltrim(MesExtenso(Month(ddatabase)))+" de "+alltrim(Str(Year(ddatabase))),88)
	nLin+=3
	
	@nLin++,000 PSAY PADC("________________________________________",88)
	@nLin++,000 PSAY PADC(alltrim(SA2->A2_NOME),88)
	nLin+=2
	
	@nLin++,000 PSAY PADC("________________________________________",88)
	@nLin++,000 PSAY PADC(alltrim(SM0->M0_NOME),88)
	EJECT
	
	
	
	nLin := 90
	m_pag := 1
	DbSelectArea("LC8")
	While !Eof() .and. xFilial("LC8")==LC8->LC8_FILIAL
		
		ImpCab()
		
		DbSelectArea("LCA")
		dbseek(xFilial("LCA")+LC8->LC8_NUMOPE)
		
		While !Eof() .and. LC8->LC8_NUMOPE == LCA->LCA_NUMOPE .and. xFilial("LCA")==LCA->LCA_FILIAL
			
			
			@ nLin,000 Psay alltrim(LCA->LCA_NUMDOC)+if(LCA->LCA_PARDOC#" ","-"+LCA->LCA_PARDOC,"")
			@ nLin,010 Psay LCA->LCA_VENCRE
			@ nLin,022 Psay transform(LCA->LCA_CGCSAC,"@R 99.999.999/9999-99") + "  " + Substr(POSICIONE("SA1",1,XFILIAL("SA1")+LCA->LCA_CGCSAC,"A1_NOME"),1,29)
			@ nLin,073 Psay transform(LCA->LCA_VALDOC,"@E 999,999,999.99")
			@ nLin,090 Psay LCA->LCA_CODBCO + "-" + substr(POSICIONE("SA6",1,XFILIAL("SA6")+LCA->LCA_CODBCO,"A6_NOME"),1,23)
			nLin++
			
			DbSelectArea("LCA")
			dbSkip()
			
			IF nLin > 60
				@ nLin,00 PSAY "Continua na proxima pagina ..."
				ImpCab()
			ENDIF
		Enddo
		@ nLin,00 Psay replicate("-",117)
		nLin := nLin + 1
		exit
		
	Enddo
	@ nLin,000 Psay "Total " + transform(LC8->LC8_VALOPE,"@e 999,999,999.99")
	@ nLin,090 Psay "Liq.Liberado " + transform(LC8->LC8_LIQPAG,"@E 999,999,999.99")
	nLin+=5
	@nLin++,00 PSAY PADl(alltrim(SM0->M0_CIDCOB) + "  " + Str(Day(ddatabase),2) + " de " + alltrim(MesExtenso(Month(ddatabase)))+" de "+alltrim(Str(Year(ddatabase))),117)
	nLin+=5
	@nLin++,000 Psay PADC(replicate("_",40),117)
	@nLin++,000 PSAY PADC(alltrim(SA2->A2_NOME),117)
	nLin+=5
	@nLin++,000 Psay PADC(replicate("_",40),117)
	@nLin++,000 PSAY PADC(alltrim(SM0->M0_NOME),117)
NEXT
EJECT


SET DEVICE TO SCREEN
If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()
RETURN



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TFACR01  ³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 03/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime Cabecalho                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Projeto Factoring                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ImpCab()
IF m_pag # 1
	EJECT
ENDIF
SETPRC(0,0)
nLin := 3

@ nLin,00 Psay cImpM+'Bordero N. ' + LC8->LC8_NUMOPE
@nLin,110 PSAY "Pagina " + str(m_pag++,3)
nLin +=2
IF m_pag == 2 // Esta imprimindo a 1, mas já incrementou  a pagina
	@ nLin++,00 Psay 'Empresa..: ' + SA2->A2_NOME
	@ nLin++,00 Psay 'CGC/CPF..: ' + transform(SA2->A2_CGC,"@R 99.999.999/9999-99")
	@ nLin++,00 Psay 'Endereco.: ' + SA2->A2_END + "  -  "  + SA2->A2_BAIRRO
	@ nLin,00 Psay Transform(SA2->A2_CEP,"@R 99.999-999") + '  ' + ALLTRIM(SA2->A2_MUN) + "-"  + SA2->A2_EST
	nLin +=3
	@ nLin++,00 Psay "Relacao de Titulos Enviados para negocio em " + DTOC(LC8->LC8_DATOPE)
ENDIF
@ nLin++,00 Psay replicate("-",117)
//          1         2         3         4         5         6         7         8         9         1         2         3
//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
@ nLin++,00 Psay "Titulo    Vencimento  Sacado                                               Valor Titulo   Carteira"
@ nLin,00 Psay replicate("-",117)
nLin++
RETURN




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraX1   ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas inclu¡ndo-as caso n„o existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraX1()
Local aArea := GetArea()

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)

PutSx1(cPerg,"01","Operacao","Operacao","Operacao","mv_ch1","C",6,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"02","Qtde de Copias     ?","Qtde de Copias     ?","Qtde de Copias     ?","mv_ch2","N",1,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","","","","")

RestArea(aArea)
Return



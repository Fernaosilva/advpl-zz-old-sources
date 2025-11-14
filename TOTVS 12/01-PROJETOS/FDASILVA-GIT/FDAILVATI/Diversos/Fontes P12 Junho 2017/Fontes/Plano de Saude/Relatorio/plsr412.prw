#include "plsr410.ch"
#include "PROTHEUS.CH"

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё PLSR410  Ё Autor Ё Wagner Mobile Costa   Ё Data Ё 06.06.03 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Relatorio para entrega do SIP                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PLSR410(void)                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLSR412()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL CbCont,cabec1,cabec2,cabec3,nPos,wnrel,lEnd
LOCAL tamanho	:= "M"
LOCAL titulo	:= STR0001 //"RESUMO MENSAL PARA ENTREGA DO S.I.P"
LOCAL cDesc1	:= STR0002 //"Ira imprimir a relatorio demonstrativo para entrega de dados a ANS."
LOCAL cDesc2	:= STR0003 //"Para emissao do relatorio И necessario execucao da rotina para"
LOCAL cDesc3	:= STR0004 //"geracao do acumulado mensal."
Local aArea		:= GetArea()

PRIVATE cPerg		:= "PLR412"
PRIVATE aReturn  := { STR0005, 1,STR0006, 2, 2, 1, "", 1 } //"Zebrado"###"Administracao"
PRIVATE aLinha	 := { }
PRIVATE nomeprog := "PLSR412",nLastKey := 0
PRIVATE nQtdBen  := 0  
PRIVATE nTaxMor  := 0
PRIVATE nCoeMor  := 0
Private nDiasPer := 0
Private aAnexo3		:={}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Altera o Set Epch para 1910...                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nEpoca := SET( 5,1910)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Objetos utilizados na impressao grafica                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private oFont07,oFont08n, oFont10, oFont10n, oFont12,oFont12n
Private oFont15,oFont15n, oFont21n,oFont16n
Private oPrint

oFont07		:= TFont():New("Tahoma",07,07,,.F.,,,,.T.,.F.)
oFont08n	:= TFont():New("Tahoma",08,08,,.T.,,,,.T.,.F.)		//negrito
oFont08Pd 	:= TFont():New("Tahoma",08,08,,.F.,,,,.T.,.F.)		//Font padrao utilizado para impressao de detalhe
oFont08 	:= TFont():New("Tahoma",08,08,,.F.,,,,.T.,.F.)	
oFont09		:= TFont():New("Tahoma",09,09,,.F.,,,,.T.,.F.)                
oFont09Pd 	:= TFont():New("Tahoma",09,09,,.F.,,,,.T.,.F.)		//Font padrao utilizado para impressao de detalhe
oFont10Pd 	:= TFont():New("Tahoma",10,10,,.F.,,,,.T.,.F.)		//Font padrao utilizado para impressao de detalhe
oFont10n	:= TFont():New("Tahoma",10,10,,.T.,,,,.T.,.F.)		//negrito 
oFont12		:= TFont():New("Tahoma",12,12,,.F.,,,,.T.,.F.)		//Normal s/negrito
oFont12n	:= TFont():New("Tahoma",12,12,,.T.,,,,.T.,.F.)		//Negrito
oFont15 	:= TFont():New("Tahoma",15,15,,.F.,,,,.T.,.F.)		
oFont15n	:= TFont():New("Tahoma",15,15,,.T.,,,,.T.,.F.)		//Negrito
oFont21n	:= TFont():New("Tahoma",21,21,,.T.,,,,.T.,.T.)      	//Negrito
oFont16n	:= TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)        //Negrito

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ajusta perguntas                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1()
If  ! pergunte(cPerg,.T.)
	Return .F.
Endif
cMesDe   := mv_par01
cAnoDe   := mv_par02
cMesAt   := mv_par03
cAnoAt   := mv_par04
cGrupo   := mv_par05
cOper    := mv_par06
nAglut	 := mv_par07
nRes	 := mv_par08
cAnoMesDe:= cAnoDe + cMesDe
cAnoMesAt:= cAnoAt + cMesAt
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Funcao SetPrint...                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
wnrel:="PLSR410"            											//--Nome Default do relatorio em Disco
wnrel:=SetPrint("BDZ",wnrel,,@Titulo,cDesc1,cDesc2,cDesc3,.F.,{},.F.,tamanho)
If  nLastKey = 27
	Set Filter To
	Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Objeto para impressao grafica...                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint 	:= TMSPrinter():New(STR0007) //"Resumo mensal para entrega do SIP a ANS"   

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁVerifica se as configuracoes de impressora foram definidas para Ё
//Ёque o objeto possa ser trabalhado.                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !(oPrint:IsPrinterActive())
     Aviso("Impressora","As configuraГУes da impressora nЦo foram encontradas. Por favor, verifique as configuraГУes para utilizar este relatСrio. ",{"OK"})   //"Impressora"###"As configuraГУes da impressora nЦo foram encontradas. Por favor, verifique as configuraГУes para utilizar este relatСrio. "
     oPrint:Setup()
     Return (.F.)
EndIf

oPrint	:SetPortrait()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa relatorio...                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RptStatus({|lEnd| R412A1Imp(@lEnd,wnRel,"BDZ")},Titulo)
If nRes = 2
	RptStatus({|lEnd| R412A1RImp(@lEnd,wnRel,"BDZ")},Titulo)
EndIf
RptStatus({|lEnd| R412A2Imp(@lEnd,wnRel,"BDZ")},Titulo)
RptStatus({|lEnd| R412A3Imp(@lEnd,wnRel,"BDZ")},Titulo)
RptStatus({|lEnd| R412A4Imp(@lEnd,wnRel,"BDZ")},Titulo)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Visualiza impressao grafica antes de imprimir...                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:Preview()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Restaura ambiente...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SET(5,nEpoca)
RestArea( aArea)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do programa...                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё R412A1IMPЁ Autor Ё Wagner Mobile Costa   Ё Data Ё 06/06/03 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Chamada do Relatorio                                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PLSR412                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function R412A1Imp(lEnd,wnRel,cString)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private cFileLogo		:= ""
Private cStartPath 		:= alltrim(GetSrvProfString("Startpath",""))
Private nLinMax			:= 3150									//-- Numero maximo de Linhas
Private nColMax			:= 2350									//-- Numero maximo de Colunas
Private nColIni			:= 50                                   //-- Coluna Lateral (inicial) Esquerda
Private li 				:= 30 									//-- Contador de Linhas
Private nLin          	:= 0  									//-- Contador de Linhas
Private nLi8			:= 0
Private cFiltro			:= ""
Private cPicCusto 		:= PesqPict("BDZ", "BDZ_CUSTO")
Private cPicRecupe 		:= PesqPict("BDZ", "BDZ_RECUPE")
Private nBDZ_VIDAS		:= 0
Private nBDZ_EVENTO 	:= 0
Private nBDZ_CUSTO		:= 0
Private nBDZ_RECUPE		:= 0
Private nObitoMat		:= 0	// Numero de obitos por causa materna
Private nPaciObst		:= 0	// Pacientes ingressos obstrecia
Private nNasciVivo		:= 0	// Numero de nascidos vivos
Private nTmm			:= 0	// (Obitos por causa materna * 100000 - Pacientes obstrecia BE4_TIPINT = '3' e BIY_CLSMAT = '1' ) / Pacientes obstrecia BE4_TIPINT = '3'
Private nCmm 			:= 0	// (Obitos por causa materna * 100000) / Nascidos vivos (BE4_TIPINT = '3' e BIY_CLSNAT = '1')
Private nTotExpos		:= 0	// Total Expostos
If  right(cStartPath,1) <> "\"
    cStartPath += "\"
Endif    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona indices                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BF0->(DbSetOrder(1)) 	// Natureza de Saude
BA0->(DbSetOrder(1))  // Operadora
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona arquivos                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA0->(DbSeek(xFilial("BA0")+ cOper)) // Operadora
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Conta registros                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := 	" SELECT COUNT(*) QTD "
cFiltro += " FROM " + RetSqlName("BDZ") 
cFiltro += " WHERE BDZ_FILIAL = '"  + xFilial("BDZ") + "' AND " 
cFiltro +=       " BDZ_CODOPE = '"  + cOper   + "' AND " 
cFiltro +=       " BDZ_GRUGEN = '"  + cGrupo  + "' AND " 
cFiltro +=       " BDZ_ANOMES >= '" + cAnoMesDe + "' AND "
cFiltro +=       " BDZ_ANOMES <= '" + cAnoMesAt + "' AND "
cFiltro +=		 " BDZ_STATUS IN ('I','P') AND BDZ_CODIGO <> '       ' AND "
cFiltro +=       " D_E_L_E_T_ = ' ' "

PLSQuery(cFiltro,"BDZQRY")
nQtd := BDZQRY->QTD
SetRegua(nQtd)
BDZQRY->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona registros...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

If nAglut <> 2
	cFiltro := 	"SELECT BDZ_FILIAL,BDZ_CODOPE,BDZ_GRUGEN,BDZ_CODIGO, "
	cFiltro +=  	"BDZ_TIPPLA,BDZ_GRUBEN,SUM(BDZ_QTDBEN) BDZ_QTDBEN, "
	cFiltro +=  	"SUM(BDZ_TXMORT) BDZ_TXMORT,SUM(BDZ_CFMORT) BDZ_CFMORT, "
	cFiltro +=  	"MAX(BDZ_VIDAS) BDZ_VIDAS,SUM(BDZ_EVENTO) BDZ_EVENTO, "
	cFiltro +=  	"SUM(BDZ_CUSTO) BDZ_CUSTO,SUM(BDZ_RECUPE) BDZ_RECUPE "
	cFiltro += " FROM " + RetSqlName("BDZ") 
	cFiltro += " WHERE BDZ_FILIAL = '"  + xFilial("BDZ") + "' AND " 
	cFiltro +=       " BDZ_CODOPE = '"  + cOper   + "' AND " 
	cFiltro +=       " BDZ_GRUGEN = '"  + cGrupo  + "' AND " 
	cFiltro +=       " BDZ_ANOMES >= '" + cAnoMesDe + "' AND "
	cFiltro +=       " BDZ_ANOMES <= '" + cAnoMesAt + "' AND "
	cFiltro +=		 " ((BDZ_STATUS IN ('I','P') AND BDZ_CODIGO <> '       ') OR (BDZ_STATUS IN ('S','G'))) AND "
	cFiltro +=       " D_E_L_E_T_ <> '*' "
	cFiltro += "GROUP BY BDZ_FILIAL,BDZ_CODOPE,BDZ_GRUGEN,BDZ_CODIGO,BDZ_TIPPLA,BDZ_GRUBEN "
	cFiltro += "ORDER BY BDZ_TIPPLA, BDZ_GRUBEN, BDZ_CODIGO "
Else
	cFiltro := 	"SELECT * FROM ( "
	cFiltro += 	"SELECT BDZ_FILIAL,BDZ_CODOPE,BDZ_GRUGEN,BDZ_CODIGO, "
	cFiltro +=  	"BDZ_TIPPLA,'4' BDZ_GRUBEN,SUM(BDZ_QTDBEN) BDZ_QTDBEN, "
	cFiltro +=  	"SUM(BDZ_TXMORT) BDZ_TXMORT,SUM(BDZ_CFMORT) BDZ_CFMORT, "
	cFiltro +=  	"MAX(BDZ_VIDAS) BDZ_VIDAS,SUM(BDZ_EVENTO) BDZ_EVENTO, "
	cFiltro +=  	"SUM(BDZ_CUSTO) BDZ_CUSTO,SUM(BDZ_RECUPE) BDZ_RECUPE "
	cFiltro += " FROM " + RetSqlName("BDZ") 
	cFiltro += " WHERE BDZ_FILIAL = '"  + xFilial("BDZ") + "' AND " 
	cFiltro +=       " BDZ_CODOPE = '"  + cOper   + "' AND " 
	cFiltro +=       " BDZ_GRUGEN = '"  + cGrupo  + "' AND " 
	cFiltro +=       " BDZ_ANOMES >= '" + cAnoMesDe + "' AND "
	cFiltro +=       " BDZ_ANOMES <= '" + cAnoMesAt + "' AND "
	cFiltro +=		 " ((BDZ_STATUS IN ('I','P') AND BDZ_CODIGO <> '       ') OR (BDZ_STATUS IN ('S','G'))) AND "
	cFiltro +=		 " BDZ_GRUBEN IN ('1','2')  AND "
	cFiltro +=       " D_E_L_E_T_ <> '*' "
	cFiltro += "GROUP BY BDZ_FILIAL,BDZ_CODOPE,BDZ_GRUGEN,BDZ_CODIGO,BDZ_TIPPLA "
	cFiltro += "UNION "
	cFiltro += 	"SELECT BDZ_FILIAL,BDZ_CODOPE,BDZ_GRUGEN,BDZ_CODIGO, "
	cFiltro +=  	"BDZ_TIPPLA,BDZ_GRUBEN,SUM(BDZ_QTDBEN) BDZ_QTDBEN, "
	cFiltro +=  	"SUM(BDZ_TXMORT) BDZ_TXMORT,SUM(BDZ_CFMORT) BDZ_CFMORT, "
	cFiltro +=  	"MAX(BDZ_VIDAS) BDZ_VIDAS,SUM(BDZ_EVENTO) BDZ_EVENTO, "
	cFiltro +=  	"SUM(BDZ_CUSTO) BDZ_CUSTO,SUM(BDZ_RECUPE) BDZ_RECUPE "
	cFiltro += " FROM " + RetSqlName("BDZ") 
	cFiltro += " WHERE BDZ_FILIAL = '"  + xFilial("BDZ") + "' AND " 
	cFiltro +=       " BDZ_CODOPE = '"  + cOper   + "' AND " 
	cFiltro +=       " BDZ_GRUGEN = '"  + cGrupo  + "' AND " 
	cFiltro +=       " BDZ_ANOMES >= '" + cAnoMesDe + "' AND "
	cFiltro +=       " BDZ_ANOMES <= '" + cAnoMesAt + "' AND "
	cFiltro +=		 " ((BDZ_STATUS IN ('I','P') AND BDZ_CODIGO <> '       ') OR (BDZ_STATUS IN ('S','G'))) AND "
	cFiltro +=		 " BDZ_GRUBEN NOT IN ('1','2')  AND "
	cFiltro +=       " D_E_L_E_T_ <> '*' "
	cFiltro += "GROUP BY BDZ_FILIAL,BDZ_CODOPE,BDZ_GRUGEN,BDZ_CODIGO,BDZ_TIPPLA,BDZ_GRUBEN "
	cFiltro += ") AS X ORDER BY BDZ_TIPPLA, BDZ_GRUBEN, BDZ_CODIGO "
EndIf
cFiltro := ChangeQuery(cFiltro)
PLSQuery(cFiltro,"BDZQRY")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  BDZQRY->(eof())
    msgalert("Nao existem informacoes para os parametros informados. Verifique.") // mudar para str????
    BDZQRY->(DbCloseArea())
    Return
Endif
If nAglut <> 2
	nQtdBen := BDZQRY->BDZ_QTDBEN
Else
	nQtdBen := SomaVidas(BDZQRY->BDZ_CODIGO,BDZQRY->BDZ_TIPPLA,BDZQRY->BDZ_GRUBEN,"1")
EndIf
nTaxMor := BDZQRY->BDZ_TXMORT
nCoeMor := BDZQRY->BDZ_CFMORT
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressao...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:SetPortrait()		//--Modo retrato
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
P412A1CAB()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva campos de controle de quebra de pagina     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cChaAnt := BDZQRY->BDZ_TIPPLA + BDZQRY->BDZ_GRUBEN
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa BDZ-Resumo SIP                          	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! BDZQRY->(Eof())
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Movimenta regua                                  	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    IncRegua()
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Verifica salto de pagina                         	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If  cChaAnt <> BDZQRY->BDZ_TIPPLA + BDZQRY->BDZ_GRUBEN
        nLin := 80
    Endif
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Alimenta nro de beneficiarios...                   	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If val( BDZQRY->BDZ_CODIGO) = 0 .or. val( BDZQRY->BDZ_CODIGO) = 1
		If nAglut <> 2
			nQtdBen := BDZQRY->BDZ_QTDBEN
		Else
			nQtdBen := SomaVidas(BDZQRY->BDZ_CODIGO,BDZQRY->BDZ_TIPPLA,BDZQRY->BDZ_GRUBEN,"1")
		EndIf
		nTaxMor := BDZQRY->BDZ_TXMORT
		nCoeMor := BDZQRY->BDZ_CFMORT
    Endif
    If  nLin > 40
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Finaliza a pagina                                 	                     Ё
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        oPrint:EndPage()
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Imprime cabecalho                                 	                     Ё
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        P412A1CAB()
    Endif
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Salva campos de controle de quebra de pagina     	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    cChaAnt := BDZQRY->BDZ_TIPPLA + BDZQRY->BDZ_GRUBEN
    
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Posiciona BF0                                    	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If BF0->(DbSeek(xFilial() + cGrupo + BDZQRY->BDZ_CODIGO))
		If BF0->BF0_IMPRIM <> "1"
	    	BDZQRY->(DbSkip())
	    	Loop
	    Endif
    Else
    	BDZQRY->(DbSkip())
    	Loop
    Endif

    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Imprime linha de detalhe                         	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	oPrint:Box(Li, 666,Li+50,1044)
	oPrint:Box(Li, 1044,Li+50,1404)
	oPrint:Box(Li, 1404,Li+50,1800)

	oPrint:say(li , nColIni, AllTrim(BDZQRY->BDZ_CODIGO) + " " + BF0->BF0_DESCRI, oFont09Pd)
    If  empty(BF0->BF0_TIPGUI) .or. ;
        BF0->BF0_TIPGUI $ "00,01,14,15" 
    	If BF0->BF0_NIVEL $ "1,2" 
    		cVidas := SomaVidas(BF0->BF0_CODIGO,BDZQRY->BDZ_TIPPLA,BDZQRY->BDZ_GRUBEN,"2")
    	Else
    		cVidas := Trans(BDZQRY->BDZ_VIDAS , "@E 999999.99")
    	EndIf
    	oPrint:say(li ,  864, cVidas , oFont09Pd)
    Endif
	oPrint:say(li , 1224, Trans(BDZQRY->BDZ_EVENTO, "@E 9999999"), oFont09Pd)	
    If  empty(BF0->BF0_TIPGUI) .or. ;
        BF0->BF0_TIPGUI $ "00,01,14,15"
    	oPrint:say(li , 1512, Trans(BDZQRY->BDZ_CUSTO , cPicCusto)   , oFont09Pd)	
	    oPrint:say(li , 2034, Trans(BDZQRY->BDZ_RECUPE, cPicRecupe)  , oFont09Pd)	
	Endif

	li +=50
	oPrint:line(li,nColIni - 20,li, nColMax)
	
	nLin++
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Acessa proximo registro                          	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BDZQRY->(DbSkip())
EndDo

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Finaliza a pagina                                 	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:EndPage()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo de trabalho                         	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BDZQRY->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                    	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return .t.

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁR412A1RIMPЁ Autor Ё Wagner Mobile Costa   Ё Data Ё 06/06/03 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Chamada do Relatorio                                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PLSR412                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function R412A1RImp(lEnd,wnRel,cString)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private cFileLogo		:= ""
Private cStartPath 		:= alltrim(GetSrvProfString("Startpath",""))
Private nLinMax			:= 3150									//-- Numero maximo de Linhas
Private nColMax			:= 2350									//-- Numero maximo de Colunas
Private nColIni			:= 50                                   //-- Coluna Lateral (inicial) Esquerda
Private li 				:= 30 									//-- Contador de Linhas
Private nLin          	:= 0  									//-- Contador de Linhas
Private nLi8			:= 0
Private cFiltro			:= ""
Private cPicCusto 		:= PesqPict("BDZ", "BDZ_CUSTO")
Private cPicRecupe 		:= PesqPict("BDZ", "BDZ_RECUPE")
Private nBDZ_VIDAS		:= 0
Private nBDZ_EVENTO 	:= 0
Private nBDZ_CUSTO		:= 0
Private nBDZ_RECUPE		:= 0
Private nObitoMat		:= 0	// Numero de obitos por causa materna
Private nPaciObst		:= 0	// Pacientes ingressos obstrecia
Private nNasciVivo		:= 0	// Numero de nascidos vivos
Private nTmm			:= 0	// (Obitos por causa materna * 100000 - Pacientes obstrecia BE4_TIPINT = '3' e BIY_CLSMAT = '1' ) / Pacientes obstrecia BE4_TIPINT = '3'
Private nCmm 			:= 0	// (Obitos por causa materna * 100000) / Nascidos vivos (BE4_TIPINT = '3' e BIY_CLSNAT = '1')
Private nTotExpos		:= 0	// Total Expostos
If  right(cStartPath,1) <> "\"
    cStartPath += "\"
Endif    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona indices                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BF0->(DbSetOrder(1)) 	// Natureza de Saude
BA0->(DbSetOrder(1))  // Operadora
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona arquivos                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA0->(DbSeek(xFilial("BA0")+ cOper)) // Operadora
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Conta registros                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := 	" SELECT COUNT(*) QTD "
cFiltro += " FROM " + RetSqlName("BDZ") 
cFiltro += " WHERE BDZ_FILIAL = '"  + xFilial("BDZ") + "' AND " 
cFiltro +=       " BDZ_CODOPE = '"  + cOper   + "' AND " 
cFiltro +=       " BDZ_GRUGEN = '"  + cGrupo  + "' AND " 
cFiltro +=       " BDZ_ANOMES >= '" + cAnoMesDe + "' AND "
cFiltro +=       " BDZ_ANOMES <= '" + cAnoMesAt + "' AND "
cFiltro +=		 " BDZ_STATUS IN ('I','P') AND BDZ_CODIGO <> '       ' AND "
cFiltro +=       " D_E_L_E_T_ = ' ' "

PLSQuery(cFiltro,"BDZQRY")
nQtd := BDZQRY->QTD
SetRegua(nQtd)
BDZQRY->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona registros...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

cFiltro := 	"SELECT BDZ_FILIAL,BDZ_CODOPE,BDZ_GRUGEN,BDZ_CODIGO, BDZ_GRUBEN, "
cFiltro +=  	"SUM(BDZ_QTDBEN) BDZ_QTDBEN, "
cFiltro +=  	"SUM(BDZ_TXMORT) BDZ_TXMORT,SUM(BDZ_CFMORT) BDZ_CFMORT, "
cFiltro +=  	"MAX(BDZ_VIDAS) BDZ_VIDAS,SUM(BDZ_EVENTO) BDZ_EVENTO, "
cFiltro +=  	"SUM(BDZ_CUSTO) BDZ_CUSTO,SUM(BDZ_RECUPE) BDZ_RECUPE "
cFiltro += " FROM " + RetSqlName("BDZ")+", "+RetSqlName("BF0")
cFiltro += " WHERE BDZ_FILIAL = '"  + xFilial("BDZ") + "' AND " 
cFiltro +=       " BDZ_CODOPE = '"  + cOper   + "' AND " 
cFiltro +=       " BDZ_GRUGEN = '"  + cGrupo  + "' AND " 
cFiltro +=       " BDZ_ANOMES >= '" + cAnoMesDe + "' AND "
cFiltro +=       " BDZ_ANOMES <= '" + cAnoMesAt + "' AND "
cFiltro +=		 " BDZ_STATUS IN ('I','P') AND BDZ_CODIGO <> '       ' AND "
//cFiltro +=       " BDZ_TIPPLA NOT IN ('8','9') AND "
cFiltro +=       RetSqlName("BDZ") +".D_E_L_E_T_ <> '*'  AND "
cFiltro +=       " BF0_FILIAL = '"+xFilial("BF0")+"' AND "
cFiltro +=       " BF0_GRUGEN = BDZ_GRUGEN AND "
cFiltro +=       " BF0_CODIGO = BDZ_CODIGO AND "
//cFiltro +=       " BF0_NIVEL IN ('1','2') AND "
cFiltro +=       RetSqlName("BF0")+".D_E_L_E_T_ <> '*' "
cFiltro += "GROUP BY BDZ_FILIAL,BDZ_CODOPE,BDZ_GRUGEN,BDZ_CODIGO, BDZ_GRUBEN "
cFiltro += "ORDER BY BDZ_GRUBEN, BDZ_CODIGO  "
cFiltro := ChangeQuery(cFiltro)
PLSQuery(cFiltro,"BDZQRY")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  BDZQRY->(eof())
    msgalert("Nao existem informacoes para os parametros informados. Verifique.") // mudar para str????
    BDZQRY->(DbCloseArea())
    Return
Endif
nQtdBen := BDZQRY->BDZ_QTDBEN
nTaxMor := BDZQRY->BDZ_TXMORT
nCoeMor := BDZQRY->BDZ_CFMORT
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressao...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:SetPortrait()		//--Modo retrato
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
P412A1RCAB()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva campos de controle de quebra de pagina     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cChaAnt := BDZQRY->BDZ_GRUBEN
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa BDZ-Resumo SIP                          	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! BDZQRY->(Eof())
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Movimenta regua                                  	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    IncRegua()
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Verifica salto de pagina                         	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If  cChaAnt <> BDZQRY->BDZ_GRUBEN
        nLin := 80
    Endif
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Alimenta nro de beneficiarios...                   	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If val( BDZQRY->BDZ_CODIGO) = 0 .or. val( BDZQRY->BDZ_CODIGO) = 1
		nQtdBen := BDZQRY->BDZ_QTDBEN
		nTaxMor := BDZQRY->BDZ_TXMORT
		nCoeMor := BDZQRY->BDZ_CFMORT
    Endif
    If  nLin > 40
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Finaliza a pagina                                 	                     Ё
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        oPrint:EndPage()
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Imprime cabecalho                                 	                     Ё
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        P412A1RCAB()
    Endif
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Salva campos de controle de quebra de pagina     	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    cChaAnt := BDZQRY->BDZ_GRUBEN
    
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Posiciona BF0                                    	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If BF0->(DbSeek(xFilial() + cGrupo + BDZQRY->BDZ_CODIGO))
		If BF0->BF0_IMPRIM <> "1"
	    	BDZQRY->(DbSkip())
	    	Loop
	    Endif
    Else
    	BDZQRY->(DbSkip())
    	Loop
    Endif

    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Imprime linha de detalhe                         	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	oPrint:Box(Li, 666,Li+50,1044)
	oPrint:Box(Li, 1044,Li+50,1404)
	oPrint:Box(Li, 1404,Li+50,1800)

	oPrint:say(li , nColIni, AllTrim(BDZQRY->BDZ_CODIGO) + " " + BF0->BF0_DESCRI, oFont09Pd)
    If  empty(BF0->BF0_TIPGUI) .or. ;
        BF0->BF0_TIPGUI $ "00,01,14,15" 
    	oPrint:say(li ,  864, Trans(BDZQRY->BDZ_VIDAS , "@E 999999.99"), oFont09Pd)
    Endif
	oPrint:say(li , 1224, Trans(BDZQRY->BDZ_EVENTO, "@E 9999999"), oFont09Pd)	
    If  empty(BF0->BF0_TIPGUI) .or. ;
        BF0->BF0_TIPGUI $ "00,01,14,15"
    	oPrint:say(li , 1512, Trans(BDZQRY->BDZ_CUSTO , cPicCusto)   , oFont09Pd)	
	    oPrint:say(li , 2034, Trans(BDZQRY->BDZ_RECUPE, cPicRecupe)  , oFont09Pd)	
	Endif

	li +=50
	oPrint:line(li,nColIni - 20,li, nColMax)
	
	nLin++
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Acessa proximo registro                          	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BDZQRY->(DbSkip())
EndDo

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Finaliza a pagina                                 	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:EndPage()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo de trabalho                         	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BDZQRY->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                    	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return .t.


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё P412A1CABЁ Autor Ё Angelo Sperandio      Ё Data Ё 27/01/04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Imprime cabecalho                                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё P412A1CAB()                                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё Nenhum                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ Nenhum                                                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function P412A1CAB()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicia nova pagina de impressao                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:StartPage() 			//--Inicia uma nova pagina
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Box Principal...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:Box( 030,030,nLinMax, nColMax )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega e Imprime Logotipo da Empresa...                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
fLogoEmp(@cFileLogo)
oPrint:Line(30,50,30,nColMax)
If  File(cFilelogo)
	oPrint:SayBitmap(080,50, cFileLogo,400,090) 		//-- Tem que estar abaixo do RootPath
Endif 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Nome da Operadora...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cDet := ""
oPrint:say(100 ,500, BA0->BA0_NOMINT , oFont12)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Endereco...                                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(150 , 500 , BA0->BA0_END + space(02) + BA0->BA0_BAIRRO                          , oFont09)
oPrint:say(200 , 500 , BA0->BA0_CEP + space(2)+  BA0->BA0_CIDADE + space(2)+ BA0->BA0_EST , oFont09)
oPrint:say(250 ,500,  space(20)+"ANEXO II" , oFont12)
oPrint:line(300,nColIni - 20,300, nColMax)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 1. Numero do registro na ANS...                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
li  := 330
oPrint:say(li , nColIni , STR0008, oFont08n) //"1. Codigo No."
oPrint:say(li , 254, BA0->BA0_SUSEP, oFont09Pd)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 2. Razao Social                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , 936 , STR0009, oFont08n ) //"2. Razao Social:"
oPrint:say(li , 1242, BA0->BA0_NOMINT, oFont09Pd)
li +=50
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 3. CNPJ                                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , nColIni , STR0010, oFont08n) //"3. CNPJ:"
oPrint:say(li , 234, Trans(BA0->BA0_CGC, PesqPict("BA0", "BA0_CGC")), oFont09Pd)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 4. Periodo                                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , 1188, STR0011, oFont08n ) //"4. Periodo:"
oPrint:say(li , 1404, cMesDe + "/" + cAnoDe, oFont09Pd)
oPrint:say(li , 1548, "a", oFont08n )
oPrint:say(li , 1602, cMesAt + "/" + cAnoAt, oFont09Pd)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Nro. de beneficiarios                                        	         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
li +=50 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 6. Tipo de comercializacao                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , nColIni , STR0014, oFont08n) //"6. Tipo de comercializacao:"
oPrint:say(li , 594, STR0015, oFont08n) //"Exclusivamente Odontologica:"
fDrawBox(li,1080)
oPrint:say(li , 1152, STR0016, oFont08n) //"Sim"

fDrawBox(li,1260)
oPrint:say(li , 1280, "x", oFont09pd)
oPrint:say(li , 1332, STR0017, oFont08n) //"Nao"
li +=50
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 7. Tipo de Plano / 7.1 Individual e Familiar                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , nColIni , STR0018, oFont08n) //"7. Tipo de plano:"
oPrint:say(li , 450, "6.1", oFont08n)
fDrawBox(li,522)
If  BDZQRY->BDZ_TIPPLA == "1"  
    oPrint:say(li , 542, "x", oFont09pd)
Endif    
oPrint:say(li , 594 , STR0019, oFont08n) //"Individual e Familiar"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 7.2 - Coletivo sem patricionador                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , 1008, "6.2", oFont08n)
fDrawBox(li,1080)
If  BDZQRY->BDZ_TIPPLA == "2"
    oPrint:say(li , 1100, "x", oFont09pd)
Endif    
oPrint:say(li , 1152, STR0020, oFont08n) //"Coletivo sem patricionador"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 7.3 - Coletivo com patricionador                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , 1800, "6.3", oFont08n)
fDrawBox(li,1872)
If  BDZQRY->BDZ_TIPPLA == "3"
    oPrint:say(li , 1892, "x", oFont09pd)
Endif    
oPrint:say(li , 1926, STR0021, oFont08n) //"Coletivo com patricionador"
li +=50
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 8. Grupo de beneficiario / 8.1 . Beneficionarios expostos                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , nColIni, STR0022, oFont08n) //"8. Grupo de beneficiАrio:"
oPrint:say(li , 450, "7.1", oFont08n)
fDrawBox(li,522)
If  BDZQRY->BDZ_GRUBEN == "1" .OR. (BDZQRY->BDZ_GRUBEN == "4" .AND. nAglut = 2)
    oPrint:say(li , 542, "x", oFont09pd)
Endif    
oPrint:say(li , 594, STR0023, oFont08n) //"Beneficionarios expostos"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 8.2 - Expostos nao beneficiarios                  	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , 1008, "7.2", oFont08n)
fDrawBox(li,1080)
If  BDZQRY->BDZ_GRUBEN == "2" .OR. (BDZQRY->BDZ_GRUBEN == "4" .AND. nAglut = 2 .and. BDZQRY->BDZ_TIPPLA <> '1')
    oPrint:say(li , 1100, "x", oFont09pd)
Endif    
oPrint:say(li , 1152, STR0024, oFont08n) //"Expostos nao beneficiarios"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё8.3 - Beneficionarios nao expostos                	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(Li, 1800, "7.3", oFont08n)
fDrawBox(Li,1872)
If  BDZQRY->BDZ_GRUBEN == "3"
    oPrint:say(li , 1892, "x", oFont09pd)
Endif    
oPrint:say(Li, 1926, STR0025, oFont08n) //"Beneficionarios nao expostos"

nLi8 := li

li +=50
oPrint:line(li,nColIni - 20,li, nColMax)

oPrint:say(li + 5 , nColIni, STR0026, oFont08n) //"Nro. de Beneficiarios:"
oPrint:say(li , 2162, Str(nQtdBen, 7), oFont09Pd)
li +=50

oPrint:line(li,nColIni - 20,li, nColMax)

oPrint:Box(Li, nColIni - 20,Li+50 + 100,666)
oPrint:Box(Li, 666,Li+50 + 100,1044)
oPrint:Box(Li, 1044,Li+50 + 100,1404)
oPrint:Box(Li, 1404,Li+50 + 100,1800)
li +=50

oPrint:say(li , 144, STR0033, oFont08n) //"Item de Despesa"
oPrint:say(li , 702, STR0029, oFont08n) //"No. de Expostos"
oPrint:say(li , 1080, STR0030, oFont08n) //"No. de Eventos"
oPrint:say(li , 1440, STR0031, oFont08n) //"Total de Despesa"
oPrint:say(li , 1890, STR0034, oFont08n) //"Co-Participacao"
li +=100
oPrint:line(li,nColIni - 20,li, nColMax)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa contador de linhas                     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLin := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё P412A1CABЁ Autor Ё Angelo Sperandio      Ё Data Ё 27/01/04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Imprime cabecalho                                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё P412A1CAB()                                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё Nenhum                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ Nenhum                                                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function P412A1RCAB()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicia nova pagina de impressao                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:StartPage() 			//--Inicia uma nova pagina
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Box Principal...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:Box( 030,030,nLinMax, nColMax )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega e Imprime Logotipo da Empresa...                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
fLogoEmp(@cFileLogo)
oPrint:Line(30,50,30,nColMax)
If  File(cFilelogo)
	oPrint:SayBitmap(080,50, cFileLogo,400,090) 		//-- Tem que estar abaixo do RootPath
Endif 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Nome da Operadora...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cDet := ""
oPrint:say(100 ,500, BA0->BA0_NOMINT , oFont12)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Endereco...                                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(150 , 500 , BA0->BA0_END + space(02) + BA0->BA0_BAIRRO                          , oFont09)
oPrint:say(200 , 500 , BA0->BA0_CEP + space(2)+  BA0->BA0_CIDADE + space(2)+ BA0->BA0_EST , oFont09)
oPrint:say(250 ,500,  space(20)+"ANEXO II - RESUMO" , oFont12)
oPrint:line(300,nColIni - 20,300, nColMax)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 1. Numero do registro na ANS...                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
li  := 330
oPrint:say(li , nColIni , STR0008, oFont08n) //"1. Codigo No."
oPrint:say(li , 254, BA0->BA0_SUSEP, oFont09Pd)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 2. Razao Social                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , 936 , STR0009, oFont08n ) //"2. Razao Social:"
oPrint:say(li , 1242, BA0->BA0_NOMINT, oFont09Pd)
li +=50
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 3. CNPJ                                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , nColIni , STR0010, oFont08n) //"3. CNPJ:"
oPrint:say(li , 234, Trans(BA0->BA0_CGC, PesqPict("BA0", "BA0_CGC")), oFont09Pd)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 4. Periodo                                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , 1188, STR0011, oFont08n ) //"4. Periodo:"
oPrint:say(li , 1404, cMesDe + "/" + cAnoDe, oFont09Pd)
oPrint:say(li , 1548, "a", oFont08n )
oPrint:say(li , 1602, cMesAt + "/" + cAnoAt, oFont09Pd)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Nro. de beneficiarios                                        	         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
li +=50 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 6. Tipo de comercializacao                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , nColIni , STR0014, oFont08n) //"6. Tipo de comercializacao:"
oPrint:say(li , 594, STR0015, oFont08n) //"Exclusivamente Odontologica:"
fDrawBox(li,1080)
oPrint:say(li , 1152, STR0016, oFont08n) //"Sim"

fDrawBox(li,1260)
oPrint:say(li , 1280, "x", oFont09pd)
oPrint:say(li , 1332, STR0017, oFont08n) //"Nao"
li +=100
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 8. Grupo de beneficiario / 8.1 . Beneficionarios expostos                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , nColIni, STR0022, oFont08n) //"8. Grupo de beneficiАrio:"
oPrint:say(li , 450, "7.1", oFont08n)
fDrawBox(li,522)
If  BDZQRY->BDZ_GRUBEN == "1"
    oPrint:say(li , 542, "x", oFont09pd)
Endif    
oPrint:say(li , 594, STR0023, oFont08n) //"Beneficionarios expostos"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 8.2 - Expostos nao beneficiarios                  	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , 1008, "7.2", oFont08n)
fDrawBox(li,1080)
If  BDZQRY->BDZ_GRUBEN == "2"
    oPrint:say(li , 1100, "x", oFont09pd)
Endif    
oPrint:say(li , 1152, STR0024, oFont08n) //"Expostos nao beneficiarios"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё8.3 - Beneficionarios nao expostos                	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(Li, 1800, "7.3", oFont08n)
fDrawBox(Li,1872)
If  BDZQRY->BDZ_GRUBEN == "3"
    oPrint:say(li , 1892, "x", oFont09pd)
Endif    
oPrint:say(Li, 1926, STR0025, oFont08n) //"Beneficionarios nao expostos"

nLi8 := li

li +=50
oPrint:line(li,nColIni - 20,li, nColMax)

oPrint:say(li + 5 , nColIni, STR0026, oFont08n) //"Nro. de Beneficiarios:"
oPrint:say(li , 2162, Str(nQtdBen, 7), oFont09Pd)
li +=50

oPrint:line(li,nColIni - 20,li, nColMax)

oPrint:Box(Li, nColIni - 20,Li+50 + 100,666)
oPrint:Box(Li, 666,Li+50 + 100,1044)
oPrint:Box(Li, 1044,Li+50 + 100,1404)
oPrint:Box(Li, 1404,Li+50 + 100,1800)
li +=50

oPrint:say(li , 144, STR0033, oFont08n) //"Item de Despesa"
oPrint:say(li , 702, STR0029, oFont08n) //"No. de Expostos"
oPrint:say(li , 1080, STR0030, oFont08n) //"No. de Eventos"
oPrint:say(li , 1440, STR0031, oFont08n) //"Total de Despesa"
oPrint:say(li , 1890, STR0034, oFont08n) //"Co-Participacao"
li +=100
oPrint:line(li,nColIni - 20,li, nColMax)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa contador de linhas                     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLin := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё R412A2IMPЁ Autor Ё Thiago Machado Correa Ё Data Ё 24/08/05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Chamada do Relatorio                                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PLSR412                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function R412A2Imp(lEnd,wnRel,cString)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//Local cMes    := mv_par01
//Local cAno    := mv_par02
//Local cGrupo  := mv_par03
//Local cOper   := mv_par04
Local cAnoMesDe := cAnoDe + cMesDe
Local cAnoMesAt := cAnoAt + cMesAt
Local aVetor  := {}
Local cFiltro := ""
Local cPictur := "@E 999,999,999.99"

Private cFileLogo		:= ""
Private cStartPath 		:= GetSrvProfString("Startpath","")
Private nLinMax			:= 3150
Private nColMax			:= 2350
Private nColIni			:= 50
Private li 				:= 30
Private nLin          	:= 0
Private nLi8			:= 0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Adiciona a Qtd a Regua                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetRegua(5)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona arquivos                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA0->(DbSeek(xFilial("BA0")+cOper))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Beneficiarios Expostos...                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := " SELECT SUM(BDZ_QTDBEN) USUARIOS, SUM(BDZ_EVENTO) EVENTOS, SUM(BDZ_CUSTO) DESPESA, SUM(BDZ_RECUPE) PARTIC FROM " + RetSqlName("BDZ")
cFiltro += " WHERE BDZ_FILIAL='" + xFilial("BDZ") + "' AND BDZ_GRUBEN='1' AND BDZ_ANOMES >='" + cAnoMesDe + "' AND BDZ_ANOMES <='" + cAnoMesAt + "' AND "
cFiltro += " BDZ_GRUGEN='" + cGrupo + "' AND BDZ_CODOPE='" + cOper + "' "
cFiltro += " AND BDZ_STATUS IN ('I','P') AND BDZ_CODIGO <> '       '  AND D_E_L_E_T_ <> '*' "
//cFiltro +=       " AND BDZ_TIPPLA NOT IN ('8','9') AND D_E_L_E_T_ <> '*' "
cFiltro +=        "UNION "
cFiltro += " SELECT SUM(BDZ_QTDBEN) USUARIOS, 0 EVENTOS, 0 DESPESA, 0 PARTIC FROM " + RetSqlName("BDZ")
cFiltro += " WHERE BDZ_FILIAL='" + xFilial("BDZ") + "' AND BDZ_GRUBEN='1' AND BDZ_GRUBEN='1' AND BDZ_ANOMES >='" + cAnoMesDe + "' AND BDZ_ANOMES <='" + cAnoMesAt + "' AND " "
cFiltro +=        "BDZ_GRUGEN='" + cGrupo + "' AND BDZ_CODOPE='" + cOper + "' AND BDZ_CODIGO = '1' AND D_E_L_E_T_ <> '*' "

PLSQuery(cFiltro,"BDZQRY")

BDZQRY->(DbGotop())

Aadd(aVetor,{0,0,0,0})                  

While !BDZQRY->(EoF())

	aVetor[len(aVetor),1] += BDZQRY->USUARIOS
	aVetor[len(aVetor),2] += BDZQRY->EVENTOS
	aVetor[len(aVetor),3] += BDZQRY->DESPESA
	aVetor[len(aVetor),4] += BDZQRY->PARTIC
	
	BDZQRY->(DbSkip())
	
EndDo

BDZQRY->(DbCloseArea())

IncRegua()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Beneficiarios nao Expostos...                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := " SELECT SUM(BDZ_QTDBEN) USUARIOS, SUM(BDZ_EVENTO) EVENTOS, SUM(BDZ_CUSTO) DESPESA, SUM(BDZ_RECUPE) PARTIC FROM " + RetSqlName("BDZ")
cFiltro += " WHERE BDZ_FILIAL='" + xFilial("BDZ") + "' AND BDZ_GRUBEN='3' AND BDZ_ANOMES >='" + cAnoMesDe + "' AND BDZ_ANOMES <='" + cAnoMesAt + "' AND "
cFiltro +=        "BDZ_GRUGEN='" + cGrupo + "' AND BDZ_CODOPE='" + cOper + "' "
cFiltro += " AND BDZ_STATUS IN ('I','P') AND BDZ_CODIGO <> '       ' AND D_E_L_E_T_ <> '*' "
//cFiltro +=       " AND BDZ_TIPPLA NOT IN ('8','9') AND D_E_L_E_T_ <> '*' "
cFiltro +=        "UNION "
cFiltro += " SELECT SUM(BDZ_QTDBEN) USUARIOS, 0 EVENTOS, 0 DESPESA, 0 PARTIC FROM " + RetSqlName("BDZ")
cFiltro += " WHERE BDZ_FILIAL='" + xFilial("BDZ") + "' AND BDZ_GRUBEN='3' AND BDZ_GRUBEN='1' AND BDZ_ANOMES >='" + cAnoMesDe + "' AND BDZ_ANOMES <='" + cAnoMesAt + "' AND "
cFiltro +=        "BDZ_GRUGEN='" + cGrupo + "' AND BDZ_CODOPE='" + cOper + "' AND BDZ_CODIGO = '1' AND D_E_L_E_T_ <> '*' "

PLSQuery(cFiltro,"BDZQRY")

BDZQRY->(DbGotop())

Aadd(aVetor,{0,0,0,0})                  

While !BDZQRY->(EoF())

	aVetor[len(aVetor),1] += BDZQRY->USUARIOS
	aVetor[len(aVetor),2] += BDZQRY->EVENTOS
	aVetor[len(aVetor),3] += BDZQRY->DESPESA
	aVetor[len(aVetor),4] += BDZQRY->PARTIC
	
	BDZQRY->(DbSkip())
	
EndDo


BDZQRY->(DbCloseArea())

IncRegua()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Expostos nao Beneficiarios...                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := " SELECT SUM(BDZ_QTDBEN) USUARIOS, SUM(BDZ_EVENTO) EVENTOS, SUM(BDZ_CUSTO) DESPESA, SUM(BDZ_RECUPE) PARTIC FROM " + RetSqlName("BDZ")
cFiltro += " WHERE BDZ_FILIAL='" + xFilial("BDZ") + "' AND BDZ_GRUBEN='2' AND BDZ_ANOMES >='" + cAnoMesDe + "' AND BDZ_ANOMES <='" + cAnoMesAt + "' AND "
cFiltro +=        "BDZ_GRUGEN='" + cGrupo + "' AND BDZ_CODOPE='" + cOper + "' "
cFiltro += " AND BDZ_STATUS IN ('I','P') AND BDZ_CODIGO <> '       ' AND D_E_L_E_T_ <> '*' "
//cFiltro +=       " AND BDZ_TIPPLA NOT IN ('8','9') AND D_E_L_E_T_ <> '*' "
cFiltro +=        "UNION "
cFiltro += " SELECT SUM(BDZ_QTDBEN) USUARIOS, 0 EVENTOS, 0 DESPESA, 0 PARTIC FROM " + RetSqlName("BDZ")
cFiltro += " WHERE BDZ_FILIAL='" + xFilial("BDZ") + "' AND BDZ_GRUBEN='2' AND BDZ_ANOMES >='" + cAnoMesDe + "' AND BDZ_ANOMES <='" + cAnoMesAt + "' AND "
cFiltro +=        "BDZ_GRUGEN='" + cGrupo + "' AND BDZ_CODOPE='" + cOper + "' AND BDZ_CODIGO = '1' AND D_E_L_E_T_ <> '*' "

PLSQuery(cFiltro,"BDZQRY")

BDZQRY->(DbGotop())

Aadd(aVetor,{0,0,0,0})                  

While !BDZQRY->(EoF())

	aVetor[len(aVetor),1] += BDZQRY->USUARIOS
	aVetor[len(aVetor),2] += BDZQRY->EVENTOS
	aVetor[len(aVetor),3] += BDZQRY->DESPESA
	aVetor[len(aVetor),4] += BDZQRY->PARTIC
	
	BDZQRY->(DbSkip())
	
EndDo

BDZQRY->(DbCloseArea())

IncRegua()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Totais...						                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := " SELECT SUM(BDZ_QTDBEN) USUARIOS, SUM(BDZ_EVENTO) EVENTOS, SUM(BDZ_CUSTO) DESPESA, SUM(BDZ_RECUPE) PARTIC FROM " + RetSqlName("BDZ")
cFiltro += " WHERE BDZ_FILIAL='" + xFilial("BDZ") + "' AND BDZ_ANOMES >='" + cAnoMesDe + "' AND BDZ_ANOMES <='" + cAnoMesAt + "' AND "
cFiltro +=        "BDZ_GRUGEN='" + cGrupo + "' AND BDZ_CODOPE='" + cOper + "' "
cFiltro += " AND BDZ_STATUS IN ('I','P') AND BDZ_CODIGO <> '       ' AND D_E_L_E_T_ <> '*' "
//cFiltro +=  " AND BDZ_TIPPLA NOT IN ('8','9') AND D_E_L_E_T_ <> '*' "
cFiltro +=        "UNION "
cFiltro += " SELECT SUM(BDZ_QTDBEN) USUARIOS, 0 EVENTOS, 0 DESPESA, 0 PARTIC FROM " + RetSqlName("BDZ")
cFiltro += " WHERE BDZ_FILIAL='" + xFilial("BDZ") + "' AND BDZ_ANOMES >='" + cAnoMesDe + "' AND BDZ_ANOMES <='" + cAnoMesAt + "' AND "
cFiltro +=        "BDZ_GRUGEN='" + cGrupo + "' AND BDZ_CODOPE='" + cOper + "' AND BDZ_CODIGO = '1' AND D_E_L_E_T_ <> '*' "

PLSQuery(cFiltro,"BDZQRY")

BDZQRY->(DbGotop())

Aadd(aVetor,{0,0,0,0})                  

While !BDZQRY->(EoF())

	aVetor[len(aVetor),1] += BDZQRY->USUARIOS
	aVetor[len(aVetor),2] += BDZQRY->EVENTOS
	aVetor[len(aVetor),3] += BDZQRY->DESPESA
	aVetor[len(aVetor),4] += BDZQRY->PARTIC
	
	BDZQRY->(DbSkip())
	
EndDo

BDZQRY->(DbCloseArea())

IncRegua()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressao...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:SetPortrait()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
P412A2CAB()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Beneficiarios Expostos...                         	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:Box(Li, 666,Li+50,1044)
oPrint:Box(Li, 1044,Li+50,1404)
oPrint:Box(Li, 1404,Li+50,1800)

oPrint:say(li , nColIni, AllTrim("BeneficiАrios Expostos"), oFont09Pd)
oPrint:say(li ,  864, Trans(aVetor[1][1], cPictur), oFont09Pd)
oPrint:say(li , 1224, Trans(aVetor[1][2], cPictur), oFont09Pd)	
oPrint:say(li , 1512, Trans(aVetor[1][3], cPictur), oFont09Pd)	
oPrint:say(li , 2034, Trans(aVetor[1][4], cPictur), oFont09Pd)	
li +=50
oPrint:line(li,nColIni - 20,li, nColMax)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Beneficiarios Nao Expostos...                     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:Box(Li, 666,Li+50,1044)
oPrint:Box(Li, 1044,Li+50,1404)
oPrint:Box(Li, 1404,Li+50,1800)

oPrint:say(li , nColIni, AllTrim("BeneficiАrios NЦo Expostos"), oFont09Pd)
oPrint:say(li ,  864, Trans(aVetor[2][1], cPictur), oFont09Pd)
oPrint:say(li , 1224, Trans(aVetor[2][2], cPictur), oFont09Pd)	
oPrint:say(li , 1512, Trans(aVetor[2][3], cPictur), oFont09Pd)	
oPrint:say(li , 2034, Trans(aVetor[2][4], cPictur), oFont09Pd)	
li +=50
oPrint:line(li,nColIni - 20,li, nColMax)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Expostos nao Beneficiarios...                     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:Box(Li, 666,Li+50,1044)
oPrint:Box(Li, 1044,Li+50,1404)
oPrint:Box(Li, 1404,Li+50,1800)

oPrint:say(li , nColIni, AllTrim("Expostos nЦo BeneficiАrios"), oFont09Pd)
oPrint:say(li ,  864, Trans(aVetor[3][1], cPictur), oFont09Pd)
oPrint:say(li , 1224, Trans(aVetor[3][2], cPictur), oFont09Pd)	
oPrint:say(li , 1512, Trans(aVetor[3][3], cPictur), oFont09Pd)	
oPrint:say(li , 2034, Trans(aVetor[3][4], cPictur), oFont09Pd)	
li +=50
oPrint:line(li,nColIni - 20,li, nColMax)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Total...																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:Box(Li, 666,Li+50,1044)
oPrint:Box(Li, 1044,Li+50,1404)
oPrint:Box(Li, 1404,Li+50,1800)

oPrint:say(li , nColIni, AllTrim("Total"), oFont09Pd)
oPrint:say(li ,  864, Trans(aVetor[4][1], cPictur), oFont09Pd)
oPrint:say(li , 1224, Trans(aVetor[4][2], cPictur), oFont09Pd)	
oPrint:say(li , 1512, Trans(aVetor[4][3], cPictur), oFont09Pd)	
oPrint:say(li , 2034, Trans(aVetor[4][4], cPictur), oFont09Pd)	
li +=50
oPrint:line(li,nColIni - 20,li, nColMax)

IncRegua()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Finaliza a pagina                                 	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:EndPage()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                    	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return .t.

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё P412A2CABЁ Autor Ё Thiago Machado Correa Ё Data Ё 24/08/05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Imprime cabecalho                                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё P412A2CAB()                                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function P412A2CAB()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicia nova pagina de impressao                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:StartPage()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Box Principal...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:Box( 030,030,nLinMax, nColMax )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega e Imprime Logotipo da Empresa...                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
fLogoEmp(@cFileLogo)
oPrint:Line(30,50,30,nColMax)
If  File(cFilelogo)
	oPrint:SayBitmap(080,50, cFileLogo,400,090)
Endif 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Nome da Operadora...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cDet := ""
oPrint:say(100 ,500, BA0->BA0_NOMINT , oFont12)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Endereco...                                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(150 , 500 , BA0->BA0_END + space(02) + BA0->BA0_BAIRRO                          , oFont09)
oPrint:say(200 , 500 , BA0->BA0_CEP + space(2)+  BA0->BA0_CIDADE + space(2)+ BA0->BA0_EST  , oFont09)
oPrint:say(250 ,500,  space(20)+"ANEXO II - A" , oFont12)
oPrint:line(300,nColIni - 20,300, nColMax)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 1. Numero do registro na ANS...                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
li  := 330
oPrint:say(li , nColIni , "1. Codigo No.", oFont08n)
oPrint:say(li , 254, BA0->BA0_SUSEP, oFont09Pd)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 2. Razao Social                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , 936 , "2. Razao Social:", oFont08n )
oPrint:say(li , 1242, BA0->BA0_NOMINT, oFont09Pd)
li +=50
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 3. CNPJ                                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , nColIni , "3. CNPJ:", oFont08n)
oPrint:say(li , 234, Trans(BA0->BA0_CGC, PesqPict("BA0", "BA0_CGC")), oFont09Pd)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 4. Periodo                                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , 1188, "4. Periodo:", oFont08n )
oPrint:say(li , 1404, cMesDe + "/" + cAnoDe, oFont09Pd)
oPrint:say(li , 1548, "a", oFont08n )
oPrint:say(li , 1602, cMesAt + "/" + cAnoAt, oFont09Pd)
li +=50 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 5. Tipo de comercializacao                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , nColIni , "5. Tipo de comercializacao:", oFont08n)
oPrint:say(li , 594, "Exclusivamente Odontologica:", oFont08n)
fDrawBox(li,1080)
oPrint:say(li , 1152, "Sim", oFont08n)

fDrawBox(li,1260)
oPrint:say(li , 1280, "x", oFont09pd)
oPrint:say(li , 1332, "Nao", oFont08n)
li +=50

oPrint:Box(Li, nColIni - 20,Li+50 + 100,666)
oPrint:Box(Li, 666,Li+50 + 100,1044)
oPrint:Box(Li, 1044,Li+50 + 100,1404)
oPrint:Box(Li, 1404,Li+50 + 100,1800)
oPrint:Box(Li, 1800,Li+50 + 100,nColMax)
li +=50

oPrint:say(li , 144, "Grupo de BeneficiАrios", oFont08n)
oPrint:say(li , 702, "Quantidade", oFont08n)
oPrint:say(li , 1080, "No. de Eventos", oFont08n)
oPrint:say(li , 1440, "Total de Despesa", oFont08n)
oPrint:say(li , 1890, "Co-ParticipaГЦo", oFont08n)
li +=100
oPrint:line(li,nColIni - 20,li, nColMax)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa contador de linhas                     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLin := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁfLogoEmp  ╨Autor  ЁRH - Natie          ╨ Data Ё  02/18/02   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё                                                            ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP6                                                        ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function fLogoEmp(cLogo,cTipo)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                             	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local  cStartPath	:= GetSrvProfString("Startpath","")
Default cTipo 	:= "1"
If  right(cStartPath,1) <> "\"
    cStartPath += "\"
Endif    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca logotipo                                   	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  cTipo =="1"
	cLogo := cStartPath + "LGRL"+SM0->M0_CODIGO+SM0->M0_CODFIL+".BMP"
	If  ! File( cLogo )
		cLogo := cStartPath + "LGRL"+SM0->M0_CODIGO+".BMP"
	Endif
Else
	cLogo := cStartPath + "LogoSiga.bmp"
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                    	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁfDrawBox  ╨Autor  ЁMicrosiga           ╨ Data Ё  03/06/03   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁDesenha box                                                 ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Generico                                                   ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function fDrawBox(nLin,nCol)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desenha box                                      	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:Box(nLin, nCol,nLin+40,nCol+40)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                    	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(nlin)

//Incluir o Anexo 3 

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁR412A3Imp Ё Autor Ё Helio F. R. Lecchi	Ё Data Ё 30/09/05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Chamada do Relatorio  Anexo3                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PLSR413                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function R412A3Imp(lEnd,wnRel,cString)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

Local cPictur := "@E 999,999,999.99"
Local nPos    := 0

Private cFileLogo		:= ""
Private cStartPath	:= GetSrvProfString("Startpath","")
Private nLinMax		:= 3150
Private nColMax		:= 2350
Private nColIni		:= 50
Private li 			:= 30
Private nLin        := 0
Private nLi8		:= 0
Private aVetSip		:= {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
Private aVetExp		:= {999999,999999,999999,999999,999999,999999}
Private aDescri		:= {}
Private aTmpExp		:= {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Altera o Set Epch para 1910...                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nEpoca := SET( 5,1910)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Objetos utilizados na impressao grafica                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private oFont07,oFont08n, oFont10, oFont10n, oFont12,oFont12n
Private oFont15,oFont15n, oFont21n,oFont16n

oFont07		:= TFont():New("Tahoma",07,07,,.F.,,,,.T.,.F.)
oFont08n	:= TFont():New("Tahoma",08,08,,.T.,,,,.T.,.F.)
oFont08Pd 	:= TFont():New("Tahoma",08,08,,.F.,,,,.T.,.F.)
oFont08 	:= TFont():New("Tahoma",08,08,,.F.,,,,.T.,.F.)
oFont09		:= TFont():New("Tahoma",09,09,,.F.,,,,.T.,.F.)
oFont09Pd 	:= TFont():New("Tahoma",09,09,,.F.,,,,.T.,.F.)
oFont10Pd 	:= TFont():New("Tahoma",10,10,,.F.,,,,.T.,.F.)
oFont10n	:= TFont():New("Tahoma",10,10,,.T.,,,,.T.,.F.)
oFont12		:= TFont():New("Tahoma",12,12,,.F.,,,,.T.,.F.)
oFont12n	:= TFont():New("Tahoma",12,12,,.T.,,,,.T.,.F.)
oFont15 	:= TFont():New("Tahoma",15,15,,.F.,,,,.T.,.F.)
oFont15n	:= TFont():New("Tahoma",15,15,,.T.,,,,.T.,.F.)
oFont21n	:= TFont():New("Tahoma",21,21,,.T.,,,,.T.,.T.)
oFont16n	:= TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega Regua com a qtde de Registros                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := " SELECT COUNT(*) QTD FROM " + RetSqlName("BDZ")
cFiltro += " WHERE BDZ_FILIAL='" + xFilial("BDZ") + "' AND BDZ_GRUBEN='1' AND BDZ_ANOMES >='" + cAnoMesDe + "' AND BDZ_ANOMES <='" + cAnoMesAt + "' AND "
cFiltro += "BDZ_GRUGEN='" + cGrupo + "' AND BDZ_CODOPE='" + cOper + "' AND BDZ_TIPPLA = '8' AND D_E_L_E_T_ <> '*' "
PLSQuery(cFiltro,"BDZQRY")
nQtd := BDZQRY->QTD
SetRegua(nQtd)
BDZQRY->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa relatorio...                                                    Ё
//Ё Busca os dados para impressao...                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := " SELECT BDZ_CODIGO,SUM(BDZ_QTDBEN) BDZ_QTDBEN  FROM " + RetSqlName("BDZ")
cFiltro += " WHERE BDZ_FILIAL='" + xFilial("BDZ") + "' AND BDZ_ANOMES >='" + cAnoMesDe + "' AND BDZ_ANOMES <='" + cAnoMesAt + "' AND "
cFiltro += "BDZ_GRUGEN='" + cGrupo + "' AND BDZ_CODOPE='" + cOper + "' AND BDZ_TIPPLA = '8' AND D_E_L_E_T_ <> '*' "
cFiltro += " GROUP BY BDZ_CODIGO"
cFiltro += " ORDER BY BDZ_CODIGO"
PLSQuery(cFiltro,"BDZQRY")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega Descricoes...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CarDescriA3()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressao...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:SetPortrait()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
P412A3CAB()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime corpo do relatorio...											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

BDZQRY->(DbGoTop())
While ! BDZQRY->(Eof())

    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Movimenta regua                                  	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    IncRegua()

	oPrint:Box(Li, nColIni - 20,Li+50,1800)
	oPrint:Box(Li, 1800,Li+50,nColMax)

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona o arrey com as descricoes					       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nPos := aScan(aAnexo3,{|x| AllTrim(x[1]) == AllTrim(BDZQRY->BDZ_CODIGO)})    

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acumula valores arrey Anexo 3			                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  nPos == 0
		oPrint:say(li , nColIni, " ", oFont08n)
	Else
		oPrint:say(li , nColIni, Alltrim(aAnexo3[nPos,1])+". "+aAnexo3[nPos,2], oFont08n)
	Endif
	
	oPrint:say(li , 1890, Trans(BDZQRY->BDZ_QTDBEN, cPictur), oFont08n)
	li +=50

    If  nLin > 44
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Finaliza a pagina                                 	                     Ё
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        oPrint:EndPage()
        //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
        //Ё Imprime cabecalho                                 	                     Ё
        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        P412A3CAB()
    Endif
    
    nLin++
    
	BDZQRY->(DbSkip())
EndDo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha area de trabalho                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BDZQRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Finaliza a pagina                                 	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:EndPage()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do programa...                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

//Anexo 4
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё R412A4IMPЁ Autor Ё Thiago Machado Correa Ё Data Ё 24/08/05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Chamada do Relatorio                                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PLSR412                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function R412A4Imp(lEnd,wnRel,cString)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local nTmp    := 0
Local cPictur := "@E 999,999,999.99"

Private cFileLogo		:= ""
Private cStartPath	:= GetSrvProfString("Startpath","")
Private nLinMax		:= 3150
Private nColMax		:= 2350
Private nColIni		:= 50
Private li 			:= 30
Private nLin        := 0
Private nLi8		:= 0
Private aVetSip		:= {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
Private aVetExp		:= {999999,999999,999999,999999,999999,999999}
Private aDescri		:= {}
Private aTmpExp		:= {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Altera o Set Epch para 1910...                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nEpoca := SET( 5,1910)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Objetos utilizados na impressao grafica                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private oFont07,oFont08n, oFont10, oFont10n, oFont12,oFont12n
Private oFont15,oFont15n, oFont21n,oFont16n

oFont07		:= TFont():New("Tahoma",07,07,,.F.,,,,.T.,.F.)
oFont08n	:= TFont():New("Tahoma",08,08,,.T.,,,,.T.,.F.)
oFont08Pd 	:= TFont():New("Tahoma",08,08,,.F.,,,,.T.,.F.)
oFont08 	:= TFont():New("Tahoma",08,08,,.F.,,,,.T.,.F.)
oFont09		:= TFont():New("Tahoma",09,09,,.F.,,,,.T.,.F.)
oFont09Pd 	:= TFont():New("Tahoma",09,09,,.F.,,,,.T.,.F.)
oFont10Pd 	:= TFont():New("Tahoma",10,10,,.F.,,,,.T.,.F.)
oFont10n	:= TFont():New("Tahoma",10,10,,.T.,,,,.T.,.F.)
oFont12		:= TFont():New("Tahoma",12,12,,.F.,,,,.T.,.F.)
oFont12n	:= TFont():New("Tahoma",12,12,,.T.,,,,.T.,.F.)
oFont15 	:= TFont():New("Tahoma",15,15,,.F.,,,,.T.,.F.)
oFont15n	:= TFont():New("Tahoma",15,15,,.T.,,,,.T.,.F.)
oFont21n	:= TFont():New("Tahoma",21,21,,.T.,,,,.T.,.T.)
oFont16n	:= TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega Regua com a qtde de Registros                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := " SELECT COUNT(*) QTD FROM " + RetSqlName("BDZ")
cFiltro += " WHERE BDZ_FILIAL='" + xFilial("BDZ") + "' AND BDZ_GRUBEN='1' AND BDZ_ANOMES >='" + cAnoMesDe + "' AND BDZ_ANOMES <='" + cAnoMesAt + "' AND "
cFiltro += "BDZ_GRUGEN='" + cGrupo + "' AND BDZ_CODOPE='" + cOper + "' AND BDZ_TIPPLA = '9' AND D_E_L_E_T_ <> '*' "
PLSQuery(cFiltro,"BDZQRY")
nQtd := BDZQRY->QTD
SetRegua(nQtd)
BDZQRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa relatorio...                                                    Ё
//Ё Busca os dados para impressao...                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := " SELECT BDZ_CODIGO,SUM(BDZ_VIDAS) BDZ_VIDAS, SUM(BDZ_QTDBEN) BDZ_QTDBEN  FROM " + RetSqlName("BDZ")
cFiltro += " WHERE BDZ_FILIAL='" + xFilial("BDZ") + "' AND BDZ_ANOMES >='" + cAnoMesDe + "' AND BDZ_ANOMES <='" + cAnoMesAt + "' AND "
cFiltro += "BDZ_GRUGEN='" + cGrupo + "' AND BDZ_CODOPE='" + cOper + "' AND BDZ_TIPPLA = '9' AND D_E_L_E_T_ <> '*' "
cFiltro += " GROUP BY BDZ_CODIGO"
cFiltro += " ORDER BY BDZ_CODIGO"
PLSQuery(cFiltro,"BDZQRY")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega Descricoes...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CarDescri()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressao...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:SetPortrait()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
P412A4CAB()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime corpo do relatorio...											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nTmp := 1
BDZQRY->(DbGoTop())
While ! BDZQRY->(Eof())
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Movimenta regua                                  	                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    IncRegua()

	oPrint:Box(Li, nColIni - 20,Li+50,1404)
	oPrint:Box(Li, 1404,Li+50,1800)
	oPrint:Box(Li, 1800,Li+50,nColMax)
	
	oPrint:say(li , nColIni, aDescri[nTmp], oFont08n)
	oPrint:say(li , 1440, Trans(BDZQRY->BDZ_VIDAS, cPictur), oFont08n)
	oPrint:say(li , 1890, Trans(BDZQRY->BDZ_QTDBEN, cPictur), oFont08n)
	li +=50
    
	nTmp += 1
	BDZQRY->(DbSkip())
EndDo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha area de trabalho                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BDZQRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Finaliza a pagina                                 	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:EndPage()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do programa...                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё P412A4CABЁ Autor Ё Thiago Machado Correa Ё Data Ё 28/08/05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Imprime cabecalho                                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё P412A4CAB()                                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function P412A4CAB()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicia nova pagina de impressao                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:StartPage()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Box Principal...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:Box( 030,030,nLinMax, nColMax )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega e Imprime Logotipo da Empresa...                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
fLogoEmp(@cFileLogo)
oPrint:Line(30,50,30,nColMax)
If  File(cFilelogo)
	oPrint:SayBitmap(080,50, cFileLogo,400,090)
Endif 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Nome da Operadora...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cDet := ""
oPrint:say(100 ,500, BA0->BA0_NOMINT , oFont12)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Endereco...                                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(150 , 500 , BA0->BA0_END + space(02) + BA0->BA0_BAIRRO                          , oFont09)
oPrint:say(200 , 500 , BA0->BA0_CEP + space(2)+  BA0->BA0_CIDADE + space(2)+ BA0->BA0_EST , oFont09)
oPrint:say(250 ,500,  space(20)+"ANEXO IV" , oFont12)
oPrint:line(300,nColIni - 20,300, nColMax)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 1. Numero do registro na ANS...                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
li  := 330
oPrint:say(li , nColIni , "1. Codigo No.", oFont08n)
oPrint:say(li , 254, BA0->BA0_SUSEP, oFont09Pd)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 2. Razao Social                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , 936 , "2. Razao Social:", oFont08n )
oPrint:say(li , 1242, BA0->BA0_NOMINT, oFont09Pd)
li +=50
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 3. CNPJ                                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , nColIni , "3. CNPJ:", oFont08n)
oPrint:say(li , 234, Trans(BA0->BA0_CGC, PesqPict("BA0", "BA0_CGC")), oFont09Pd)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 4. Periodo                                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , 1188, "4. Periodo:", oFont08n )
oPrint:say(li , 1404, cMesDe + "/" + cAnoDe, oFont09Pd)
oPrint:say(li , 1548, "a", oFont08n )
oPrint:say(li , 1602, cMesAt + "/" + cAnoAt, oFont09Pd)
li +=50 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 5. Tipo de comercializacao                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , nColIni , "5. Tipo de comercializacao:", oFont08n)
oPrint:say(li , 594, "Exclusivamente Odontologica:", oFont08n)
fDrawBox(li,1080)
oPrint:say(li , 1152, "Sim", oFont08n)

fDrawBox(li,1260)
oPrint:say(li , 1280, "x", oFont09pd)
oPrint:say(li , 1332, "Nao", oFont08n)
li +=50

oPrint:Box(Li, nColIni - 20,Li+150,1404)
oPrint:Box(Li, 1404,Li+50 + 100,1800)
oPrint:Box(Li, 1800,Li+50 + 100,nColMax)
li +=50

oPrint:say(li , 144, "Item", oFont08n)
oPrint:say(li , 1440, "No. de Expostos", oFont08n)
oPrint:say(li , 1890, "No. de Eventos", oFont08n)
li +=100
oPrint:line(li,nColIni - 20,li, nColMax)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa contador de linhas                     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLin := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммямммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  Ё CarDescri╨Autor  ЁThiago Machado Correa╨ Data Ё  28/08/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммомммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Carrega array com descricoes								   ╨╠╠
╠╠╨          Ё                                                             ╨╠╠
╠╠лммммммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                          ╨╠╠
╠╠хммммммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function CarDescri()

Aadd(aDescri,"1.1. 	  AtenГЦo Ю CrianГa - Hospital")
Aadd(aDescri,"1.1.1   Nascido Vivo Prematuro")
Aadd(aDescri,"1.1.2   Nascido Vivo a Termo")
Aadd(aDescri,"1.1.3   Nascido Morto")
Aadd(aDescri,"1.1.4   InternaГЦo em UTI no PerМdo NeoNatal")
Aadd(aDescri,"1.1.5   InternaГЦo de 0 a 5 anos de idade por causas selecionadas")
Aadd(aDescri,"2.1. 	  AtenГЦo a Mulher - AmbulatСrio")
Aadd(aDescri,"2.1.1   Exame Colpocitopatologico de colo de зtero de 1╙ vez (25 a 69 anos)")
Aadd(aDescri,"2.1.2   Mulherer que realizaram exame de mamografia (50 a 69 anos)")
Aadd(aDescri,"2.1.3   Teste HIV em gestante")
Aadd(aDescri,"2.2. 	  AtenГЦo a Mulher - Hospital")
Aadd(aDescri,"2.2.1   Parto Normal")
Aadd(aDescri,"2.2.2   Cesarianas")
Aadd(aDescri,"2.2.3   InternaГЦo por Transtorno Hipertensivo na Gravidez, Parto e PuerpИrio ")
Aadd(aDescri,"2.2.4   InternaГЦo por transtorno infeccioso no puerpИrio")
Aadd(aDescri,"2.2.5   Mulheres internadas por CБncer de Colo de Mama")
Aadd(aDescri,"2.2.5.1 Mulheres com cancer de Mama sudmetidas a Procedimentos selecionados")
Aadd(aDescri,"2.2.6   Mulheres internadas por cБncer de colo de зtero")
Aadd(aDescri,"2.2.6.1 Mulheres comcБncer de colo de зtero submetidas a procedimentos selecionados")
Aadd(aDescri,"3.1     AtenГЦo ao Adulto e ao idoso - AmbulatСrio")
Aadd(aDescri,"3.1.1   Exame de pesquisa de sangue oculto nas fezes (50 a 69 anos)")
Aadd(aDescri,"3.2     AtenГЦo ao Adulto e ao Idoso - Hospital")
Aadd(aDescri,"3.2.1   InternaГЦo por doenГa Hipertensiva")
Aadd(aDescri,"3.2.2   InternaГЦo por Diabetes mellitus")
Aadd(aDescri,"3.2.2.1 InternaГЦo por diabetes mellitus - amputaГЦo de membros inferiores")
Aadd(aDescri,"3.2.3   InternaГЦo por infarto agudo do miocАrdio")
Aadd(aDescri,"3.2.3.1 InternaГЦo por infarto agudo do miocАrdio - alta por Сbito")
Aadd(aDescri,"3.2.4   InternaГЦo por doenГa cerebrovascular")
Aadd(aDescri,"3.2.5   Pessoas internadas por cБncer de colo e reto")
Aadd(aDescri,"3.2.5.1 Pessoas com cБncer de colon e reto submetidas a procedimentos selecionados")
Aadd(aDescri,"3.2.6   Homens internados por cБncer de PrСstata")
Aadd(aDescri,"3.2.6.1 Homens com cБncer de prСstata submetidos a procedimentos selecionados ")
Aadd(aDescri,"4. 	  SaЗde Bucal")
Aadd(aDescri,"4.1     Pessoas submetidas a Fluorterapia")
Aadd(aDescri,"4.2 	  Pessoas submetidas a terapia periodontal bАsica (15 anos ou mais)")
Aadd(aDescri,"4.3 	  Dente con tratamento endodТntico concluМdo")
Aadd(aDescri,"4.4 	  Pessoas que receberam selantes (menores de 15 anos)")
Aadd(aDescri,"4.5 	  Odontalgia Aguda")
Aadd(aDescri,"5. 	  SaЗde Mental")
Aadd(aDescri,"5.1 	  Pacientes em Hospital-Dia")
Aadd(aDescri,"5.2 	  InternaГУes psiquiАtrica por psicoses e neuroses graves")
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё P412A3CAB Ё Autor Ё Helio F. R. Lecchi	 Ё Data Ё 30/09/05 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Imprime cabecalho  Anexo 3                                  Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё P412A3CAB()                                                 Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                    Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function P412A3CAB()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicia nova pagina de impressao                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:StartPage()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Box Principal...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:Box( 030,030,nLinMax, nColMax )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega e Imprime Logotipo da Empresa...                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
fLogoEmp(@cFileLogo)
oPrint:Line(30,50,30,nColMax)
If  File(cFilelogo)
	oPrint:SayBitmap(080,50, cFileLogo,400,090)
Endif 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Nome da Operadora...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cDet := ""
oPrint:say(100 ,500, BA0->BA0_NOMINT , oFont12)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Endereco...                                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(150 , 500 , BA0->BA0_END + space(02) + BA0->BA0_BAIRRO                          , oFont09)
oPrint:say(200 , 500 , BA0->BA0_CEP + space(2)+  BA0->BA0_CIDADE + space(2)+ BA0->BA0_EST , oFont09)
oPrint:say(250 ,500,  space(20)+"ANEXO III" , oFont12)
oPrint:line(300,nColIni - 20,300, nColMax)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 1. Numero do registro na ANS...                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
li  := 330
oPrint:say(li , nColIni , "1. Codigo No.", oFont08n)
oPrint:say(li , 254, BA0->BA0_SUSEP, oFont09Pd)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 2. Razao Social                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , 936 , "2. Razao Social:", oFont08n )
oPrint:say(li , 1242, BA0->BA0_NOMINT, oFont09Pd)
li +=50
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 3. CNPJ                                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , nColIni , "3. CNPJ:", oFont08n)
oPrint:say(li , 234, Trans(BA0->BA0_CGC, PesqPict("BA0", "BA0_CGC")), oFont09Pd)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 4. Periodo                                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , 1188, "4. Periodo:", oFont08n )
oPrint:say(li , 1404, cMesDe + "/" + cAnoDe, oFont09Pd)
oPrint:say(li , 1548, "a", oFont08n )
oPrint:say(li , 1602, cMesAt + "/" + cAnoAt, oFont09Pd)
li +=50 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 5. Tipo de comercializacao                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(li , nColIni , "5. Tipo de comercializacao:", oFont08n)
oPrint:say(li , 594, "Exclusivamente Odontologica:", oFont08n)
fDrawBox(li,1080)
oPrint:say(li , 1152, "Sim", oFont08n)

fDrawBox(li,1260)
oPrint:say(li , 1280, "x", oFont09pd)
oPrint:say(li , 1332, "Nao", oFont08n)
li +=50

oPrint:Box(Li, nColIni - 20,Li+150,1800)
//oPrint:Box(Li, 1404,Li+50 + 100,1800)
oPrint:Box(Li, 1800,Li+50 + 100,nColMax)
li +=50

oPrint:say(li , 144, "Item", oFont08n)
//oPrint:say(li , 1440, "No. de Expostos", oFont08n)
oPrint:say(li , 1890, "No. de Eventos", oFont08n)
li +=100
oPrint:line(li,nColIni - 20,li, nColMax)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa contador de linhas                     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLin := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммямммммммммммкмммммммямммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁCarDescriA3╨Autor  ЁThiago Machado Correa╨ Data Ё  28/08/05   ╨╠╠
╠╠лммммммммммьмммммммммммймммммммомммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Carrega array com descricoes								    ╨╠╠
╠╠╨          Ё                                                              ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                           ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function CarDescriA3()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Array Anexo 3						                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFiltro := " SELECT X5_CHAVE,X5_DESCRI "
cFiltro += " FROM " + RetSqlName("SX5")
cFiltro += " WHERE X5_TABELA = 'BS' "
PLSQuery(cFiltro,"SX5QRY")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa SX5 para carregar o arrey aAnexo3                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SX5QRY->(dbEval({ || aadd(aAnexo3,{SX5QRY->X5_CHAVE,X5_DESCRI}) }))
          
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha area de trabalho                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SX5QRY->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inclui as descricoes de internacao Item 4                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aAnexo3,{"4","INTERNACOES"})
aadd(aAnexo3,{"4.01","CIRURGICA"})
aadd(aAnexo3,{"4.02","CLINICA"})
aadd(aAnexo3,{"4.03","OBSTETRICA"})
aadd(aAnexo3,{"4.04","PEDIATRICA"})
aadd(aAnexo3,{"4.05","PSIQUIATRICA"})
aadd(aAnexo3,{"5","DIаRIAS DE UTI"})
aadd(aAnexo3,{"5.01","NEONATAL"})
aadd(aAnexo3,{"5.02","INFANTIL"})
aadd(aAnexo3,{"5.03","ADULTO"})

Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё CriaSX1   Ё Autor Ё Microsiga - PLS      Ё Data Ё 27.01.06 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Atualiza SX1                                               Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/

Static Function CriaSX1()

Local aRegs	:=	{}

aadd(aRegs,{cPerg,"01","Mes De             ?","","","mv_ch1","C", 2,0,0,"G","","mv_par01",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"02","Ano De             ?","","","mv_ch2","C", 4,0,0,"G","","mv_par02",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"03","Mes AtИ            ?","","","mv_ch3","C", 2,0,0,"G","","mv_par03",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"04","Ano AtИ            ?","","","mv_ch4","C", 4,0,0,"G","","mv_par04",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"05","Grupo Gerencial    ?","","","mv_ch5","C", 4,0,0,"G","","mv_par05",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","","BSB",""})
aadd(aRegs,{cPerg,"06","Operadora          ?","","","mv_ch6","C", 4,0,0,"G","","mv_par06",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","","B89",""})
aadd(aRegs,{cPerg,"07","Aglutina           ?","","","mv_ch7","N", 1,0,0,"C","","mv_par07","NЦo"    ,"","","","","B.E e E.N.B"       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"08","Resumo             ?","","","mv_ch8","N", 1,0,0,"C","","mv_par08","NЦo"    ,"","","","","Sim"       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})

PlsVldPerg( aRegs )
    
Return

Static Function SomaVidas(cNat, cTipPla, cGruBen,cTipo)
Local cValor
Local cFiltro 

If cTipo = "1"
	cFiltro := 	"SELECT SUM(BDZ_QTDBEN) TOTVID "
	cFiltro += " FROM " + RetSqlName("BDZ")	
Else
	cFiltro := 	"SELECT MAX(BDZ_VIDAS) TOTVID "
	cFiltro += " FROM " + RetSqlName("BDZ") 
	cFiltro += ","+ RetSqlName("BF0") 
EndIf
cFiltro += " WHERE BDZ_FILIAL = '"  + xFilial("BDZ") + "' AND " 
cFiltro +=       " BDZ_CODOPE = '"  + cOper   + "' AND " 
cFiltro +=       " BDZ_GRUGEN = '"  + cGrupo  + "' AND " 
cFiltro +=       " BDZ_ANOMES >= '" + cAnoMesDe + "' AND "
cFiltro +=       " BDZ_ANOMES <= '" + cAnoMesAt + "' AND "
cFiltro +=       " BDZ_TIPPLA = '" + cTipPla + "' AND "
If cGruben = '4'
	cFiltro +=       " BDZ_GRUBEN IN ('1','2') AND "	
Else
	cFiltro +=       " BDZ_GRUBEN = '" + cGruBen + "' AND "
EndIf
If cTipo = "1"
	cFiltro +=		 " BDZ_QTDBEN <> 0  AND "
	cFiltro +=       RetSqlName("BDZ")+".D_E_L_E_T_ <> '*' "
Else
	cFiltro +=		 " BDZ_STATUS IN ('I','P') AND BDZ_CODIGO <> '       '  AND "
	cFiltro +=       RetSqlName("BDZ")+".D_E_L_E_T_ <> '*' "
	cFiltro +=       " AND BF0_FILIAL = '"+xFilial("BF0")+"' AND "
	cFiltro +=       " BF0_GRUGEN = BDZ_GRUGEN AND "
	cFiltro +=       " BF0_CODIGO = BDZ_CODIGO AND "
	cFiltro +=       " BF0_CODSUP = '"+cNat+"' AND "
	cFiltro +=       RetSqlName("BF0")+".D_E_L_E_T_ <> '*' "
EndIf

PLSQuery(cFiltro,"BF0QRY")

If cTipo = "1"
	cValor := BF0QRY->TOTVID
Else
	cValor := Trans(BF0QRY->TOTVID , "@E 999999.99") 
EndIf

BF0QRY->(DbCloseArea())

Return(cValor)
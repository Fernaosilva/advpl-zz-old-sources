
#include "PROTHEUS.CH"

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё PLSR233  Ё Autor Ё Eduardo Cardoso MoraesЁ Data Ё 28.05.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Relatorio de recibo de reembolso                           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё plsr233(void)                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PLS                                                        Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLSR233()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL CbCont,cabec1,cabec2,cabec3,nPos,wnrel
LOCAL tamanho	:= "M"
LOCAL titulo	:= "RECIBO"
LOCAL cDesc1	:= " "
LOCAL cDesc2	:= ""
LOCAL cDesc3	:= ""

Local aArea		:= GetArea()
Private cPerg	:= "PLR233" 

PRIVATE aReturn 	:= { "ZEBRADO", 1,"ADMINISTRACAO", 2, 2, 1, "", 1 } //"Zebrado"###"Administracao"
PRIVATE aLinha		:= { }
PRIVATE nomeprog	:="PLSR233",nLastKey := 0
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
oFont12		:= TFont():New("Tahoma",12,12,,.T.,,,,.T.,.F.)		//Normal s/negrito
oFont12n	:= TFont():New("Tahoma",12,12,,.T.,,,,.T.,.F.)		//Negrito
oFont15 	:= TFont():New("Tahoma",15,15,,.F.,,,,.T.,.F.)		
oFont15n	:= TFont():New("Tahoma",15,15,,.T.,,,,.T.,.F.)		//Negrito
oFont21n	:= TFont():New("Tahoma",21,21,,.T.,,,,.T.,.T.)      	//Negrito
oFont16n	:= TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)        //Negrito
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para parametros                         Ё
//Ё mv_par01 // Mes Base ?                                       Ё
//Ё mv_par02 // Ano Base ?                                       Ё
//Ё mv_par03 // Grupo Gerencial                                  Ё
//Ё mv_par04 // Codigo da Operadora                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

AjustaSX1()

If  ! pergunte(cPerg,.T.)
	Return .F.
Endif
cNUM    := mv_par01
cVia    := mv_par02
//cGrupo  := mv_par03
//cOper   := mv_par04
//cAnoMes := cAno + cMes
 

DbselectArea("BKD")
Dbsetorder(2)
IF !Dbseek(xfilial()+cNum)
	Alert('Reembolso nao encontrado! ')
	Return
Endif



 DbselectArea("SE1")
 Dbsetorder(1)
    
IF !Dbseek(xfilial()+BKD->BKD_CHVSE1)
// .or. EMPTY(SE1->E1_BAIXA)
	
		Alert('Reembolso em aberto! ')
		Return
	
Endif

	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Funcao SetPrint...                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
wnrel:="PLSR410"            											//--Nome Default do relatorio em Disco
//wnrel:=SetPrint("BKD",wnrel,,@Titulo,cDesc1,cDesc2,cDesc3,.F.,{},.F.,tamanho)
If  nLastKey = 27
	Set Filter To
	Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Objeto para impressao grafica...                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint 	:= TMSPrinter():New("Recido de reembolso") //"Resumo mensal para entrega do CIP a ANS"
oPrint	:SetPortrait()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa relatorio...                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RptStatus({|lEnd| R410Imp(@lEnd,wnRel,"BDZ")},Titulo)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Visualiza impressao grafica antes de imprimir...                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:Preview()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Restaura ambiente...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RestArea( aArea)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do programa...                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё R410IMP  Ё Autor Ё Wagner Mobile Costa   Ё Data Ё 06/06/03 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Chamada do Relatorio                                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё PLSR410                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function R410Imp(lEnd,wnRel,cString)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private cFileLogo		:= ""
Private cStartPath 		:= GetSrvProfString("Startpath","")
Private nLinMax			:= 3150									//-- Numero maximo de Linhas
Private nColMax			:= 2350									//-- Numero maximo de Colunas
Private nColIni			:= 100                                   //-- Coluna Lateral (inicial) Esquerda
Private li 				:= 50 									//-- Contador de Linhas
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
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona indices                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//BA0->(DbSetOrder(1))  // Operadora
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona arquivos                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//BA0->(DbSeek(xFilial("BA0")+ cOper)) // Operadora
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressao...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 

coPE:=  Posicione("BA0",1,xFilial("BA0")+BKD->BKD_CODINT,"BA0_CODINT")


oPrint:SetPortrait()		//--Modo retrato
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLS232CAB()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё IMPRIME OS DADOS DO RECIBO                       	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

cUSR:=  Posicione("BA1",2,xFilial("BA1")+BKD->BKD_CODINT+BKD->BKD_CODEMP+BKD->BKD_MATRIC+BKD->BKD_TIPREG,"BA1_NOMUSR")       
cPres:= Posicione("BK6",3,xFilial("BK6")+BKD->BKD_CODCRE,"BK6_NOME")
	oPrint:say(450 , nColIni+50, "REEMBOLSO: "+BKD->BKD_CODRBS, oFont10n)
//	oPrint:say(450 , nColIni+50, "REEMBOLSO: ", oFont12)
	li:=680
 cVAL := STR(BKD->BKD_VLRREM,17,2)
	oPrint:say(li , nColIni+300, "Recebi de "+Rtrim(BA0->BA0_NOMINT)+"  "+" O VALOR DE R$ "+	cVal , oFont10n)
	li +=50
	oPrint:say(li , nColIni, "("+extenso(BKD->BKD_VLRREM)+" ), referente a reembolso de servicos pagos a", oFont10n)
	li +=50
	oPrint:say(li , nColIni, Rtrim(BK6->BK6_NOME)+ ".", oFont10n)
	li +=350
	oPrint:say(li , nColIni+100,Rtrim(BA0->BA0_CIDADE)+", "+SUBS(DTOC(SE1->E1_BAIXA),1,2)+ "  de  "+MesExtenso(val(SUBS(DTOC(SE1->E1_BAIXA),4,2)))+"  de   20"+SUBS(DTOC(SE1->E1_BAIXA),7,2) , oFont10n)
//	oPrint:say(li , nColIni+100, repl("-",50), oFont10n)
	
	li +=200
                               
	oPrint:say(li , nColIni, repl("_",50), oFont10n)
	li +=50
	oPrint:say(li , nColIni, BA1->BA1_NOMUSR, oFont10n)
	li +=50
	oPrint:say(li , nColIni, "MATRICULA: "+BKD->BKD_CODINT+"."+BKD->BKD_CODEMP+"."+BKD->BKD_MATRIC+"."+BKD->BKD_TIPREG, oFont10n)
	
	li +=30                                         
		/*
	oPrint:say(li , nColIni, "Matricula: "+BKD->BKD_CODINT+BKD->BKD_MATRIC+BKD->BKD_TIPREG+BKD->BKD_DIGITO, oFont10n)
	      */
	
oPrint:EndPage()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo de trabalho                         	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                    	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return .t.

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
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca logotipo                                   	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  cTipo =="1"
	cLogo := cStartPath + "LGRL"+FWCompany()+FWCodFil()+".BMP" 	// Empresa+Filial
	If  ! File( cLogo )
		cLogo := cStartPath + "LGRL"+FWCompany()+".BMP" 			// Empresa
	Endif
Else
	cLogo := cStartPath + "LogoSiga.bmp"
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                    	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё PLS232CABЁ Autor Ё Eduardo Moraes        Ё Data Ё 26/05/04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Imprime cabecalho                                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PLS232CAB()                                                Ё╠╠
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

Static Function PLS232CAB()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicia nova pagina de impressao                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:StartPage() 			//--Inicia uma nova pagina
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Box Principal...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:Box( 030,030,380, nColMax )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega e Imprime Logotipo da Empresa...                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Dbselectarea("BA0")
Dbsetorder(1)
Dbseek(xfilial()+BKD->BKD_CODINT)

fLogoEmp(@cFileLogo)
//oPrint:Line(30,50,30,nColMax)
If  File(cFilelogo)
	oPrint:SayBitmap(080,100, cFileLogo,400,090) 		//-- Tem que estar abaixo do RootPath
Endif 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Nome da Operadora...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cDet := ""
oPrint:say(050 ,600," RECIBO DE PAGAMENTO DE REEMBOLSO " , oFont12)
oPrint:say(100 ,600, BA0->BA0_NOMINT , oFont12)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Endereco...                                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oPrint:say(150 , 600 , "DEPARTAMENTO COMERCIAL"                       , oFont12)
oPrint:say(200 , 600 ,Rtrim(BA0->BA0_END) + space(02) + Rtrim(BA0->BA0_BAIRRO)+ space(2)+  BA0->BA0_CIDADE + space(2)+ BA0->BA0_EST , oFont09)
oPrint:say(250 , 600 , "TEL: "+BA0->BA0_TELEF1, oFont09)
oPrint:line(380,030,380, nColMax)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 1. Numero do registro na ANS...                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
li  := 300

nLin := 0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                     	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

Return()               


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Funcao que cria                                   	                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

Static Function AjustaSX1()
local aregs := {}
aadd(aRegs,{"PLR233","01","Num. Reembolso ?","Num. Reembolso ?","Num. Reembolso ?","mv_ch1","C", 6,0,0,"G","naovazio","mv_par01","","","","000002","","","","","","","","","","","","","","","","","","","","","BKZ",""})
PLSVLDPERG(aRegs)

Return

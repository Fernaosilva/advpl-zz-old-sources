
#INCLUDE "rwmake.ch"

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLSR677   ╨ Autor Ё Rafael P. Rizzatto ╨ Data Ё  08/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Descricao Ё Emite relatorio com a composicao do SE1-Titulo a Receber   ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP6 IDE                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Function PLSR677()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := "de acordo com os parametros informados pelo usuario."
Local cDesc3         := ""
Local cPict          := ""
Local imprime        := .T.
Local aOrd           := {}
Private cTitulo      := "Contas a Receber x Composicao de Cobranca"
Private cCabec1      := "Pfx Numero P  Cliente   Nome Cliente                             Emissao   "
Private cCabec2      := " Matricula              Nome Usuario                             Cod Descricao Lancamento                    Valor "
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 132
Private cTamanho     := "M"
Private cNomeprog    := "PLSR677" // Coloque aqui o nome do programa para impressao no cabecalho
Private nCaracter    := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag		 := 01
Private wnrel		 := "PLSR677" // Coloque aqui o nome do arquivo usado para impressao em disco
Private nLimite		 := 132
Private cPerg        := "PLR677"
Private cAlias       := "SE1"
Private cSintetico   := ""
Private nLi          := 70
Private nLinPag      := 58
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ajusta perguntas                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1() //nova pergunta...
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta a interface padrao com o usuario...                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
wnrel := SetPrint(cAlias,cNomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,cTamanho,,.T.)
If  nLastKey == 27
	Return
Endif
SetDefault(aReturn,cAlias)
If  nLastKey == 27
    Return
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza perguntas                                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.)            
cEmissDe	:= dtos(mv_par01)
cEmissAte   := dtos(mv_par02)
cGrpDe   	:= mv_par03
cGrpAte  	:= mv_par04
cPrefixDe 	:= mv_par05
cPrefixAte	:= mv_par06
cTitDe  	:= mv_par07
cTitAte 	:= mv_par08
cCliDe  	:= mv_par09                                
cCliAte 	:= mv_par10                         
nTipo   	:= mv_par11                         
nCaracter   := If(aReturn[4]==1,15,18)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processamento. RPTSTATUS monta janela com a regua de processamento. Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RptStatus({|| RunReport(cCabec1,cCabec2,cTitulo) },cTitulo)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do programa                                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Fun┤└o    ЁRUNREPORT ╨ Autor Ё AP6 IDE            ╨ Data Ё  08/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Descri┤└o Ё Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS ╨╠╠
╠╠╨          Ё monta a janela com a regua de processamento.               ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Programa principal                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function RunReport(cCabec1,cCabec2,cTitulo)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local nTotCod  	:= 0
Local nTotDia  	:= 0
Local nTotGer  	:= 0
Local cInd   	:= CriaTrab(nil,.F.)
Local cOrdem   	:= ''
Local cFor		:= ''
Local cMatAnt   := ""
Local cCodAnt   := ""
Local cDesAnt   := ""
Local cUsuar    := space(64)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Expressao de filtro...                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cQuery := " SELECT E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_CLIENTE, E1_LOJA, E1_EMISSAO, E1_VALOR FROM " + RetSqlName("SE1")
cQuery += " Where E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "   AND E1_PREFIXO >= '" + cPrefixDe + "' AND E1_PREFIXO <= '" + cPrefixAte + "' "
cQuery += "   AND E1_NUM >= '"     + cTitDe    + "' AND E1_NUM <= '"     + cTitAte    + "' "
cQuery += "   AND E1_EMISSAO >= '" + cEmissDe  + "' AND E1_EMISSAO <= '" + cEmissAte  + "' "
cQuery += "   AND E1_CLIENTE >= '" + cCliDe    + "' AND E1_CLIENTE <= '" + cCliAte    + "' "
cQuery += "   AND E1_CODEMP >= '"  + cGrpDe    + "' AND E1_CODEMP <= '"  + cGrpAte    + "' "
cQuery += "   AND SUBSTRING(E1_ORIGEM,1,3) = 'PLS' "
cQuery += "   AND D_E_L_E_T_ = ' ' " 
cQuery += " ORDER BY E1_EMISSAO "
PLSQUERY(cQuery,"TRB")
TRB->(DbGoTop())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona indices                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SA1->(DbSetOrder(1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Filtra e ordena BM1                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  nTipo == 1
    BM1->(DbSetOrder(4))
Else
    cOrdem := "BM1_FILIAL+BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT+BM1_CODTIP"
    cFor := "BM1_FILIAL = '" + xFilial("BM1") + "'"
    cFor += " .and. BM1_PREFIX >= '" + cPrefixDe + "' .and. BM1_PREFIX <= '" + cPrefixAte + "'"
    cFor += " .and. BM1_NUMTIT >= '" + cTitDe    + "' .and. BM1_NUMTIT <= '" + cTitAte    + "'"
    BM1->(IndRegua("BM1",cInd,cOrdem,nil,cFor,nil,.T.))
Endif        
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Incializa controle de data                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dDatAnt := TRB->E1_EMISSAO
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa o arquivo de trabalho                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While !TRB->(EOF())        
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©       
	//Ё Verifica o cancelamento pelo usuario...                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  lAbortPrint
		@nLi,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Salta titulos referentes a abatimentos                              Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If  TRB->E1_TIPO $ MVABATIM
        sleep(200)
        TRB->(dbSkip())
        Loop
    Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se houve quebra de data                                    Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  dDatAnt <> TRB->E1_EMISSAO
        cLinha := space(24) + "Total nesta Data" + space(25) + ;
                   dtoc(dDatAnt) + space(27) + ;
		           Transform(nTotDia,"@E 999,999,999.99")
        R677Linha(cLinha,2,0)                   
		cLinha := Replicate("-",nLimite)
        R677Linha(cLinha,1,0)
		nTotDia := 0                   
	Else
	    nLi++
	Endif                           
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©       
	//Ё Posiciona no SA1-Clientes                                           Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If  SA1->(A1_FILIAL+A1_COD+A1_LOJA) <> xFilial("SA1")+TRB->(E1_CLIENTE+E1_LOJA)
	    SA1->(msSeek(xFilial("SA1")+TRB->(E1_CLIENTE+E1_LOJA)))
	Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©       
	//Ё Lista SE1-Contas a Receber                                          Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    cLinha := TRB->E1_PREFIXO + space(01) + ;
               TRB->E1_NUM + space(01) + ;
	           TRB->E1_PARCELA + space(02) + ;
	           TRB->E1_CLIENTE+"-"+TRB->E1_LOJA + space(01) + ;
	           SA1->A1_NOME + space(01) + ;
	           dtoc(TRB->E1_EMISSAO) + space(27) + ;
	           TransForm(TRB->E1_VALOR,"@E 999,999,999.99")                        
    R677Linha(cLinha,1,0)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa BM1-Composicao de Cobranca                                 Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BM1->(msSeek(xFilial("BM1")+TRB->E1_PREFIXO+TRB->E1_NUM+TRB->E1_PARCELA+TRB->E1_TIPO))
    cMatAnt := ""
    cCodAnt := BM1->BM1_CODTIP
    cDesAnt := BM1->BM1_DESTIP
    nTotBm1 := 0
    nTotCod := 0
	While ! BM1->(eof()) .and. BM1->(BM1_FILIAL+BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT) == ;
                                xFilial("BM1")+TRB->E1_PREFIXO+TRB->E1_NUM+TRB->E1_PARCELA+TRB->E1_TIPO
   	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Lista BM1                                                           Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       If  nTipo == 1
           If  cMatAnt <> BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG+BM1_DIGITO)
               cUsuar := space(02) + ;
                         TRANSFORM(BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG+BM1_DIGITO),"@R 9999.9999.999999.99-9") + space(01) + ;
	                     BM1->BM1_NOMUSR
    	   Endif
           cLinha := cUsuar + space(01) + ;
		             BM1->BM1_CODTIP + space(01) + ;
		             BM1->BM1_DESTIP + space(01) + ;
		             TransForm(BM1->BM1_VALOR,"@E 999,999,999.99")
           R677Linha(cLinha,1,0)
      	   cUsuar  := space(64)
           nTotBM1 += BM1->BM1_VALOR                            
           cMatAnt := BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG+BM1_DIGITO)
       Else
           If  cCodAnt <> BM1->BM1_CODTIP
               cLinha := cUsuar + space(01) + ;
	    	             cCodAnt + space(01) + ;
		                 cDesAnt + space(01) + ;
		                 TransForm(nTotCod,"@E 999,999,999.99")
               R677Linha(cLinha,1,0)     
               nTotCod := 0
           Endif
           nTotCod += BM1->BM1_VALOR                            
           nTotBM1 += BM1->BM1_VALOR                            
           cCodAnt := BM1->BM1_CODTIP
           cDesAnt := BM1->BM1_DESTIP
       Endif           
   	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 	   //Ё Acessa proximo registro                                             Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   BM1->(dbSkip())	                                     
	EndDo		                                             
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime ultimo codigo processado                                    Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If  nTipo == 2
        cLinha := cUsuar + space(01) + ;
  	              cCodAnt + space(01) + ;
                  cDesAnt + space(01) + ;
                  TransForm(nTotCod,"@E 999,999,999.99")
        R677Linha(cLinha,1,0)     
    Endif    
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se total do BM1 = E1_VALOR                                 Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If  nTotBM1 <> TRB->E1_VALOR
        @ nLi, 117 pSay "Dif SE1 x BM1"
    Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©       
	//Ё Acumula no total do dia                                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nTotDia += TRB->E1_VALOR 
	nTotGer += TRB->E1_VALOR 
    dDatAnt := TRB->E1_EMISSAO
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acessa proximo registro                                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	TRB->(dbSkip())
EndDo                                         
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Lista total do dia                                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cLinha := space(24) + "Total nesta Data" + space(25) + ;
           dtoc(dDatAnt) + space(27) + ;
           Transform(nTotDia,"@E 999,999,999.99")
R677Linha(cLinha,2,0)
cLinha := Replicate("-",nLimite)
R677Linha(cLinha,1,0)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Lista total geral                                                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cLinha := space(24) + "Total geral     " + space(60) + ;
           Transform(nTotGer,"@E 999,999,999.99")
R677Linha(cLinha,1,0)
cLinha := Replicate("-",nLimite)
R677Linha(cLinha,1,0)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo de trabalho                                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TRB->(DbCloseArea())
BM1->(dbClearFilter())
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Finaliza a execucao do relatorio...                                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SET DEVICE TO SCREEN
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se impressao em disco, chama o gerenciador de impressao...          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
MS_FLUSH()
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R677Linha Ё Autor Ё Angelo Sperandio     Ё Data Ё 03.02.05 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime linha de detalhe                                   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/

Static Function R677Linha(cLinha,nAntes,nApos)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declara variaveis                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL i 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salta linhas antes                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For i := 1 to nAntes
    nli++
Next    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  nli > nLinPag
    nli := Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,cTamanho,nCaracter)
    nli++
Endif    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime linha de detalhe                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ nLi, 0 pSay cLinha
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salta linhas apos                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For i := 1 to nApos
    nli++
Next    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё CriaSX1   Ё Autor Ё Angelo Sperandio     Ё Data Ё 03.02.05 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Atualiza SX1                                               Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/

Static Function CriaSX1()

Local aRegs	:=	{}

aadd(aRegs,{cPerg,"01","Emissao De"         ,"","","mv_ch1","D", 8,0,0,"G","","mv_par01",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"02","Emissao Ate"        ,"","","mv_ch2","D", 8,0,0,"G","","mv_par02",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"03","Grupo/Empresa De"   ,"","","mv_ch3","C", 4,0,0,"G","","mv_par03",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","","B7A",""})
aadd(aRegs,{cPerg,"04","Grupo/Empresa Ate"  ,"","","mv_ch4","C", 4,0,0,"G","","mv_par04",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","","B7A",""})
aadd(aRegs,{cPerg,"05","Prefixo De"         ,"","","mv_ch5","C", 3,0,0,"G","","mv_par05",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"06","Prefixo Ate"        ,"","","mv_ch6","C", 3,0,0,"G","","mv_par06",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"07","Titulo De"          ,"","","mv_ch7","C", 6,0,0,"G","","mv_par07",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"08","Titulo Ate"         ,"","","mv_ch8","C", 6,0,0,"G","","mv_par08",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"09","Cliente De"         ,"","","mv_ch9","C", 6,0,0,"G","","mv_par09",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","","SA1",""})
aadd(aRegs,{cPerg,"10","Cliente Ate"        ,"","","mv_cha","C", 6,0,0,"G","","mv_par10",""            ,"","","","",""               ,"","","","",""              ,"","","","",""       ,"","","","","","","","","SA1",""})
aadd(aRegs,{cPerg,"11","Lista por"          ,"","","mv_chb","N", 1,0,0,"C","","mv_par11","Matricula"   ,"","","","","Cod Lancto"     ,"","","","",""              ,"","","","",""       ,"","","","","","","","","SA1",""})

PlsVldPerg( aRegs )
    
Return


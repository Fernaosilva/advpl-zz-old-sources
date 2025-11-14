#INCLUDE "Fivewin.ch"
#INCLUDE "SIGA.ch"
#Include "COLORS.CH"
#Include "FONT.CH"                          
#INCLUDE "KEXA170.CH" 

/*/  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXA170  º Autor ³ Kleber             º Data ³  31/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ BAIXA DE TITULOS (CONTA CORRENTE)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracoes³                                                            º±±
±±º17/09/2003³ Inclusão do campo para informar o juros pago pelo cliente, º±±
±±º			 ³ este valor sera considerado no caixa mas na baixa do titu- º±±
±±º			 ³ nao sera considerado. - Ronaldo Ricardo					  º±±
±±³ Alterado ³Priscila Prado   - 30/11/04                                 ³±±
±±³          ³Ajustes para recebimento em outras moedas.                  ³±±
±±³          ³Contempla Nicaragua.                                        ³±±
±±³13/09/05  ³BOPS 84570 - Magh Moura                                     ³±±
±±³          ³O descrito no Bops nao Procede uma vez que a baixa de titu- ³±±
±±³          ³los eh feita a partir do indice M (E1_FILIAL + E1_CLIENTE + ³±±
±±³          ³E1_LOJA + DTOS(E1_VENCREA), porem, a pedido da Claudia Gus- ³±±
±±³          ³mao, a mBrowse devera seguir o indice 8 (E1_FILIAL + E1_CLI-³±±
±±³          ³ENTE + E1_LOJA + E1_STATUS + DTOS(E1_VENCREA).              ³±±
±±³16/05/06  ³BOPS 97850 - Danilo Calil                                   ³±±
±±³          ³Incluida a possilidade de digitar o desconto ao realizar o  ³±±
±±³          ³recebimento de um Conta Corrente, pelo objetvo oDesconto.   ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXA170()

Local   cCondicao  := ""
Local   cFilSE1    := ".T."
Local   aIndSE1    := {}		
Local   aFixe      := {{ OemToAnsi(STR0001),"E1_CLIENTE" },;		     //"Cod.Cliente"
                        { OemToAnsi(STR0097),"E1_LOJA"  },;            //"Loja"
                        { OemToAnsi(STR0002),"E1_NOMCLI"  },;          //"Cliente"
                        { OemToAnsi(STR0007),"E1_TIPO"    },;          //"Tipo"
                        { OemToAnsi(STR0004),"E1_VALOR"   },;	        //"Parcela"
                        { OemToAnsi(STR0005),"E1_SALDO"   },;          //"Valor"    
                        { OemToAnsi(STR0003),"E1_VENCREA" },;          //"Vencimento"
                        { OemToAnsi(STR0006),"E1_PARCELA" },;	        //"Parcela"
                        { OemToAnsi(STR0008),"E1_NATUREZ "},;          //"Natureza"
                        { OemToAnsi(STR0009),"E1_BAIXA"   },;          //"Baixa "    
                        { OemToAnsi(STR0010),"E1_PORTADO" }}           //"Caixa"    

Private cCadastro   := OemToAnsi(STR0011)                             //"Baixa de Titulos "
Private aRotina     := {{OemToAnsi(STR0012),"PesqBrw"   , 0 , 1},;   //"Pesquisar"   
     	                   {OemToAnsi(STR0013),'KEXA171' , 0 , 2},;   //"Baixar"       //4
 	   	                {OemToAnsi(STR0014),'KEXA171' , 0 , 3}}    //"Cancelar"     //5
               
Private nIndSE1 	     		   	   
Private bFiltraBrw  := {|| Nil}		
Private nSinalClone :=0

Private  nCheck 	    := Iif(lFiscal,2,1)
Private  lCheck 	    := .F.
Private  lCheck3      := .F.

If cPaisLoc != "BRA"
   Private cCalcImpV    := "N"  //Usado na funcao Lj220ImpLoc(LOJA220A)
   Private cSimbCheq    := AllTrim(MVCHEQUE)  //Usado na funcao CalcCond(LOJA220B)
   Private dDataCN	    := dDataBase  //Data utilizada como referencia durante utilizacao da Condicao Negociada
   Private aDadosJur    := {0,0,0,0,0,0,0,0,0}	   	
   Private nVlrFSD      := 0
EndIf   

cFiltro             := " "
cTrabSE1            := " "
cIndexSE1           := " "

cCondicao := "SE1->E1_CORRENT == 'S' .AND. "		


dbSelectArea("SE1")
dbSetOrder(8) //E1_FILIAL + E1_CLIENTE + E1_LOJA + E1_STATUS + DtoS(E1_VENCREA)

cCondicao += cFilSE1			
bFiltraBrw := {|| FilBrowse("SE1",aIndSE1,@cCondicao) }		
Eval(bFiltraBrw)		

dbSelectArea("SE1")
mBrowse( 6, 1,22,75,"SE1",aFixe,"SE1->E1_SALDO = 0",,,,)		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a integridade da rotina                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE1")		
RetIndex("SE1")			
dbClearFilter()			
aEval(aIndSE1,{|x| Ferase(x[1]+OrdBagExt())})			

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXA171  º Autor ³                    º Data ³  31/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ FUNCAO BAIXA OU CANCELA BAIXA DE TITULOS.                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³13/09/05³084570³Seta novamente indice do SE1 para Ordem 8 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/ 
Function KEXA171(Alias,nRec,nOpcx)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local   aResultado  := {}  
Local 	nDesconto 	:= 0											//Valor do desconto
Local   oDesconto	 												//Objeto do desconto

Private dData       := dDataBase
Private cCodCli     := CriaVar("A1_COD")
Private cLoja       := CriaVar("A1_LOJA")
Private aFormas     := {}
Private nSinal      := 0
Private nDinheiro   := 0
Private nCarCre     := 0
Private nCarDeb     := 0
Private nResto      := 0 
Private nCtotal     := 0
Private oResto
Private oSindlg
Private oCliente,oLoja,oSinal,oDinheiro,oCheque,oCarCre,oCarDeb
Private oCtotal  
Private oButton3,oButton4,oDlg2
Private cTitulo    	:= ""
Private cSituacao1 	:= ""
Private cSituacao2 	:= ""
Private oCncc
Private nCNCC      	:= 0
Private cTel       	:=""
Private linicio     :=.T.
Private  bFilSE1 := {|| Nil}		
Private  cCond,aIdxSE1 := {}		
Private  nMoedaCor := 1
Private  nTaxa     := 0
Private oJuros, _nJuros170 := 0
Private oTotal, _nTotal := 0
Private lKEXP170 := IIF(ExistBlock("KEXP170"),.T.,.F.)

DbSelectArea("SE1")		
//DbSetOrder(18)				
DbOrderNickName("KEXSE14")			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pego o Numero do Cliente do mBrowse               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
dbgoto(nRec)
cCodcli:= SE1->E1_CLIENTE
cLoja  := SE1->E1_LOJA
aResultado:=Aclone(Calcular(nOpcx,cCodCli,nCtotal,cTitulo,dData,nCNCC,oCtotal,oCncc,lInicio))              
nCNCC  :=aResultado[1][1]
nCtotal:=aResultado[1][2]

//Verifica se existe o ponto de entrada KEXP170 para retornar o valor inicial do juros
If lKEXP170
	_nJuros170 := ExecBlock("KEXP170",.F.,.F.,{cCodCli,cLoja,nCtotal})
EndIf

linicio:=.F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a Tela de Acordo com a Opcao                ³
//³ Baixar nOpcx == 2  //   Cancelar nOpcx == 3       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
cTitulo:=IF(nOpcx == 2,OemToAnsi(STR0015),OemToAnsi(STR0016))
                                          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de Fontes para esta janela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFntFecha  NAME "TIMES NEW ROMAN" SIZE 19,34 BOLD   //Largura x Altura
DEFINE FONT oFntFecha1 NAME "TIMES NEW ROMAN" SIZE 7,16
DEFINE FONT oFntFecha2 NAME "TIMES NEW ROMAN" SIZE 11.5,22 BOLD
DEFINE FONT oFntFecha3 NAME "Ms Sans Serif" BOLD
DEFINE FONT oFntFecha4 NAME "Mono As" SIZE 6,10
DEFINE FONT oFntFecha5 NAME "TIMES NEW ROMAN" SIZE 6,15 BOLD

cSituacao1:=IIF(nOpcx == 2,OemToAnsi(STR0061),OemToAnsi(STR0062))  //"Pagar","Vr.a Cancelar"                             
cSituacao2:=IIF(nOpcx == 2,OemToAnsi(STR0063),OemToAnsi(STR0064))                             

If nOpcx = 2

   DEFINE MSDIALOG oDlg2 FROM 092,105 To 361+40,390 TITLE OemtoAnsi(cTitulo) OF oDlg2 PIXEL	// Fechamento da Venda
     
     @ 012,005   To  113 , 140  LABEL ""  OF oDlg2   PIXEL	
     @ 113,005   To  133 , 140  LABEL ""  OF oDlg2   PIXEL	
     
     @  18 ,011   Say OemToAnsi(STR0025)             Size 58,8 FONT oFntFecha1 OF oDlg2  PIXEL 
     @  33 ,011   Say OemToAnsi(STR0026)             Size 58,8 FONT oFntFecha1 OF oDlg2  PIXEL 
     @  50 ,011   Say cSituacao1                     Size 58,8 FONT oFntFecha1 OF oDlg2  PIXEL 
     @  67 ,011   Say OemToAnsi(STR0102)             Size 58,8 FONT oFntFecha1 OF oDlg2  PIXEL		//"Juros: "
     @  82 ,011   Say OemToAnsi(STR0105)             Size 58,8 FONT oFntFecha1 OF oDlg2  PIXEL		//"Desconto: "
     @  98 ,011   Say OemToAnsi(STR0103)             Size 58,8 FONT oFntFecha1 OF oDlg2  PIXEL		//"Total Pago: "
     @ 117 ,011   Say cSituacao2                     Size 58,8 FONT oFntFecha1 OF oDlg2  PIXEL 
    
     @ 17,055    MSGet oCliente VAR cCodCli Size 60,10 FONT oFntFecha1 OF oDlg2;
                  Picture "@!" F3 "SA1" PIXEL Valid(ValClie(cCodCli,cLoja))

     @ 17,115    MSGet oLoja VAR cLoja  Size 20,10  FONT oFntFecha1 OF oDlg2;
                  Picture "@!" PIXEL Valid(VallOJA(cCodCli,cLoja))
             
     @ 32,055   MSGet oData VAR dData   Size 60,10 FONT oFntFecha1 OF oDlg2;
                  PIXEL;
                  valid(aResultado:=Aclone(Calcular(nOpcx,cCodCli,nCtotal,cTitulo,@dData,@nCNCC,@oCtotal,@oCncc,@linicio)),;
                  nCtotal:=aResultado[1][2],IIF(nCtotal = 0, .F. , .T.) .AND. NaoVazio())
       
     @ 49,055   MSGet oSinal VAR nSinal  Size 60,10 FONT oFntFecha1 OF oDlg2;
                  Picture PesqPict("SE5","E5_VALOR",16,nMoedaCor) PIXEL;
                  Valid (ValValor(cCodCli,nOpcx,dData,nSinal),SomaTot(nDesconto),nDinheiro:=nResto)

     @ 66,055   MSGet oJuros VAR _nJuros170 Size 60,10 FONT oFntFecha1 OF oDlg2;
     					Picture PesqPict("SE5","E5_VLJUROS",16,nMoedaCor) PIXEL;
     					Valid (_nJuros170 >= 0,SomaTot(nDesconto))          

     @ 81,055   MSGet oDesconto VAR nDesconto Size 60,10 FONT oFntFecha1 OF oDlg2;
     					Picture PesqPict("SE5","E5_VLDESCO",16,nMoedaCor) PIXEL;
     					Valid (nDesconto >= 0,SomaTot(nDesconto))          
     					
     @ 96,055   MSGet oTotal VAR _nTotal Size 60,10 FONT oFntFecha1 OF oDlg2;
                  Picture PesqPict("SE5","E5_VALOR",16,nMoedaCor) PIXEL		When .F.					

     @ 117,055   MSGet oCTotal VAR nCtotal  Size 60,10 FONT oFntFecha1 OF oDlg2;
                  Picture PesqPict("SE5","E5_VALOR",16,nMoedaCor) PIXEL		When .F.

 		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Botoes para confirmacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	  DEFINE SBUTTON FROM  140, 68  oButton3 TYPE 1 ENABLE OF oDlg2 ;
            Action (IIF(Finaliza(cCodCli,nOpcx,dData,cTel,_nJuros170,nDesconto),oDlg2:End(),))

     DEFINE SBUTTON FROM  140,110  oButton4 TYPE 2 ENABLE OF oDlg2 ;
            Action (oDlg2:End())

   ACTIVATE MSDIALOG oDlg2 CENTERED

Else
            
   XL:=15

   DEFINE MSDIALOG oDlg2 FROM 092,105 To 361+40,390 TITLE OemtoAnsi(cTitulo) OF oDlg2 PIXEL	// Fechamento da Venda

     @ 012   ,005   To   86-Xl , 140  LABEL ""  OF oDlg2   PIXEL	
     @  90-XL,005   To     125 , 140  LABEL ""  OF oDlg2   PIXEL	
     
     @  36-Xl,011   Say OemToAnsi(STR0025)             Size 58,8 FONT oFntFecha1 OF oDlg2  PIXEL 
     @  53-Xl,011   Say OemToAnsi(STR0026)             Size 58,8 FONT oFntFecha1 OF oDlg2  PIXEL 
     @  70-Xl,011   Say cSituacao1                      Size 58,8 FONT oFntFecha1 OF oDlg2  PIXEL 
     @ 124-Xl,011   Say cSituacao2                      Size 58,8 FONT oFntFecha1 OF oDlg2  PIXEL 
     @ 101-Xl,011   Say OemToAnsi(STR0081)              Size 58,8 FONT oFntFecha1 OF oDlg2  PIXEL 
    
     @ 035-XL,055 MSGet oCliente VAR cCodCli Size 60,10 FONT oFntFecha1 OF oDlg2;
                  Picture "@!" F3 "SA1" PIXEL Valid(ValClie(cCodCli,cLoja))
                   
     @ 035-XL, 115   MSGet oLoja VAR cLoja  Size 20,10  FONT oFntFecha1 OF oDlg2;
                  Picture "@!" PIXEL 	Valid(VallOJA(cCodCli,cLoja))
              
     @ 052-XL,055 MSGet oData VAR dData   Size 60,10 FONT oFntFecha1 OF oDlg2;
                  PIXEL;
                  valid(aResultado:=Aclone(Calcular(nOpcx,cCodCli,nCtotal,cTitulo,dData,nCNCC,oCtotal,oCncc,linicio)),;
                  nCNCC:=aResultado[1][1],nCtotal:=aResultado[1][2],IIF((nCtotal+nCNCC) = 0, .F. , .T.) .AND. NaoVazio())
     
     @ 069-XL,055 MSGet oSinal VAR nSinal  Size 60,10 FONT oFntFecha1 OF oDlg2;
                  Picture PesqPict("SE5","E5_VALOR",16,nMoedaCor) PIXEL When .F.
 
     @ 100-XL,055 MSGet oCNCC VAR nCNCC  Size 60,10 FONT oFntFecha1 OF oDlg2;
                   Picture PesqPict("SE5","E5_VALOR",16,nMoedaCor) PIXEL When .f.

     @ 123-XL,055 MSGet oCTotal VAR nCtotal  Size 60,10 FONT oFntFecha1 OF oDlg2;
                   Picture PesqPict("SE5","E5_VALOR",16,nMoedaCor) PIXEL When .f.

 		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Botoes para confirmacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

 	  DEFINE SBUTTON FROM  130, 68  oButton3 TYPE 1 ENABLE OF oDlg2 ;
 	         Action (Cancelar(cCodCli,dData,nSinal,nDinheiro,nCarCre,nCarDeb,nResto,oResto),oDlg2:End())

     DEFINE SBUTTON FROM  130,110  oButton4 TYPE 2 ENABLE OF oDlg2 ;
            Action (oDlg2:End())

     ACTIVATE MSDIALOG oDlg2 CENTERED

Endif

// Retorna o Indice para o mBrowse
cCond := "SE1->E1_CORRENT == 'S' .AND. "		
cCond += ".T."		                                                             

dbSelectArea("SE1")		
dbSetOrder(8)	//E1_FILIAL + E1_CLIENTE + E1_LOJA + E1_STATUS + DtoS(E1_VENCREA)				

bFilSE1 := {|| FilBrowse("SE1",aIdxSE1,@cCond) }		
Eval(bFilSE1)					  

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³FilterSE1Ini³ Autor ³                       ³ Data ³ 01/04/99 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Filtro inicial da mbrowse                    				    ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ kodak                         										 ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SE1Ini()

Return(xFilial("SE1") + "S")
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³FilterSE1Fim³ Autor ³                       ³ Data ³ 01/04/99 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Filtro final da mbrowse        				                   ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 													             ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SE1Fim()

Local cNumOrc:=""
SE1->(dbseek(xFilial("SE1") + "S"))
While !eof() .AND. SE1->E1_CORRENT = "S" .AND. xFilial("SE1") == SE1->E1_FILIAL
      cNumOrc:=E1_NUM
      SE1->(DBSKIP())
Enddo           

Return(xFilial("SE1") + "S" + cNumOrc)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ Finaliza   ³ Autor ³                       ³ Data ³ 01/04/99 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Filtro final da mbrowse        				                ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 													³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Finaliza(cCodCli,nOpcx,dData,cTel,_nJuros170,nDesconto)

Local lRet:= .T. //variavel para retorno da funcao

If _nJuros170 == Nil
	_nJuros170 := 0
EndIf

If nDesconto == Nil
	nDesconto := 0
EndIf

nSinalClone:= nSinal

//Soma juros no sinal
nSinal := (nSinal + _nJuros170) - nDesconto

IF !ValValor(cCodCli,nOpcx,dData,nSinal)
   lRet:= .F.
EndiF
    
If lRet
	nCheck 	    := Iif(lFiscal,2,1)
	lCheck 	    := .F.
	lCheck3      := .F.
	
	aFormas:=KEXA020B(nSinal,100,530,@cTel)
	
	//Retorna valor do pagto sem o juros para efetuar a baixa dos titulos
    nSinal := nSinalClone
	
	IF Len(aFormas)#0
	   Baixa(cCodCli,dData,nSinal,aFormas,_nJuros170,nDesconto)
	Else
	   lRet:= .F.
	Endif
Endif
	
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Baixa    º Autor ³                    º Data ³  31/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualiza o total da divisao do sinal entre as formas de    º±±
±±º          ³ pagamento.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Baixa(cCodCli,dData,nSinal,aFormas,_nJuros170,nDesconto)

Local nDupli    := 0
Local lNCC      := .f. 
Local cTitulo   := Space(40) 
Local aNum      := {}
Local cParc
Local _nRecnoSE1 := 0

Private cNumOrca:= ""
Private cPrefEnv:= ""
Private lF12    := .F.

Private _nRecnoNCC := 0		//Guarda recno da NCC para acertar o juros
Private _nRecnoDP  := 0		//Guarda recno do titulo de compensacao da DP para acertar o juros

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetuar a Baixa do SE1                                ³
//³Mediante o Valor total                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//                     NAO BAIXA CHEQUES ????
cNumOrca:=GetSx8Num("SE1","E1_NUM")
ConfirmSx8()

dbselectArea("SE1")
DbOrderNickName("KEXSE17") //E1_Filial + E1_Cliente + E1_Loja + DTOS(E1_VencRea)
DBGOTOP()
IF dbseek(xFilial("SE1")+cCodCli+cLoja)
	While !eof() .AND. cCodCli == SE1->E1_CLIENTE;
		.AND. cLoja   == SE1->E1_LOJA ;
		.AND. xFilial("SE1") = SE1->E1_FILIAL
		
		If  ALLTRIM(SE1->E1_CORRENT) == "S" .AND. E1_SALDO # 0
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizacao do SE1- Efetiva a Baixa    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reclock("SE1",.F.)
			
			Field->E1_BAIXA := dData
            Field->E1_LOTE  := BuscaLote()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava em todos os registros baixados uma Num  ³
			//³Numero de Orcamento que sera atribuido ao     ³
			//³Financeiro                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Field->E1_FATURA := cNumOrca
			         
            nValorE5:=0
         
			Do case
				case nSinal > SE1->E1_SALDO
					
					nDupli  := nDupli + (nSinal - SE1->E1_SALDO)  // saldo em duplicatas
                    nValorE5:= SE1->E1_SALDO
					
					nSinal  := nSinal - SE1->E1_SALDO
					Field->E1_SALDO   := 0
					Field->E1_STATUS  := Iif(SE1->E1_SALDO>0.01,"A","B")
					Field->E1_MOVIMEN := dDataBase
					Field->E1_BAIXA   := dDataBase
					Field->E1_VALLIQ  := nSinal
					
				case nSinal <  SE1->E1_SALDO
					
					nDupli  := nDupli + nSinal  // saldo em duplicatas
					
					Field->E1_SALDO := SE1->E1_SALDO - nSinal
					Field->E1_MOVIMEN := dDataBase					
               		nValorE5:= nSinal
					nSinal  := 0
					
				case nSinal =  SE1->E1_SALDO
					
					nDupli  := nDupli + nSinal  // saldo em duplicatas
					
					Field->E1_SALDO   := 0
					Field->E1_STATUS  := Iif(SE1->E1_SALDO>0.01,"A","B")
					Field->E1_MOVIMEN := dDataBase
					Field->E1_BAIXA   := dDataBase
					Field->E1_VALLIQ  := nSinal

               nValorE5:= nSinal
					nSinal  := 0

			Endcase
			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gero E5 e atualizo o Saldo.             ³
			//³Com base no E1.                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         IF nValorE5#0 
            GravaE5(nValorE5,GetMv("MV_SIMB1"),"N",cNumOrca, SE1->E1_NATUREZ)
         Endif 
         
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava o Numero das duplicatas para baixa³
			//³caso pago com cheque                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AAdd(aNum,SE1->E1_NUM)
			
			MsUnLock()

			_nRecnoSE1 := SE1->(Recno())
						
			If nSinal == 0
				Exit
			Endif
			
		Endif
		SE1->(DBSKIP())
	Enddo

	//Atualiza dados do juros no Titulo (SE1) , NCC (SE5) e Baixa (SE5)  
	If _nJuros170 > 0

		//Acerta juros no titulo baixado	
		DbSelectArea("SE1")
		DbGoto(_nRecnoSE1)
		If !SE1->(Eof())
			RecLock("SE1",.F.)
			SE1->E1_JUROS   := _nJuros170             
			SE1->E1_DESCONT := nDesconto
			SE1->E1_VALLIQ  := (SE1->E1_VALLIQ + _nJuros170) - nDesconto
			MsUnlock()
		EndIf

		//Acerta valor da NCC que foi compensada		
		DbSelectArea("SE5")
		DbGoto(_nRecnoNCC)
		If !SE5->(Eof())
			RecLock("SE5",.F.)
			SE5->E5_VALOR  := (SE5->E5_VALOR + _nJuros170) - nDesconto
			SE5->E5_VLMOED2:= (SE5->E5_VLMOED2 + _nJuros170) - nDesconto
			MsUnlock()		
		EndIf

		//Acerta juros na baixa por compensacao		
		DbSelectArea("SE5")
		DbGoto(_nRecnoDP)
		If !SE5->(Eof())
			RecLock("SE5",.F.)
			SE5->E5_VALOR  := (SE5->E5_VALOR + _nJuros170) - nDesconto
			SE5->E5_VLMOED2:= (SE5->E5_VLMOED2 + _nJuros170) - nDesconto			
			SE5->E5_VLJUROS:= (SE5->E5_VLJUROS + _nJuros170) - nDesconto
			MsUnlock()		
		EndIf		


	EndIf  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava NCC que foi compensada com os titulos.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GravaNCC(aFormas,cNumOrca)
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizacao do SE1, SE5 e  SEF                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Financeiro(aFormas,cNumOrca,cPrefEnv,lF12)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza saldo do cliente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AtuSldCli(cCodCli,cLoja,(-1) * nDupli)
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera a NCC       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nSinal # 0  
	cParc := IIf(GetMv("MV_1DUP")=="1",STR(Val(SE1->E1_PARCELA)+1),CHR(ASC(SE1->E1_PARCELA)+1))
    Reclock("SE1",.T.)
    SE1->E1_FILIAL   := xFilial("SE1")
	SE1->E1_PREFIXO := ""
	SE1->E1_NUM	    := cNumOrca
	SE1->E1_PARCELA := cParc
	SE1->E1_NATUREZ := OemToAnsi(STR0089)
	SE1->E1_PORTADO := xNumCaixa()
	SE1->E1_AGEDEP  := "."
	SE1->E1_CONTA   := "."
	SE1->E1_TIPO	 := "NCC"
	SE1->E1_EMISSAO := dDataBase
	SE1->E1_VALOR   := nSinal
	SE1->E1_VENCREA := dDataBase
	SE1->E1_SALDO   := nSinal
	SE1->E1_VENCTO  := dDataBase
	SE1->E1_VENCORI := ddataBase
	SE1->E1_EMIS1   := dDataBase
	SE1->E1_CLIENTE := SA1->A1_COD
	SE1->E1_LOJA	  := SA1->A1_LOJA
	SE1->E1_NOMCLI  := SA1->A1_NREDUZ
	SE1->E1_MOEDA   := 1
	SE1->E1_VLCRUZ  := xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO)
	SE1->E1_STATUS  := Iif(SE1->E1_SALDO>0.01,"A","B")
	SE1->E1_SITUACA := "0"
	SE1->E1_ORIGEM  := "KEXA170"
    SE1->E1_CORRENTE:= "P"
	MsUnlock()
 
    MsgInfo(OemToAnsi(STR0036)+chr(13)+;
           OemToAnsi(STR0037)+TRANSFORM(nSinal,PesqPict("SE5","E5_VALOR",16,SE1->E1_MOEDA)))
Else
   MsgInfo(OemToAnsi(STR0038)) 
   //Baixa Efetuada Com Exito
Endif

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Financeiroº Autor ³                    º Data ³  31/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Grava os Documentos                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³08/09/05³083568³Baixar os titulos do SE1 automaticamente  ³±±
±±³            ³        ³      ³quando o E4_BXTITAV == 1, Parcela nao for ³±±
±±³            ³        ³      ³paga em dinheiro(bx na funcao) e pagamento³±± 
±±³            ³        ³      ³for a vista. Chama a funcao BaixAutSE1    ³±±
±±³            ³        ³      ³do LOCXNF.                                ³±±
±±³            ³        ³      ³                                          ³±±
±±³Magh Moura  ³13/09/05³085914³Gravação dos campos EF_NUM no lugar do    ³±±
±±³            ³        ³      ³EF_BANCO e vice-versa. Resolvido no momen-³±±
±±³            ³        ³      ³to da resolução do bops 083568.           ³±± 
±±³            ³        ³      ³                                          ³±±
±±³Magh Moura  ³16/09/05³003050³Busca o conteudo dos respectivos parame-  ³±±
±±³            ³        ³200500³tros (de acordo com a forma de pagamento) ³±±
±±³            ³        ³      ³para gravar no campo E1_NATUREZA.         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Financeiro(aFormas,cNumOrca,cPrefEnv,lF12)

Local nValorTx   :=0           
Local nDecs
Local nRndMoed1  := MsDecimais(1)
Local nTaxaMoeda := 1
Local lCxEstrang := .F.
Local nMoedaBco
Local nRndBco
Local cCondicao  := Iif(Len(aFormas) > 0 .AND. Len(aFormas[1]) >= 12,aFormas[1][12],"xx") //Condição de Pagamento 
Local aRegSE1    := {} //Armazena os Recno() do SE1 gerados 
Local aCaixaFin  := {} //Armazena Conta, Banco, Agencia
Local nI

nSinal := nSinalClone

For nI :=1 to Len(aFormas) 

    //Chile - Mexico - Venezuela
	If cPaisLoc <> "BRA"			
		lCxEstrang := .F.			
	    If aFormas[nI][11] > 1 //[11]=Moeda da parcela
	   		lCxEstrang := .T.
	   		VerifCaixa(aFormas[nI][11],xNumCaixa())
	    EndIf
	    nDecs := MsDecimais(aFormas[nI][11])	
    Endif
 
  
    dbSelectArea("SE1")        
    Reclock("SE1",.T.) //Incluindo Registro

    Aadd( aRegSE1, SE1->(Recno()) ) 

    SE1->E1_FILIAL   := xFilial("SE1")
    SE1->E1_PREFIXO  := cPrefEnv
    SE1->E1_NUM      := cNumOrca

	If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
		SE1->E1_VLRREAL := Round(aFormas[nI][2],nDecs) 
		SE1->E1_VLCRUZ  := Round(xMoeda(aFormas[nI][2],aFormas[nI][11],1,SE1->E1_EMISSAO,nRndMoed1+1,If(nMoedaCor == aFormas[nI][11],nTaxaMoeda,0)),nRndMoed1)
		SE1->E1_MOEDA   := aFormas[nI,11]		
	Else		//Brasil
        SE1->E1_VLCRUZ  := xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO)
		SE1->E1_VLRREAL := aFormas[nI,2]
		SE1->E1_MOEDA   := 1		
	Endif

	nValorTx:=0

    If alltrim(aFormas[nI,3]) == "CC"  .OR. alltrim(aFormas[nI,3]) == "CD" .OR.;
       alltrim(aFormas[nI,3]) == "CO"  .OR. alltrim(aFormas[nI,3]) == "VA"
    	dbSelectArea("SAE")                               // Grava em Aberto - Calcula a Taxa Financeira
        dbSetOrder(1)                                     // CC,VA,CO
        dbseek(xFilial("SAE")+aFormas[nI,4])
        nValorTx := Iif(SAE->AE_TAXA > 0,aFormas[nI,2]*SAE->AE_TAXA/100,0)
        SE1->E1_NOMCLI        := SAE->AE_DESC              
        SE1->E1_CLIENTE       := SAE->AE_COD
  		SE1->E1_LOJA          := SA1->A1_LOJA  
			   
	    If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
       		SE1->E1_VALOR     := Round(aFormas[nI,2]-nValorTx,nDecs)
		    SE1->E1_SALDO     := Round(aFormas[nI,2]-nValorTx,nDecs)
		Else		//Brasil
		   	SE1->E1_VALOR     := aFormas[nI,2]-nValorTx
		    SE1->E1_SALDO     := aFormas[nI,2]-nValorTx			
		Endif
    Elseif alltrim(aFormas[nI,3]) == GetMv("MV_SIMB1")      // Grava Baixado  
    	SE1->E1_NOMCLI        := SA1->A1_NREDUZ         
        SE1->E1_CLIENTE       := SA1->A1_COD
		SE1->E1_LOJA          := SA1->A1_LOJA
		
      	If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
			SE1->E1_VALOR     :=	Round(aFormas[nI][2],nDecs)
		Else		//Brasil
		    SE1->E1_VALOR     := aFormas[nI,2]
		EndIf
            SE1->E1_SALDO     := 0                       
            SE1->E1_BAIXA     := dDataBase
    Else //Outras formas de pagto
    	SE1->E1_NOMCLI        := SA1->A1_NREDUZ
        SE1->E1_CLIENTE       := SA1->A1_COD
		SE1->E1_LOJA          := SA1->A1_LOJA            
      	If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
			SE1->E1_VALOR  	   :=	Round(aFormas[nI][2],nDecs)
			SE1->E1_SALDO     	:=	Round(aFormas[nI][2],nDecs)
		Else		//Brasil
		    SE1->E1_VALOR  	   :=	aFormas[nI,2]
		    SE1->E1_SALDO     	:=	aFormas[nI,2]
		Endif
    Endif
    SE1->E1_STATUS   :=Iif(SE1->E1_SALDO>0.01,"A","B")
    SE1->E1_PARCELA  := IIf(GetMv("MV_1DUP")=="1",Str(nI,1),Chr(ni+64))
    SE1->E1_PORTADO  := xNumCaixa()
    
    If !lCxEstrang
		SE1->E1_AGEDEP  := "."
	Else
	    SE1->E1_AGEDEP  := GetMV("MV_SIMB"+AllTrim(Str(aFormas[nI][11])))
	EndIf	
	  
	SE1->E1_CONTA    	:= "."
	SE1->E1_VENCTO   	:= aFormas[nI,1]
	SE1->E1_VENCREA  	:= DataValida(aFormas[nI,1],.T.)
    SE1->E1_EMISSAO  	:= dDataBase
	SE1->E1_EMIS1	  	:= dDataBase
	SE1->E1_TIPO     	:= aFormas[nI,3]
	SE1->E1_VENCORI  	:= DataValida(aFormas[nI,1],.T.)
    SE1->E1_ORIGEM      := IIF(cPrefEnv # "","KEXA020","KEXA170")
    SE1->E1_NATUREZ     := K170Naturez(nI)
	SE1->E1_SITUACA     := "0"
    SE1->E1_CORRENT     := "P"
    MsUnLock()
             
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza saldo do cliente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ALLTRIM(aFormas[nI,3]) <> GetMv("MV_SIMB1")
		AtuSldCli(SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_VALOR)
	Endif


    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³Atualizacao do SE5 para os titulos que ja vem baixado.³
    //³Somente Gera E5 no caso CH,CC e CD                    ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If  ALLTRIM(aFormas[nI,3]) == GetMv("MV_SIMB1")

		nMoedaBco := 1
   	    nRndBco   := 1   
	  	If cPaisLoc <> "BRA"			//Chile - Mexico - Venezuela
			If !Empty(SE1->E1_PORTADO)
				SA6->(DBSetOrder(1))
				If SA6->(dbseek( xFilial("SA6")+SE1->E1_PORTADO+SE1->E1_AGEDEP+SE1->E1_CONTA))
					nMoedaBco := Max(SA6->A6_MOEDA,1)
				   	nRndBco := MsDecimais(nMoedaBco)
				EndIf
			EndIf
		EndIf


  	    dbSelectArea("SE5")
	    RecLock("SE5",.T.)
 	    SE5->E5_FILIAL  := xFilial("SE5")
	    SE5->E5_DATA    := aFormas[nI,1]
	    SE5->E5_TIPO    := aFormas[nI,3]
	    SE5->E5_NATUREZ := K170Naturez(nI)
	    SE5->E5_BANCO   := xNumCaixa()
		If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
		  	 SE5->E5_AGENCIA := SE1->E1_AGEDEP			
			 SE5->E5_MOEDA   := StrZero(nMoedaBco,2)					
			 SE5->E5_VALOR   := Round(xMoeda(aFormas[nI][2],aFormas[nI][11],nMoedaBco,dDataBase,nRndBco+1),nRndBco)
			 SE5->E5_VLMOED2 := SE1->E1_VALOR
		Else		//Brasil
			 SE5->E5_MOEDA   := aFormas[nI,3]
			 SE5->E5_AGENCIA := "."			
			 SE5->E5_VALOR   := aFormas[nI,2]			
		EndIf
	    SE5->E5_CONTA   := "."
	    SE5->E5_RECPAG  := "R"
	    SE5->E5_HISTOR  := OemToAnsi(STR0090)
	    SE5->E5_TIPODOC := "LJ"
	    SE5->E5_PREFIXO := cPrefEnv
	    SE5->E5_NUMERO  := SE1->E1_NUM
	    SE5->E5_PARCELA := SE1->E1_PARCELA
	    If aFormas[nI,3] $ ("CH,"+GetMv("MV_SIMB1"))
	       SE5->E5_CLIFOR  := SE1->E1_CLIENTE
	       SE5->E5_LOJA    := SE1->E1_LOJA
	    Else
	       SE5->E5_CLIFOR  := SAE->AE_COD
	   	  SE5->E5_LOJA    := "01"
	   EndIF
	   SE5->E5_DTDIGIT := dDataBase
	   SE5->E5_MOTBX   := "NOR"
	   SE5->E5_SEQ     := SeqE5("LJ") 	   
       SE5->E5_DTDISPO := dDataBase
       MsUnlock()
       If aFormas[nI,3] == GetMv("MV_SIMB1") 
       	   AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DTDISPO,SE5->E5_VALOR,"+")
       EndIf
    EndiF

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³Se for cheque, gera SEF³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If aFormas[nI,3] == "CH"
    	  	
    	dbSelectArea("SEF")
        Reclock("SEF",.T.) 
        SEF->EF_FILIAL  := xFilial("SEF")
        SEF->EF_PREFIXO := cPrefEnv
        SEF->EF_TITULO  := SE1->E1_NUM    
        SEF->EF_PARCELA := IIf(GetMv("MV_1DUP")=="1",Str(nI,1),Chr(ni+64))
        SEF->EF_TIPO    := "CH"
        SEF->EF_NUM     := aFormas[nI,5]
        SEF->EF_BANCO   := aFormas[nI,4]
        SEF->EF_AGENCIA := aFormas[nI,6]
	    If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
	    	SEF->EF_VALOR   :=	Round(aFormas[nI,2],nDecs)
	    Else			//Brasil
		    SEF->EF_VALOR   := aFormas[nI,2]
	    Endif
        SEF->EF_DATA    := aFormas[nI,1]
        SEF->EF_CONTA   := aFormas[nI,7]
        SEF->EF_CART    := "R"
        SEF->EF_RG      := aFormas[nI,8]
        SEF->EF_TEL     := aFormas[nI,9]
        SEF->EF_VENCTO  := DataValida(aFormas[nI,1],.T.)
        SEF->EF_TERCEIR := aFormas[nI,10]
        MsUnlock()
    Endif   
      
    //Excluir do array os titulos referentes a dinheiro porque ja estao baixados    
    If IsMoney(SE1->E1_TIPO)
    	ADel(aRegSE1,nI)   
		aSize(aRegSE1,Len(aRegSE1)-1)		         		   		         
    Endif
Next nI
        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Baixa as Parcelas Automaticamente se E4_BXTITAV = 1,³
//|SE1_TIPO nao for Dinheiro e o pagamento eh a vista  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc != "BRA"
    //Busca caixa, agencia e conta do Caixa Geral do SigaLoja
    aCaixaFin  := xCxLoja()
	
	BaixAutSE1(cCondicao,aRegSE1,aCaixaFin,"SE1")		
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Programa Responsavel pela Troco na Venda Rapida              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IIf(cPaisloc # "BRA",KEXA710(),)		//Chile - Mexico - Venezuela

Return(.T.)   
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Cancelar º Autor ³                    º Data ³  31/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cancela a Baixa de Titulos                                 º±±
±±º          ³                                                            º±±
±±ºÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±º                         ATUALIZACOES SOFRIDAS              			  º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±º  Analista   ³ Data   ³ BOPS ³          Motivo da Alteracao            º±±
±±ºÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºDanilo Calil ³12/04/06³096340³Deleta o filtro ativo ( SE1->E1_CORRENT  º±± 
±±º				³		 ³		³== 'S' .AND. .T ) para efetivar que o 	  º±±
±±º				³		 ³		³Seek para TOP no SE1 retorne .F.	      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso          ³ KODAK                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Cancelar(cCodCli,dData,nSinal,nDinheiro,nCarCre,;
                         nCarDeb,nResto,oResto)

Local nDupli := 0 , nY
Private aCanBaixa := {}

If nSinal == 0
   MsgAlert(OemToAnsi(STR0040))
   Return
EndIF   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deleta o filtro ativo para efetivar que o Seek no SE1³
//³dentro do VerCanc() retorne .F.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE1")		
RetIndex("SE1")			
dbClearFilter()			
dbSetOrder(8)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca Todas as NCC do Cliente  Independente da Data           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbselectArea("SE1")
//dbsetorder(15)                                     // Cliente+Data
DbOrderNickName("KEXSE11")
DBGOTOP()
IF dbseek(xFilial("SE1")+cCodCli+cLoja+Dtos(dDataBase))            // Nao 
   While !eof() .AND. cCodCli == SE1->E1_CLIENTE .AND. cLoja == SE1->E1_LOJA .AND.;
          xFilial("SE1") == E1_FILIAL
         If  ALLTRIM(SE1->E1_TIPO) == "NCC"  .AND.;
             SE1->E1_SALDO # 0

             //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
             //³Atualizacao do SE1³
             //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
             // nAdiciona e o Valor que sobra nesta Ncc como Credito              
             nAdiciona:= SE1->E1_SALDO
             nValorE5:=0

             Reclock("SE1",.F.)
             Do case         
                case nSinal > nAdiciona
                     nValorE5:=SE1->E1_SALDO

                     nSinal := nSinal - SE1->E1_SALDO
                     Field->E1_SALDO := 0
//                     Field->E1_BAIXA := dDataBase  //Se mexer o Sistema de Perde 
                                                     //no Proximo Cancelamento

                case nSinal <= nAdiciona
                     Field->E1_SALDO := SE1->E1_SALDO - nSinal
                     //Field->E1_BAIXA := dDataBase   //Se mexer o Sistema de Perde 
                                                     //no Proximo Cancelamento
                     nValorE5:=nSinal
                     nSinal := 0

            Endcase
            MsUnLock() 

            IF ALLTRIM(SE1->E1_TIPO) == "NCC" .AND. SE1->E1_SALDO == 0
               Reclock("SE1",.F.,.T.)
               SE1->(DBDELETE())
               MsUnLock() 
            Else
       			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      			//³Gero E5 e atualizo o Saldo.             ³
		      	//³Com base no E1.                         ³
			    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               IF nValorE5#0 
                  GravaE5(nValorE5,GetMv("MV_SIMB1"),"S", "", SE1->E1_NATUREZ)
               Endif 

            Endif

            If nSinal == 0
               Exit
            Endif   

        Endif           
        SE1->(DBSKIP()) 
   Enddo
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca Todas as Duplicatas Baixas no Periodo                   ³
//³Efetua Estorno das mesmas.                                    ³
//³Validar neste ponto Cheque / Data / R$ / Cartao				 ³
//³Antes de Continuarmos com o cancelamento total 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !VerCanc()
   Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se validar e verificado o conteudo da matriz aCanBaixa,	para efetuar o cancelamento da baixa.  										 ³
//³ aCanBaixa[1] := "COMP"  - Apagar registro do SE1 ref. ao titulo gerado no pagto da Conta Corrente 									 ³
//³ aCanBaixa[1] := "NCC"   - Apagar registros do SE5 e SE1 ref. a NCC gerada para compensacao com o titulo de Conta Corrente		 ³
//³ aCanBaixa[1] := "CH"    - Apagar registro do SEF se houver cheque gerado no pagto da  Conta Corrente 	 							 ³
//³ aCanBaixa[1] := "R$"    - Apagar registro do SE5 ref. ao recebto em DINHEIRO da baixa de Conta Corrente 							 ³	
//³ aCanBaixa[1] := "CC/CD" - Apagar registro do SE1 ref. a cartoes de credito/debito, vale e convenio da baixa de Conta Corrente ³
//³ aCanBaixa[1] := "TIT"   - Apagar registro do SE5 do titulo de Conta Corrente e retornar o Saldo no SE1. 							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nY := 1 to Len(aCanBaixa)

	Do Case
	
		Case aCanBaixa[nY,1] == "COMP"
		
		   If !aCanBaixa[nY,2] == 0
				DbSelectArea("SE1")
				DbGoto(aCanBaixa[nY,2])
				RecLock("SE1",.F.)
				DbDelete()
				MsUnlock()
         EndIf
         
		Case aCanBaixa[nY,1] == "NCC"			
		
		   If !aCanBaixa[nY,2] == 0
				DbSelectArea("SE5")
				DbGoto(aCanBaixa[nY,2])
				RecLock("SE5",.F.)
				DbDelete()
				MsUnlock()
         EndIf
         
		   If !aCanBaixa[nY,3] == 0
				DbSelectArea("SE1")
				DbGoto(aCanBaixa[nY,3])
				RecLock("SE1",.F.)
				DbDelete()
				MsUnlock()
         EndIf
		
		Case aCanBaixa[nY,1] == "CH"			
		
		   If !aCanBaixa[nY,2] == 0
				DbSelectArea("SEF")
				DbGoto(aCanBaixa[nY,2])
				RecLock("SEF",.F.)
				DbDelete()
				MsUnlock()
         EndIf
		
		Case aCanBaixa[nY,1] == GetMv("MV_SIMB1")
		
		   If !aCanBaixa[nY,2] == 0
				DbSelectArea("SE5")
				DbGoto(aCanBaixa[nY,2])

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza saldo do Banco   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DTDISPO,SE5->E5_VALOR,"-")				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza saldo do cliente ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AtuSldCli(cCodCli,cLoja,SE5->E5_VALOR)				
				
				RecLock("SE5",.F.)
				DbDelete()
				MsUnlock()
         EndIf

		Case aCanBaixa[nY,1] == "CC/CD"	
		
		   If !aCanBaixa[nY,2] == 0
				DbSelectArea("SE1")
				DbGoto(aCanBaixa[nY,2])
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza saldo do cliente ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AtuSldCli(cCodCli,cLoja,SE1->E1_VALOR)				

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza saldo da Administradora ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AtuSldCli(SE1->E1_CLIENTE,SE1->E1_LOJA,(-1) * SE5->E5_VALOR)				
				
				RecLock("SE1",.F.)
				DbDelete()
				MsUnlock()
         EndIf
		
		Case aCanBaixa[nY,1] == "TIT"			
		
		   If !aCanBaixa[nY,2] == 0
				DbSelectArea("SE5")
				DbGoto(aCanBaixa[nY,2])
				
				If !aCanBaixa[nY,3] == 0
					DbSelectArea("SE1")
					DbGoto(aCanBaixa[nY,3])
					RecLock("SE1",.F.)
					SE1->E1_SALDO := SE1->E1_SALDO + SE5->E5_VALOR - SE5->E5_VLJUROS
					SE1->E1_STATUS  := Iif(SE1->E1_SALDO>0.01,"A","B")
					SE1->E1_MOVIMEN := Iif(SE1->E1_SALDO==SE1->E1_VALOR,CtoD("  /  /  "),dDataBase)
					SE1->E1_BAIXA   := CtoD("  /  /  ")
					MsUnlock()
					nDupli := SE5->E5_VALOR
				EndIf
				
				DbSelectArea("SE5")
				RecLock("SE5",.F.)
				DbDelete()
				MsUnlock()
				
         EndIf
		
	EndCase	
	
Next nY

If lFiscal .AND. cPaisLoc == "BRA" .AND. FunName()$"#KEXA170|#KEXA172"

		KEXF120( xNumCaixa(), SA6->A6_AGENCIA, SA6->A6_NUMCON,,,,"SG",,nSinal,,,"SANGRIA",,,.F.)
		
EndIf

MsgInfo(OemToAnsi(STR0041))		   // Cancelamento efetuado com sucesso.

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ValValor	³ Autor ³                       ³ Data ³ 31/07/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o Valor total da Baixa                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KEJA170													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValValor(cCodCli,nOpcx,dData,nSinal,nDinheiro,nResto)

If nSinal <= 0 .OR. nCtotal <= 0
   MsgAlert(OemToAnsi(STR0046))
   Return(.f.)
Endif

Return(.t.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Valclie  º Autor ³                    º Data ³  22/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Consiste o Cliente                                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValClie(cCodCli,cLoja)

dbselectArea("SA1")
dbsetorder(1)                                          
IF !dbseek(xFilial("SA1")+cCodCli+cLoja)
   MsgInfo(OemToAnsi(STR0042))  // Cliente nao Cadastrado.
   Return(.F.)
ENdif   

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VallOJA  º Autor ³                    º Data ³  22/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Consiste a Loja                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function VallOJA(cCodCli,cLoja)

dbselectArea("SA1")
dbsetorder(1)                                          
IF !dbseek(xFilial("SA1")+cCodCli+cLoja)
   MsgInfo(OemToAnsi(STR0098))  // Cliente nao Cadastrado nesta Loja
   Return(.F.)
ENdif   

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Calcular º Autor ³                    º Data ³  22/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Calcula o Saldo Devedor                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CALCULAR(nOpcx,cCodCli,nCtotal,cTitulo,dData,nCNCC,oCtotal,oCncc,lInicio)

Local aMatriz:={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apenas Ponteira o Arquivo de Clientes                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCtotal:=0
nCNCC  :=0

If nOpcx = 2
   dbselectArea("SE1")
//   dbsetorder(15)           // CLIENTE
   DbOrderNickName("KEXSE11")
   dBGOTOP()
   IF dbseek(xFilial("SE1")+cCodCli+cLoja)
      While !eof() .AND. cCodCli == SE1->E1_CLIENTE .AND. cLoja == SE1->E1_LOJA  .AND.;
            xFilial("SE1") == SE1->E1_FILIAL
            
            If  ALLTRIM(SE1->E1_CORRENT) == "S"
                nCtotal += E1_SALDO
            Endif
            
            SE1->(DBSKIP())                  
      Enddo
   Endif    

   If nCtotal <=0 .AND. !lInicio
      MsgInfo(OemToAnsi(STR0044)) // Cliente nao possui duplictas
   Endif

Else

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Levanta duplicatas Pagas no Periodo                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	DbSelectArea("SE5")
	DbSetOrder(1)
	If dbseek(xFilial("SE5")+DtoS(dData))
	
		While !Eof() .AND. xFilial("SE5") == SE5->E5_FILIAL .AND. SE5->E5_DATA == dData 
		
			If Alltrim(Upper(Right(Rtrim(SE5->E5_DOCUMEN),4))) == "COR" .AND. SE5->E5_CLIFOR == cCodCli .AND. SE5->E5_LOJA == cLoja
			   nCtotal := nCtotal + SE5->E5_VALOR
			EndIf
			
			DbSelectArea("SE5")
			DbSkip()
			
		End
		
	EndIf
	
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Levanta todas NCC's do CLiente                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbselectArea("SE1")
//   dbsetorder(15)                              
   DbOrderNickName("KEXSE11")
   DBGOTOP()
   IF dbseek(xFilial("SE1")+cCodCli+cLoja)            
     While !eof() .AND. cCodCli == SE1->E1_CLIENTE .AND. cLoja == SE1->E1_LOJA  .AND.;
            xFilial("SE1") == SE1->E1_FILIAL

            If ALLTRIM(SE1->E1_TIPO) == "NCC" 
               nCNCC   = nCNCC + (E1_VALOR - E1_SALDO)
            Endif
            SE1->(DBSKIP())                  
      Enddo
   Endif    

   If (nCNCC+nCtotal) <=0  .AND. !lInicio
      MsgInfo(OemToAnsi(STR0093))
   Endif
   
   nSinal := nCtotal  
   
Endif   

AADD(aMatriz,{nCNCC,nCtotal})

Return(aMatriz)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Grava E5 e Atualiza Banco                ³ Data ³ 01/08/00 ³±±
±±³      	 ³ Grava com base no E1 portanto o E1 deve  ³      ³          ³±±
±±³      	 ³ estar apontado                           ³      ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³16/09/05³003050³Grava no E5_NATUREZ o conteudo do campo   ³±±
±±³            ³        ³200500³E1_NATUREZ como no FINA070 (Baixas a Rece-³±±
±±³            ³        ³      ³ber) ou o Conteudo do respectivo parametro³±±
±±³            ³        ³      ³de acordo com a forma de pagamento.       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GravaE5(nVlBaixa,nFormaPg,Estorno,cNum,cNaturez)

Private cTipoDoc := IF(ESTORNO="N","LJ","ES")
Private cSeqE5   := SeqE5(cTipoDoc)   // Definida no kexafun traz o numero sequencia

//Grava Baixa por Compensacao do titulo de Conta Corrente
dbSelectArea("SE5")
RecLock("SE5",.T.)
SE5->E5_FILIAL  := xFilial("SE5")
SE5->E5_DATA    := dDataBase
SE5->E5_TIPO    := SE1->E1_TIPO
SE5->E5_VALOR   := nVlBaixa
SE5->E5_NATUREZ := cNaturez
SE5->E5_BANCO   := ""
SE5->E5_AGENCIA := ""
SE5->E5_CONTA   := ""
SE5->E5_DOCUMEN := cNum + " NCC "+"CORR"
SE5->E5_RECPAG  := IF(ESTORNO="N","R","P")
SE5->E5_BENEF   := SE1->E1_NOMCLI
SE5->E5_HISTOR  := OemToAnsi(STR0104)+cNum + " NCC "+OemToAnsi(STR0090)
SE5->E5_TIPODOC := cTipoDoc
SE5->E5_LOTE    := BuscaLote()
SE5->E5_VLMOED2 := 	nVlBaixa		//SE1->E1_SALDO+nVlBaixa     // Saldo Antes da Baixa
SE5->E5_LA      := "N"
SE5->E5_PREFIXO := SE1->E1_PREFIXO  //cPrefEnv
SE5->E5_NUMERO  := SE1->E1_NUM
SE5->E5_PARCELA := SE1->E1_PARCELA
SE5->E5_CLIFOR  := SE1->E1_CLIENTE
SE5->E5_LOJA    := SE1->E1_LOJA
SE5->E5_DTDIGIT := dDataBase
SE5->E5_MOTBX   := "CMP"
SE5->E5_SEQ     := cSeqE5  // definido pela funcao
SE5->E5_DTDISPO := dDataBase
MsUnlock()

_nRecnoDP  := SE5->(Recno())

//Grava a Baixa do titulo tipo NCC
dbSelectArea("SE5")
RecLock("SE5",.T.)
SE5->E5_FILIAL  := xFilial("SE5")
SE5->E5_DATA    := dDataBase
SE5->E5_TIPO    := "NCC"
SE5->E5_VALOR   := nVlBaixa
SE5->E5_NATUREZ := k170Naturez(1)
SE5->E5_BANCO   := ""
SE5->E5_AGENCIA := ""
SE5->E5_CONTA   := ""
SE5->E5_DOCUMEN := SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO
SE5->E5_RECPAG  := IF(ESTORNO="N","R","P")
SE5->E5_BENEF   := SE1->E1_NOMCLI
SE5->E5_HISTOR  := OemToAnsi(STR0104)+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+OemToAnsi(STR0090)
SE5->E5_TIPODOC := "BA"
SE5->E5_LOTE    := BuscaLote()
SE5->E5_VLMOED2 := nVlBaixa		//SE1->E1_SALDO+nVlBaixa     // Saldo Antes da Baixa
SE5->E5_LA      := "N"
SE5->E5_PREFIXO := ""
SE5->E5_NUMERO  := cNum
SE5->E5_PARCELA := ""
SE5->E5_CLIFOR  := SE1->E1_CLIENTE
SE5->E5_LOJA    := SE1->E1_LOJA
SE5->E5_DTDIGIT := dDataBase
SE5->E5_MOTBX   := "CMP"
SE5->E5_SEQ     := cSeqE5  // definido pela funcao
SE5->E5_DTDISPO := dDataBase
MsUnlock()

_nRecnoNCC := SE5->(Recno())

Return(.T.)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ BuscaLote	 			                ³ Data ³ 14/02/01 ³±±
±±³      	 ³ Busca o numero do lote do financeiro na  ³      ³          ³±±
±±³      	 ³ tabela 09 para gravar na compensacao     ³      ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function BuscaLote()

Local cLoteFin
Local aArea := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona numero do Lote do Financeiro						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX5")
dbseek(xFilial()+"09FIN")
cLoteFin:=IIF(Found(),Trim(X5Descri()),"FIN ")

RestArea(aArea)

Return(cLoteFin)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GravaNCC  						        ³ Data ³ 14/02/01 ³±±
±±³      	 ³ Grava a NCC utilizada para fazer a com-  ³      ³          ³±±
±±³      	 ³ pensacao dos titulos de conta corrente.  ³      ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³16/09/05³003050³Busca o conteudo dos respectivos parame-  ³±±
±±³            ³        ³200500³tros (de acordo com a forma de pagamento) ³±±
±±³            ³        ³      ³para gravar no campo E1_NATUREZA.         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GravaNCC(aFormas,cNumOrca)

Local nV,nVlrReal := 0

For nV := 1 to Len(aFormas)
   nVlrReal := nVlrReal + aFormas[nV,2]
Next nV

             
dbSelectArea("SE1")        
Reclock("SE1",.T.)
SE1->E1_FILIAL   := xFilial("SE1")
SE1->E1_PREFIXO  := cPrefEnv
SE1->E1_NUM      := cNumOrca
SE1->E1_VLRREAL  := nVlrReal		
SE1->E1_NOMCLI   := SA1->A1_NREDUZ         
SE1->E1_CLIENTE  := SA1->A1_COD
SE1->E1_LOJA     := SA1->A1_LOJA
SE1->E1_VALOR    := nVlrReal	
SE1->E1_SALDO    := 0                       
SE1->E1_BAIXA    := dDataBase
SE1->E1_STATUS   := Iif(SE1->E1_SALDO>0.01,"A","B")
SE1->E1_PARCELA  := ""		
SE1->E1_PORTADO  := ""
SE1->E1_AGEDEP   := ""
SE1->E1_CONTA    := ""
SE1->E1_VENCTO   := dDataBase	
SE1->E1_VENCREA  := dDataBase	
SE1->E1_EMISSAO  := dDataBase
SE1->E1_TIPO     := "NCC"
SE1->E1_VENCORI  := dDataBase	
SE1->E1_SITUACA  := " "
SE1->E1_MOEDA    := Iif(cPaisLoc == "BRA", 1, aFormas[1,11] ) // Moeda na qual esta ocorrendo a baixa. 
SE1->E1_VLCRUZ   := xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO)
SE1->E1_ORIGEM   := "KEXA170"
SE1->E1_SITUACA  := "0"
SE1->E1_CORRENT  := "C"
SE1->E1_OCORREN  := "01"        
SE1->E1_NATUREZ  := K170Naturez(1)   

MsUnLock()

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VerCanc  						        ³ Data ³ 15/02/01 ³±±
±±³      	 ³ Verifica se pode cancelar a baixa        ³      ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerCanc()

Local aArea := GetArea()
Local aVerTit := {}
Local nPos    := TamSX3("E1_NUM")[1]
Local cCartao
Local aCartao := {}
Local nC

cCartao := CriaVar("E1_PREFIXO")+Space(nPos)

dbselectArea("SE5")
dbsetorder(1)
If dbseek(xFilial("SE5")+DtoS(dData))
	
	While !Eof() .AND. xFilial("SE5") == SE5->E5_FILIAL .AND. SE5->E5_DATA == dData
		
		If Upper(Right(Rtrim(SE5->E5_DOCUMEN),4)) == "CORR" .AND. SE5->E5_CLIFOR == cCodCli .AND. SE5->E5_LOJA == cLoja

			DbSelectArea("SE1")
			DbSetOrder(1)
			If dbseek(xFilial("SE1") + "   " + Left(SE5->E5_DOCUMEN,nPos))
				While !Eof() .AND. SE1->E1_FILIAL == xFilial("SE1") .AND. SE1->E1_PREFIXO == "   " .AND. ;
					SE1->E1_NUM == Left(SE5->E5_DOCUMEN,nPos)  
					
					If SE1->E1_CORRENT == "P"		//So para titulos gerados pela baixa de Conta Corrente

						If ASCAN(aCartao,SE1->E1_PREFIXO+Left(SE5->E5_DOCUMEN,nPos)) == 0
							AADD(aCartao,SE1->E1_PREFIXO+Left(SE5->E5_DOCUMEN,nPos))
						Endif	
						
						//Verifica se existem baixas dos titulos
						If Round(NoRound(E1_VALOR,3),2) != Round(NoRound(E1_SALDO,3),2) .AND. ;
							AllTrim(SE1->E1_TIPO) != GetMv("MV_SIMB1")
							MsgInfo(STR0099)		//"Ja existem titulos baixados! Nao podera ser efetuado o cancelamento!"
							Return(.F.)
						EndIf
						
						//Guarda o titulo gerado apos a compensacao para ser apagado do SE1
						Aadd( aCanBaixa , { "COMP", SE1->(Recno()) })
						
						//Guarda somente uma vez o titulo e a NCC
                        If ASCAN(aVerTit,SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_CLIFOR+SE5->E5_LOJA+Left(SE5->E5_DOCUMENT,nPos)) == 0 .AND.;
	                        	Upper(Right(Rtrim(SE5->E5_DOCUMEN),4)) == "CORR"

							Aadd(aVerTit,SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_CLIFOR+SE5->E5_LOJA+Left(SE5->E5_DOCUMENT,nPos))
							
							//Guarda titulo tipo DP a ser apagado do SE5 e alterado o Saldo no SE1
							Aadd( aCanBaixa , { "TIT" , SE5->(Recno()),KRecno("SE1",2,SE5->E5_CLIFOR+SE5->E5_LOJA+SE5->E5_PREFIXO+SE5->E5_NUMERO+;
							SE5->E5_PARCELA+SE5->E5_TIPO) })

							//Guarda NCC a ser cancelado do SE5 e SE1
							aCanBaixa := GuardaNCC( aCanBaixa , SE5->E5_FILIAL+SE5->E5_LOTE+'   '+Left(SE5->E5_DOCUMEN,nPos)+' '+'NCC'+DtoS(SE5->E5_DATA),;
													SE5->E5_FILIAL+SE5->E5_CLIFOR+SE5->E5_LOJA+'   '+Left(SE5->E5_DOCUMEN,nPos)+' '+'NCC'	 )

							//Verifica se existem Vueltos para estornar							
							If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
								CancVuel("   ",Left(SE5->E5_DOCUMEN,nPos),SE5->E5_CLIFOR,SE5->E5_LOJA)
							EndIf
							
						Endif
						
						If SE1->E1_TIPO $ MVCHEQUE
							//Guarda na matriz os cheques que deverao ser cancelados do SEF
							Aadd( aCanBaixa , {"CH",KRecno("SEF",3,SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO) })
						ElseIf AllTrim(SE1->E1_TIPO) = GetMv("MV_SIMB1")
							//Guarda titulo em dinheiro para ser apagado SE5
							Aadd( aCanBaixa , {GetMv("MV_SIMB1"),KRecno("SE5",7,SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA) })
						EndIf
						
					EndIf
					
					DbselectArea("SE1")
					DbSkip()
					
				End
				
			EndIf
		EndIf
		
		DbSelectArea("SE5")
		DbSkip()
	End
EndIf

//Verifica se existem cartoes para serem cancelados
For nC := 1 to Len(aCartao)

	DbSelectArea("SE1")
	DbSetOrder(1)
	If dbseek(xFilial("SE1")+aCartao[nC])
		
		While !Eof() .AND. SE1->E1_FILIAL == xFilial("SE1") .AND. SE1->E1_PREFIXO+SE1->E1_NUM == aCartao[nC]
			
			If SE1->E1_CORRENT == "P" .AND. Upper(AllTrim(SE1->E1_TIPO)) $ ("CC,CD,VA,CO")
				
				If Round(NoRound(E1_VALOR,3),2) != Round(NoRound(E1_SALDO,3),2) .AND. ;
					AllTrim(SE1->E1_TIPO) != GetMv("MV_SIMB1")
					MsgInfo(STR0099)		//"Ja existem titulos baixados! Nao podera ser efetuado o cancelamento!"
					Return(.F.)
				EndIf
				
				//Guarda os Cartoes, Vales e Convenio que deverao ser apagados no SE1
				Aadd( aCanBaixa , { "CC/CD",	SE1->(Recno()) })
				
			EndIf
			
			DbSelectArea("SE1")
			DbSkip()
		End
	EndIf
Next

RestArea(aArea)

Return(.T.)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ kRecno  						            ³ Data ³ 15/02/01 ³±±
±±³      	 ³ Busca o recno() do registro que sera     ³      ³          ³±±
±±³      	 ³ apagado ou alterado.                     ³      ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function kRecno(cArq,nInd,cPar)

Local aArea := GetArea()
Local aLocArea , nRet

DbSelectArea(cArq)
aLocArea := GetArea()
DbSetOrder(nInd)
If dbseek(xFilial()+cPar)
	nRet := Recno()
Else
	nRet := 0
EndIf

RestArea(aLocArea)
RestArea(aArea)

Return(nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GuardaNCC º Autor ³ Fabio Fongaro      º Data ³  26/04/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Busca os registros no SE5 e SE1 para cancelamento dos      º±±
±±º          ³ titulos de NCC. Retorna os registros encontrados para      º±±
±±ºRetorna   ³ a matriz informada.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION GuardaNCC( aMatriz , cSE5Busca , cSE1Busca )

//LOCAL cSE1Busca 
//LOCAL cSE5Busca 
//LOCAL aMatriz  // Matriz onde sao gravados os numeros dos registros encontrados
LOCAL aOldArea  := GETAREA() // Guarda as informacoes da area em uso
LOCAL nRecSE5   := 1 // Guarda o registro atual do SE5
LOCAL nRecSE1   := 1 // Guarda o registro atual do SE1
LOCAL nOrdSE5   := 1 // Guarda a ordem atual do SE5
LOCAL nOrdSE1   := 1 // Guarda a ordem atual do SE1
LOCAL aRec   	:= {} // Matriz que guarda os registros do SE1 e SE5
LOCAL aChec     := {0} // Matriz de controle SE5
LOCAL nAux      := 1  // Variavel auxiliar de contagem

// Armazena o controle
FOR nAux := 1 TO LEN( aMatriz )
   IF aMatriz[nAux,1] == "NCC"
      AADD( aChec , aMatriz[nAux,2] )
   ENDIF 
NEXT nAux   

// Gaurda posicao do SE5
DBSELECTAREA( "SE5" )
nRecSE5   := RECNO()
nOrdSE5   := INDEXORD()

// Busca no SE1
DBSELECTAREA( "SE1" )
nRecSE1 := RECNO()
nOrdSE1 := INDEXORD()
DBSETORDER( 2 ) // CLIENTE+LOJA+PREFIXO+NUMERO+PARCELA+TIPO
dbseek( cSE1Busca )
WHILE !EOF() .AND. cSE1Busca == ( SE1->E1_FILIAL+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO )
	DBSELECTAREA( "SE5" )
	DBSETORDER( 5 ) // NUMERO DO LOTE+PREFIXO+TITULO+PARCELA+TIPO+DATA
	dbseek( cSE5Busca )
	WHILE !EOF() .AND. cSE5Busca == ( SE5->E5_FILIAL+SE5->E5_LOTE+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+DtoS(SE5->E5_DATA) )
	      AADD( aRec , { SE5->(RECNO()),SE1->(RECNO()) } )
	      SE5->(DBSKIP())
	ENDDO
	DBSELECTAREA("SE1")
    DBSKIP()
ENDDO

// Devolve o SE1 e o SE5 para posicao original
DBSELECTAREA("SE1")
DBSETORDER( nOrdSE1)
DBGOTO( nRecSE1 )

DBSELECTAREA( "SE5" )
DBSETORDER( nOrdSE5 )
DBGOTO( nRecSE5 )

// Verifica os registros capturados e grava
FOR nAux := 1 TO LEN(aRec)
    IF ASCAN( aChec , aRec[nAux,1] ) == 0 
       AADD( aMatriz , { "NCC" , aRec[nAux,1] , aRec[nAux,2]} )
       AADD( aChec , aRec[nAux,1] )       
    ENDIF
NEXT nAux         

// Devolve a area que estava sendo utilizada
RestArea(aOldArea)

RETURN( aMatriz )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ SomaTot  º Autor ³ Ronaldo Ricardo    º Data ³  17/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para somar o valor pago junto com o juros.		  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Static Function SomaTot(nDesconto)

_nTotal := (nSinal + _nJuros170) - nDesconto
oTotal:Refresh()

Return(.t.)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K170Naturez ºAutor  ³Magh Moura        º Data ³  09/16/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca a Natureza dos Parametros.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC FUNCTION K170Naturez(nI)

Local cNat:= ""                 


If IsMoney(aFormas[nI][3])
	cNat := GetMv("MV_NATDINH")
ElseIf aFormas[nI,3] == "CH"                              
	cNat := GetMv("MV_NATCHEQ")
ElseIf aFormas[nI,3] == "FI"
	cNat := GetMv("MV_NATFIN")
ElseIf aFormas[nI,3] == "VA"
	cNat := GetMv("MV_NATVALE")
ElseIf aFormas[nI,3] == "CC"
	cNat := GetMv("MV_NATCART")
ElseIf aFormas[nI,3] == "CD"
	cNat := GetMv("MV_NATTEF")
ElseIf aFormas[nI,3] == "CO"
	cNat := GetMv("MV_NATCONV")
Else
	cNat := GetMv("MV_NATOUTR")
Endif

RETURN cNat
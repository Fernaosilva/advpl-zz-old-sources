
#include "PLSR099.CH"
#IFDEF TOP
   #INCLUDE "TOPCONN.CH"
#ENDIF   

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR099 ³ Autor ³ Natie Sugahara         ³ Data ³ 11/06/03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Tabela de Precos                                           ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR099()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial                               ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³          |      |             |                                       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                
Function PLSR099()
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Define variaveis padroes para todos os relatorios...                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
PRIVATE wnRel         
PRIVATE cNomeProg   := "PLSR099"
PRIVATE nLimite     := 220
PRIVATE nTamanho    := "G"
PRIVATE Titulo		:= oEmToAnsi(STR0001)
PRIVATE cDesc1      := oEmToAnsi(STR0001)
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BC5"
PRIVATE cPerg       := "PLS099"
PRIVATE Li         	:= 0
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aReturn     := { oEmToAnsi(STR0002), 1,oEmToAnsi(STR0003) , 1, 1, 1, "",1 }
PRIVATE aOrd		:= { STR0004,STR0005}									//-- Operadora + codigo / Descricao
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := "PERGUNTAS"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Utilizadas na funcao IMPR                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCabec
PRIVATE Colunas		:= 220
PRIVATE AT_PRG  	:= "PLSR099"
PRIVATE wCabec0 	:= 3
PRIVATE wCabec1		:= SPACE(5) + oemtoAnsi(STR0013)
PRIVATE wCabec2		:= SPACE(5) + oemtoAnsi(STR0014)
PRIVATE wCabec3		:= SPACE(5) + oemtoAnsi(STR0015)
PRIVATE wCabec4		:=""
PRIVATE wCabec5		:=""
PRIVATE wCabec6		:=""
PRIVATE wCabec7		:=""
PRIVATE wCabec8		:=""
PRIVATE wCabec9		:=""
PRIVATE CONTFL		:=1
PRIVATE cPathPict	:= ""


Pergunte(cPerg,.F.)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Envia controle para a funcao SETPRINT                        ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
wnrel:="Plsr099"					           //Nome Default do relatorio em Disco
wnrel:=SetPrint(cAlias,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  | Verifica se foi cancelada a operacao                                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If nLastKey  == 27
	Return
Endif
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Configura impressora                                                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
SetDefault(aReturn,cAlias)
If nLastKey = 27
	Return
Endif 

RptStatus({|lEnd| R099Imp(@lEnd,wnRel,cAlias)},Titulo)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R099Imp  ³ Autor ³ Natie Sugahara        ³ Data ³ 11/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Emite relatorio                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Static Function R099Imp()
Local   cSQL			:= ""
Local   cPict			:= "@E   999.9999"
Local   cPictVL			:= "@E 999,999.99"
Local   cCodOperadora	:= ""
Local   cCodOper		:= ""
Local 	cDet			
Local   nOrdem  		:= aReturn[8]
Local   nX				:= 0 
Local   aDados			:= {}

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Acessa parametros do relatorio...                                        ³
  ³ Variaveis utilizadas para parametros                                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cCodOpeDe	:= mv_par01					//-- Codigo  da operadora Inicial
cCodOpeAte	:= mv_par02					//-- Codigo da operadora Final
cCodRDADe	:= mv_par03					//-- Codigo RDA Inicial
cCodRDAAte	:= mv_par04					//-- Codigo RDA Final
cCodTabDe	:= mv_par05					//-- Codigo da Tabela Inicial
cCodTabAte	:= mv_par06					//-- Codigo da Tabela Final

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz filtro no arquivo...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
        cSQL := "SELECT * FROM "+BC5->(RetSQLName("BC5"))+" WHERE "
        cSQL += "BC5_FILIAL = '"+xFilial("BC5")+"' "
        cSQL += "AND D_E_L_E_T_ = ' '  AND "
        cSQL += "BC5_CODINT >= '"+cCodOpeDe+"' AND BC5_CODINT <= '"+cCodOpeAte+"' AND "
        cSQL += "BC5_CODRDA >= '"+cCodRDADe+"' AND BC5_CODRDA <= '"+cCodRDAAte+"' AND "
        cSQL += "BC5_CODTAB >= '"+cCodTabDe+"' AND BC5_CODTAB <= '"+cCodTabAte+"'"
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Se houver filtro executa parse para converter expressoes adv para SQL    ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If ! Empty(aReturn[7])
			cSQL += " and " + PLSParSQL(aReturn[7])
        Endif   
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Define order by de acordo com a ordem...                                 ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                     7
        If     nOrdem  == 1
               cSQL += " ORDER BY BC5_FILIAL+BC5_CODINT+ BC5_CODRDA+ BC5_CODTAB"
        ElseIf nOrdem  == 2
               cSQL += " ORDER BY BC5_FILIAL+BC5_DESCRI"
        Endif
        cSQL := PLSAvaSQL(cSQL)
        TCQUERY cSQL NEW ALIAS "BC5Trb"
#ENDIF        

BC5Trb->(dbgoTop())
SetRegua(BC5Trb->(RecCount()))
Li 		:= 0 
Impr("" ,"C",,,000,.F.)
ImpLine() 

While  !( BC5Trb->(Eof()) )
	IncRegua()
    If li + 2 >= 58
		Impr("","P")
	EndIf
	If  BC5Trb->BC5_CODINT # cCodOperadora
		cDet	:= oEmToAnsi(STR0007) + Transform(BC5Trb->BC5_CODINT ,"@R #.###" ) + SPACE(2) 
		cDet	+= fDesc("BA0",BC5Trb->BC5_CODINT,"BA0_NOMINT" )		//-- Cod OPeradora e Descricao
		Impr(cDet,"C",,,00,.F.)
		ImpLine() 
		cCodOperadora	:= BC5Trb->BC5_CODINT
    Endif
	cDet	:= oEmToAnsi(STR0006) + BC5Trb->BC5_CODRDA + SPACE(1)
	cDet	+= fDesc("BAU",BC5Trb->BC5_CODRDA,"BAU->BAU_NOME" )  		//-- Cod RDA
	Impr(cDet,"C",,,00,.F.)
	Impr("|","C",,,131,.F.)
	Impr(Transform(BC5Trb->BC5_VPCO,cPict )      ,"C",,,133,.F.) 	 	//-- US CO Pagto
	Impr(Transform(BC5Trb->BC5_VPPP,cPict )      ,"C",,,155,.F.) 		//-- US PP Pagto
	Impr("|","C",,,174,.F.)
	Impr(Transform(BC5Trb->BC5_VRCO, cPict)      ,"C",,,177,.F.) 		//-- US CO Recebto
	Impr(Transform(BC5Trb->BC5_VRPP, cPict)      ,"C",,,199,.F.) 		//-- US PP Recebto
	Impr("|","C",,,219,.T.)
	cDet	:= oEmToAnsi(STR0008) + BC5Trb->(BC5_CODTAB + SPACE(1) + left(BC5_DESCRI,30)  )	//-- Tabela
	Impr(cDet,"C",,,00,.F.)
	ImpLine()
	cDet    := __PrtThinLine()
	Impr(cDet,"C",,,00,.T.)

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Impressao do Detalhe                                               ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cSQL := "SELECT * FROM "+BC6->(RetSQLName("BC6"))+" WHERE D_E_L_E_T_ = '' AND "
    cSQL += "BC6_FILIAL = '"+xFilial("BC6")+"' AND BC6_CODINT+BC6_CODRDA+ BC6_CODTAB = '"+BC5Trb->(BC5_CODINT + BC5_CODRDA + BC5_CODTAB) + "' ORDER BY BC6_FILIAL+BC6_CODINT+BC6_CODRDA + BC6_CODTAB"
    cSQL := PLSAvaSQL(cSQL)
    #IFDEF TOP
       TCQUERY cSQL NEW ALIAS "BC6Trb"
    #ENDIF 
    BC6Trb->(DbGoTop())

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Processa Dados                                                     ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aDados:= {}
	While !BC6Trb->( eof() )
		Aadd( aDados ,{ BC6Trb->(BC6_FILIAL+BC6_CODOPE+BC6_CODRDA),;
						BC6Trb->BC6_CDPRRA,;
		                BC6Trb->BC6_CODPRO,;
		                left(fDesc("BR8", BC6Trb->(BC6_CODPAD + If(!Empty(BC6_CODPRO),BC6_CODPRO,BC6_CDPRRA) ) ,"BR8_DESCRI" ),45) ,;	//-- Tb Padrao
		                BC6Trb->(BC6_CODACO + SPACE(1)   + LEFT(FDESC("BI4", BC6_CODACO, "BI4_DESCRI"),20) ),; //-- Acomodacao
						BC6Trb->BC6_USPCO,; 													//-- US CO Pagto
						BC6Trb->BC6_VRPCO,; 													//-- VL CO Pagto
						BC6Trb->BC6_USPPP,; 													//-- US pp Pagto
						BC6Trb->BC6_VRPPP,; 													//-- VL pp pagto
						BC6Trb->BC6_USRCO,;														//-- US CO Recbto
						BC6Trb->BC6_VRRCO,;														//-- VL CO Recbto
						BC6Trb->BC6_USRPP,;														//-- US PP Recbto
						BC6Trb->BC6_VRRPP,;														//-- VL PP Recbto
						BC6Trb->BC6_TPLANP,;                   									//-- Tp  produto
		                BC6Trb->BC6_CODPLA   + SPACE(1) + left(fDesc("BI3",BC6Trb->(BC6_CODINT+BC6_CODPLA),"BI3_DESCRI"),20) ,; 	//-- Produto
						BC6Trb->BC6_CODOPE;			//-- Operadora
					 };
			 )
		BC6Trb->(dbSkip())
	Enddo

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Ordena  pela Operadora + Produto                                   ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aSort( aDados,,,{ |x,y|  x[01]+x[16]+ x[15]  <  y[01]+y[16]+ y[15] } )
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Imprime  Linha de Detalhe                                          ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	cCodOper	:= ""
	For nX := 1 to Len(aDados)
		If cCodOper # aDados[nX,16]       
			If li + 1 >= 58
				Impr("","P")
			Endif
			If !Empty(aDados[nX,16])
				Impr(Transform(aDados[nX,16] ,"@R #.###") + SPACE(1) + fDesc("BA0",aDados[nX,16],"BA0_NOMINT" )      ,"C",,,005,.F.)	//-- Operadora
			Else 	
				Impr("Aplicado a todas as Operadoras "             ,"C",,,005,.F.)
			Endif
			ImpLine()
			cCodOper := aDados[nX,16]
		Endif
		Impr(Transform(aDados[nX,2],"@R 99.99.999-9"),"C",,,005,.F.)		//-- Cod.Proc.RDA
		Impr(Transform(aDados[nX,3],"@R 99.99.999-9"),"C",,,022,.F.)
		Impr(aDados[nX,4]                            ,"C",,,039,.F.)		//-- Tb Padrao
		Impr(aDados[nX,5]                            ,"C",,,090,.F.)  	   	//-- Acomodacao
		Impr("|","C",,,131,.F.)
        Impr(Transform(aDados[nX,6],cPict  )         ,"C",,,133,.F.) 	 	//-- US CO Pagto
		Impr(Transform(aDados[nX,7],cPictVL)         ,"C",,,141,.F.) 		//-- VL CO Pagto
		Impr(Transform(aDados[nX,8],cPict  )         ,"C",,,155,.F.) 		//-- US pp Pagto
		Impr(Transform(aDados[nX,9],cPictVL)         ,"C",,,163,.F.) 		//-- VL pp pagto
		Impr("|","C",,,174,.F.)
		Impr(Transform(aDados[nX,10],cPict  )         ,"C",,,177,.F.)		//-- US CO Recbto
		Impr(Transform(aDados[nX,11],cPictVL)        ,"C",,,185,.F.) 		//-- VL CO Recbto
		Impr(Transform(aDados[nX,12],cPict  )        ,"C",,,199,.F.) 		//-- US PP Recbto
		Impr(Transform(aDados[nX,13],cPictVl)        ,"C",,,207,.F.) 		//-- VL PP Recbto
		Impr("|","C",,,219,.T.)
		If !Empty(aDAdos[nX,15])
			Impr(aDados[nX,15]                        ,"C",,,039,.F.) 		//-- Produto
			ImpLine() 
		Endif		
    Next nX
	cDet    := __PrtThinLine()
	Impr(cDet,"C",,,00,.T.)
    BC6Trb->(DbCloseArea())	
	BC5Trb->(dbSkip())
EndDo
Impr("","F")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo...                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BC5Trb->(DbCloseArea())

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Libera impressao                                                         ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If  aReturn[5] == 1
	Set Printer To
	Ourspool(wnRel)
End
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Fim do Relat¢rio                                                         ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Return


Static Function ImpLine() 

Impr("|","C",,,131,.F.)
Impr("|","C",,,174,.F.) 
Impr("|","C",,,219,.T.)

Return(Nil)


function TabSXBPreco()
Return(BC5->BC5_CODINT >= mv_par01 .and. BC5->BC5_CODINT  <= mv_par02 ) .and. ;
      (BC5->BC5_CODRDA >= mv_par03 .and. BC5->BC5_CODRDA  <= mv_par04)


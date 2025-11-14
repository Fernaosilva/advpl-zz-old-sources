#INCLUDE "PLSR161.CH"
#IFDEF TOP
	#INCLUDE "TOPCONN.CH"
#ENDIF
/*
BF1	- Opcionais do Contrato
BF4 - Opcionais do Usuario
*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR166 ³ Autor ³ Microsiga              ³ Data ³ 14/02/13 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Usuarios por Opcional Mod II                               ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR166()                                                  ³±±±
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
Function PLSR166()
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Define variaveis padroes para todos os relatorios...                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
PRIVATE wnRel
PRIVATE cNomeProg   := "PLSR166"
PRIVATE nLimite     := 80
PRIVATE nTamanho    := "P"
PRIVATE Titulo			:= oEmToAnsi(STR0001) + " - Mod.2"
PRIVATE cDesc1			:= oEmToAnsi(STR0001) + " - Modelo 2"
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BF4"
PRIVATE cPerg       := "PL166R"
PRIVATE Li         	:= 0
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aReturn     := { oEmToAnsi(STR0002), 1,oEmToAnsi(STR0003) , 1, 1, 1, "",1 }
PRIVATE aOrd		:= { STR0004}												//--Cod.Int+Cod.Emp+Matricula
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Utilizadas na funcao IMPR                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCabec
PRIVATE Colunas		:= 080
PRIVATE AT_PRG  	:= "PLSR166"
PRIVATE wCabec0 	:= 2
PRIVATE wCabec1		:= space(3) + oemtoAnsi(STR0009)					//-- Cabecalho do Detalhe
PRIVATE wCabec2		:= space(3) + oemtoAnsi(STR0010)					//-- Cabecalho do Dependente 
PRIVATE wCabec3		:=""
PRIVATE wCabec4		:=""
PRIVATE wCabec5		:=""
PRIVATE wCabec6		:=""
PRIVATE wCabec7		:=""
PRIVATE wCabec8		:=""
PRIVATE wCabec9		:=""
PRIVATE CONTFL		:=1
PRIVATE cPathPict	:= ""

AjustaSX1(cperg)
AtuSXB()
Pergunte(cPerg,.F.)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Envia controle para a funcao SETPRINT                        ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
wnrel:="PLSR166"					           //Nome Default do relatorio em Disco
wnrel:=SetPrint(cAlias,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho,,.f.)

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

MsAguarde({|lEnd| R166Imp(@lEnd,wnRel,cAlias)}, Titulo, "", .T.) // Exibe dialogo padrao ...

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R166Imp  ³ Autor ³ Microsiga             ³ Data ³ 14/02/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Emite relatorio                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Static Function R166Imp()
Local   cPict			:= "@E 999,999,999"
Local	cOperad  		:= ""
Local	cGrupEmp 		:= ""
Local	cOpcional 		:= ""
Local   cDataNasc		:= ""
Local 	cDet			:= ""
Local   nTotOpeTit 		:= 0
Local   nTotOpeDep		:= 0
Local   nTitEmp 		:= 0
Local   nDepEmp			:= 0
Local   nTitular		:= 0
Local   nDependente		:= 0
Local   nTotDepende		:= 0
Local   nTotTitular		:= 0
Local   dDatBas         := IIf(ValType("MV_PAR14")=='D', IIf(!Empty(MV_PAR14), MV_PAR14, dDataBase) , dDataBase ) 

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Acessa parametros do relatorio...                                        ³
  ³ Variaveis utilizadas para parametros                                     ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
nTipPes    := mv_par01 							//-- Tipo de Contrato	 [1-Pessoa Fisica 2- Pessoa Juridica 3-Ambos]
nAtivo     := mv_par02                          //-- Considera Registros [1-Ativo 2- Bloqueados]
cOpeDe     := mv_par03 							//-- Operadora De
cOpeAte    := mv_par04 							//-- Operadora ATe
cGrupoDe   := mv_par05 							//-- Grupo/Empresa De 
cGrupoAte  := mv_par06 							//-- Grupo/Empresa Ate
cContrDe   := mv_par07 							//-- Contrato De
cContrAte  := mv_par08 							//-- Contrato Ate
cSbConDe   := mv_par09							//-- Sub-Contrato De
cSbConAte  := mv_par10 							//-- Sub-Contrato Ate
cOpcioDe   := mv_par11							//-- Opcional De
cOpcioAte  := mv_par12							//-- Opcional Ate
nDepende   := mv_par13							//-- Relaciona Dependete  1-SIM       2-NAO

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Faz filtro no arquivo...                                                 ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
#IFDEF TOP
	    cSQL := "SELECT BF4.BF4_FILIAL , BF4.BF4_CODINT, BF4.BF4_CODEMP, BF4.BF4_CODPRO, BF4.BF4_MATRIC, BF4.BF4_MOTBLO,"
	    cSQL += "BA1.BA1_CONEMP, BA1.BA1_SUBCON, BA1.BA1_TIPREG, BA1.BA1_DIGITO, BA1.BA1_DATNAS, BA1.BA1_NOMUSR, BA1.BA1_SEXO, BA1.BA1_GRAUPA "
	    cSQL += "FROM "+RetSQLName("BF4")+" BF4, " +RetSQLName("BA1")+" BA1 "
	    cSQL += "WHERE "
        cSQL += "BF4.D_E_L_E_T_ = ' '  AND "
        cSQL += "BA1.D_E_L_E_T_ = ' '  AND "
        cSQL += "BF4.BF4_FILIAL = '"+xFilial("BF4")+"' AND "
        cSQL += "BA1.BA1_FILIAL = '"+xFilial("BA1")+"' AND "
        cSQL += "BF4.BF4_CODINT = BA1.BA1_CODINT  AND "
        cSQL += "BF4.BF4_CODEMP = BA1.BA1_CODEMP  AND "
        cSQL += "BF4.BF4_MATRIC = BA1.BA1_MATRIC  AND "
		cSQL += "BF4.BF4_TIPREG = BA1.BA1_TIPREG  AND "
		cSQL += "BF4.BF4_CODINT >= '"+cOpeDe   +"' AND "
		cSQL += "BF4.BF4_CODINT <= '"+cOpeAte  +"' AND "
		cSQL += "BF4.BF4_CODEMP >= '"+cGrupoDe +"' AND "
		cSQL += "BF4.BF4_CODEMP <= '"+cGrupoAte+"' AND "
		cSQL += "BF4.BF4_CODPRO >= '"+cOpcioDe +"' AND "
		cSQL += "BF4.BF4_CODPRO <= '"+cOpcioAte+"' "
		

		If nTipPes == 2 								// Pessoa Juridica
			cSQL += " AND BA1.BA1_CONEMP >= '"+cContrDe +"' "
			cSQL += " AND BA1.BA1_CONEMP <= '"+cContrAte+"' " 
			cSQL += " AND BA1.BA1_SUBCON >= '"+cSbConDe +"' " 
			cSQL += " AND BA1.BA1_SUBCON <= '"+cSbConAte+"' "
			cSQL += " AND BA1.BA1_CONEMP <> ''  "
			cSQL += " AND BA1.BA1_SUBCON <> ''  "
		Elseif nTipPes == 1 							// Pessoa Fisica
			cSQL += " AND BA1.BA1_CONEMP = ''   "
			cSQL += " AND BA1.BA1_SUBCON = ''   "
		Endif

		cSQL += "	AND BA1_DATINC <='"+DTOS(dDatBas)+"' "
		cSQL += "	AND BF4_DATBAS <='"+DTOS(dDatBas)+"' "

		If  nAtivo == 1 //Ativo
			cSQL += "AND (BA1_DATBLO = '   ' OR BA1_DATBLO >'"+DTOS(dDatBas)+"') "
			cSQL += "AND (BF4_DATBLO = '   ' OR BF4_DATBLO >'"+DTOS(dDatBas)+"') "

		ElseIf nAtivo == 2 //Bloqueado      
			cSQL += "AND ( (BA1_DATBLO <> '   ' AND BA1_DATBLO <='"+DTOS(dDatBas)+"') "
			cSQL += "OR  (BF4_DATBLO <> '   ' AND BF4_DATBLO <='"+DTOS(dDatBas)+"') ) "

		EndIf

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Se houver filtro executa parse para converter expressoes adv para SQL    ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If ! Empty(aReturn[7])
			cSQL += " and " + PLSParSQL(aReturn[7])
        Endif
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Define order by de acordo com a ordem...                                 ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		cSQL += "ORDER BY BF4.BF4_FILIAL + BF4.BF4_CODINT + BF4.BF4_CODEMP + BF4.BF4_CODPRO  + BF4.BF4_MATRIC + BA1.BA1_TIPREG "
		cSQL := PLSAvaSQL(cSQL)
        TCQUERY cSQL NEW ALIAS "BF4Trb"
#ENDIF

BF4Trb->( dbgoTop() )
Li 	:= 0
While !(BF4Trb->( Eof() ))

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Impressao do Detalhe                                               ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Impr("","C",,,03,.T.,.T.)
	Impr( oEmToansi(STR0006) +  BF4Trb->BF4_CODINT + space(1)+ fDesc("BA0", BF4Trb->BF4_CODINT,"BA0_NOMINT" ) ,"C",,,03,.T.)
    cOperad  := BF4TRB->BF4_CODINT
	While !(BF4Trb->(Eof())) .And. BF4TRB->BF4_CODINT == cOperad
		
		Impr( oEmToAnsi(STR0008) +  BF4Trb->BF4_CODEMP	, "C",,,03,.T.)
	
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  | Atribuo valor as variaveis de controle...                                ³
	      ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	    cOperad  := BF4Trb->BF4_CODINT
	    cGrupEmp := BF4Trb->BF4_CODEMP
		While !(BF4Trb->(Eof()) ) .And. BF4Trb->(BF4_CODINT+BF4_CODEMP) == cOperad+cGrupEmp
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³ Total Por Opcionais                                                ³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			Impr("","C")
			Impr( oEmToAnsi(STR0011)+  BF4Trb->BF4_CODPRO + SPACE(1) + fDesc("BI3",  BF4Trb->(BF4_CODINT + BF4_CODPRO) , "BI3_DESCRI") , "C",,,03,.T.)
			Impr( __PrtThinLine(),"C")
			cOperad  	:= BF4TRB->BF4_CODINT
			cGrupEmp 	:= BF4TRB->BF4_CODEMP
			cOpcional 	:= BF4TRB->BF4_CODPRO
			While !(BF4TRB->(Eof()) ) .And. BF4TRB->(BF4_CODINT+BF4_CODEMP+BF4_CODPRO ) == cOperad+cGrupEmp+cOpcional
				cOperad  	:= BF4TRB->BF4_CODINT
				cGrupEmp 	:= BF4TRB->BF4_CODEMP
				cOpcional 	:= BF4TRB->BF4_CODPRO
				cMatric		:= BF4Trb->BF4_MATRIC
				While !(BF4TRB->(Eof()) ) .And. BF4Trb->(BF4_CODINT+BF4_CODEMP+BF4_CODPRO+BF4_MATRIC ) == cOperad+cGrupEmp+cOpcional + cMatric
			      /*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   	 		    ³ Exibe mensagem...                                                  ³
					ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			      	MsProcTXT("Imprimindo " + BF4Trb->( BF4_CODINT + "." + BF4_CODEMP + "." + BF4_MATRIC) + "..." )
					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  ³ Verifica se foi abortada a impressao...                            ³
					  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					If Interrupcao(lAbortPrint)
						Exit
					Endif

					If BF4Trb->BA1_TIPREG == GETMV("MV_PLCDTGP")																						//-- Titular
						cDataNasc	:= BF4Trb->(SUBSTRING(BA1_DATNAS,7,2)+'/'+SUBSTRING(BA1_DATNAS,5,2)+'/'+SUBSTRING(BA1_DATNAS,1,4) )
						cDet		:= BF4Trb->(BF4_MATRIC + space(1) + left(BA1_NOMUSR,35) +space(1)  )   							//-- Matricula + Nome Usuario 
						cDet		+= cDataNasc  + space(2)+Transform( Calc_idade( dDataBase,ctod(cDataNasc)),"@E 999")+space(3)		//--  Data Nascto
						cDet		+= If(BF4Trb->BA1_SEXO="1",  oEmToAnsi(STR0013), oEmToAnsi(STR0014))								//-- Sexo
						Impr(cDet,"C",,,03,.T.)
						/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						  ³ Totalizadores                                                      ³
						  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
						nTitular 	++
						nTitEmp 	++
						nTotOpeTit  ++
						nTotTitular	++
					Else
						If nDepende == 1																														//-- Relaciona Dependente
							cDet	:= BF4Trb->(left(BA1_NOMUSR,35) + Space(1) + BA1_GRAUPAR ) + Space(1) + fDesc("BRP",	BF4Trb->BA1_GRAUPAR,"BRP_DESCRI") 	//-- Nome Dependente + Grau de Parentesco
							Impr(cDet,"C",,,10,.T.)
 						Endif         
						/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						  ³ Totalizadores                                                      ³
						  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
 						nDependente ++
						nDepEmp		++
						nTotOpeDep  ++ 
						nTotDepende ++
					Endif
					BF4Trb->( DbSkip() )
				Enddo
			Enddo
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³ Total Por Opcional                                                 ³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			Impr(""                 ,"C")
			Impr( __PrtThinLine()   ,"C")
			Impr(oEmToAnsi(STR0015) ,"C",,,03,.T. )
			Impr( __PrtThinLine()   ,"C")
			cDet	:= cOperad+cOpcional + SPACE(1) + LEFT(fDesc("BI3", cOperad+cOpcional , "BI3_DESCRI"),30) + Space(1)
			cDet	+= Transform(nTitular,cPict)                 + Space(1)
			cDet	+= Transform(nDependente,cPict)              + Space(1)
			cDet	+= Transform( ( nDependente + nTitular ),cPict )
			Impr( cDet , "C",,,03,.T.)
			nTitular 	:= 0
			nDependente	:= 0
		Enddo
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  ³ Total Por Grupo / empresa                                          ³
		  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If nTitEmp	> 0 .or. nDepEmp > 0 
			Impr("","C")
			cDet	:= oEmToAnsi(STR0007)  + Transform(cOperad,"@R #.###")+"."+ cGrupEmp + space(3)
			cDet	+= Transform(nTitEmp,cPict)                 + Space(1)
			cDet	+= Transform(nDepEmp,cPict)                 + Space(1)
			cDet	+= Transform( (nTitEmp + nDepEmp),cPict )
			Impr( cDet , "C",,,03,.T.)
			nTitEmp 	:= 0
			nDepEmp		:= 0
		Endif
	Enddo
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Total Por Operadora                                                ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If nTotOpeTit> 0 .or. nTotOpeDep > 0
		Impr("","C")                                                                                        
		cDet 	:= oEmToAnsi(STR0005) + space(1)+ LEFT(fDesc("BA0", cOperad,"BA0_NOMINT" ),15) + space(1)
		cDet	+= Transform(nTotOpeTit ,cPict )  + space(1)
		cDet    += Transform(nTotOpeDep ,cPict )  + space(1) 
        cDet	+= Transform( (nTotOpeTit + nTotOpeDep), cPict )
       	Impr(cDet ,"C",,,03,.T.)
		nTotOpeDep	:= 0 
		nTotOpeTit	:= 0 
	Endif
EndDo
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Total Geral  - Resumo                                              ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If nTotTitular > 0 .or.  nTotDepende > 0 
	Impr(""                 ,"C")
	Impr( __PrtThinLine()   ,"C")
	cDet	:= oEmToAnsi(STR0016) 				        + Space(1)
	cDet	+= Transform(nTotTitular,cPict)	            + Space(1)
	cDet	+= Transform(nTotDepende,cPict)          	+ Space(1)
	cDet	+= Transform( nTotTitular + nTotDepende , cPict)
	Impr(cDet        , "C",,,03,.T. )
	Impr(""          , "F")
Endif
	
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Fecha arquivo...                                                   ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
BF4Trb->(DbCloseArea())

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Libera impressao                                                         ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If  aReturn[5] == 1
	Set Printer To
	Ourspool(wnRel)
EndIf
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Fim do Relat¢rio                                                         ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Return
 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX1³ Autor ³ Microsiga             ³ Data ³ 14/02/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Adiciona consulta padrao na pergunta "Opcional De?"        ³±±
±±³          ³ "Opcional Ate?"                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSR166			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1(cperg)

Local aRegs	:=	{}
Local aOldArea  := {}

aOldArea := GetArea()

dbSelectArea("SX1")
dbSetOrder(1)     
cperg := padr(cperg,len(sx1->x1_grupo))

aadd(aRegs,{cperg,"01","Tipo Contrato ?               "   ,"","","mv_ch1","C",  1,0,0,"C","","mv_par01","Pessoa Fisica  ","","","","","Pessoa Juridica","","","","","Ambos          ","","","","","","","","","","","","","","      ","N"})
aadd(aRegs,{cperg,"02","Considera Registros ?         "   ,"","","mv_ch2","C",  1,0,0,"C","","mv_par02","Ativos         ","","","","","Bloqueados     ","","","","","Ambos          ","","","","","","","","","","","","","","      ","N"})
aadd(aRegs,{cperg,"03","Operadora        de ?         "   ,"","","mv_ch3","C",  4,0,0,"G","","mv_par03","               ","","","","","               ","","","","","               ","","","","","","","","","","","","","","B89PLS","N"})
aadd(aRegs,{cperg,"04","Operadora       ate ?         "   ,"","","mv_ch4","C",  4,0,0,"G","","mv_par04","               ","","","","","               ","","","","","               ","","","","","","","","","","","","","","B89PLS","N"})
aadd(aRegs,{cperg,"05","Grupo/Empresa    de ?         "   ,"","","mv_ch5","C",  4,0,0,"G","","mv_par05","               ","","","","","               ","","","","","               ","","","","","","","","","","","","","","B7APLS","N"})
aadd(aRegs,{cperg,"06","Grupo/Empresa   ate ?         "   ,"","","mv_ch6","C",  4,0,0,"G","","mv_par06","               ","","","","","               ","","","","","               ","","","","","","","","","","","","","","B7APLS","N"})
aadd(aRegs,{cperg,"07","Contrato         de ?         "   ,"","","mv_ch7","C", 12,0,0,"G","","mv_par07","               ","","","","","               ","","","","","               ","","","","","","","","","","","","","","B7BPLS","N"})
aadd(aRegs,{cperg,"08","Contrato        ate ?         "   ,"","","mv_ch8","C", 12,0,0,"G","","mv_par08","               ","","","","","               ","","","","","               ","","","","","","","","","","","","","","B7BPLS","N"})
aadd(aRegs,{cperg,"09","Sub-Contrato     de ?         "   ,"","","mv_ch9","C",  9,0,0,"G","","mv_par09","               ","","","","","               ","","","","","               ","","","","","","","","","","","","","","B7CPLS","N"})
aadd(aRegs,{cperg,"10","Sub-Contrato    ate ?         "   ,"","","mv_cha","C",  9,0,0,"G","","mv_par10","               ","","","","","               ","","","","","               ","","","","","","","","","","","","","","B7CPLS","N"})
aadd(aRegs,{cperg,"11","Opcional         de ?         "   ,"","","mv_chb","C",  4,0,0,"G","","mv_par11","               ","","","","","               ","","","","","               ","","","","","","","","","","","","","","B2DPLS","N"})
aadd(aRegs,{cperg,"12","Opcional        ate ?         "   ,"","","mv_chc","C",  4,0,0,"G","","mv_par12","               ","","","","","               ","","","","","               ","","","","","","","","","","","","","","B2DPLS","N"})
aadd(aRegs,{cperg,"13","Relac.Dependente ?            "   ,"","","mv_chd","N",  1,0,1,"C","","mv_par13","Sim            ","","","","","Nao            ","","","","","               ","","","","","","","","","","","","","","      ","N"})
aadd(aRegs,{cperg,"14","Data Referencia ?             "   ,"","","mv_che","D",  8,0,0,"G","","mv_par14","               ","","","","","               ","","","","","               ","","","","","","","","","","","","","","      ","N"})

PlsVldPerg( aRegs )

restArea(aOldArea)      

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuSXB    ºAutor  ³Microsiga           º Data ³  14/JUN/10  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza o SXB de acordo com a FNC SCODTH.                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLSR166                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuSXB()
Local aSXB     := {}
Local aEstrut  := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
Local i		   := 0
Local j		   := 0
Local bAtu	   := .F.

DbSelectArea("SXB")
SX1->(DbSetOrder(1))

If !SXB->( DbSeek("B2DPLS6") )
	bAtu := .T.
	aAdd(aSXB,{	"B2DPLS","6","01","","Planos de Saude","","",'PlsFilTp6("BI3")',''})
EndIf

If bAtu
	For i:= 1 To Len(aSXB)
		RecLock("SXB",.T.)	
		For j:=1 To Len(aSXB[i])
			If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
			EndIf
		Next j	
		dbCommit()
		MsUnLock()
	Next i 
EndIf

Return

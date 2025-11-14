#include "protheus.ch"
#include "report.ch"      
#include "GPER108.ch"      

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммямммммммммммммм╩╠╠
╠╠╨Programa  ЁGPER108   ╨Autor  ЁValdeci Lira        ╨ Data Ё 14/01/2008   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммомммммммммммммм╧╠╠
╠╠╨Desc.     Ё Relatorio de conferencia de Incidencias x Calculados        ╨╠╠
╠╠лммммммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё Folha de pagamento  - Mexico                                ╨╠╠
╠╠лммммммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨            ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.           ╨╠╠
╠╠лммммммммммммяммммммммммяммммммммяммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Programador Ё Data     Ё BOPS   | Motivo da Alteracao                   ╨╠╠
╠╠лммммммммммммьммммммммммьммммммммьммммммммммммммммммммммммммммммммммммммм╧╠╠  
╠╠╨Valdeci LiraЁ05/06/2008Ё--------|Ordens que continham quebras por Centro╨╠╠
╠╠╨            Ё          Ё        |de Custo Cadastro foram alteradas para ╨╠╠
╠╠╨            Ё          Ё        |Centro de Custo Movimento e otimizado o╨╠╠
╠╠╨            Ё          Ё        |desempenho do relatorio                ╨╠╠
╠╠╨Leandro Dr. Ё16/03/2012ЁTEQU28  |Ajuste no pergunte SX1.                ╨╠╠
╠╠╨Mohanad OdehЁ28/06/2012ЁTFGBHR  |Declarada variАvel cCond como Private  ╨╠╠
╠╠╨            Ё          Ё        |para ser usada como filtro na funГЦo   ╨╠╠
╠╠╨            Ё          Ё        |gpRCHFiltro()                          ╨╠╠
╠╠╨Ademar Jr.  Ё11/02/2013ЁProjeto:|-Implementado pra sempre tratar o campo╨╠╠
╠╠╨			   Ё		  ЁRHU210  | RA_DEPTO, independente do ORG.        ╨╠╠
╠╠хммммммммммммоммммммммммоммммммммоммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function GPER108()

Local 	aArea	:= GetArea()
Local 	oReport																		  //-> Objeto do relatorio
Private cAliasQry																	  //-> Variavel para abertura da query no Top 
Private aOrd	:={	OemToAnsi(STR0004)+"+"+OemToAnsi(STR0007)						,;//1-"MatrМcula 	+ LanГamentos"	
					OemToAnsi(STR0011)+"+"+OemToAnsi(STR0007)						,;//2-"Nome 		+ LanГamentos"
					OemToAnsi(STR0012)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0007),;//3-"C.Custo Mov. + MatrМcula + LanГamentos"
					OemToAnsi(STR0013)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0007),;//4-"Depto. 		+ Nome 		+ LanГamentos"
					OemToAnsi(STR0014)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0007)} //5-"LocPagto 	+ MatrМcula + LanГamentos"
Private lUsaArqui := Iif(GetMv("MV_ORGCFG",,"0")=="0",.F.,.T.)	// 0-Nao utiliza	1-Utiliza Postos e Deptos	2-Utiliza so Deptos. 

Private cRot      := ""
Private cProcesso := ""
Private cPeriodo  := ""
Private cCond	  := "1" // VariАvel a ser verificada no filtro da funГЦo gpRCHFiltro() -- (1=perМodos abertos, 2=perМodos fechados, 3=ambos)

Gp108RAjustaSx1()
Pergunte("GP108R",.F.)    
If FindFunction("TRepInUse") .And. TRepInUse()                     
    oReport := ReportDef()
    oReport:PrintDialog()
EndIF    

RestArea( aArea )

Return( Nil )

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁReportDef ╨Autor  ЁValdeci Lira        ╨ Data Ё  14/01/08   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Definicao do Relatorio                                     ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function ReportDef()                                            

Local oReport															//-> Objeto para definicao do relatorio
Local oSectFunc  														//-> Section que printa as informacoes do Funcionario
Local oSectLanc															//-> Section que printa os Lancamentos e Dif do Lancamentos
Local oSectCCusto
Local oSectDepto
Local oSectLocPag
Local nTamRvDesc	:=	GetSx3Cache( "RV_DESC"		, "X3_TAMANHO" )    //-> Tamanho do campo descricao de verba do sx3
Local nTamRcHoras	:=	GetSx3Cache( "RC_HORAS"		, "X3_TAMANHO" )	//-> Tamanho do campo horas no sx3
Local nTamRcValor	:=	GetSx3Cache( "RC_VALOR"		, "X3_TAMANHO" )	//-> Tamanho do Campo valor no sx3 		
Local cHeaderLanc	:=	OemtoAnsi(STR0002)								//-> Incidencias  |  Calculados   | Diferencas
Private cTitulo	:= OemtoAnsi(STR0001)									//-> Incidencias x Calculados

	Define Report oReport;
		Name "GPER108";
		Title cTitulo ; 						//-> Incidencias x Calculados                         
		Parameter "GP108R";                     //-> Grupo de Parametros de Impressao (Pergunte)
		Action {|oReport| RelFuncImp(oReport)}; //-> Funcao que imprime o relatorio
		Description OemtoAnsi(STR0001) 			//-> Incidencias x Calculados
        
		//Tamanho da Fonte do Relatorio
		oReport:nFontBody	:= 8
		oReport:SetDynamic()     
		
		//SECTION 1
		Define Section oSectFunc OF oReport;
			Title OemtoAnsi(STR0006);            //->Funcionario
			Table "SRA";                                                                       
			Orders aOrd                                              
			
			Define Cell Name "RA_FILIAL"	Of oSectFunc Alias "SRA" Block {|| (cAliasQry)->Filial}
		 	Define Cell Name "RA_CC"		Of oSectFunc Alias "SRA" Block {|| (cAliasQry)->CentroCusto}
			Define Cell Name "RA_MAT"		Of oSectFunc Alias "SRA" Block {|| (cAliasQry)->Matricula}
			Define Cell Name "RA_NOME"		Of oSectFunc Alias "SRA" Block {|| (cAliasQry)->Ra_Nome}
			Define Cell Name "RA_SALARIO"	Of oSectFunc Alias "SRA" Block {|| (cAliasQry)->Ra_Salario}
			Define Cell Name "HEADERLANC"	Of oSectFunc Alias Title "" Size Len(cHeaderLanc) Block {|| cHeaderLanc}
			/*
			  здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			  ЁPropiedades da Section que exibe as informacoes do FuncionarioЁ
			  юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			*/
			oSectFunc:SetLineStyle() 
			oSectFunc:Cell("RA_SALARIO"):SetCellBreak()
			oSectFunc:OnPrintLine({|| oReport:SkipLine(), oReport:ThinLine(), oReport:SkipLine()})
			oSectFunc:SetCharSeparator("")                
			oSectFunc:Disable()
			oSectFunc:SetDynamicKey(OemToAnsi(STR0004))				//->Matricula
		
		//SECTION 2
		Define Section oSectNom OF oReport					;
			Title OemToAnsi(STR0011)						;	    //->Nome                                                   
			
			Define Cell Name "RA_FILIAL"	Of oSectNom Alias "SRA" Block {|| (cAliasQry)->Filial}
		 	Define Cell Name "RA_CC"		Of oSectNom Alias "SRA" Block {|| (cAliasQry)->CentroCusto}
			Define Cell Name "RA_MAT"		Of oSectNom Alias "SRA" Block {|| (cAliasQry)->Matricula}
			Define Cell Name "RA_NOME"		Of oSectNom Alias "SRA" Block {|| (cAliasQry)->Ra_Nome}
			Define Cell Name "RA_SALARIO"	Of oSectNom Alias "SRA" Block {|| (cAliasQry)->Ra_Salario}
			Define Cell Name "HEADERLANC"	Of oSectNom Alias Title "" Size Len(cHeaderLanc) Block {|| cHeaderLanc}
			oSectNom:SetLineStyle() 
			oSectNom:Cell("RA_SALARIO"):SetCellBreak()
			oSectNom:OnPrintLine({|| oReport:SkipLine(), oReport:ThinLine(), oReport:SkipLine()})
			oSectNom:SetCharSeparator("")     
			oSectNom:Disable()
			oSectNom:SetDynamicKey(OemToAnsi(STR0011))				//->Nome  
		
		//SECTION 3
		Define Section oSectDepto OF oReport				;
			Title OemToAnsi(STR0011)						;		//->Nome	                                                       
			
			Define Cell Name "QB_FILIAL"	Of oSectDepto Alias "SQB" Block {|| (cAliasQry)->Qb_Filial}
		 	Define Cell Name "QB_DEPTO"		Of oSectDepto Alias "SQB" Block {|| (cAliasQry)->Qb_Depto}
		 	Define Cell Name "QB_DESCRIC"	Of oSectDepto Alias "SQB" Block {|| (cAliasQry)->Qb_Descric}
			Define Cell Name "QB_CC"		Of oSectDepto Alias "SQB" Block {|| (cAliasQry)->Qb_CC}
			Define Cell Name "QB_REGIAO"	Of oSectDepto Alias "SQB" Block {|| (cAliasQry)->Qb_Regiao}
			oSectDepto:Disable()
			oSectDepto:SetDynamicKey(OemToAnsi(STR0013))			//->Depto
			oSectDepto:OnPrintLine({|| oReport:SkipLine(), oReport:ThinLine(), oReport:SkipLine()}) 
			oSectDepto:SetLineStyle()
			oSectDepto:SetCharSeparator("")
		
		//SECTION 4
		Define Section oSectLocPag OF oReport				;
			Title OemToAnsi(STR0011)						;		//->Nome	                                                       
			
			Define Cell Name "RGC_FILIAL"	Of oSectLocPag Alias "RGC" Block {|| (cAliasQry)->Rgc_Filial}
		 	Define Cell Name "RGC_KEYLOC"	Of oSectLocPag Alias "RGC" Block {|| (cAliasQry)->Rgc_KeyLoc}
		 	Define Cell Name "RGC_DESLOC"	Of oSectLocPag Alias "RGC" Block {|| (cAliasQry)->Rgc_DesLoc}
			Define Cell Name "RGC_ENDER"	Of oSectLocPag Alias "RGC" Block {|| (cAliasQry)->Rgc_Ender}
			Define Cell Name "RGC_BAIRRO"	Of oSectLocPag Alias "RGC" Block {|| (cAliasQry)->Rgc_Bairro}
			Define Cell Name "RGC_CIDADE"	Of oSectLocPag Alias "RGC" Block {|| (cAliasQry)->Rgc_Cidade}
			Define Cell Name "RGC_ESTADO"	Of oSectLocPag Alias "RGC" Block {|| (cAliasQry)->Rgc_Estado}
			Define Cell Name "RGC_MUNIC"	Of oSectLocPag Alias "RGC" Block {|| (cAliasQry)->Rgc_Munic}
			Define Cell Name "RGC_CODPOS"	Of oSectLocPag Alias "RGC" Block {|| (cAliasQry)->Rgc_CodPos}			
			Define Cell Name "RGC_CDAREA"	Of oSectLocPag Alias "RGC" Block {|| (cAliasQry)->Rgc_CdArea}
			Define Cell Name "RGC_FONE"		Of oSectLocPag Alias "RGC" Block {|| (cAliasQry)->Rgc_Fone}
			Define Cell Name "RGC_CVAZON"	Of oSectLocPag Alias "RGC" Block {|| (cAliasQry)->Rgc_CVAZon}
			Define Cell Name "RGC_IMPSNO"	Of oSectLocPag Alias "RGC" Block {|| (cAliasQry)->Rgc_ImpSNo}
			oSectLocPag:Disable()
			oSectLocPag:SetDynamicKey(OemToAnsi(STR0014))			//->Loc Pagto	
	   
		//SECTION 5		
		Define Section oSectLanc OF oReport					;
			Title OemtoAnsi(STR0007)						;	//-> Lancamentos
			Table "SRC", "RGB"                                        
			
			Define Cell Name "RC_TIPO2" Of oSectLanc		;
			Alias "RGC"										;
			Block {|| (cAliasQry)->Origem}
				
  			Define Cell Name "RC_PD" Of oSectLanc			;
			Alias "RGC"										;
  			Block {|| (cAliasQry)->Verba }
  				
			Define Cell Name "DESCRICAO" Of oSectLanc 		;
			Title OemtoAnsi(STR0008)						;	//-> Descricao (Descricao da Verba)
			SIZE nTamRvDesc									;          
			Block {||  (cAliasQry)->RV_DESC }
			
			Define Cell Name "RGB_HORAS" Of oSectLanc		;
			Alias "RGB"										;
			Block {|| (cAliasQry)->HorasRGB}						
			
			Define Cell Name "RGB_VALOR" Of oSectLanc		;
			Alias "RGB"										;
			Block {|| (cAliasQry)->ValorRGB}	
				
 			Define Cell Name "RC_HORAS"	Of oSectLanc		;
			Alias "RGC"										;
			Block {|| (cAliasQry)->HorasSRC}			
			
			Define Cell Name "RC_VALOR"	Of oSectLanc		;
   			Alias "RGC"										;
			Block {|| (cAliasQry)->ValorSRC}
			
			Define Cell Name "DIFHORAS" Of oSectLanc		;
			Title OemToAnsi(STR0009)						;	//-> Dif Horas (Diferenca de Horas entre Incidencias e Calculados)
			SIZE nTamRcHoras								;					
			Block {|| (cAliasQry)->HorasRGB - (cAliasQry)->HorasSRC}	
			
			Define Cell Name "DIFVALOR"	Of oSectLanc		;
			Title OemToAnsi(STR0010)						;	//-> Dif Valor (Diferenca de Valor entre Incidencias e Valores)
			SIZE nTamRcValor								;						
			Block {|| (cAliasQry)->ValorRGB - (cAliasQry)->ValorSRC}	 
                                                                             
		oSectLanc:Disable()
		oSectLanc:SetDynamicKey(OemToAnsi(STR0007))  			//->Lancamentos
		oSectLanc:SetHeaderBreak(.T.)
		
		//SECTION 6                                                                                                                     
		oSectCCusto:= TRSection():New( oReport , OemToAnsi(STR0012))//->C. Custo Mov.                                                         
			TRCell():New( oSectCCusto , "FILIALCUSTO" , "" , OemToAnsi(STR0003), NIL, NIL, NIL, {|| (cAliasQry)->Filial})//->Filial	
			TRCell():New( oSectCCusto , "CENTROCUSTO" , "" , OemToAnsi(STR0015), NIL, NIL, NIL, {|| (cAliasQry)->CentroCusto})//->C Custo
			TRCell():New( oSectCCusto , "DESCCUSTO"   , "" , OemToAnsi(STR0016), NIL, NIL, NIL, {|| (cAliasQry)->Ctt_Desc01})//->Descricao
		oSectCCusto:Disable()                        
		oSectCCusto:SetDynamicKey(OemToAnsi(STR0012))//->C. Custo Mov.
				
		oReport:SetTotalInLine(.F.)
		
		//Section 7, Header
	DEFINE SECTION oSectionh OF oReport TITLE OemToAnsi(STR0021) TABLE "SRA" ORDERS aOrd	PAGE HEADER	//Processo / Periodo

		DEFINE CELL NAME "ARQORG"  OF oSectionh TITLE OemToAnsi(STR0021) SIZE 125		//"Arquitetura Organizacional - " 
		oSectionh:SetLineStyle()   
Return( oReport )

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁRelFuncImp╨Autor  ЁValdeci Lira        ╨Data  Ё  14/01/08   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁFuncao de Impressao do Relatorio                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function RelFuncImp (oReport)

/*здддддддддддддддддддддддд©
  ЁParametros vindos do SX1Ё
  юдддддддддддддддддддддддды*/
Local cFil		:= ""   	
Local cCentCust	:= ""
Local cMatric	:= ""
Local cProcess	:= ""
Local cRoteir	:= ""
Local cPeriod	:= ""
Local cVerbas	:= ""
Local cNumPag	:= ""
Local cDtRefDe	:= ""
Local cDtRefAte	:= ""
/*здддддддддддддддддддддддд©
  ЁVariaveis de Trabalho   Ё
  юдддддддддддддддддддддддды*/                                              
Local cCpoAdicionais	:= "%%" //-> Armazena os possiveis campos adicionais da Query principal
Local cCpoALJ			:= "%%" //-> Armazena os possiveis campos adicionais da Query Left Join
Local cCpoARJ			:= "%%" //-> Armazena os possiveis campos adicionais da Query Right Join
Local cWhere    		:= "%%"	//-> Armazena a clausula Where da Query enviada ao TOP 
Local cWhereLJ			:= "%%" //-> Where Sql tratado para o Left Join
Local cWhereRJ			:= "%%" //-> Where Sql tratado para o Right Join
Local cOrderBy			:= "%%"	//-> Armazena a regra de Ordenacao da Query
Local cJoinAdicional	:= "%%" //-> Armazena o possivel join adicional
Local cRegraBreak		:= ""	//-> Regra para Execucao do Break Comum nas Sections 
Local nOrdem 			:= 1	//-> Ordem de Selecao do Relatorio 
Local oSectLocPagto				//-> Section com as informacoes da localidade de pagamento
Local oSectDepto				//-> Section com as informacoes do departamento
Local oSectFunc					//-> Section com as informacoes do funcionario
Local oSectLanc					//-> Section com os lancamentos do funcionario
Local oSectCcusto				//-> Section com os codigos de centro de custo
Local oBreakLocPagto   			//-> Break com os totais do funcionario
Local oBreakLanc     			//-> Break com os totais do funcionario
Local oBreakDepto				//-> Break com os totais por departamento   
Local oFncHrRGB   			    //-> Function do Break de Lancamento
Local oFncValor 				//-> Function do Break de Lancamento
Local oFncDifValor          	//-> Function do Break de Lancamento
Local cOrgJoin			:= ""	//-> Possivel Join por Arquitetura
Local oSectionH	:= oReport:Section(7)  
Local aChaveArq	:= {} 
Local lShar
Local cVisaoDepto		:= ""    	
Private cCodVisao		:= ""
Private cCodDepto		:= ""

cCodDepto	:= mv_par13
	If lUsaArqui 	//Se uas Arquitetura Organizadional (SIGAORG)
		cCodVisao	:= mv_par12
//-		cCodDepto	:= mv_par13
	Else
		cCodVisao	:= ""
//-		cCodDepto	:= ""
	EndIf  
	If !Empty(cCodVisao + cCodDepto)
	   	aChaveArq	:= fQueryVisao()                           
		cChaveArq	:= aChaveArq[2]
		lShar		:= Iif(Empty(aChaveArq[1]),.T.,.F.)
		cOrgJoin	:= " INNER JOIN (SELECT RD4.RD4_FILIDE, RD4.RD4_CODIDE, RD4.RD4_CHAVE "
		cOrgJoin	+= " FROM " + RetSqlName("RD4") + " RD4 "
		cOrgJoin	+= " WHERE RD4_CHAVE LIKE '" + AllTrim(cChaveArq) + "%' AND RD4.D_E_L_E_T_ <> '*' ) TVRD4 "
		cOrgJoin	+= " ON RA_DEPTO = TVRD4.RD4_CODIDE "
		If !lShar
			cOrgJoin+= " AND RA_FILIAL = TVRD4.RD4_FILIDE "
		EndIf 
		
		cVisaoDepto	:=	OemToAnsi(STR0022) + AllTrim(cCodVisao) + " / " + 	;	//"VisЦo: "
						OemToAnsi(STR0013) + AllTrim(cCodDepto)					//"Depto.: "  	
						
		oReport:OnPageBreak({||	oSectionh:Init(), oSectionH:Cell("ARQORG"):SetValue(cVisaoDepto), oSectionh:PrintLine(), oSectionh:Finish(), oReport:ThinLine()})	
	EndIf
	
	nOrdem := oReport:GetOrder()  	
	/*
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	ЁConfigura de Acordo com a Ordem Selecionada pelo usuarioЁ
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	*/
	Do Case 
		Case nOrdem == 1
			oSectFunc		:= oReport:Section(1)
			oSectLanc		:= oReport:Section(5)
			oSectFunc		:Enable()
			oSectLanc		:Enable()  
			cRegraBreak		:= "(cAliasQry)->Filial+(cAliasQry)->CentroCusto+(cAliasQry)->Matricula"
			cCpoAdicionais	:= "%,RA_FILIAL	, RA_MAT	, RA_CC%"
			cCpoALJ 		:= "%%"
			cCpoARJ 		:= "%%"
			cJoinAdicional	:= "%"+cOrgJoin+"%"
			cOrderBy 		:= "%RA_FILIAL	, RA_MAT	, RA_CC%"
		Case nOrdem == 2                 
			oSectFunc		:= oReport:Section(2)
			oSectLanc		:= oReport:Section(5)
			oSectFunc  		:Enable()                                    
			oSectLanc  		:Enable()   
			cRegraBreak		:= "(cAliasQry)->Filial+(cAliasQry)->CentroCusto+(cAliasQry)->Matricula"
			cCpoAdicionais	:= "%,RA_FILIAL	, RA_MAT	, RA_CC%"
			cCpoALJ 		:= "%%"
			cCpoARJ 		:= "%%"
			cJoinAdicional	:= "%"+cOrgJoin+"%"
			cOrderBy 		:= "% RA_FILIAL	, RA_NOME	, RA_MAT, RA_CC%"
		Case nOrdem == 3
			oSectCCusto		:= oReport:Section(6)
			oSectFunc 		:= oReport:Section(1)
			oSectLanc 		:= oReport:Section(5)				
			oSectCCusto		:Enable()
			oSectFunc  		:Enable()     
			oSectLanc  		:Enable() 
			
			oBreakCCusto 	:= TRBreak():New ( oReport , {|| (cAliasQry)->Filial+(cAliasQry)->CentroCusto} , OemToAnsi(STR0017) , .F. )	//->Total do Centro de Custo
				TRFunction():New(oSectLanc:Cell("RGB_VALOR"),,"SUM",oBreakCCusto,"","@E 999,999,999,999.99", /*[ uFormula ]*/ , .F., .T.)	                    
				TRFunction():New(oSectLanc:Cell("RC_VALOR"),,"SUM" ,oBreakCCusto,"","@E 999,999,999,999.99", /*[ uFormula ]*/ , .F., .T.)	                    
				TRFunction():New(oSectLanc:Cell("DIFVALOR"),,"SUM" ,oBreakCCusto,"","@E 999,999,999,999.99", /*[ uFormula ]*/ , .F., .T.)	   
			
			oBreakTeste     := TRBreak():New ( oReport , {|| (cAliasQry)->CentroCusto}, , .F. )	                                                    
			cRegraBreak		:= "(cAliasQry)->Filial+(cAliasQry)->CentroCusto+(cAliasQry)->Matricula"
			cCpoAdicionais	:= "%,CTT_FILIAL, CTT_CUSTO, CTT_DESC01, Ra_Filial, Ra_Mat%"
			cCpoALJ 		:= "%%"
			cCpoARJ 		:= "%%"
			cJoinAdicional	:= "%Inner Join "+ RetSqlName("CTT") +" CTT On CTT_Filial = Filial And CTT_CUSTO=CentroCusto "+cOrgJoin+"%"
			cOrderBy 		:= "%Filial, CentroCusto, Matricula%"	    			
		Case nOrdem == 4                  
			oSectDepto		:= oReport:Section(3)
			oSectFunc 		:= oReport:Section(1)
			oSectLanc 		:= oReport:Section(5)
			oSectDepto 		:Enable()
			oSectFunc  		:Enable()     
			oSectLanc  		:Enable()     
	
			oBreakDepto 	:= TRBreak():New ( oReport , {|| (cAliasQry)->Filial+(cAliasQry)->DEPTO} , OemToAnsi(STR0018) , .F. )	//->Total do Departamento
				TRFunction():New(oSectLanc:Cell("RGB_VALOR"),,"SUM",oBreakDepto,"","@E 999,999,999,999.99", /*[ uFormula ]*/ , .F., .T.)	                    
				TRFunction():New(oSectLanc:Cell("RC_VALOR"),,"SUM" ,oBreakDepto,"","@E 999,999,999,999.99", /*[ uFormula ]*/ , .F., .T.)	                    
				TRFunction():New(oSectLanc:Cell("DIFVALOR"),,"SUM" ,oBreakDepto,"","@E 999,999,999,999.99", /*[ uFormula ]*/ , .F., .T.)	   
	
			cRegraBreak		:= "(cAliasQry)->Filial+(cAliasQry)->DEPTO+(cAliasQry)->Matricula+(cAliasQry)->CentroCusto"
			cCpoAdicionais	:= "%,QB_FILIAL, QB_DEPTO, QB_GRUPO, QB_DESCRIC, QB_CC, QB_REGIAO,"
			cCpoAdicionais  += "RA_FILIAL, RA_MAT, DEPTO, QB_DESCRIC%"
			cCpoALJ 		:= "%,RC_DEPTO DEPTO%"
			cCpoARJ 		:= "%,RGB_DEPTO%"
			cJoinAdicional	:= "%Inner Join "+ RetSqlName("SQB") +" Sqb On Qb_filial = Filial And Qb_Depto = Depto "+cOrgJoin+"%"
			cOrderBy 		:= "%RA_FILIAL, RA_DEPTO, RA_MAT, RA_CC%"	
		Case nOrdem == 5                         
			oSectFunc		:= oReport:Section(1)
			oSectLocPagto	:= oReport:Section(4)
			oSectLanc		:= oReport:Section(5) 
			oSectLocPagto 	:Enable()
			oSectFunc  		:Enable()
			oSectLanc		:Enable()	                                 
			cRegraBreak		:=	"(cAliasQry)->Filial+(cAliasQry)->CentroCusto+(cAliasQry)->Matricula"
			cCpoAdicionais	:= "%,RA_FILIAL , RA_MAT, RA_KEYLOC, "
			cCpoAdicionais  += "RGC_FILIAL, RGC_KEYLOC, RGC_DESLOC, RGC_ENDER, RGC_BAIRRO, RGC_CIDADE, "
			cCpoAdicionais  += "RGC_ESTADO, RGC_MUNIC, RGC_CODPOS, RGC_CDAREA, RGC_FONE, RGC_CVAZON, RGC_IMPSNO%"
			cJoinAdicional	:= "%Inner Join "+ RetSqlName("RGC") +" RGC On RGC_filial = Filial And RGC_KeyLoc = RA_KeyLoc "+cOrgJoin+"%"	
			cOrderBy 		:= "%RA_FILIAL, RA_KEYLOC, RA_MAT, RA_CC%"  
			
			oBreakLocPagto 	:= TRBreak():New ( oReport , {|| (cAliasQry)->Filial+(cAliasQry)->Ra_KeyLoc} , OemToAnsi(STR0019) , .F. )	//->Total da Localidade de Pagamento
				TRFunction():New(oSectLanc:Cell("RGB_VALOR"),,"SUM",oBreakLocPagto,"","@E 999,999,999,999.99", /*[ uFormula ]*/ , .F., .T.)	                    
				TRFunction():New(oSectLanc:Cell("RC_VALOR"),,"SUM" ,oBreakLocPagto,"","@E 999,999,999,999.99", /*[ uFormula ]*/ , .F., .T.)	                    
				TRFunction():New(oSectLanc:Cell("DIFVALOR"),,"SUM" ,oBreakLocPagto,"","@E 999,999,999,999.99", /*[ uFormula ]*/ , .F., .T.)	   
	 
	EndCase
	
	/*
	здддддддддддддддддддддддддддддддддддддд©
	ЁDefinicao do Break e Totais por QuebraЁ
	юдддддддддддддддддддддддддддддддддддддды
	*/		
	oBreakMat 	:= TRBreak():New ( oSectLanc , &("{||"+ cRegraBreak +"}") , OemToAnsi(STR0020) , .F. )	//->Total do Funcionario
	oFncHrRGB 	:= TRFunction():New(oSectLanc:Cell("RGB_VALOR"),,"SUM",oBreakMat,"","@E 999,999,999,999.99", /*[ uFormula ]*/ , .F., .T.)	                    
	oFncValor 	:= TRFunction():New(oSectLanc:Cell("RC_VALOR"),,"SUM" ,oBreakMat,"","@E 999,999,999,999.99", /*[ uFormula ]*/ , .F., .T.)	                    
	oFncDifValor:= TRFunction():New(oSectLanc:Cell("DIFVALOR"),,"SUM" ,oBreakMat,"","@E 999,999,999,999.99", /*[ uFormula ]*/ , .F., .T.)	                   
					       
	/*
	  зддддддддддддддддддддддддддддддддддддддд©
	  ЁAbertura da Query principal do programa|
	  юддддддддддддддддддддддддддддддддддддддды
	*/ 	
	#IFDEF TOP		
		/*Transforma parametros do tipo Range em expressao
    	  SQL para ser utilizada no filtro de Query*/ 
		MakeSqlExpr("GP108R")
		
		If( !Empty(MV_PAR01) )
			cFil := " " + MV_PAR01 + " And"
		EndIf
		
		If( !Empty(MV_PAR02) )
			cCentCust := " " + MV_PAR02 + " And"
		EndIf 
		
		If( !Empty(MV_PAR03) )
			cMatric := " " + MV_PAR03 + " And"
		EndIf
		
		If( !Empty(MV_PAR04) ) 
			cProcess := " (RC_PROCES = '" + AllTrim(MV_PAR04) + "' ) AND "
		EndIf
		
		If( !Empty(MV_PAR05) )
			cRoteir := " (RC_ROTEIR = '" + AllTrim(MV_PAR05) + "') And " 
		EndIf
		
		If( !Empty(MV_PAR06) )
			cPeriod := " (RC_PERIODO = '" + AllTrim(MV_PAR06) + "') And "
		EndIf
  
		If( !Empty(MV_PAR07) )
			cNumPag := " (RC_NUMPAG = '" + AllTrim(MV_PAR07) + "') And"	
		EndIf

		cVerbas		:= If( !Empty(MV_PAR08), fQuebraMV(MV_PAR08, "VERBAS")			, "")
		cVerbas		:= If( !Empty(MV_PAR09), cVerbas + fQuebraMV(MV_PAR09, "VERBAS"), "")
		If( !Empty(cVerbas) )
			cVerbas := " (RC_PD IN(" + cVerbas + ")) And"						
		EndIf
		
		If( !Empty(MV_PAR10) )
			cDtRefDe := " (RC_DTREF >='"+ Dtos(MV_PAR10) + "') And"
		EndIf

		If( !Empty(MV_PAR11) )
			cDtRefAte := " (RC_DTREF <='"+ DTos(MV_PAR11) + "')"
		EndIf
        
        //Cria a Clausula Where
        cWhere := AllTrim(cFil + cCentCust + cMatric + cVerbas + cProcess + cRoteir + cPeriod + cNumPag + cDtRefDe + cDtRefAte)
        
        If ("AND" == Upper(SubStr(cWhere, Len(cWhere)-2, 3)))
        	cWhere := SubStr(cWhere, 1, Len(cWhere)-3)
        EndIf 
		cWhere:= StrTran(cWhere  , "RGB_NUMPAG", "RGB_SEMANA")
		If !Empty(cWhere)
			cWhere 	:= "% WHERE "+cWhere+"%"
			cWhereLJ:= StrTran(cWhere  , "PERIODO", "PERIOD")
			cWhereLJ:= StrTran(cWhereLJ  , "NUMPAG", "SEMANA")
			cWhereLJ:= StrTran(cWhereLJ, "RC_", "RGB_")
			cWhereLJ:= StrTran(cWhereLJ, "RA_", "RGB_")
			cWhereRJ:= StrTran(cWhereLJ, "RA_", "RC_")
		Else
			cWhere	:= "%%"
			cWhereLJ:= "%%"
			cWhereRJ:= "%%"	
		EndIf	
		
		cAliasQry := GetNextAlias()
		Do Case  
			Case nOrdem == 3
				Begin Report Query oSectCCusto  
			Case nOrdem == 4		
				Begin Report Query oSectDepto  
			Case nOrdem == 5		
				Begin Report Query oSectLocPagto  
			OtherWise
				Begin Report Query oSectFunc
		End Case                            
		
		BeginSql alias cAliasQry
			column RGB_DTREF as Date
		
	   		Select 
				FILIAL	, CENTROCUSTO	, MATRICULA	, ORIGEM	, RA_NOME	, RA_SALARIO, 
				VERBA	, RV_DESC		, HORASSRC	, VALORSRC	, HORASRGB	, VALORRGB
				%exp:cCpoAdicionais%	
			From
			(
				Select 
					RC_FILIAL FILIAL	, RC_CC CENTROCUSTO	, RC_MAT MATRICULA	, RC_TIPO2 ORIGEM	, 
					RC_PD VERBA			, RC_HORAS HORASSRC	, RC_VALOR VALORSRC	, RGB_HORAS HORASRGB, 
					RGB_VALOR VALORRGB  
					%exp:cCpoALJ%
				From 
					%Table:SRC% Src Left Join %Table:RGB% Rgb	On	Rc_Filial  = Rgb_Filial
																And Rc_Mat     = Rgb_Mat
																And Rc_Proces  = Rgb_Proces
																And Rc_Periodo = Rgb_Period
																And Rc_Semana  = Rgb_Semana 
																And Rc_Pd      = Rgb_Pd
																And Rc_Seq     = Rgb_Seq
													   			And Rc_Roteir  = Rgb_Roteir
																And Rc_CC      = Rgb_CC
					/*																											/*
					здддддддддддддддддддддддддддддддддддддддддддддддддд©
					ЁNa variavel cWhere contem a clausula Where montadaЁ
					Ёa partir da pergunta                              Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддды
					*/
					%exp:cWhereLJ%

				/*************UNIAO DOS SELECTS LEFT E RIGHT JOIN*******************/
											UNION
		   		/*******************************************************************/
				Select 
					RGB_FILIAL FILIAL, RGB_CC CENTROCUSTO, RGB_MAT MATRICULA, RGB_TIPO2 ORIGEM, RGB_PD VERBA, 
					RC_HORAS HORASSRC, RC_VALOR	VALORSRC, RGB_HORAS HORASRGB, RGB_VALOR VALORRGB  
					%exp:cCpoARJ%
				From 
					%Table:SRC% Src Right Join %Table:RGB% Rgb On Rc_Filial  = Rgb_Filial
															 And Rc_Mat     = Rgb_Mat
															 And Rc_Proces  = Rgb_Proces
															 And Rc_Periodo = Rgb_Period
															 And Rc_Semana  = Rgb_Semana 
															 And Rc_Pd      = Rgb_Pd
															 And Rc_Seq     = Rgb_Seq
															 And Rc_Roteir  = Rgb_Roteir
															 And Rc_CC      = Rgb_CC
					
					/*
					здддддддддддддддддддддддддддддддддддддддддддддддддд©
					ЁNa variavel cWhere contem a clausula Where montadaЁ
					Ёa partir da pergunta                              Ё
					юдддддддддддддддддддддддддддддддддддддддддддддддддды
					*/
					%exp:cWhereRJ%		
			) As tView
			Inner Join %Table:SRA% Sra
									On  Ra_filial = Filial
									And Ra_mat    = Matricula
			Inner Join %Table:SRV% Srv
									On Rv_cod = Verba
			%exp:cJoinAdicional%
	   		Order By %exp:cOrderBy%   
	   		
       EndSql
	    
	    Do Case 
	    	Case nOrdem == 3
				End Report Query oSectCCusto	    	
				oSectFunc:SetParentQuery() 
	    	Case nOrdem == 4
				End Report Query oSectDepto	    	
				oSectFunc:SetParentQuery() 
			Case nOrdem == 5
				End Report Query oSectLocPagto	    	
				oSectFunc:SetParentQuery()   
	    	OtherWise
				End Report Query oSectFunc 
		End Case                           
	#ENDIF                                
		
	/*
	  зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	  ЁPropiedades da Section que exibe as informacoes dos LancamentosЁ
  	  Ёdos Funcionarios considerando a relacao de Incidencias x Calcul|
	  юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	*/
	oSectLanc:SetParentQuery()   	       

	Do Case
		Case nOrdem == 1 .Or. nOrdem == 2 
			oSectLanc:SetParentFilter	(																		;
										{|cParam| (cAliasQry)->Filial    + (cAliasQry)->Matricula == cParam} , 	;
										{|| 	  (cAliasQry)->Ra_Filial + (cAliasQry)->Ra_Mat}			   		;
										) 
		Case nOrdem == 3
			//MONTA O CONJUNTO DE DEPARTAMENTOS PARA IMPRIMIR
			oSectFunc:SetParentFilter	(																		;
										{|cParam| (cAliasQry)->Filial    +(cAliasQry)->CentroCusto == cParam} , 		;
										{|| 	  (cAliasQry)->CTT_Filial+(cAliasQry)->CTT_CUSTO}		   			;
										)
			//MONTA O CONJUNTO DE LANCAMENTOS DE UM FUNCIONARIO
		   	oSectLanc :SetParentFilter	(																		;
										{|cParam| (cAliasQry)->Filial    +(cAliasQry)->CentroCusto+ (cAliasQry)->Matricula == cParam} ,	;
										{|| 	  (cAliasQry)->Ra_Filial +(cAliasQry)->CentroCusto+ (cAliasQry)->Ra_Mat}		   			;
										)  
		Case nOrdem == 4            
			//MONTA O CONJUNTO DE DEPARTAMENTOS PARA IMPRIMIR
			oSectFunc:SetParentFilter	(																		;
										{|cParam| (cAliasQry)->Filial    + (cAliasQry)->DEPTO == cParam} , 		;
										{|| 	  (cAliasQry)->Ra_Filial + (cAliasQry)->DEPTO}		   			;
										)
										
			//MONTA O CONJUNTO DE LANCAMENTOS DE UM FUNCIONARIO
		   	oSectLanc :SetParentFilter	(																		;
										{|cParam| (cAliasQry)->Filial    + (cAliasQry)->Matricula == cParam} ,	;
										{|| 	  (cAliasQry)->Ra_Filial + (cAliasQry)->Ra_Mat}		   			;
										)                                                                       
									
		Case nOrdem == 5
			oSectFunc:SetParentFilter	(																		;
										{|cParam| (cAliasQry)->Filial    + (cAliasQry)->RA_KEYLOC == cParam} , 	;
										{|| 	  (cAliasQry)->Ra_Filial + (cAliasQry)->RA_KEYLOC}		   		;
										)                                                                   
			oSectLanc:SetParentFilter	(																		;
										{|cParam| (cAliasQry)->Filial    + (cAliasQry)->Matricula == cParam} , 	;
										{|| 	  (cAliasQry)->Ra_Filial + (cAliasQry)->RA_Mat}		   		;
										) 
	EndCase   
	
	/*
	  зддддддддддддддддддддддд©
	  ЁImpressao do Relatorio Ё
	  юддддддддддддддддддддддды
	*/
	oReport:SetMeter( (cAliasQry)->(RecCount()) )	//-> Seta a Regua de Impressao 
	
	Do Case
		Case nOrdem == 3 
			oSectCCusto:Print()
		Case nOrdem == 4
			oSectDepto:Print()	 		   					//-> Start na impressao do relatorio			
		cASE nOrdem == 5
			oSectLocPagto:Print()	   				   		//-> Start na impressao do relatorio					
		OtherWise	
			oSectFunc:Print()	 		   					//-> Start na impressao do relatorio
	End Case

Return 
	    	
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁGP108R    ╨Autor  ЁValdeci Lira        ╨ Data Ё  22/01/08   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁQuebra o conteudo do MV informado na caixa de parametros de ╨╠╠
╠╠╨          Ёimpressao, quebra a string em pedacos de acordo com o tamanh╨╠╠
╠╠╨          Ёdo campo no SX3                                             ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function fQuebraMv(cConteudo, cTipo)  

Local nTamStr
Local nTamTot        
Local nI        
Local cVirg := ""
Local cRet := ""

	Do Case
		Case cTipo == "NUMPAG"                                       
			nTamStr := GetSx3Cache( "RC_SEMANA"	, "X3_TAMANHO")
		Case cTipo == "VERBAS"                                       
			nTamStr := GetSx3Cache( "RV_COD" 	, "X3_TAMANHO")			
		Case cTipo == "ROTEIR"                                       
			nTamStr := GetSx3Cache( "RC_ROTEIR"	, "X3_TAMANHO")						
	EndCase
	
	If nTamStr > 0
		nI		:= 1
    	cVirg	:= ""
	    cRet	:= "" 
    	nTamTot	:= Len(AllTrim(cConteudo))
		While nI < nTamTot
			cRet	:=	cRet + cVirg	
			cRet 	:= cRet + "'" + SubStr(cConteudo, nI, nTamStr) + "'"
			cVirg	:= ","
			nI   	:= nI + nTamStr 
		EndDo

		If Empty(cRet) .and. !Empty(cConteudo)
			cRet := "'" + Alltrim(cConteudo) + "'"
		EndIf
	EndIf
Return cRet              


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддддддбдддддддбддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁGp108RAjustaSx1Ё Autor Ё Valdeci Lira     Ё Data Ё27/02/2007Ё╠╠
╠╠цддддддддддедддддддддддддддадддддддаддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Ajusta SX1                                                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Folha Mexico                                               Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function Gp108RAjustaSx1()

Local aRegs		:= {}
Local aHelp		:= {}
Local aHelpE	:= {}
Local aHelpI	:= {}   
Local cHelp		:= ""
Local cPerg		:= "GP108R"

/*
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol Pergunta Ingles Variavel Tipo Tamanho Decimal Presel GSC   Valid  Var01      Def01 DefSPA1 DefEng1 Cnt01       Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp       Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cHelp := ".RHFILIAL."
Aadd(aRegs,{cPerg,"01" ,"Filial ?"         ,"©Sucursal ?"    ,"Branch?"      ,"MV_CH1","C" ,99     ,0     ,0     ,"R"  ,""    ,"MV_PAR01",""   ,""     ,""     ,"RA_FILIAL",""  ,""   ,""     ,""     ,""   ,""   ,""   ,""    ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"XM0",""    ,"S"  ,""     ,""      ,""      ,cHelp})

aHelp := {	"Informe intervalo de filiais que ",;
			"deseja considerar para impressao ",;
			"do relatorio." }
aHelpE:= {	"Informe intervalo de sucursales ",;
			"que desea considerar para impresion ",;
			"del informe." }
aHelpI:= {	"Enter branch range to be considered ",;
			"to print report." }
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
	 
/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol   Pergunta Ingles  Variavel Tipo Tamanho  Decimal Presel  GSC   Valid   Var01      Def01 DefSPA1  DefEng1  Cnt01   Var02  Def02  DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3  GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cHelp := ".RHCCUSTO."
Aadd(aRegs,{cPerg,"02" ,"Centro de Custo ?","©Centro de Costo ?","Cost Center ?","MV_CH2","C" ,99      ,0      ,0     ,"R"  ,""     ,"MV_PAR02",""    ,""      ,""     ,"RA_CC",""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"CTT",""  ,"S"  ,""      ,""      ,""     ,cHelp})

aHelp := {	"Informe intervalo de Centros de Custo ",;
			"que deseja considerar para impressЦo ",;
			"do relatСrio." }
aHelpE:= {	"Informe el intervalo de centros de ",;
			"costo que desea considerar para ",;
			"imprimir el informe." }
aHelpI:= {	"Enter Cost Center range considered ",;
			"for printing report." }
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)


/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles   Variavel  Tipo  Tamanho Decimal Presel GSC   Valid   Var01      Def01  DefSPA1  DefEng1  Cnt01   Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3     GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp  Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cHelp := ".RHMATRIC."
Aadd(aRegs,{cPerg,"03" ,"MatrМcula ?"     ,"©Matricula ?"   ,"Registration ?" ,"MV_CH3" ,"C"  ,99     ,0     ,0     ,"R"  ,""     ,"MV_PAR03",""    ,""      ,""     ,"RA_MAT",""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"SRA",""    ,"S" ,""      ,""      ,""       ,cHelp})

aHelp := {	"Informe intervalo de matrМculas que ",;
			"deseja considerar para impressЦo do ",;
			"relatСrio." }
aHelpE:= {	"Informe el intervalo de matriculas ",;
			"que desea considerar para imprimir ",;
			"el informe." }
aHelpI:= {	"Enter the registration interval to be ",;
			"considered to print the report." }

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)

 

/*
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel  Tipo  Tamanho Decimal Presel GSC   Valid   Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp       Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cHelp := ".RHPROCES."
Aadd(aRegs,{cPerg,"04" ,"Processo ?"      ,"©Proceso ?"     ,"Process?"     ,"MV_CH4" ,"C"  ,5      ,0     ,0     ,"G"  ,"fSetProcesso()"     ,"MV_PAR04",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCJ",""    ,"S"  ,""      ,""       ,""      ,cHelp})

aHelp := {	"Informe o Processo que deseja ",;
			"considerar para impressЦo do ",;
			"relatСrio." }
aHelpE:= {	"Informe proceso que desea considerar ",;
			"para impresion del informe." }
aHelpI:= {	"Enter the Process to be considered for ",;
			"printing the report." }

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)


/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo  Ordem Pergunta Portugues     Pergunta Espanhol  Pergunta Ingles Variavel Tipo Tamanho Decimal Presel GSC   Valid Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cHelp := ".RHROTEIR."

Aadd(aRegs,{cPerg,"05" ," Roteiro de CАlculo ?","©Procedimiento ?","Roteiro?"     ,"MV_CH5","C" ,3      ,0     ,0     ,"G"  ,"fRoteiro() .and. fSetRoteiro()"   ,"MV_PAR05",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"",""    ,"S"  ,""      ,""       ,""      ,cHelp})

aHelp := {	"Informe o Roteiro de CАlculo que ",;
			"deseja considerar para impressЦo do ",;
			"relatСrio." }
aHelpE:= {	"Informe el Procedimiento que desea ",;
			"considerar para impresion del informe." }
aHelpI:= {	"Enter the Roteiro to be considered ",;
			"for printing the report." }

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 

/*
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel  Tipo  Tamanho Decimal Presel GSC   Valid               Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cHelp := ".RHPERPAG."
Aadd(aRegs,{cPerg,"06" ," PerМodo ?"       ,"©Periodo ?"     ,"Period?"      ,"MV_CH6" ,"C"  ,6      ,0     ,0     ,"G"  ,"fSetPeriodo()","MV_PAR06",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCH",""    ,"S"  ,""      ,""       ,""      ,cHelp})

aHelp := {	"Informe o PerМodo que deseja ",;
			"considerar para impressЦo do ",;
			"relatСrio, no formato AAAAMM." }
aHelpE:= {	"Informe periodo, en formato AAAAMM, ",;
			"que desea considerar para impresion ",;
			"del informe." }
aHelpI:= {	"Enter the Period to be considered for ",;
			"printing the report, in the format ",;
			"AAAAMM." }

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo  Ordem Pergunta Portugues   Pergunta Espanhol Pergunta Ingles      Variavel Tipo Tamanho Decimal Presel GSC   Valid Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3     GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cHelp := ".RHNUMPAG." 	 
Aadd(aRegs,{cPerg,"07" ,"NЗmero Pagamento ?","©Numero Pago ?" ,"Numero Pagamento?" ,"MV_CH7","C" ,2      ,0     ,0     ,"G"  ,""   ,"MV_PAR07",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCH01",""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe o NЗmero do Pagamento que ",;
			"deseja considerar para impressЦo do ",;
			"relatСrio." }
aHelpE:= {	"Informe el Numero Pago que desea ",;
			"considerar para impresion del informe." }
aHelpI:= {	"Enter the Payment Number to be considered ",;
			"for printing the report." }

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)


/*
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo Ordem Pergunta Portugues  Pergunta Espanhol       Pergunta Ingles     Variavel Tipo Tamanho Decimal Presel GSC Valid                   Var01      Def01 DefSPA1 DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3 GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp      Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cHelp := ".RHVERBA."
Aadd(aRegs,{cPerg,"08","Verbas a Listar ?","©Conceptos a Listar ?","Lista de Verbas?" ,"MV_CH8","C" ,30     ,0     ,0     ,"G","fVerbas(NIL,MV_PAR08)","MV_PAR08",""   ,""     ,""     ,""   ,""   ,""  ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""    ,""     ,""   ,"" ,""    ,"S"  ,""      ,""       ,""      ,cHelp})


/*
зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo Ordem Pergunta Portugues       Pergunta Espanhol            Pergunta Ingles          Variavel Tipo Tamanho Decimal Presel GSC Valid                   Var01      Def01 DefSPA1 DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3 GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp      Ё
юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cHelp := ".RHVERBA."
Aadd(aRegs,{cPerg,"09","Cont.Verbas a Listar ?","©Cont.Conceptos a Listar ?","Cont.Lista de Verbas ?","MV_CH9","C" ,30     ,0     ,0     ,"G","fVerbas(NIL,MV_PAR09)","MV_PAR09",""   ,""     ,""     ,""   ,""   ,""  ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""    ,""     ,""   ,"" ,""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Selecione os CСdigos das Verbas que ",;
			"serЦo utilizadas para Filtro dos dados." }
aHelpE:= {	"Seleccione los codigos de los ",;
			"recursos que se utilizaran para ",;
			"filtrar los datos."} 
aHelpI:= {	"Select the codes of the allocated ",;
			"amounts that will be used to filter ",;
			"the data." }
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 


/*
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo   Ordem   Pergunta Portugues  Pergunta Espanhol   Pergunta Ingles   Variavel  Tipo Tamanho Decimal Presel  GSC   Valid   Var01      Def01  DefSPA1  DefEng1  Cnt01  Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp    Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cHelp := ".GP108R10."       

aHelp := {	"Informe a Data que sera ",;
			"utilizada como Periodo Inicial para ",;
			"Filtro que serao ",;
			"consideradas no relatorio." }
aHelpE:= {	"Informe la Fecha que se ",;
			"utilizara como Periodo Inicial para ",;
			"Filtro que se ",;
			"consideraran en el informe." }
aHelpI:= {	"Enter Date to be used as ",;
			"Initial Period for Filtering ",;
			"to be considered in the ",;
			"report." }
Aadd(aRegs,{cPerg,"10" ,"Data De ?"        ,"©De Fecha ?"      ,"From Date?"     ,"MV_CHA" ,"D"  ,8     ,0      ,0     ,"G"  ,"NaoVazio()"     ,"MV_PAR10",""    ,""      ,""     ,""    ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp   ,aHelpI   ,aHelpE  ,cHelp})
 	

/*
здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
Ё           Grupo   Ordem   Pergunta Portugues  Pergunta Espanhol  Pergunta Ingles  Variavel  Tipo Tamanho Decimal Presel  GSC   Valid       Var01      Def01  DefSPA1  DefEng1  Cnt01  Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp    Ё
юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
cHelp := ".GP108R11."

aHelp := {	"Informe a Data que sera ",;
			"utilizada como Periodo Final para ",;
			"Filtro que serao ",;
			"consideradas no relatorio."}
aHelpE:= {	"Informe la Fecha que se ",;
			"utilizara como Periodo Final para ",;
			"Filtro que se ",;
			"consideraran en el informe." }
aHelpI:= {	"Enter Date to be used as ",;
			"Final Period for Filtering ",;
			"to be considered in the ",;
			"report." }
Aadd(aRegs,{cPerg,"11" ,"Data Ate ?"       ,"©A Fecha ?"      ,"To Date?"      ,"MV_CHB" ,"D"  ,8     ,0     ,0      ,"G" ,"NaoVazio()","MV_PAR11",""    ,""      ,""     ,""    ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp   ,aHelpI   ,aHelpE  ,cHelp})


If lUsaArqui
	aHelp := {	"Informe o cСdigo da VisЦo que deseja ",;
				"considerar para habilitar a impressЦo ",;
				"pela Arquitetura Organizacional." }
	aHelpE:= {	"Informe el cСdigo de la Vision que desea ",;
				"considerar para habilitar la impression ",;
				"pela Arquitectura Organizacional." }
	aHelpI:= {	"Informe o cСdigo da VisЦo que deseja ",;
				"considerar para habilitar a impressЦo ",;
				"pela Arquitetura Organizacional." }
	cHelp := ".RHVISAO."
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
	/*
	зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol    Pergunta Ingles     Variavel Tipo Tamanho Decimal Presel GSC   Valid                          Var01      Def01 DefSPA1 DefEng1 Cnt01  Var02  Def02 DefSpa2 DefEng2  Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3     GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp      Ё
	юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	Aadd(aRegs,{cPerg,"12" ,"CСdigo da VisЦo ?","©CСdigo de la VisiСn ?","CСdigo da VisЦo ?","MV_CHC","C" ,6      ,0      ,0    ,"G"  ,"Vazio() .Or. ExistCpo('RDK')","MV_PAR12",""   ,""     ,""     ,""    ,""    ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""    ,""   ,""   ,""   ,""     ,""     ,""  ,"RDKFOL",""   ,"S"  ,""      ,""       ,""      ,cHelp})

EndIf  

	aHelp := {	"Informe o cСdigo do Departamento inicial ",;
				"para ponto de partida da impressЦo pela ",;
				"Arquitetura Organizacional." }
	aHelpE:= {	"Informe el cСdigo del Departamento inicial ",;
				"para punto de partida de la impressiСn por la ",;
				"Arquitectura Organizacional." }
	aHelpI:= {	"Informe o cСdigo do Departamento inicial ",;
				"para ponto de partida da impressЦo pela ",;
				"Arquitetura Organizacional." }
	cHelp := ".RHDEPORG."
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)	 
	/*
	здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	Ё           Grupo  Ordem Pergunta Portugues         Pergunta Espanhol           Pergunta Ingles            Variavel Tipo Tamanho Decimal Presel GSC   Valid Var01      Def01 DefSPA1 DefEng1 Cnt01  Var02  Def02 DefSpa2 DefEng2  Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3      GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp      Ё
	юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды*/
	Aadd(aRegs,{cPerg,"13" ,"CСdigo do DepaFrtamento ?","©CСdigo do Departamento ?","CСdigo do Departamento ?","MV_CHD","C" ,9      ,0      ,0    ,"G"  ,""   ,"MV_PAR13",""   ,""     ,""     ,""    ,""    ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""    ,""   ,""   ,""   ,""     ,""     ,""  ,"RD4FOL",""   ,"S"  ,""       ,""       ,""     ,cHelp})


ValidPerg(aRegs,"GP108R",.T.)

Return Nil

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤ao    Ё fQueryVisao   Ё Autor Ё Tania Bronzeri        Ё Data Ё19/03/2008Ё╠╠
╠╠цддддддддддедддддддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Pesquisa Visao / Departamento para a Arquitetura Organizacional.Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё GPER108                                                         Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Static Function fQueryVisao() 

Local aArea		:= GetArea()
Local aChave	:= array(2)
Local cQuery 	:= ""
Local cQryAlias	:= GetNextAlias()

dbSelectArea("RD4")
dbCloseArea()               
cQuery := "SELECT RD4.RD4_CHAVE, RD4.RD4_FILIDE FROM " + RetSqlName("RD4") + " RD4 "
cQuery += "INNER JOIN " + RetSqlName("RDK") + " RDK "
cQuery += "ON RD4_CODIGO = RDK_CODIGO AND RD4_FILIAL = RDK_FILIAL "
cQuery += "WHERE RD4_CODIDE = '" + cCodDepto + "' AND RDK_HIERAR = '1' AND RDK_CODIGO = '" + cCodVisao + "' "
cQuery += "AND RD4.D_E_L_E_T_ <> '*' AND RDK.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQryAlias,.T.,.T.)

aChave[1]	:= (cQryAlias)->RD4_FILIDE
aChave[2]	:= (cQryAlias)->RD4_CHAVE

(cQryAlias)->(DbCloseArea())

RestArea( aArea )

Return aChave
/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤ao    Ё fSetProcesso   Ё Autor Ё Tatiane Matias       Ё Data Ё13/05/2008Ё╠╠
╠╠цддддддддддедддддддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Carrega a variavel private cProcesso que sera utilizada para    Ё╠╠
╠╠Ё          Ё filtro do campo de periodo.                                     Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё GPER108                                                         Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function fSetProcesso()
Local cCont := &(ReadVar())
	cProcesso := Padr( cCont, GetSx3Cache("RCJ_CODIGO","X3_TAMANHO"))
Return

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤ao    Ё fSetPeriodo    Ё Autor Ё Tatiane Matias       Ё Data Ё13/05/2008Ё╠╠
╠╠цддддддддддедддддддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Carrega a variavel private cPeriodo que sera utilizada para fil-Ё╠╠
╠╠Ё          Ё tro do campo de numero de pagamento                             Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё GPER108                                                         Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function fSetPeriodo()
Local cCont := &(ReadVar())
	cPeriodo := Padr( cCont, GetSx3Cache("RCH_PER","X3_TAMANHO"))
Return

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤ao    Ё fSetRoteiro    Ё Autor Ё Tatiane Matias       Ё Data Ё13/05/2008Ё╠╠
╠╠цддддддддддедддддддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Carrega a variavel private cRot que sera utilizada para filtro  Ё╠╠
╠╠Ё          Ё do campo de periodo.                                            Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё GPER108                                                         Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function fSetRoteiro()
Local cCont := &(ReadVar())
	cRot := Padr( cCont, GetSx3Cache("RY_CALCULO","X3_TAMANHO"))
Return

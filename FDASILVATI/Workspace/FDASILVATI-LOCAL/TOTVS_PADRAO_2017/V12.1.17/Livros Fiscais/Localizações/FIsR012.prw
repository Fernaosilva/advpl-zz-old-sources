#INCLUDE "FIsR012.ch"
#INCLUDE "RwMake.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "TopConn.ch"  

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥FISR012   ≥ Autor ≥ Sergio Daniel	        ≥ Data ≥10/11/2009≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Relatoriorio livro fiscal. Peru			    			  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ FISR012()                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Nenhum                      								  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Retorno   ≥ Nenhum                                                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Livros fiscais.	                                          ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥         ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Programador ≥ Data   ≥ BOPS     ≥  Motivo da Alteracao                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Jonathan Glz≥26/12/16≥SERINN001-≥Se modifica uso de tablas temporales  ≥±±
±±≥            ≥        ≥      715 ≥por motivo de limpieza de CTREE. y se ≥±±
±±≥            ≥        ≥          ≥elimina funcion ajustaSX1()           ≥±±
±±≥M.Camargo   ≥02/22/18≥DMINA-760 ≥Se retira funciÛn AjustaSX1. Se reali-≥±±
±±≥            ≥        ≥          ≥za merge de 11.8 con cambios generados≥±±
±±≥            ≥        ≥          ≥por Cesar Bautista.                   ≥±±
±±≥            ≥        ≥          ≥Se eliminan variables no usadas.      ≥±±
±±≥LuisEnriquez≥22/04/18≥DMINA-2638≥Se elimina alltrim para condicionar el≥±±
±±≥            ≥        ≥          ≥vacÌo del campo A2_TIPDOC. (COL)      ≥±±
±±≥gsantacruz  ≥19/05/18≥DMINA-2933≥Se hace uso del campo FILORGI, para   ≥±±
±±≥            ≥        ≥DMINA-3102≥considerar financiero compartido.     ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function FISR012()

Local   aFiliais := {}  //Seleciona Filiais
Local   lRet     := .T.
Local   clPerg   := "FISR012"

Private opFont1  := TFont():New("Times New Roman",,6,,.F.,,,,,.F.)
Private npPagina := 0
Private opPrint

Private dFecIni :=ctod("  /  /  ")
Private dFecFin :=ctod("  /  /  ")
Private nImpPag :=0
Private nPagIni :=0
Private nSelSuc :=0
Private nGenArc :=0
Private cDirGer :=''
Private nDomicil:=0
	
  	
// Determina o uso dos campos _SERIE2 para o Peru
Private lSerie2 := GetNewPar("MV_LSERIE2",.F.)
Private lRenta := SF1->(FieldPos("F1_TPRENTA")) > 0 .And. SF2->(FieldPos("F2_TPRENTA")) > 0 
Private lSerY :=  SF1->(FieldPos("F1_YSERIE")) > 0	   



DbSelectArea("SX3")
SX3->(DbSetOrder(2))
If !DbSeek("F1_TPDOC") .OR. !DbSeek("F2_TPDOC") .OR. !DbSeek("FE_CERTDET") 
	Aviso(STR0059,STR0070,{"Ok"},3)	//"AtenÁ„o"##"Verifique que existan los campos F1_TPDOC, F2_TPDOC y  FE_CERTDET son necesario para emitir este libro"
	lRet	:=	.F.
Endif

If lRet			
	opPrint := TmsPrinter():New(STR0001) // "                                                                                                                                                                                                                         REGISTRO DE COMPRAS"
	
		/*ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		 ≥| dFecIni - Data inicial?  - Data inicial dos livros fiscais   |≥
		 ≥| dFecFin - Data Final? - Data final dos livros fiscais        |≥
		 ≥| nImpPag - Imprime paginas? - se imprime n∫ de pag ou n„o     |≥
		 ||         [1] - Sim	(Imprime Pagina)			              ||
		 ||         [2] - N„o (N„o Imprime Pagina)		                  ||
		 ≥| nPagIni - N. Pag. Inicial? - N∫ da pag. que se deve iniciar  ||
		 ≥| nSelSuc - Sel Filiales?  1-Si 2-No                           ||
		 ≥| nGenArc - Genera Archivo?    1-Si 2-No                       ||
		 ≥| cDirGer - Directorio?                                        ||
		 ≥| nDomicil - Sujetos Domicialiados? 1-Si 2-No                   ||
		 ¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ*/
		 
	If Pergunte(clPerg,.T.)
	
		 dFecIni :=MV_PAR01
		 dFecFin :=MV_PAR02
		 nImpPag :=MV_PAR03
		 nPagIni :=MV_PAR04
		 nSelSuc :=MV_PAR05
		 nGenArc :=MV_PAR06
		 cDirGer :=MV_PAR07
		 nDomicil:=MV_PAR08
		 
		aFiliais := MatFilCalc(nSelSuc == 1) //Seleciona Filiais

		If Len(aFiliais) > 0
			If opPrint:Setup() == .F.
				opPrint:End()
				Return
			EndIf
			opPrint:SetPaperSize(8)
			opPrint:SetLandScape()
			opPrint:StartPage()
			Processa({|| FImpLivFis(aFiliais)},,STR0062) // "Imprimiendo"
		EndIf
	Endif
Endif

Return(Nil)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥FImpLivFis≥ Autor ≥ Sergio Daniel	        ≥ Data ≥10/11/2009≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Imprime Relatoriorio.					    			  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ FImpLivFis()                                               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Nenhum                      								  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Retorno   ≥ Nenhum                                                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Livros fiscais.	                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function FImpLivFis(aFiliais)

Local nlBi1P      := 0
Local nlBi2P      := 0
Local nlBi3P      := 0
Local nlBi1T      := 0
Local nlBi2T      := 0
Local nlBi3T      := 0
Local nlIGV1P     := 0
Local nlIGV2P     := 0
Local nlIGV3P     := 0
Local nlIGV1T     := 0
Local nlIGV2T     := 0
Local nlIGV3T     := 0
Local nlVAGP      := 0
Local nlVAGT      := 0
Local nlISCP      := 0
Local nlISCT      := 0
Local nlOTRP      := 0
Local nlOTRT      := 0
Local nlImpTotP   := 0
Local nlImpTotT   := 0
Local clQuery     := ""
Local clF1DOC     := ""
Local clF1tpDoc   := ""
Local clF1SERIE   := ""
Local clF1EMISSAO := ""
Local nlLinTotal  := 0
Local nlContador  := 0
Local nlLinha	  := 0
Local nI       := 0
Local lImprime := .T.
Local cMesInic  := 0
Local cAnoInic  := 0
Local cMesFin  := 0
Local cAnoFin  := 0
Local cPrefixo  := 0
Local cNumero  := 0
Local cParcela  := 0
Local cTipo  := 0
Local nPos   := 0
Local aRet	:= {}
Local cFilSE2 := ''
Local lUsaNewKey:= TamSX3("F3_SERIE")[1] == 14   
Local nX          := 0

Private dDUtilInic  := 0
Private dDUtilFin  := 0
Private npLin     := 3500
Private cAnoDUA	  := "" //Homologacao Livro Fiscal Peru - OAS (16/04/13)
Private cMV_1DUP  := padr(SuperGetMV("MV_1DUP",,"1"),TamSx3("E5_PARCELA")[1])
Private aOrder      := {}
Private aCampos     := {}
Private oTmpTRB4
	
	
npPagina := nPagIni
		
FMontQuery(aFiliais)      
	
DbSelectArea("TRB3")
If TRB3->(Eof()) 	  
 	//Genera archivo sin movimientos
	If nGenArc == 1 
		IF MSGYESNO(STR0065) // "CONFIRMA LA  GENERACION DEL ARCHIVO TXT"
   			Processa({|| GerArq2(AllTrim(cDirGer))},,STR0063)  // "GENERANDO ARCHIVO Txt"
   		EndIf	
	EndIf
	F12CABEC()
	npLin := npLin + 60
	opPrint:SAY(npLin,2125,STR0056,opFont1) // "SIN MOVIMIENTO"
	opPrint:EndPage()
	opPrint:Preview()
	opPrint:End()
	If Select("TRB")>0
		TRB->(dbCloseArea())
	EndIf	
	If Select("TRB3")>0
	    TRB3->(dbCloseArea())
	EndIf
	Return
EndIf
	
//Actualiza estructura
aCampos := TRB3->( DBStruct() )

DbSelectArea("SX3")
SX3->(DBSETORDER(2)) //x3_campo
For nX := 1 to Len(aCampos)
	IF SX3->(DBSEEK(aCampos[nX][1]))
		aCampos[nX][3] := SX3->X3_TAMANHO
		aCampos[nX][4] := SX3->X3_DECIMAL
	ENDIF
next

//Creacion de Objeto
aOrder   :=	{"F3_ENTRADA","F3_CLIEFOR","F3_LOJA","F3_NFISCAL","F3_SERIE"}
oTmpTRB4 := FWTemporaryTable():New("TRB4") 
oTmpTRB4:SetFields( aCampos ) 
oTmpTRB4:AddIndex("I01", aOrder) 
oTmpTRB4:Create()

//Llenado de la tabla temporal
DbSelectArea("TRB3")
TRB3->( dbGoTop() )
	While TRB3->(!Eof())
		RecLock("TRB4", .T.)
			For nX := 1 to Len(aCampos)
				TRB4->(&(aCampos[nX][1])) := TRB3->(&(aCampos[nX][1]))
			next
		TRB4->(MsUnlock())
	TRB3->( dbSkip() )
	EndDo
TRB3->(DbCloseArea())


F12CABEC()
TRB4->(DbGoTop())
If TRB4->(!Eof())
	cMesInic := SUBSTR(DtoS(dFecIni),5,2) //Mes Inicial Selecionado
	cAnoInic := SUBSTR(DtoS(dFecIni),3,2) // Ano Incial Selecionado
	cMesFin := SUBSTR(DtoS(dFecFin),5,2)  //Mes Final Selecionado
	cAnoFin := SUBSTR(DtoS(dFecFin),3,2)  // Ano Final Selecionado
	
	If Alltrim(cMesInic) == "1"
		cMesInic := "12"
		cAnoInic := Str(Val(cAno)-1)
	Else
		//Homologacao Livro Fiscal Peru - OAS (16/04/13)
		cMesInic :=	Strzero(Val(cMesInic)-1,2)
	EndIF
	
	dDUtilInic := RetDiaUtil(cMesInic, cAnoInic) //  Retorna o Quinto dia util do mes Inicial selecionado
	dDUtilFin := RetDiaUtil(cMesFin, cAnoFin) //  Retorna o Quinto dia util do proximo mes Final selecionado
EndIf


While TRB4->(!Eof())
	lSalta:=Revisa()
	
	if !lSalta
		TRB4->(DbSkip())
		Loop
	endif	
		
	If opPrint:Canceled()
		opPrint:Cancel()
	EndIf
	
	If npLin > 3300

		opPrint:Box (npLin-1, 1450, npLin+30, 3650) 

		opPrint:Line( npLin-1,1660,npLin+30,1660 )
		opPrint:Line( npLin-1,1850,npLin+30,1850 )
		opPrint:Line( npLin-1,2050,npLin+30,2050 )
		opPrint:Line( npLin-1,2250,npLin+30,2250 )
		opPrint:Line( npLin-1,2450,npLin+30,2450 )
		opPrint:Line( npLin-1,2650,npLin+30,2650 )
		opPrint:Line( npLin-1,2850,npLin+30,2850 )
		opPrint:Line( npLin-1,3070,npLin+30,3070 )
		opPrint:Line( npLin-1,3260,npLin+30,3260 )
		opPrint:Line( npLin-1,3470,npLin+30,3470 )

			
		/*¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		  ≥ Total Parcial, que e impressso no rodape de cada pagina. ≥
		  ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡*/
		opPrint:SAY(npLin,1455, STR0057											   	  		,opFont1)
		opPrint:SAY(npLin,1685, PadL((Transform(nlBi1P	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,1885, PadL((Transform(nlIGV1P	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,2085, PadL((Transform(nlBi2P	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,2295, PadL((Transform(nlIGV2P	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,2495, PadL((Transform(nlBi3P	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,2695, PadL((Transform(nlIGV3P	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,2900, PadL((Transform(nlVAGP	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,3110, PadL((Transform(nlISCP	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,3265, PadL((Transform(nlOTRP	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,3490, PadL((Transform(nlImpTotP,"@E 999,999,999.99")),14," ")		,opFont1)
	
		nlBi1P := 	nlBi2P := nlBi3P := nlIGV1P := 	nlIGV2P := nlIGV3P := nlVAGP := nlISCP := nlOTRP := nlImpTotP := 0
		
		opPrint:EndPage()
		opPrint:StartPage()
		F12CABEC()        
           
        opPrint:Box (npLin-1, 0005, npLin+110, 0005)		
	    opPrint:Line( npLin-1,0205,npLin+110,0205 )//1
      	opPrint:Line( npLin-1,0380,npLin+110,0380 )//2
	   	opPrint:Line( npLin-1,0540,npLin+110,0540 )//3
	   	opPrint:Line( npLin-1,0650,npLin+110,0650 )//4
	   	opPrint:Line( npLin-1,0810,npLin+110,0810 )//5
	   	opPrint:Line( npLin-1,0960,npLin+110,0960 )//6
 		opPrint:Line( npLin-1,1190,npLin+110,1190 )//7
 		opPrint:Line( npLin-1,1300,npLin+110,1300 )//8
 		opPrint:Line( npLin-1,1450,npLin+110,1450 )//9
 		opPrint:Line( npLin-1,1660,npLin+110,1660 )//10
 		opPrint:Line( npLin-1,1850,npLin+110,1850 )//11
 		opPrint:Line( npLin-1,2050,npLin+110,2050 )//12
 		opPrint:Line( npLin-1,2250,npLin+110,2250 )//13
 		opPrint:Line( npLin-1,2450,npLin+110,2450 )//14
 		opPrint:Line( npLin-1,2650,npLin+110,2650 )//15
 		opPrint:Line( npLin-1,2850,npLin+110,2850 )//16
 		opPrint:Line( npLin-1,3070,npLin+110,3070 )//17
 		opPrint:Line( npLin-1,3260,npLin+110,3260 )//18
 		opPrint:Line( npLin-1,3470,npLin+110,3470 )//19
 		opPrint:Line( npLin-1,3650,npLin+110,3650 )//20
 		opPrint:Line( npLin-1,3900,npLin+110,3900 )//21
		opPrint:Line( npLin-1,4020,npLin+110,4020 )//22
		opPrint:Line( npLin-1,4150,npLin+110,4150 )//23
		opPrint:Line( npLin-1,4252,npLin+110,4252 )//24
		opPrint:Line( npLin-1,4382,npLin+110,4382 )//25
		opPrint:Line( npLin-1,4482,npLin+110,4482 )//26
		opPrint:Line( npLin-1,4572,npLin+110,4572 )//27
      	   
   	    npLin := npLin + 15   	
       opPrint:SAY(npLin,100, STR0067		,opFont1) // "VIENE"
       opPrint:SAY(npLin,16585, PadL((Transform(nlBi1P	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,1885, PadL((Transform(nlIGV1P	,"@E 999,999,999.99")),14," ")	,opFont1)
		opPrint:SAY(npLin,2085, PadL((Transform(nlBi2P	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,2295, PadL((Transform(nlIGV2P	,"@E 999,999,999.99")),14," ")	,opFont1)
		opPrint:SAY(npLin,2495, PadL((Transform(nlBi3P	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,2695, PadL((Transform(nlIGV3P	,"@E 999,999,999.99")),14," ")	,opFont1)
		opPrint:SAY(npLin,2900, PadL((Transform(nlVAGP	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,3110, PadL((Transform(nlISCP	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,3265, PadL((Transform(nlOTRP	,"@E 999,999,999.99")),14," ")		,opFont1)
		opPrint:SAY(npLin,3490, PadL((Transform(nlImpTotP,"@E 999,999,999.99")),14," ")	,opFont1)        
     	npLin := npLin + 85
          
	EndIf 
		
	opPrint:Box (npLin-1, 0005, npLin+90, 4850)
		
	opPrint:Line( npLin-1,0205,npLin+90,0205 )//1
	opPrint:Line( npLin-1,0380,npLin+90,0380 )//2
	opPrint:Line( npLin-1,0540,npLin+90,0540 )//3
	opPrint:Line( npLin-1,0650,npLin+90,0650 )//4
	opPrint:Line( npLin-1,0810,npLin+90,0810 )//5
	opPrint:Line( npLin-1,0960,npLin+90,0960 )//6
	opPrint:Line( npLin-1,1190,npLin+90,1190 )//7
	opPrint:Line( npLin-1,1300,npLin+90,1300 )//8
	opPrint:Line( npLin-1,1450,npLin+90,1450 )//9
	opPrint:Line( npLin-1,1660,npLin+90,1660 )//10
	opPrint:Line( npLin-1,1850,npLin+90,1850 )//11
	opPrint:Line( npLin-1,2050,npLin+90,2050 )//12
	opPrint:Line( npLin-1,2250,npLin+90,2250 )//13
	opPrint:Line( npLin-1,2450,npLin+90,2450 )//14
	opPrint:Line( npLin-1,2650,npLin+90,2650 )//15
	opPrint:Line( npLin-1,2850,npLin+90,2850 )//16
	opPrint:Line( npLin-1,3070,npLin+90,3070 )//17
	opPrint:Line( npLin-1,3260,npLin+90,3260 )//18
	opPrint:Line( npLin-1,3470,npLin+90,3470 )//19
	opPrint:Line( npLin-1,3650,npLin+90,3650 )//20
	opPrint:Line( npLin-1,3900,npLin+90,3900 )//21
	opPrint:Line( npLin-1,4020,npLin+90,4020 )//22
	opPrint:Line( npLin-1,4150,npLin+90,4150 )//23
	opPrint:Line( npLin-1,4252,npLin+90,4252 )//24
	opPrint:Line( npLin-1,4382,npLin+90,4382 )//25
	opPrint:Line( npLin-1,4482,npLin+90,4482 )//26
	opPrint:Line( npLin-1,4572,npLin+90,4572 )//27
	
	cCorrela :=BuscaCorre(TRB4->F3_FILIAL,TRB4->F3_NFISCAL,TRB4->F3_SERIE,TRB4->F3_CLIEFOR,TRB4->F3_LOJA,TRB4->F3_EMISSAO)
	
	
	If EMPTY(cCorrela)
		cCorrela := "          "
	EndIf
	IF 	Alltrim(TRB4->F3_ESPECIE) == "NCP" .OR.Alltrim(TRB4->F3_ESPECIE) == "NDI"
		opPrint:SAY(npLin,0030, cCorrela			,opFont1)//1	
	Else
		opPrint:SAY(npLin,0030, cCorrela			,opFont1)//1
	Endif
	opPrint:SAY(npLin,0250, DtoC(TRB4->F3_EMISSAO)		,opFont1)//2
	
	opPrint:SAY(npLin,0420, Dtoc(TRB4->E2_VENCTO)		,opFont1)//3
	
	IF 	Alltrim(TRB4->F3_ESPECIE) == "NCP" .OR.Alltrim(TRB4->F3_ESPECIE) == "NDI"
		opPrint:SAY(npLin,0580, TRB4->F2_TPDOC			,opFont1)//4
	Else
		opPrint:SAY(npLin,0580, TRB4->F1_TPDOC			,opFont1)//4
	Endif
	
	// ----------------------------------------------------------------------------------- //
	// Adicionado por SISTHEL para impresion de la serie 3 ( campo customizado )		   //
	// ----------------------------------------------------------------------------------- //
	lSerie3 := .F.
	If !lSerY  
		lSerie3 := .T.
	Else
		SF1->( DbSetOrder(1) )
		If lSerY .AND. SF1->( DbSeek(TRB4->F3_FILIAL+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA) )
			lSerie3 := Empty(SF1->F1_YSERIE)
		Else
			lSerie3 := .T.
		EndIf
	EndIf
	
	If lSerY .AND. !lSerie3
		opPrint:SAY(npLin,0700, SF1->F1_YSERIE				,opFont1)//5
	Else
    	cSerie:= TRB4->F3_SERIE
		If lSerie2 .AND. !Empty(TRB4->F3_SERIE2)
			cSerie:=TRB4->F3_SERIE2
		EndIf
	EndIf
	lRetnSer:=.T. 
	If ExistBlock("FISR12AS")
		lRetnSer:=ExecBlock("FISR12AS",.F.,.F.,{cSerie,TRB4->F1_TPDOC})
    Endif
		
	opPrint:SAY(npLin,0700, Iif(lRetnSer,RetNewSer(cserie),cserie)				,opFont1)//5
	
	opPrint:SAY(npLin,0985, TRB4->F3_NFISCAL		   	,opFont1)//7
	opPrint:SAY(npLin,1230, TRB4->A2_TIPDOC		   		,opFont1)//8

	If !Empty(TRB4->A2_CGC) .AND. AllTrim(TRB4->A2_TIPDOC) $ "06"
		opPrint:SAY(npLin,1320, TRB4->A2_CGC,opFont1)//9
	ElseIf !Empty(TRB4->A2_PFISICA) .AND. !empty(TRB4->A2_TIPDOC) 
		opPrint:SAY(npLin,1320, TRB4->A2_PFISICA,opFont1)//9
	Else
    	opPrint:SAY(npLin,1320, IIF(!EMPTY(TRB4->A2_CGC),TRB4->A2_CGC,TRB4->A2_PFISICA),opFont1)//9
	EndIf	
		
	nlLinTotal	:= mlCount( TRB4->A2_NOME , 15)
	nlLinha		:= npLin
	cNome:=Subs( TRB4->A2_NOME,1,30)
   	For nlContador := 1 To nlLinTotal
   		If !Empty(MemoLine(cNome, 15,nlContador,3,.T.)	)
			opPrint:SAY(nlLinha,1460, MemoLine(cNome, 15,nlContador,3,.T.)					,opFont1)	//10
			nlLinha := nlLinha + 30
		EndIf
	Next nlContador      
		
	opPrint:SAY(npLin,1685,PadL(Transform(TRB4->BASECRD1  ,"@E 999,999,999.99"),14," "),opFont1) //11 Base Imponible
	opPrint:SAY(npLin,1885,PadL(Transform(TRB4->VALORCRD1 ,"@E 999,999,999.99"),14," "),opFont1) //12 IGV
	opPrint:SAY(npLin,2085,PadL(Transform(TRB4->BASECRD3  ,"@E 999,999,999.99"),14," "),opFont1) //13 Base Imponible
	opPrint:SAY(npLin,2285,PadL(Transform(TRB4->VALORCRD3 ,"@E 999,999,999.99"),14," "),opFont1) //14 IGV
	opPrint:SAY(npLin,2475,PadL(Transform(TRB4->BASECRD2  ,"@E 999,999,999.99"),14," "),opFont1) //15 Base Imponible
	opPrint:SAY(npLin,2675,PadL(Transform(TRB4->VALORCRD2 ,"@E 999,999,999.99"),14," "),opFont1) //16 IGV
	opPrint:SAY(npLin,2885,PadL(Transform(TRB4->F3_EXENTAS,"@E 999,999,999.99"),14," "),opFont1) //17 Valor de las aquisiciones no gravadas
	opPrint:SAY(npLin,3095,PadL(Transform(TRB4->F3_VALIMP2,"@E 999,999,999.99"),14," "),opFont1) //18 ISC
	opPrint:SAY(npLin,3295,PadL(Transform(TRB4->OUTROS    ,"@E 999,999,999.99"),14," "),opFont1) //19 Outros tributos e cargos
		
	//Verificar se a TES È de importacao ou se o tipo da nota È de importaÁ„o
	llAduan := .F.
	dbSelectArea("SD1")
	SD1->(dbSetOrder(1)) //D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
	If SD1->(dbSeek(TRB4->F3_FILIAL+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA))
		Do While SD1->(!EOF()) .And. TRB4->F3_FILIAL == SD1->D1_FILIAL .And. TRB4->F3_NFISCAL == SD1->D1_DOC .And.;
			TRB4->F3_SERIE == SD1->D1_SERIE .And. TRB4->F3_CLIEFOR == SD1->D1_FORNECE .And. TRB4->F3_LOJA == SD1->D1_LOJA
			
			//Homologacao Livro Fiscal Peru - OAS (16/04/13)
			dbSelectArea("SF4")
			SF4->(dbSetOrder(1)) //F4_FILIAL+F4_CODIGO
			IF SF4->(FieldPos("F4_ADUANA")) > 0
				If SF4->(dbSeek(IIF(!EMPTY(FWFilial("SF4")),TRB4->F3_FILIAL,FWFilial("SF4"))+SD1->D1_TES))
					If SF4->F4_ADUANA == "1"
						llAduan := .T.
						cAnoDUA := STR(YEAR(SD1->D1_EMISSAO),4)
						Exit
					Else
						dbSelectArea("SF1")
						SF1->(dbSetOrder(1)) //F4_FILIAL+F4_CODIGO
						If DbSeek(SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA)
							IF SF1->F1_TPDOC == "50"
								llAduan := .T.
								cAnoDUA := STR(YEAR(SF1->F1_EMISSAO),4)
								Exit
							EndIf
						EndIf
					EndIf
				Endif
			EndIF
			SD1->(dbSkip())
		EndDo
	EndIf
	
   	If llAduan
		opPrint:SAY(npLin,3490,PadL(Transform(TRB4->BASECRD1+TRB4->VALORCRD1+TRB4->F3_EXENTAS,"@E 999,999,999.99"),14," "),opFont1)
		opPrint:SAY(npLin,0840,cAnoDUA,opFont1) //Homologacao Livro Fiscal Peru - OAS (16/04/13)
	Else
		opPrint:SAY(npLin,3490,PadL(Transform(TRB4->F3_VALCONT,"@E 999,999,999.99"),14," "),opFont1)
	EndIf
		                                
	If TRB4->F3_EXENTAS <> 0 .and. TRB4->A2_TIPO == 'X'
		opPrint:SAY(npLin,3690, AllTrim(Transform(TRB4->F3_NFISCAL,PesqPict("SF3","F3_NFISCAL"))),opFont1) //21
	EndIf                           
		
	If TRB4->F3_VALIMP5 <> 0
		nlLinTotal	:= mlCount( TRB4->FE_CERTDET , 12)
		nlLinha		:= npLin
	   	For nlContador := 1 To nlLinTotal
	   		If !Empty(MemoLine(TRB4->FE_CERTDET, 12,nlContador,3,.T.)	)
				opPrint:SAY(nlLinha,3914, MemoLine(TRB4->FE_CERTDET, 12,nlContador,3,.T.),opFont1) //22
				nlLinha := nlLinha + 30
			EndIf
		Next nlContador
		opPrint:SAY(npLin,4045, AllTrim(Transform(TRB4->FE_EMISSAO,PesqPict("SFE","FE_EMISSAO"))),opFont1) //23
	EndIf

	IF 	Alltrim(TRB4->F3_ESPECIE) == "NCP" .OR.Alltrim(TRB4->F3_ESPECIE) == "NDI" 
		opPrint:SAY(npLin,4180, AllTrim(Transform(TRB4->F2_TXMOEDA,PesqPict("SF2","F2_TXMOEDA"))),opFont1) //24		
	Else
		opPrint:SAY(npLin,4180, AllTrim(Transform(TRB4->F1_TXMOEDA,PesqPict("SF1","F1_TXMOEDA"))),opFont1) //24
	Endif

	clF1DOC		 := ""
	clF1SERIE    := ""
	clF1EMISSAO  := ""
	clF1tpDoc	 :=	""        
	//Procura documento original para as notas de credito
	IF 	Alltrim(TRB4->F3_ESPECIE) == "NCP" .OR.Alltrim(TRB4->F3_ESPECIE) == "NDI"
		DbSelectArea("SD2")
		DbSetOrder(3) // D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM                                                                                                     
		SD2->(DbSeek(TRB4->F3_FILIAL + TRB4->F3_NFISCAL + TRB4->F3_SERIE + TRB4->F3_CLIEFOR + TRB4->F3_LOJA))
		While TRB4->F3_FILIAL + TRB4->F3_NFISCAL + TRB4->F3_SERIE + TRB4->F3_CLIEFOR + TRB4->F3_LOJA == ;
			SD2->D2_FILIAL + SD2->D2_DOC	    +  SD2->D2_SERIE +  SD2->D2_CLIENTE +  SD2->D2_LOJA .And.;
			Empty(clF1tpDoc) .And. !EOF()
			If SD2->D2_ESPECIE == TRB4->F3_ESPECIE .And. !Empty(SD2->D2_NFORI)
				clF1DOC		 := SD2->D2_NFORI
				clF1SERIE    := SerieNfId('SD2',2,'D2_SERIORI')
				DbSelectArea("SF1")
				SF1->(DbSetOrder(1)) //F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO                                                                                                             
				If SF1->(DbSeek(SD2->D2_FILIAL+SD2->D2_NFORI+SD2->D2_SERIORI+SD2->D2_CLIENTE+SD2->D2_LOJA))
					clF1DOC		 := PADR(SF1->F1_DOC,TamSx3("F1_DOC")[1]," ")				
					If lSerY .And. !Empty(SF1->F1_YSERIE)
						clF1SERIE    := PADR(SF1->F1_YSERIE,TamSx3("F1_YSERIE")[1]," ")
					Else
					IF	lSerie2 .And. !Empty(SF1->F1_SERIE2)
						clF1SERIE    := PADR(SF1->F1_SERIE2,TamSx3("F1_SERIE2")[1]," ")
			 		Else
			 			clF1SERIE    := PADR(SerieNfId('SF1',2,'F1_SERIE'),TamSx3(SerieNfId('SF1',3,'F1_SERIE'))[1]," ")
							If Len(Alltrim(clF1SERIE))==3
								clF1SERIE := "0"+clF1SERIE
							EndIf
						EndIf	
			 		Endif
			 			clF1EMISSAO  := DtoC(SF1->F1_EMISSAO)
						clF1tpDoc	 :=	IIF(Empty(SF1->F1_TPDOC),"00",SF1->F1_TPDOC)				
				Endif
			Endif
			DbSelectArea("SD2")
			DbSkip()
		Enddo
		//Procura documento original para as notas de debito
	ElseIf 	Alltrim(TRB4->F3_ESPECIE) == "NDP" .OR.Alltrim(TRB4->F3_ESPECIE) == "NCI"
		DbSelectArea("SD1")
		SD1->(DbSetOrder(1))// D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM                                                                                                     
		SD1->(DbSeek(TRB4->F3_FILIAL + TRB4->F3_NFISCAL + TRB4->F3_SERIE + TRB4->F3_CLIEFOR + TRB4->F3_LOJA))
		While TRB4->F3_FILIAL + TRB4->F3_NFISCAL + TRB4->F3_SERIE + TRB4->F3_CLIEFOR + TRB4->F3_LOJA == ;
			SD1->D1_FILIAL + SD1->D1_DOC	    +  SD1->D1_SERIE +  SD1->D1_FORNECE +  SD1->D1_LOJA .And.;
			Empty(clF1tpDoc).And. !EOF()
			If SD1->D1_ESPECIE == TRB4->F3_ESPECIE .And. !Empty(SD1->D1_NFORI)
				clF1DOC		 := SD1->D1_NFORI
				clF1SERIE    := SerieNfId('SD1',2,'D1_SERIORI')
				DbSelectArea("SF1")
				SF1->(DbSetOrder(1)) //F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
				If SF1->(DbSeek(SD1->D1_FILIAL+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA))
					clF1DOC		 := PADR(SF1->F1_DOC,TamSx3("F1_DOC")[1]," ")
					If lSerY .And. !Empty(SF1->F1_YSERIE)
						clF1SERIE := PADR(SF1->F1_YSERIE,TamSx3("F1_YSERIE")[1]," ")    
					
					Else
					   IF	lSerie2 .And. !Empty(SF1->F1_SERIE2)
							clF1SERIE    := PADR(SF1->F1_SERIE2,TamSx3("F1_SERIE2")[1]," ")
						Else
					clF1SERIE    := PADR(SerieNfId('SF1',2,'F1_SERIE'),TamSx3(SerieNfId('SF1',3,'F1_SERIE'))[1]," ")
					If Len(Alltrim(clF1SERIE))==3
						clF1SERIE := "0"+clF1SERIE
					EndIf
						EndIf	
					EndIf
					clF1EMISSAO  := PADR(DtoC(SF1->F1_EMISSAO),TamSx3("F1_EMISSAO")[1]," ")
					clF1tpDoc	 :=	SF1->F1_TPDOC
					If SF1->( FieldPos("F1_YSERIE") ) > 0 .And. !Empty(SF1->F1_YSERIE)
						clF1SERIE := PADR(SF1->F1_YSERIE,TamSx3("F1_YSERIE")[1]," ")    
					EndIf
				Endif
			Endif

			SD1->(DbSkip())
		Enddo
	Endif


	opPrint:SAY(npLin,4280, clF1EMISSAO,opFont1)//25
	opPrint:SAY(npLin,4420, clF1tpDoc  ,opFont1)//26
	opPrint:SAY(npLin,4510, clF1SERIE  ,opFont1)//27 
	opPrint:SAY(npLin,4645, clF1DOC    ,opFont1)//28
	 			
	/*¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	  ≥ Carregando variaveis para os totais. ≥
	  ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡*/		
	nlBi1P 	+= TRB4->BASECRD1
	nlBi1T 	+= TRB4->BASECRD1
	nlIGV1P += TRB4->VALORCRD1
	nlIGV1T += TRB4->VALORCRD1
        
	nlBi2P 	+= TRB4->BASECRD3
	nlBi2T 	+= TRB4->BASECRD3
	nlIGV2P += TRB4->VALORCRD3
	nlIGV2T += TRB4->VALORCRD3
	  	
	nlBi3P += TRB4->BASECRD2 
	nlBi3T += TRB4->BASECRD2
	nlIGV3P += TRB4->VALORCRD2
	nlIGV3T += TRB4->VALORCRD2
	  	
	nlVAGP += TRB4->F3_EXENTAS
	nlVAGT += TRB4->F3_EXENTAS
	  	
	nlISCP += TRB4->F3_VALIMP2
	nlISCT += TRB4->F3_VALIMP2
	  	
	nlOTRP += TRB4->OUTROS
	nlOTRT += TRB4->OUTROS
	  	
	If llAduan
		nlImpTotP += TRB4->BASECRD1+TRB4->VALORCRD1+TRB4->F3_EXENTAS
		nlImpTotT += TRB4->BASECRD1+TRB4->VALORCRD1+TRB4->F3_EXENTAS
	Else
		nlImpTotP += TRB4->F3_VALCONT
		nlImpTotT += TRB4->F3_VALCONT
	EndIf
             
	npLin += 90
	  	              	
	TRB4->(DbSkip())
EndDo      
/*¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
  ≥ Total Geral, que e impressso no rodape da ultima pagina. ≥
  ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡*/
npLin:=npLin 
opPrint:Box (npLin-1, 1450, npLin+30, 3650) 

opPrint:Line( npLin-1,1660,npLin+30,1660 )
opPrint:Line( npLin-1,1850,npLin+30,1850 )
opPrint:Line( npLin-1,2050,npLin+30,2050 )
opPrint:Line( npLin-1,2250,npLin+30,2250 )
opPrint:Line( npLin-1,2450,npLin+30,2450 )
opPrint:Line( npLin-1,2650,npLin+30,2650 )
opPrint:Line( npLin-1,2850,npLin+30,2850 )
opPrint:Line( npLin-1,3070,npLin+30,3070 )
opPrint:Line( npLin-1,3260,npLin+30,3260 )
opPrint:Line( npLin-1,3470,npLin+30,3470 )
	
opPrint:SAY(npLin,1455, STR0058			   								  			,opFont1)
opPrint:SAY(npLin,1685, PadL((Transform(nlBi1T	,"@E 999,999,999.99")),14," ")		,opFont1)
opPrint:SAY(npLin,1885, PadL((Transform(nlIGV1T	,"@E 999,999,999.99")),14," ")		,opFont1)
opPrint:SAY(npLin,2085, PadL((Transform(nlBi2T	,"@E 999,999,999.99")),14," ")		,opFont1)
opPrint:SAY(npLin,2295, PadL((Transform(nlIGV2T	,"@E 999,999,999.99")),14," ")		,opFont1)
opPrint:SAY(npLin,2495, PadL((Transform(nlBi3T	,"@E 999,999,999.99")),14," ")		,opFont1)
opPrint:SAY(npLin,2695, PadL((Transform(nlIGV3T	,"@E 999,999,999.99")),14," ")		,opFont1)
opPrint:SAY(npLin,2900, PadL((Transform(nlVAGT	,"@E 999,999,999.99")),14," ")		,opFont1)
opPrint:SAY(npLin,3110, PadL((Transform(nlISCT	,"@E 999,999,999.99")),14," ")		,opFont1)
opPrint:SAY(npLin,3265, PadL((Transform(nlOTRT	,"@E 999,999,999.99")),14," ")		,opFont1)
opPrint:SAY(npLin,3490, PadL((Transform(nlImpTotT	,"@E 999,999,999.99")),14," ")	,opFont1)

opPrint:EndPage()
opPrint:Preview()
opPrint:End()
	
If nGenArc == 1 //Si genera Archivo txt
   IF nDomicil == 1 //Domiciliados
	   	Processa({|| GerArq(AllTrim(cDirGer))},,STR0063)// "GENERANDO ARCHIVO Txt"
	ELSE //No domicialiados	   	
		Processa({|| GerArq1(AllTrim(cDirGer))},,STR0063) // "GENERANDO ARCHIVO Txt"
	Endif   
EndIf
	
If Select("TRB4")>0
	TRB4->(dbCloseArea())
EndIf	
If oTmpTRB4 <> Nil   
	oTmpTRB4:Delete() 
	oTmpTRB4 := Nil 
Endif
	
Return()

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥F12CABEC  ≥ Autor ≥ Sergio Daniel	        ≥ Data ≥12/11/2009≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Imprime CabeÁalho do Relatoriorio.			    		  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ F12CABEC()				                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ 					             							  ≥±±
±±≥			 ≥ Nenhum													  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Retorno   ≥ Nenhum                                                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Livros fiscais.	                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function F12CABEC() 

    npLin := 0010 
     
	If nDomicil == 1 //Domiciliados
		opPrint:SAY(npLin,0005, STR0066,opFont1) //"FORMATO 8.1: REGISTRO DE COMPRAS" 
	Else   
		opPrint:SAY(npLin,0005, STR0068,opFont1) // "FORMATO 8.2: REGISTRO DE COMPRAS - INFORMACI”N DE OPERACIONES CON SUJETOS NO DOMICILIADOS"
	EndIf    
	 
   	npLin+=30
	opPrint:SAY(npLin,0005,STR0002+AllTrim(Str(Month(dFecIni)))+"/"+AllTrim(Str(Year(dFecIni))) +" - " + AllTrim(Str(Month(dFecFin)))+"/"+AllTrim(Str(Year(dFecFin))),opFont1) // "PERIODO: "
	npLin+=30
	opPrint:SAY(npLin,0005,STR0003+AllTrim(SM0->M0_CGC)											,opFont1) // "RUC: "
	npLin+=30
	opPrint:SAY(npLin,0005,STR0004+AllTrim(Capital(SM0->M0_NOMECOM))							,opFont1) // "APELLIDOS Y NOMBRES, DENOMINACION O RAZON SOCIAL: "
	npLin+=130 
	
	// BOX DO CABECALHO
	opPrint:Box ( 0220, 0010, 0730, 4850)               
	                                  
	//LINHAS HORIZONTAIS
	opPrint:Line( 0470,0005,0470,0960 )
	opPrint:Line( 0530,1190,0530,1450 )
	opPrint:Line( 0470,1190,0470,4150 )
	opPrint:Line( 0470,4252,0470,4850 )   
	
	// LINHAS VERTICAIS
	opPrint:Line( 0470,0205,0730,0205 )//1
	opPrint:Line( 0470,0380,0730,0380 )//2
	opPrint:Line( 0220,0540,0730,0540 )//3
	opPrint:Line( 0470,0650,0730,0650 )//4
	opPrint:Line( 0470,0810,0730,0810 )//5
	opPrint:Line( 0220,0960,0730,0960 )//6
	opPrint:Line( 0220,1190,0730,1190 )//7
	opPrint:Line( 0530,1300,0730,1300 )//8
	opPrint:Line( 0470,1450,0730,1450 )//9
	opPrint:Line( 0220,1660,0730,1660 )//10
	opPrint:Line( 0470,1850,0730,1850 )//11
	opPrint:Line( 0220,2050,0730,2050 )//12
	opPrint:Line( 0470,2250,0730,2250 )//13
	opPrint:Line( 0220,2450,0730,2450 )//14
	opPrint:Line( 0470,2650,0730,2650 )//15
	opPrint:Line( 0220,2850,0730,2850 )//16
	opPrint:Line( 0470,3070,0730,3070 )//17
	opPrint:Line( 0470,3260,0730,3260 )//18
	opPrint:Line( 0470,3470,0730,3470 )//19
	opPrint:Line( 0470,3650,0730,3650 )//20
	opPrint:Line( 0220,3900,0730,3900 )//21
	opPrint:Line( 0470,4020,0730,4020 )//22
	opPrint:Line( 0220,4150,0730,4150 )//23
	opPrint:Line( 0220,4252,0730,4252 )//24
	opPrint:Line( 0470,4382,0730,4382 )//25
	opPrint:Line( 0470,4482,0730,4482 )//26
	opPrint:Line( 0470,4572,0730,4572 )//27
	
	opPrint:SAY(npLin,0000,STR0006+STR0007+STR0008,opFont1) 		// "" "N∞ DEL" "ADQUISICIONES " 
	npLin+=30
	opPrint:SAY(npLin,0000,STR0006+STR0009+STR0010,opFont1) 		// "" "CMPROBANTE DE" "GRABADAS DESTINADAS"
	npLin+=30
	opPrint:SAY(npLin,0000,STR0006+STR0011+STR0012+STR0013,opFont1) // "" "                       PAGO, DOCUMENTO,"" A OPERACIONES GRAVADAS" "                                                                                                                              CONSTANCIA"
	npLin+=30
	opPrint:SAY(npLin,0000,STR0014+STR0015+STR0016+STR0017,opFont1) // "                                                                                                                               COMPROBANTE DE PAGO      ""              N∞ DE ORDEN DEL                                                                                                                     OPERACIONES GRAVADAS                   ""    Y/O DE EXPORTACION Y A                              GRAVADAS DESTINADAS A"
	npLin+=30
	opPrint:SAY(npLin,0000,STR0018+STR0019+STR0020+STR0021,opFont1) // "                                                                                                                                   O DOCUMENTO                       ""          FORMULARIO FISICO                    INFORMACION DEL PROVEEDOR                               Y/O DE EXPORTACION                          OPERACIONES NO GRAVADAS      ""                OPERACIONES NO GRAVADAS                                                                                                                                                                               ""                                                        DE DETRACCION (3)                                                       ORIGINAL QUE SE MODIFICA"
	npLin+=30                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
	opPrint:SAY(npLin,0000,STR0022+STR0023,opFont1) // "                                                                                                                                                                            ""                        O VIRTUAL, N∞ DE"
	npLin+=30
	opPrint:SAY(npLin,0000,STR0024+STR0025,opFont1) // "                                                                                                                                                                            ""                              DUA, DSI O"
	npLin+=30
	opPrint:SAY(npLin,0000,STR0026+STR0027,opFont1) // "                                                                                                                                                                            ""                        LIQUIDACION DE"	
	npLin+=30	
	opPrint:SAY(npLin,0000,STR0028+STR0029,opFont1)// "                                                                                                                                                                            ""                           COBRANZA U                      DOCUMENTO DE"	
	npLin+=30
	opPrint:SAY(npLin,0000,STR0030+STR0031+STR0032+STR0033,opFont1) // "                                                                                                                                         SERIE O                                     "	"                OTROS                                 IDENTIDAD                                                                                                                                  ""                                                                                                                                                                                                       ""                                                                                                                                                 N∞ DE"		
	npLin+=30
	opPrint:SAY(npLin,0000,STR0034+STR0035+STR0036+STR0037,opFont1) // "         NUMERO                     FECHA DE                                                                    CODIGO                           ""                  DOCUMENTOS                                                                                                                                                                                            ""                                                                                                                                                                                                       ""                                                                                                                               COMPROBANTE"	
	npLin+=30
	opPrint:SAY(npLin,0000,STR0038+STR0039+STR0040+STR0041,opFont1) // "     CORRELATIVO              EMISION DEL          FECHA DE                                   DE LA                                                EMITIDOS POR                            ""                                          APELLIDOS Y                                                                                                                                                ""                                                                                                                                                                                                       ""                                                                                DE PAGO"	
	npLin+=30
	opPrint:SAY(npLin,0000,STR0042+STR0043+STR0044+STR0045,opFont1) // "    DEL REGISTRO O      COMPROBANTE    VENCIMIENTO       TIPO         DEPENDENCIA          ANO DE                SUNAT PARA                                                        ""                  NOMBRES,                                                                                                                                                                            ""                                                                                        VALOR DE                                                                                                  ""                                          EMITIDO POR                                                                                                                     TIPO"	
	npLin+=30
	opPrint:SAY(npLin,0000,STR0046+STR0047+STR0048+STR0049,opFont1) // "  CODIGO UNICO DE          DE PAGO O           O FECHA DE      (TABLA         ADUANERA         EMISION DE          ACREDITAR EL                TIPO                                 ""       DENOMINACION O                                                                                                                                                                                 ""                                                                  LAS ADQUISICIONES                                                                                              ""                                      SUJETO NO                                           FECHA DE     TIPO DE                              (TABLA                        N∞ DEL COMPROBANTE DE"	
	npLin+=30
	opPrint:SAY(npLin,0000,STR0050+STR0051+STR0052+STR0053,opFont1) // "    LA OPERACION            DOCUMENTO             PAGO(1)              10)              (TABLA 11)        LA DUA O DSI     CREDITO FISCAL EN       TABLA (2)       NUMERO    ""        RAZON SOCIAL         BASE IMPONIBLE                  IGV                    BASE IMPONIBLE                   IGV                     BASE IMPONIBLE                  IGV                 ""      NO GRAVADAS                        ISC                   OTROS TRIBUTOS  Y  IMPORTE   TOTAL            DOMICILIADO   (2)        N⁄MERO        EMISI”N      CAMBIO       CIERRE                10)        SERIE      ""     PAGO O DOCUMENTO"	
	npLin+=30
	opPrint:SAY(npLin,0000,STR0006+STR0054+STR0006+STR0055,opFont1) // "" "                          LA IMPORTACION                                                                                                                                                                      ""                                                                                               CARGOS"	
	npLin+=50
	
Return(.T.)	      
	
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥FMontQuery≥ Autor ≥ Sergio Daniel	        ≥ Data ≥10/11/2009≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Monta Querys utilizadas para a impress„o do relatÛrio.	  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ FMontQuery()                                               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ Nenhum                      								  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Retorno   ≥ Nenhum                                                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Livros fiscais.	                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/	
Static Function FMontQuery(aFiliais)

Local nI       := 0 
Local clQuery  := ""
Local lUsaNewKey:= TamSX3("F3_SERIE")[1] == 14   
 
/*
¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
≥ Query para trazer os registros que seraoimpressos. ≥
¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡*/

clQuery := " SELECT  "
clQuery += " 	SUM(F3_EXENTAS) AS F3_EXENTAS,  "
clQuery += " 	SUM(F3_VALIMP2) AS F3_VALIMP2,  "
clQuery += " 	SUM(F3_VALIMP5) AS F3_VALIMP5,  "
clQuery += " 	SUM(F3_VALCONT) AS F3_VALCONT,  "
clQuery += " 	SUM(OUTROS) 	AS OUTROS,  "
clQuery += " 	SUM(BASECRD1) AS BASECRD1,  "
clQuery += " 	SUM(BASECRD2) AS BASECRD2,  "
clQuery += " 	SUM(BASECRD3) AS BASECRD3,  "
clQuery += " 	SUM(VALORCRD1) AS VALORCRD1,  "
clQuery += " 	SUM(VALORCRD2) AS VALORCRD2,  "
clQuery += " 	SUM(VALORCRD3) AS VALORCRD3,  "
clQuery += " 	F3_FILIAL, F3_EMISSAO, F3_SERIE, F3_NFISCAL, A2_TIPDOC, A2_TIPO,  "
If lUsaNewKey
	clQuery += " F3_SDOC,  "
EndIf
If lSerie2
	clQuery += " (CASE WHEN "+SerieNfId("SF3",3,"F3_SERIE")+"= '' THEN F3_SERIE2 ELSE "+SerieNfId("SF3",3,"F3_SERIE")+" END) AS F3_SERIE2,"
EndIf
clQuery += "         A2_PFISICA,A2_CGC, A2_NOME, E2_VENCTO,E2_BAIXA ,  F3_ESPECIE, F3_CLIEFOR, F3_LOJA,  "
If lRenta 
	clQuery += "         F1_NODIA,F2_NODIA,  FE_CERTDET,FE_TIPO, FE_EMISSAO, F1_TXMOEDA, F2_TXMOEDA,F1_TPDOC,F2_TPDOC, F3_ENTRADA, A2_DOMICIL,	A2_CODNAC, A2_CONVEN, F1_MOEDA, F2_MOEDA, F1_TPRENTA, F2_TPRENTA "
Else
	clQuery += "         F1_NODIA,F2_NODIA,  FE_CERTDET,FE_TIPO, FE_EMISSAO, F1_TXMOEDA, F2_TXMOEDA,F1_TPDOC,F2_TPDOC, F3_ENTRADA, A2_DOMICIL,	A2_CODNAC, A2_CONVEN, F1_MOEDA, F2_MOEDA
EndIf
clQuery += "  FROM (  "

clQuery += " SELECT	"

clQuery += " F3_FILIAL, "

clQuery += " F3_EMISSAO, "

clQuery += " F3_SERIE, "

If lUsaNewKey
	clQuery += " F3_SDOC, "
EndIf

clQuery += " A2_DOMICIL, " 

clQuery += " A2_CODNAC, " 

clQuery += " A2_CONVEN, " 

clQuery += " F1_MOEDA, " 

clQuery += " F2_MOEDA, " 

If lRenta
	clQuery += " F1_TPRENTA, " 
	clQuery += " F2_TPRENTA, "
EndIf

If lSerie2
	clQuery += " (CASE WHEN "+SerieNfId("SF3",3,"F3_SERIE")+"= '' THEN F3_SERIE2 ELSE F3_SERIE END) AS F3_SERIE2, "
EndIf

clQuery += " F3_NFISCAL, F1_TPDOC,F2_TPDOC, "

clQuery += " CASE	WHEN	F3_DTCANC = '' "
clQuery += "		THEN 	A2_TIPDOC "
clQuery += "		ELSE '06' "
clQuery += " END			AS A2_TIPDOC, "

clQuery += " A2_TIPO, "

clQuery += " CASE	WHEN	F3_DTCANC = '' "
clQuery += "		THEN 	A2_CGC "
clQuery += "		ELSE 'Anulado' "
clQuery += " END			AS A2_CGC, "

clQuery += " CASE	WHEN	F3_DTCANC = '' "
clQuery += "		THEN 	A2_PFISICA "
clQuery += "		ELSE 'Anulado' "
clQuery += " END			AS A2_PFISICA, "


clQuery += " A2_NOME, "

//Para F4_CREDIGV == 1
clQuery += " CASE	WHEN	F3_DTCANC = '' AND F4_CREDIGV IN (' ','1') AND F3_ESPECIE NOT IN ('NCP','NDI') AND F1_TPDOC<> '25' "
clQuery += "		THEN 	SUM(F3_BASIMP1) "
clQuery += "		WHEN	F3_DTCANC = '' AND F4_CREDIGV IN (' ','1') AND ( F3_ESPECIE IN ('NCP','NDI') OR F1_TPDOC ='25' ) "
clQuery += "		THEN 	SUM(F3_BASIMP1*-1) "
clQuery += "		ELSE 0 "
clQuery += " END			AS BASECRD1, "

clQuery += " CASE	WHEN	F3_DTCANC = '' AND F4_CREDIGV IN (' ','1') AND F3_ESPECIE NOT IN ('NCP','NDI') AND F1_TPDOC<> '25' "
clQuery += "		THEN 	SUM(F3_VALIMP1) "
clQuery += "		WHEN	F3_DTCANC = '' AND F4_CREDIGV IN (' ','1') AND ( F3_ESPECIE IN ('NCP','NDI') OR F1_TPDOC ='25' ) "
clQuery += "		THEN 	SUM(F3_VALIMP1*-1) "
clQuery += "		ELSE 0 "
clQuery += " END			AS VALORCRD1, "
//Para F4_CREDIGV == 2
clQuery += " CASE	WHEN	F3_DTCANC = '' AND F4_CREDIGV ='2' AND F3_ESPECIE NOT IN ('NCP','NDI') AND F1_TPDOC<> '25' "
clQuery += "		THEN 	SUM(F3_BASIMP1) "
clQuery += "		WHEN	F3_DTCANC = '' AND F4_CREDIGV ='2' AND ( F3_ESPECIE IN ('NCP','NDI') OR F1_TPDOC ='25' ) "
clQuery += "		THEN 	SUM(F3_BASIMP1*-1) "
clQuery += "		ELSE 0 "
clQuery += " END			AS BASECRD2, "

clQuery += " CASE	WHEN	F3_DTCANC = '' AND F4_CREDIGV ='2' AND F3_ESPECIE NOT IN ('NCP','NDI') AND F1_TPDOC<> '25' "
clQuery += "		THEN 	SUM(F3_VALIMP1) "
clQuery += "        WHEN	F3_DTCANC = '' AND F4_CREDIGV ='2' AND ( F3_ESPECIE IN ('NCP','NDI') OR F1_TPDOC ='25' )"
clQuery += "		THEN 	SUM(F3_VALIMP1*-1) "
clQuery += "		ELSE 0 "
clQuery += " END			AS VALORCRD2, "

//Para F4_CREDIGV == 3
clQuery += " CASE	WHEN	F3_DTCANC = '' AND F4_CREDIGV = '3'  AND F3_ESPECIE NOT IN ('NCP','NDI') AND F1_TPDOC<> '25' "
clQuery += "		THEN 	SUM(F3_BASIMP1) "
clQuery += "     	WHEN	F3_DTCANC = '' AND F4_CREDIGV = '3'  AND ( F3_ESPECIE IN ('NCP','NDI') OR F1_TPDOC ='25' )"
clQuery += "		THEN 	SUM(F3_BASIMP1* -1) "
clQuery += "		ELSE 0 "
clQuery += " END			AS BASECRD3, "

clQuery += " CASE	WHEN	F3_DTCANC = '' AND F4_CREDIGV = '3' AND F3_ESPECIE NOT IN ('NCP','NDI') AND F1_TPDOC<> '25' "
clQuery += "		THEN 	SUM(F3_VALIMP1) "
clQuery += "      	WHEN	F3_DTCANC = '' AND F4_CREDIGV = '3' AND ( F3_ESPECIE IN ('NCP','NDI') OR F1_TPDOC ='25' )"
clQuery += "		THEN 	SUM(F3_VALIMP1*-1) "
clQuery += "		ELSE 0 "
clQuery += " END			AS VALORCRD3, "


clQuery += " CASE	WHEN	F3_DTCANC = '' AND F3_ESPECIE NOT IN ('NCP','NDI') AND F1_TPDOC<> '25' "
clQuery += "		THEN 	(CASE WHEN F4_CALCIGV = '3' THEN SUM(F3_VALCONT) ELSE SUM(F3_EXENTAS) END) "
clQuery += "     	WHEN	F3_DTCANC = '' AND ( F3_ESPECIE IN ('NCP','NDI') OR F1_TPDOC ='25' ) "
clQuery += "		THEN 	SUM(F3_EXENTAS*-1) "
clQuery += "		ELSE 0 "
clQuery += " END			AS F3_EXENTAS, "

clQuery += " CASE	WHEN	F3_DTCANC = ''  AND F3_ESPECIE NOT IN ('NCP','NDI') AND F1_TPDOC<> '25' "
clQuery += "		THEN 	SUM(F3_VALIMP2) "
clQuery += "        WHEN	F3_DTCANC = ''  AND ( F3_ESPECIE IN ('NCP','NDI') OR F1_TPDOC ='25' ) "
clQuery += "		THEN 	SUM(F3_VALIMP2 * -1) "
clQuery += "		ELSE 0 "
clQuery += " END			AS F3_VALIMP2, "

clQuery += " CASE	WHEN	F3_DTCANC = '' AND F3_ESPECIE NOT IN ('NCP','NDI') AND F1_TPDOC<> '25' "
clQuery += "		THEN 	SUM(F3_VALIMP5) "
clQuery += "     	WHEN	F3_DTCANC = '' AND ( F3_ESPECIE IN ('NCP','NDI') OR F1_TPDOC ='25' ) "
clQuery += "		THEN 	SUM(F3_VALIMP5*-1) "
clQuery += "		ELSE 0 "
clQuery += " END			AS F3_VALIMP5, "

clQuery += " CASE	WHEN	F3_DTCANC = '' AND F3_ESPECIE NOT IN ('NCP','NDI') AND F1_TPDOC<> '25' "
clQuery += "		THEN 	SUM(F3_VALCONT) "
clQuery += "      	WHEN	F3_DTCANC = '' AND ( F3_ESPECIE IN ('NCP','NDI') OR F1_TPDOC ='25' ) "
clQuery += "		THEN 	SUM(F3_VALCONT*-1) "
clQuery += "		ELSE 0 "
clQuery += " END			AS F3_VALCONT, "

clQuery += " E2_VENCTO, "
clQuery += " E2_BAIXA, "

clQuery += " CASE	WHEN	F3_DTCANC = '' "
clQuery += "		THEN 	F3_ESPECIE "
clQuery += "		ELSE '' "
clQuery += " END			AS F3_ESPECIE, "

clQuery += " CASE	WHEN	F3_DTCANC = '' "
clQuery += "		THEN 	F3_CLIEFOR "
clQuery += "		ELSE '' "
clQuery += " END			AS F3_CLIEFOR, "

clQuery += " CASE	WHEN	F3_DTCANC = '' "
clQuery += "		THEN 	F3_LOJA "
clQuery += "		ELSE '' "
clQuery += " END			AS F3_LOJA, "

clQuery += " F1_NODIA, F2_NODIA, "
clQuery += " COALESCE(FE_CERTDET,'') FE_CERTDET, "
clQuery += " COALESCE(FE_TIPO,'') FE_TIPO, "
clQuery += " COALESCE(FE_EMISSAO,'') FE_EMISSAO, "
clQuery += " F1_TXMOEDA, F2_TXMOEDA, "

DbSelectArea("SX3")
SX3->(DbSetOrder(2)) // X3_CAMPO
SX3->(DbSeek("F3_VALIMP3"))

clQuery += " CASE	WHEN	F3_DTCANC = ''  AND F3_ESPECIE NOT IN ('NCP','NDI') AND F1_TPDOC<> '25' "
clQuery += "		THEN 	SUM("
cCampQry := ""
While Substr(X3_CAMPO,1,9) == "F3_VALIMP" .And. !Eof()
	If Alltrim(X3_CAMPO) <> "F3_VALIMP5"
		cCampQry += X3_CAMPO+"+"
	Endif
	SX3->(dBSKIP())
EndDo

cCampQry :=	Substr(cCampQry,1,Len(cCampQry)-1) + ")"

clQuery += cCampQry
clQuery += " 		WHEN	F3_DTCANC = ''  AND ( F3_ESPECIE IN ('NCP','NDI') OR F1_TPDOC = '25' ) "
clQuery += "		THEN 	SUM(-1*"
clQuery += cCampQry
clQuery += 		"		ELSE 0 "
clQuery += " END  AS OUTROS, F3_ENTRADA
clQuery += " FROM	" + RetSqlName("SF3") + " SF3 "

clQuery += " LEFT JOIN  " +  RetSqlName("SA2") + " SA2 "
clQuery += " ON	A2_COD = F3_CLIEFOR "
clQuery += " AND A2_LOJA = F3_LOJA "
clQuery += " AND A2_FILIAL = '" + XFILIAL("SA2") + "'"

If (TcSrvType()=="AS/400")
	clQuery += " AND SA2.@DELETED@ <> '*'"
Else
	clQuery += " AND SA2.D_E_L_E_T_ <> '*'"
EndIf

clQuery += " LEFT JOIN " + RetSqlName("SF1") + " SF1 "
clQuery += " ON F1_DOC      = F3_NFISCAL "
clQuery += " AND F1_SERIE   = F3_SERIE "
clQuery += " AND F1_ESPECIE = F3_ESPECIE "
clQuery += " AND F1_FORNECE = F3_CLIEFOR "
clQuery += " AND F1_LOJA    = F3_LOJA "
clQuery += " AND F1_FILIAL  = F3_FILIAL "



If (TcSrvType()=="AS/400")
	clQuery += " AND SF1.@DELETED@ <> '*'"
Else
	clQuery += " AND SF1.D_E_L_E_T_ <> '*'"
EndIf
clQuery += " LEFT JOIN " + RetSqlName("SF2") + " SF2 "
clQuery += " ON F2_DOC        = F3_NFISCAL "
clQuery += " AND F2_SERIE     = F3_SERIE "
clQuery += " AND F2_ESPECIE   = F3_ESPECIE "
clQuery += " AND F2_CLIENTE   = F3_CLIEFOR "
clQuery += " AND F2_LOJA      = F3_LOJA "
clQuery += " AND F2_FILIAL    = F3_FILIAL "


If (TcSrvType()=="AS/400")
	clQuery += " AND SF2.@DELETED@ <> '*'"
Else
	clQuery += " AND SF2.D_E_L_E_T_ <> '*'"
EndIf

clQuery += " LEFT JOIN " + RetSqlName("SE2") + " SE2 "
clQuery += " ON E2_NUM  = F3_NFISCAL "
IF !EMPTY(FWFilial("SE2")) //No esta compartida
	clQuery += " AND E2_FILIAL = '" + xFilial("SE2") + "' "
ELSE
	clQuery += " AND E2_FILORIG = F3_FILIAL "
ENDIF
clQuery += " AND E2_PREFIXO = F3_SERIE "
clQuery += " AND E2_FORNECE = F3_CLIEFOR "
clQuery += " AND E2_LOJA = F3_LOJA "
clQuery += " AND E2_TIPO = F3_ESPECIE "

If (TcSrvType()=="AS/400")
	clQuery += " AND SE2.@DELETED@ <> '*'"
Else
	clQuery += " AND SE2.D_E_L_E_T_ <> '*'"
EndIf
clQuery += " AND E2_PARCELA IN ( '','"+GetMv("MV_1DUP")+"')"
clQuery += " LEFT JOIN "  + RetSqlName("SF4") + " SF4 "
clQuery += " ON	F4_CODIGO = F3_TES "


IF !EMPTY(FWFILIAL("SF4")) //No esta compartida
	clQuery += " AND F4_FILIAL = '" + xFilial("SF4") + "' "
ELSE
	clQuery += " AND F4_FILIAL = F3_FILIAL "
ENDIF


If (TcSrvType()=="AS/400")
	clQuery += " AND SF4.@DELETED@ <> '*'"
Else
	clQuery += " AND SF4.D_E_L_E_T_ <> '*'"
EndIf
clQuery += " LEFT JOIN " + RetSqlName("SFE") + " SFE "
clQuery += " ON FE_NFISCAL  = F3_NFISCAL "
clQuery += " AND FE_FORNECE = F3_CLIEFOR "
clQuery += " AND FE_LOJA = F3_LOJA "
clQuery += " AND FE_SERIE = F3_SERIE "

IF !EMPTY(FWFilial("SFE"))
	clQuery += " AND FE_FILIAL = '" + xFilial("SFE") + "' "
ELSE
	clQuery += " AND FE_FILIAL = F3_FILIAL "
ENDIF

clQuery += " AND FE_TIPO = 'D' "
If (TcSrvType()=="AS/400")
	clQuery += " AND	SFE.@DELETED@ <> '*'"
Else
	clQuery += " AND	SFE.D_E_L_E_T_ <> '*'"
EndIf

cMesInic := SUBSTR(DtoS(dFecIni),5,2) //Mes Inicial Selecionado
cAnoInic := SUBSTR(DtoS(dFecIni),3,2) // Ano Incial Selecionado
cMesFin := SUBSTR(DtoS(dFecFin),5,2) //Mes Final Selecionado
cAnoFin := SUBSTR(DtoS(dFecFin),3,2) // Ano Final Selecionado

If Alltrim(cMesInic) == "1"
	cMesInic := "12"
	cAnoInic := Str(Val(cAno)-1)
Else
	cMesInic :=	Str(Val(cMesInic)-1)
EndIF

dDUtilInic := RetDiaUtil(cMesInic, cAnoInic) //  Retorna o Quinto dia util do mes Inicial selecionado
dDUtilFin := RetDiaUtil(cMesFin, cAnoFin) //  Retorna o Quinto dia util do proximo mes Final selecionado


clQuery += " WHERE	 (F3_TIPOMOV = 'C'  "

If nDomicil==1 
  	clQuery += " AND A2_DOMICIL = '1' "
Else
	clQuery += " AND A2_DOMICIL = '2' "
EndIf

clQuery += " AND ( (F3_ENTRADA BETWEEN	'" + DtoS(dFecIni) + "' AND '" + DtoS(dFecFin) + "' )  "
clQuery += " OR (F1_TPDOC ='14' AND (E2_BAIXA > '" + DtoS(dDUtilInic) + "' AND E2_BAIXA <='" + DtoS(dDUtilFin) + "' )) " 
clQuery += " OR  (FE_EMISSAO > '" + DtoS(dDUtilInic) + "' AND FE_EMISSAO <='" + DtoS(dDUtilFin) + "' )))  "
clQuery += " AND ( F3_FILIAL = '"+Space(TamSX3("F3_FILIAL")[1])+" ' "
For nI:=1 To Len(aFiliais)
	If aFiliais[nI,1]
		clQuery += " OR F3_FILIAL =	'"+aFiliais[nI,2]+ "' "
	EndIf
Next nI
clQuery += " )"

If (TcSrvType()=="AS/400")
	clQuery += " AND SF3.@DELETED@ <> '*'"
Else
	clQuery += " AND SF3.D_E_L_E_T_ <> '*' "
Endif

clQuery += " GROUP BY	F3_ENTRADA,  "
clQuery += " 			F3_FILIAL, "
clQuery += " 			F3_EMISSAO, "
clQuery += " 			F3_SERIE, "
If lUsaNewKey
	clQuery += " F3_SDOC, "
EndIf
If lSerie2
	clQuery += " F3_SERIE2,"
EndIf
clQuery += " 			F3_NFISCAL, "
clQuery += " 			A2_TIPDOC, "
clQuery += "			A2_TIPO,
clQuery += " 			A2_PFISICA, "
clQuery += " 			A2_CGC, "
clQuery += " 			A2_NOME, "
clQuery += " 			E2_VENCTO, "
clQuery += " 			E2_BAIXA, "
clQuery += " 			F3_ESPECIE, "
clQuery += " 			F3_DTCANC, "
clQuery += "			F3_CLIEFOR, "
clQuery += "			F3_LOJA, "
clQuery += " 			F4_CREDIGV, "
clQuery += " 			F1_NODIA, "
clQuery += " 			F2_NODIA, "
clQuery += "			F1_TPDOC, "
clQuery += "			F2_TPDOC, "
clQuery += " 			FE_CERTDET, "
clQuery += " 			FE_TIPO, "
clQuery += " 			FE_EMISSAO, "
clQuery += "			F1_TXMOEDA, "
clQuery += "			F2_TXMOEDA, "
clQuery += "            F4_CALCIGV,  "
clQuery += "            A2_DOMICIL, "  
clQuery += "            A2_CODNAC,  " 
clQuery += "            A2_CONVEN,  " 
If lRenta
	clQuery += "        F1_TPRENTA, " 
	clQuery += "        F2_TPRENTA, " 
EndIf	
clQuery += "            F1_MOEDA,   " 
clQuery += "            F2_MOEDA   " 

clQuery += " ) TMP "

clQuery += " WHERE ((TMP.F1_TPDOC <> '14' AND TMP.F3_ENTRADA BETWEEN	'" + DtoS(dFecIni) + "' AND '" + DtoS(dFecFin) + "' ) "
clQuery += "    OR (TMP.F1_TPDOC = '14'  AND TMP.E2_VENCTO  BETWEEN	'" + DtoS(dFecIni) + "' AND '" + DtoS(dFecFin) + "' ) "
clQuery += "    OR (TMP.F1_TPDOC = '14'  AND TMP.E2_BAIXA   BETWEEN	'" + DtoS(dFecIni) + "' AND '" + DtoS(dFecFin) + "' ) "
clQuery += "    OR (TMP.F1_TPDOC = '14'  AND TMP.F3_ENTRADA BETWEEN	'" + DtoS(dFecIni) + "' AND '" + DtoS(dFecFin) + "' ) "
clQuery += "    OR "
clQuery += "    (  TMP.F2_TPDOC <> '14' AND TMP.F3_ENTRADA BETWEEN	'" + DtoS(dFecIni) + "' AND '" + DtoS(dFecFin) + "'  )"
clQuery += "    OR "
clQuery += "    (  TMP.F3_VALIMP5 > 0 AND TMP.FE_EMISSAO > '" + DtoS(dDUtilInic) + "' AND TMP.FE_EMISSAO <='" + DtoS(dDUtilFin) + "') "
clQuery += "    ) "
clQuery += " GROUP BY F3_ENTRADA, "
clQuery += "         F3_FILIAL, "
clQuery += "         F3_EMISSAO, "
clQuery += " 			F3_SERIE, "
If lUsaNewKey
	clQuery += " F3_SDOC, "
EndIf

If lSerie2
	clQuery += " F3_SERIE2,"
EndIf
clQuery += " 			F3_NFISCAL, "
clQuery += " 			A2_TIPDOC, "
clQuery += "			A2_TIPO,
clQuery += " 			A2_PFISICA, "
clQuery += " 			A2_CGC, "
clQuery += " 			A2_NOME, "
clQuery += " 			E2_VENCTO, "
clQuery += " 			E2_BAIXA, "
clQuery += " 			F3_ESPECIE, "
clQuery += "			F3_CLIEFOR, "
clQuery += "			F3_LOJA, "
clQuery += " 			F1_NODIA, "
clQuery += " 			F2_NODIA, "
clQuery += "			F1_TPDOC, "
clQuery += "			F2_TPDOC, "
clQuery += " 			FE_CERTDET, "
clQuery += " 			FE_TIPO, "
clQuery += " 			FE_EMISSAO, "
clQuery += "			F1_TXMOEDA, "
clQuery += "			F2_TXMOEDA, "
clQuery += "			A2_DOMICIL, " 
clQuery += "            A2_CODNAC,  " 
clQuery += "            A2_CONVEN,  " 
If lRenta
	clQuery += "        F1_TPRENTA, " 
	clQuery += "        F2_TPRENTA,  " 
EndIf
clQuery += "            F1_MOEDA,   " 
clQuery += "            F2_MOEDA   " 


clQuery += " ORDER BY	F3_ENTRADA, F3_CLIEFOR, F3_LOJA, F3_NFISCAL, F3_SERIE "

clQuery	:=	ChangeQuery(clQuery)

TcQuery clQuery New Alias "TRB3"


TcSetField("TRB3","F3_EMISSAO","D")
TcSetField("TRB3","F3_ENTRADA","D")
TcSetField("TRB3","E2_VENCTO","D")
TcSetField("TRB3","E2_BAIXA","D")
TcSetField("TRB3","FE_EMISSAO","D")
TcSetField("TRB3","BASECRD1","N",TamSx3("F3_BASIMP1")[1],TamSx3("F3_BASIMP1")[2])
TcSetField("TRB3","BASECRD2","N",TamSx3("F3_BASIMP1")[1],TamSx3("F3_BASIMP1")[2])
TcSetField("TRB3","BASECRD3","N",TamSx3("F3_BASIMP1")[1],TamSx3("F3_BASIMP1")[2])
TcSetField("TRB3","VALORCRD1","N",TamSx3("F3_VALIMP1")[1],TamSx3("F3_VALIMP1")[2])
TcSetField("TRB3","VALORCRD2","N",TamSx3("F3_VALIMP1")[1],TamSx3("F3_VALIMP1")[2])
TcSetField("TRB3","VALORCRD3","N",TamSx3("F3_VALIMP1")[1],TamSx3("F3_VALIMP1")[2])
TcSetField("TRB3","F3_VALIMP5","N",TamSx3("F3_BASIMP1")[1],TamSx3("F3_VALIMP5")[2])
TcSetField("TRB3","F3_EXENTAS","N",TamSx3("F3_EXENTAS")[1],TamSx3("F3_EXENTAS")[2])
TcSetField("TRB3","F3_VALCONT","N",TamSx3("F3_VALCONT")[1],TamSx3("F3_VALCONT")[2])
TcSetField("TRB3","F1_TXMOEDA","N",TamSx3("F1_TXMOEDA")[1],TamSx3("F1_TXMOEDA")[2])

Return()

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥ Funcao     ≥ GerArq   ≥ Autor ≥ Ivan Haponczuk      ≥ Data ≥ 15.03.2012 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Descricao  ≥ Gera o arquivo magnÈtico do livro de compras.              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Parametros ≥ cDir - Diretorio de criacao do arquivo.                    ≥±±
±±≥            ≥ cArq - Nome do arquivo com extensao do arquivo.            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Retorno    ≥ Nulo                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso        ≥ Fiscal Peru - Livro de compra - Arquivo Magnetico          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GerArq(cDir)//Domiciliados

Local nHdl    := 0
Local cLin    := ""
Local cAux    := ""
Local cSep    := "|"
Local lAdu    := .F.
Local clDoc   := ""
Local clSerie := ""
Local clTpDoc := ""
Local dlEmis  := CTOD("  /  /  ")
Local cArq    := ""
Local nCont   := 0
Local nInd    := 1          
Local cMV_1DUP:= padr(SuperGetMV("MV_1DUP",,"1"),TamSx3("E5_PARCELA")[1])

cArq += "LE"                            // Fixo  'LE'
cArq +=  AllTrim(SM0->M0_CGC)           // Ruc
cArq +=  AllTrim(Str(Year(dFecFin)))   // Ano
cArq +=  AllTrim(Strzero(Month(dFecFin),2))  // Mes
cArq +=  "00"                            // Fixo '00'
cArq += "080100"                         // Fixo '080100'
cArq += "00"                             // Fixo '00'
cArq += "1"
TRB4->(dbGoTop())
dbSelectArea("TRB4")
If TRB4->(!EOF())		
	cArq += "1"
Else          
	cArq += "0"
EndIf
cArq += "1"
cArq += "1"
cArq += ".TXT" // Extensao

FOR nCont:=LEN(ALLTRIM(cDir)) TO 1 STEP -1
   IF SUBSTR(cDir,nCont,1)=='\' 
      cDir:=Substr(cDir,1,nCont)
      EXIT
   ENDIF   

NEXT 

nHdl := fCreate(cDir+cArq,nil,nil,.f.)
If nHdl <= 0
	ApMsgStop(STR0069) // "Ocorreu um erro ao criar o arquivo."
Else
	
dbSelectArea("TRB4")
TRB4->(dbGoTop())
Do While TRB4->(!EOF())		
		lSalta:=Revisa()
	
	if !lSalta
		TRB4->(DbSkip())
		Loop
	endif	
		
	cLin := ""
		
	//01 - Periodo
	cLin += SubStr(DTOS(dFecFin),1,6)+"00"
	cLin += cSep
				
	cCorrela :=BuscaCorre(TRB4->F3_FILIAL,TRB4->F3_NFISCAL,TRB4->F3_SERIE,TRB4->F3_CLIEFOR,TRB4->F3_LOJA,TRB4->F3_EMISSAO)
	
	
	If EMPTY(cCorrela)
		cCorrela := "          "
	EndIf
	//02 - Numero correlativo del registro
	cLin += AllTrim(cCorrela)
	cLin += cSep
		
   //03- Numero correlativo del registro  
   If AllTrim(TRB4->F3_ESPECIE) $ "NCP|NDI"
		cLin += "M"+StrZero(nInd,3)
   Else
  		cLin += "M"+StrZero(nInd,3)
	EndIf
	cLin += cSep
				
	//04- Fecha de emision
	cLin += SubStr(DTOC(TRB4->F3_EMISSAO),1,6)+SubStr(DTOS(TRB4->F3_EMISSAO),1,4)
	cLin += cSep
				
	//05- Fecha de vencimento o fecha de pago 
	IF AllTrim(TRB4->F1_TPDOC) $'14' 
   		IF TRB4->E2_VENCTO>TRB4->E2_BAIXA .AND. ! EMPTY(TRB4->E2_BAIXA)
		    cLin += SubStr(DTOC(TRB4->E2_BAIXA),1,6)+SubStr(DTOS(TRB4->E2_BAIXA),1,4)
		ELSE
			cLin += SubStr(DTOC(TRB4->E2_VENCTO),1,6)+SubStr(DTOS(TRB4->E2_VENCTO),1,4)
		ENDIF   
    ELSE
		cLin += '01/01/0001'
	ENDIF    
	cLin += cSep
		
	cTipo:="00"
	//06- Tipo de comprobante validar com a tabela 10
	If AllTrim(TRB4->F3_ESPECIE) $ "NCP|NDI"
		cTipo:= AllTrim(TRB4->F2_TPDOC)
	Else
		cTipo:= AllTrim(TRB4->F1_TPDOC)
	EndIf
	cLin+= Iif(!Empty(cTipo),cTipo,"00")
	cLin += cSep

	// ----------------------------------------------------------------------------------- //
	// Adicionado por SISTHEL para impresion de la serie 3 ( campo customizado )		   //
	// ----------------------------------------------------------------------------------- //
	lSerie3 := .t. 
	If AllTrim(TRB4->F3_ESPECIE) $ "NCP|NDI"

		If lSerY
			SF2->( DbSetOrder(1) )// F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO                                                                                                  
			If SF2->( DbSeek(TRB4->F3_FILIAL+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA) )
				lSerie3 := Empty(SF2->F2_YSERIE)
			EndIf
		EndIf
			
		//07- Serie del comprobante(N„o obrigatÛrio)
		If !lSerie3
			If lSerY
				cAux := Alltrim(SF2->F2_YSERIE)
			EndIf
		Else
			cSerie:= TRB4->F3_SERIE
			IF AllTrim(TRB4->F2_TPDOC) $ ('01/03/04/07/08/10') .AND. lSerie2 .AND. !Empty(TRB4->F3_SERIE2)
				cSerie:=TRB4->F3_SERIE2
			EndIf
				
			lRetnSer := .T.
			If ExistBlock("FISR12AS")
				lRetnSer:=ExecBlock("FISR12AS",.F.,.F.,{cSerie,TRB4->F1_TPDOC})
			Endif
				
			cAux := (Alltrim(Iif(lRetnSer,RetNewSer(cserie),cserie)))	
				    				    				                                                           	
			If Len(Alltrim(cAux))==3
				cAux := "0"+cAux
			EndIf
		EndIf

	Else
		If lSerY
			SF1->( DbSetOrder(1) ) // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO                                                                                                            
			If SF1->( DbSeek(TRB4->F3_FILIAL+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA) )
				lSerie3 := Empty(SF1->F1_YSERIE)
			EndIf
		EndIf
			
		//07- Serie del comprobante(N„o obrigatÛrio)
		If !lSerie3
			If lSerY
				cAux := Alltrim(SF1->F1_YSERIE)
			EndIf
		Else
			cSerie:= TRB4->F3_SERIE
			IF AllTrim(TRB4->F1_TPDOC) $ ('01/03/04/07/08/10') .AND. lSerie2 .AND. !Empty(TRB4->F3_SERIE2)
				cSerie:=TRB4->F3_SERIE2
			EndIf
			
			lRetnSer := .T.
			If ExistBlock("FISR12AS")
				lRetnSer:=ExecBlock("FISR12AS",.F.,.F.,{cSerie,TRB4->F1_TPDOC})
			Endif
				
			cAux := (Alltrim(Iif(lRetnSer,RetNewSer(cserie),cserie)))	
				    				    				                                                           	
			If Len(Alltrim(cAux))==3
				cAux := "0"+cAux
			EndIf
		EndIf
			
	EndIf
		
	IF Empty(cAux)
	   cAux:="-"
	ELSEIF AllTrim(TRB4->F1_TPDOC) $'50|52'   
	   cAux:=Right(cAux,3)
	ElseIf AllTrim(TRB4->F1_TPDOC) $ ('05')
		If SF1->( DbSeek(TRB4->F3_FILIAL+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA) )   // Juan Pablo Astorga 
			cAux:=	RetNewSer(AllTrim(SF1->F1_SERORI))   
		EndIF
	ELSE   
	   cAux:=IIF(len(cAux)<4,Strzero(0,4-Len(cAux)),'')+cAux
	Endif 
		
	cLin += If(Empty(cAux),"-",cAux)
	cLin += cSep
				
	//08- Ano de emision de la DUA o DSI(N„o obrigatÛrio)
	IF AllTrim(TRB4->F1_TPDOC) $'50|52'   
		cLin+=SubStr(DTOS(TRB4->F3_EMISSAO),1,4)
    ENDIF 
        
    cLin += ""  
    cLin += cSep
		
	//09- Numero del comprobante
	cLin += AllTrim(TRB4->F3_NFISCAL)
	cLin += cSep
				
		//10 Numero final(N„o obrigatÛrio)
		cLin += ""
		cLin += cSep
				
		//11- Documento del provedor(N„o obrigatÛrio)
		If !Empty(TRB4->A2_TIPDOC)
			cLin += strzero(Val(TRB4->A2_TIPDOC),1)
		Else
			cLin += "0"
		EndIf
		cLin += cSep
				
		//12- Numero de RUC del provedor(N„o obrigatÛrio)
		If !Empty(TRB4->A2_CGC) .AND. AllTrim(TRB4->A2_TIPDOC) $ "06"
			cLin += AllTrim(TRB4->A2_CGC)
		ElseIf !Empty(TRB4->A2_PFISICA) .AND. !Empty(TRB4->A2_TIPDOC) 
			cLin += AllTrim(TRB4->A2_PFISICA)
		Else	
			cLin += "0"
		EndIf
		cLin += cSep
				
		//13- Razon social del provedor(N„o obrigatÛrio)
		cLin += Subs(AllTrim(TRB4->A2_NOME),1,30)
		cLin += cSep
				
		//14- Base Imponible(N„o obrigatÛrio)
		cLin += AllTrim(StrTran(Transform(TRB4->BASECRD1,"@E 999999999.99"),",","."))
		cLin += cSep
			
		//15- Monto del imposto general a las ventas(N„o obrigatÛrio)
		cLin += AllTrim(StrTran(Transform(TRB4->VALORCRD1,"@E 999999999.99"),",","."))
		cLin += cSep
				
		//16- Base Imponible de las adquisiciones credito(N„o obrigatÛrio)
		cLin += AllTrim(StrTran(Transform(TRB4->BASECRD3,"@E 999999999.99"),",","."))
		cLin += cSep
				
		//17- Monto del imposto general a las ventas(N„o obrigatÛrio)
		cLin += AllTrim(StrTran(Transform(TRB4->VALORCRD3,"@E 999999999.99"),",","."))
		cLin += cSep
				
		//18- Base imponible de las adquisiciones sin credito(N„o obrigatÛrio)
		cLin += AllTrim(StrTran(Transform(TRB4->BASECRD2,"@E 999999999.99"),",","."))
		cLin += cSep
				
		//19- Monto del imposto general a las ventas(N„o obrigatÛrio)
		cLin += AllTrim(StrTran(Transform(TRB4->VALORCRD2,"@E 999999999.99"),",","."))
		cLin += cSep
		
		//20 Valor de las adquisiciones no gravadas(N„o obrigatÛrio)
		cLin += AllTrim(StrTran(Transform(TRB4->F3_EXENTAS,"@E 999999999.99"),",","."))
		cLin += cSep
				
		//21- Monto del impuesto selectivo al consumo(N„o obrigatÛrio)
		cLin += AllTrim(StrTran(Transform(TRB4->F3_VALIMP2,"@E 999999999.99"),",","."))
		cLin += cSep
				
		//22- Outros tributos e cargos(N„o obrigatÛrio)
		cLin += AllTrim(StrTran(Transform(TRB4->OUTROS,"@E 999999999.99"),",","."))
		cLin += cSep
				
		//23- Importe total
		lAdu := .F.
		dbSelectArea("SD1")
		SD1->(dbSetOrder(1)) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM 
		If SD1->(dbSeek(TRB4->F3_FILIAL+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA))
			Do While SD1->(!EOF()) .and.;
				TRB4->F3_FILIAL+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA == SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA				
				dbSelectArea("SF4")
				SF4->(dbSetOrder(1))
				If SF4->(FieldPos("F4_ADUANA")) > 0
					If SF4->(dbSeek(IIF(!EMPTY(FWFilial("SF4")),TRB4->F3_FILIAL,xFilial("SF4"))+SD1->D1_TES))
						If SF4->F4_ADUANA == "1"
							lAdu := .T.
							Exit

						EndIf
					EndIf
				EndIf
				
				SD1->(dbSkip())
			EndDo
		EndIf
		If lAdu
			cLin += AllTrim(StrTran(Transform(TRB4->BASECRD1+TRB4->VALORCRD1+TRB4->F3_EXENTAS,"@E 999999999.99"),",","."))
		Else
			cLin += AllTrim(StrTran(Transform(TRB4->F3_VALCONT,"@E 999999999.99"),",","."))
		EndIf
		cLin += cSep
				
		//24- Tipo de cambio Tabela 4(N„o obrigatÛrio)		
		cLin += ""	
		cLin += cSep
				
		// Necess·rio que a Nota tenha vÌnculo com o Documento Original		
		clDoc   := ""
		clSerie := ""
		clTpDoc := ""
		dlEmis  := CTOD("  /  /  ")
		If Alltrim(TRB4->F3_ESPECIE) $ "NCP|NDI"
			dbSelectArea("SD2")
			SD2->(dbSetOrder(3)) // D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
			SD2->(dbSeek(TRB4->F3_FILIAL+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA))
			While TRB4->F3_FILIAL+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA == ;
				SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA .and.;
				Empty(clDoc) .and. SD2->(!EOF())
				
				If SD2->D2_ESPECIE == TRB4->F3_ESPECIE .and. !Empty(SD2->D2_NFORI)
					dbSelectArea("SF1")
					SF1->(dbSetOrder(1)) // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO 
					If SF1->(dbSeek(SD2->D2_FILIAL+SD2->D2_NFORI+SD2->D2_SERIORI+SD2->D2_CLIENTE+SD2->D2_LOJA))
						clDoc   := SF1->F1_DOC
	
						// Adicionado por SISTHEL para impresion de la serie 3 ( campo customizado )		   //
						If lSerY .And. !Empty(SF1->F1_YSERIE)
							clSerie := PADR(SF1->F1_YSERIE,TamSx3("F1_YSERIE")[1]," ")
						Else
						If Empty(Alltrim(SF1->F1_SERIE))
							clSerie := SF1->F1_SERORI
						Else	
							clSerie := SF1->F1_SERIE
						EndIF	
								If Len(Alltrim(clSerie))==3
												clSerie := "0"+clSerie
								EndIf
						EndIf
						dlEmis  := SF1->F1_EMISSAO
						clTpDoc := SF1->F1_TPDOC
					Endif
				Endif
				
				SD2->(dbSkip())
			Enddo
		ElseIf Alltrim(TRB4->F3_ESPECIE) $ "NDP|NCI"
			dbSelectArea("SD1")
			SD1->(dbSetOrder(1)) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM 
			SD1->(dbSeek(TRB4->F3_FILIAL+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA))
			While TRB4->F3_FILIAL+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA == ;
				SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA .and.;
				Empty(clDoc).and. SD1->(!EOF())
				
				If SD1->D1_ESPECIE == TRB4->F3_ESPECIE .and. !Empty(SD1->D1_NFORI)
					dbSelectArea("SF1")
					SF1->(dbSetOrder(1)) // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO 
					If SF1->(dbSeek(SD1->D1_FILIAL+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA))
				 		clDoc   := SF1->F1_DOC
						// ----------------------------------------------------------------------------------- //
						// Adicionado por SISTHEL para impresion de la serie 3 ( campo customizado )		   //
						// ----------------------------------------------------------------------------------- //
		
						If lSerY .And. !Empty(SF1->F1_YSERIE)
							clSerie := PADR(SF1->F1_YSERIE,TamSx3("F1_YSERIE")[1]," ")
						Else
						If Empty(Alltrim(SF1->F1_SERIE))
							clSerie := SF1->F1_SERORI
						Else	
				 		clSerie := SF1->F1_SERIE
						EndIF	
					 	
							If Len(Alltrim(clSerie))==3
									clSerie  :=  "0"+clSerie
								EndIf
						EndIf
				 		dlEmis  := SF1->F1_EMISSAO
						clTpDoc := SF1->F1_TPDOC
					EndIf
				EndIf
					
				SD1->(dbSkip())
			Enddo
		EndIf
											
		//25- Comprovantes que se modifica - Tipo de cambio(N„o obrigatÛrio)
		cLin += ""
		cLin += cSep
			
		//26- Fecha de emisson del comprobante que se modifica(N„o obrigatÛrio) Deve Possuir nota original vinculada NF -> NCP/NDI
		
		If AllTrim(TRB4->F3_ESPECIE) $ "NCP|NDI" .And. AllTrim(TRB4->F2_TPDOC) $ "07|08|87|88|97|98" .And. !Empty(dlEmis)
			cLin += SubStr(DTOC(dlEmis),1,6)+SubStr(DTOS(dlEmis),1,4)
		ElseIf AllTrim(TRB4->F1_TPDOC) $ "07|08|87|88|97|98" .And. !Empty(dlEmis)
			cLin += SubStr(DTOC(dlEmis),1,6)+SubStr(DTOS(dlEmis),1,4)
		Else
			cLin += "01/01/0001"
		EndIf
		
		cLin += cSep
						
		//27- Tipo de comprobante que se modifica(N„o obrigatÛrio)
		If AllTrim(TRB4->F3_ESPECIE) $ "NCP|NDI" .AND. AllTrim(TRB4->F2_TPDOC) $ "07|08|87|88|97|98" .AND. !Empty(clTpDoc)
			cLin += AllTrim(clTpDoc)
		ElseIf AllTrim(TRB4->F1_TPDOC) $ "07|08|87|88|97|98" .AND. !Empty(clTpDoc)
			cLin += AllTrim(clTpDoc)
		Else
			cLin += "00"                                      
		EndIf	
		cLin += cSep
		
		clSerie:=Padl(clSerie,4,"0")			
		//28 - Numero de serie del comprobante que se modifica(N„o obrigatÛrio)
		If AllTrim(TRB4->F3_ESPECIE) $ "NCP|NDI" .AND. AllTrim(TRB4->F2_TPDOC) $ "07|08|87|88|97|98" .AND. !Empty(clSerie)	
				If Len(Alltrim(clSerie))==3
					cLin += "0"+clSerie
				Else
					cLin += AllTrim(clSerie)
				EndIf
		ElseIf AllTrim(TRB4->F1_TPDOC) $ "07|08|87|88|97|98" .AND. !Empty(clSerie)	
				If Len(Alltrim(clSerie))==3
					cLin += "0"+clSerie
				Else
			cLin += AllTrim(clSerie)
				EndIf
		Else	
			cLin += "-"
		EndIf		
		cLin += cSep
			
       //29 - Codigo de dependencia DUA(Declaracion Unica de Aduanas)(N„o obrigatÛrio)
		If clTpDoc $ "50|52"
			cLin += AllTrim(TRB4->F3_SERIE) 
		EndIf
		cLin += cSep
			
		//30 - Numero del comprobante que se modifica(N„o obrigatÛrio) Deve Possuir nota original vinculada NF -> NCP/NDI
		If AllTrim(TRB4->F3_ESPECIE) $ "NCP|NDI" .AND. AllTrim(TRB4->F2_TPDOC) $ "07|08|87|88|97|98" .AND. !Empty(clDoc)	
			cLin += AllTrim(clDoc)
		ElseIf AllTrim(TRB4->F1_TPDOC) $ "07|08|87|88|97|98" .AND. !Empty(clDoc)	
			cLin += AllTrim(clDoc)
		Else	
			cLin += "-"
		EndIf	
		cLin += cSep
			
		//31 - Fecha de emision de la costancia de deposito(N„o obrigatÛrio)
		If TRB4->F3_VALIMP5 <> 0 .and. !Empty(TRB4->FE_EMISSAO)
			cLin += SubStr(DTOC(TRB4->FE_EMISSAO),1,6)+SubStr(DTOS(TRB4->FE_EMISSAO),1,4)
		Else
			cLin += "01/01/0001"
		EndIf
		cLin += cSep
						
		//32 - Numero de la constancia de deposito detracciÛn(N„o obrigatÛrio)
		If TRB4->F3_VALIMP5 <> 0
			cLin += AllTrim(TRB4->FE_CERTDET)
		Else
			cLin += "0"
		EndIf
		cLin += cSep
						
		//33 - Marca del comprobante de pago sujeito a retencion // Tratamento OAS(N„o obrigatÛrio) 
		IF SUBSTRING(GetMv("MV_AGENTE"),1,1) $ "S/s" .AND. POSICIONE("SA2",1,XFILIAL("SA2")+TRB4->F3_CLIEFOR+TRB4->F3_LOJA,"A2_AGENRET") $ '2|N';
			.AND. EMPTY(POSICIONE("SA2",1,XFILIAL("SA2")+TRB4->F3_CLIEFOR+TRB4->F3_LOJA,"SA2->A2_BCRESOL"));	
			.AND. ( ( !EMPTY(TRB4->F1_TPDOC) .AND. !(TRB4->F1_TPDOC $ GetMv("MV_NRETIGV"))) .OR. ( !EMPTY(TRB4->F2_TPDOC) .AND. !(TRB4->F2_TPDOC $ GetMv("MV_NRETIGV"))))
			SFF->(DBGOTOP())
			WHILE ! SFF->(EOF())
				IF SFF->FF_IMPOSTO=='IGR' 
					IF TRB4->F3_VALCONT > SFF->FF_IMPORTE 
						cLin += "1"
					ELSE
						cLin += ""
					ENDIF
					EXIT
				ENDIF 
				SFF->(DBSkip())      
			ENDDO
		ELSE
			cLin += ""
		ENDIF
		cLin += cSep
		
		//34 - ClasificaciÛn de los bienes y servicios adquiridos (Tabla 30)(N„o obrigatÛrio) 
			cLin += ""
			cLin += cSep
		//35 - IdentificaciÛn del Contrato o del proyecto en el caso de los Operadores de las sociedades irregulares, consorcios, joint ventures u otras formas de contratos(N„o obrigatÛrio)
			cLin += ""
			cLin += cSep
		//36 - Error tipo 1: inconsistencia en el tipo de cambio(N„o obrigatÛrio)
			cLin += ""
			cLin += cSep
		//37 - Error tipo 2: inconsistencia por proveedores no habidos(N„o obrigatÛrio)
			cLin += ""
			cLin += cSep
		//38 - Error tipo 3: inconsistencia por proveedores que renunciaron a la exoneraciÛn del ApÈndice I del IGV(N„o obrigatÛrio)
			cLin += ""
			cLin += cSep
		//39 - Error tipo 4: inconsistencia por DNIs que fueron utilizados en las Liquidaciones de Compra y que ya cuentan con RUC(N„o obrigatÛrio)
			cLin += ""
			cLin += cSep
		//40 - Indicador de Comprobantes de pago cancelados con medios de pago(N„o obrigatÛrio)
			cLin += ""
			cLin += cSep		
		
		//41 - Estado que identifica la oportunidad de la anotaciÛn o indicaciÛn si Èsta corresponde a un ajuste.(N„o obrigatÛrio)
		
		If AllTrim(cTipo) $ "03|10"
			cLin += "0"
			cLin += cSep	
		Else	
	        IF SubStr(DTOS(dFecIni),1,6)==SubStr(DTOS(TRB4->F3_EMISSAO),1,6)
			   cLin += "1"
			ELSEIF TRB4->F3_EMISSAO >= dFecIni-365
			   cLin += "6"
			ELSE
			   cLin += "7"
			ENDIF   
			   cLin += cSep		
		Endif	
			cLin += chr(13)+chr(10)
			
			fWrite(nHdl,cLin)
			TRB4->(dbSkip())
		EndDo
		fClose(nHdl)
	MsgAlert(STR0064) // "ARCHIVO TXT GENERADO CON EXITO "
	EndIf

Return Nil

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥ Funcao     ≥ GerArq1                                ≥ Data ≥ 28.07.2016 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Descricao  ≥ Gera o arquivo magnÈtico N„o Domiciliados                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Parametros ≥ cDir - Diretorio de criacao do arquivo.                    ≥±±
±±≥            ≥ cArq - Nome do arquivo com extensao do arquivo.            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Retorno    ≥ Nulo                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso        ≥ Fiscal Peru - Livro de compra - Arquivo Magnetico          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GerArq1(cDir)

Local nHdl    := 0
Local cLin    := ""
Local cAux    := ""
Local cSep    := "|"
Local lAdu    := .F.
Local clDoc   := ""
Local clSerie := ""
Local clTpDoc := ""
Local dlEmis  := CTOD("  /  /  ")
Local cArq    := ""
Local nCont   := 0
Local nInd    := 1  
Local cMV_1DUP:= padr(SuperGetMV("MV_1DUP",,"1"),TamSx3("E5_PARCELA")[1])

cArq += "LE"                            		// Fixo  'LE'
cArq +=  AllTrim(SM0->M0_CGC)           		// Ruc
cArq +=  AllTrim(Str(Year(dFecFin)))   		// Ano
cArq +=  AllTrim(Strzero(Month(dFecFin),2))  	// Mes
cArq +=  "00"                            	// Fixo '00'
cArq += "080200"                        		// Fixo '080200'
cArq += "00"                             	// Fixo '00'
cArq += "1"
TRB4->(dbGoTop())
dbSelectArea("TRB4")
If TRB4->(!EOF())		
	cArq += "1"
Else          
	cArq += "0" 
EndIf
cArq += "1"
cArq += "1"
cArq += ".TXT" // Extensao

FOR nCont:=LEN(ALLTRIM(cDir)) TO 1 STEP -1
   IF SUBSTR(cDir,nCont,1)=='\' 
      cDir:=Substr(cDir,1,nCont)
      EXIT
   ENDIF   
NEXT 

nHdl := fCreate(cDir+cArq,nil,nil,.f.)
If nHdl <= 0
	ApMsgStop(STR0069) // "Ocorreu um erro ao criar o arquivo."
Else
	
	TRB4->(dbGoTop())
	Do While TRB4->(!EOF())		
		lSalta:=Revisa()
	
		if !lSalta
			TRB4->(DbSkip())
			Loop
		endif	
		
		cLin := ""
		
		//01 - Periodo
		cLin += SubStr(DTOS(dFecFin),1,6)+"00"
		cLin += cSep
				
		//02 - Numero correlativo del registro
		cCorrela :=BuscaCorre(TRB4->F3_FILIAL,TRB4->F3_NFISCAL,TRB4->F3_SERIE,TRB4->F3_CLIEFOR,TRB4->F3_LOJA,TRB4->F3_EMISSAO)
		If EMPTY(cCorrela)
			cCorrela := "          "
		EndIf
		cLin += cCorrela

		cLin += cSep
				
        //03- Numero correlativo del registro
                
        cLin += "M"+StrZero(nInd,3)       
        cLin += cSep
        		
		//04- Fecha de emisiÛn del comprobante de pago o documento
		cLin += SubStr(DTOC(TRB4->F3_EMISSAO),1,6)+SubStr(DTOS(TRB4->F3_EMISSAO),1,4)
		cLin += cSep
		
		
		//05- Tipo de Comprobante de Pago o Documento del sujeto no domiciliado 
		// SÛlo permite los tipos de documentos "00", "91", "97" y "98"de la tabla 10
		cTipo:="00"
		If AllTrim(TRB4->F2_TPDOC) $ "00|91|97|98"
			If AllTrim(TRB4->F3_ESPECIE) $ "NCP|NDI"
				cTipo:= AllTrim(TRB4->F2_TPDOC)
			EndIf	
		ElseIf AllTrim(TRB4->F1_TPDOC) $ "00|91|97|98"
			If AllTrim(TRB4->F3_ESPECIE) <> "NCP|NDI"
				cTipo:= AllTrim(TRB4->F1_TPDOC)
			EndIf
		EndIf	
		cLin+= Iif(!Empty(cTipo),cTipo,"00")
		cLin += cSep
				
		//06- Serie del comprobante de Pago  N„o obrigatÛrio	
		// ----------------------------------------------------------------------------------- //
		// Adicionado por SISTHEL para impresion de la serie 3 ( campo customizado )		   //
		// ----------------------------------------------------------------------------------- //
		lSerie3 := .t. 
		cAux := ""
		If AllTrim(TRB4->F3_ESPECIE) $ "NCP|NDI"

			If SF1->( FieldPos("F1_YSERIE") ) > 0
				SF2->( DbSetOrder(1) ) // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO                                 
				If SF2->( DbSeek(TRB4->F3_FILIAL+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA) )
					lSerie3 := Empty(SF2->F2_YSERIE)
				EndIf
			EndIf
		//07- Serie del comprobante(N„o obrigatÛrio)		
			If !lSerie3
				If SF1->( FieldPos("F1_YSERIE") ) > 0
					cAux := Alltrim(SF2->F2_YSERIE)
				EndIf
			Else
				cSerie:= TRB4->F3_SERIE
				IF !Empty(TRB4->F3_SERIE2)
					cSerie:=TRB4->F3_SERIE2
				EndIf
				
				lRetnSer := .T.
				If ExistBlock("FISR12AS")
					lRetnSer:=ExecBlock("FISR12AS",.F.,.F.,{cSerie,TRB4->F1_TPDOC})
				Endif
				
				cAux := (Alltrim(Iif(lRetnSer,RetNewSer(cserie),cserie)))	
				    				    				                                                           	
				If Len(Alltrim(cAux))==3
					cAux := "0"+cAux
				EndIf
			EndIf

		Else
			If SF1->( FieldPos("F1_YSERIE") ) > 0
				SF1->( DbSetOrder(1) )// F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO                                     
				If SF1->( DbSeek(TRB4->F3_FILIAL+TRB4->F3_NFISCAL+TRB4->F3_SERIE+TRB4->F3_CLIEFOR+TRB4->F3_LOJA) )
					lSerie3 := Empty(SF1->F1_YSERIE)
				EndIf
			EndIf
			
			//07- Serie del comprobante(N„o obrigatÛrio)
			If !lSerie3
				If SF1->( FieldPos("F1_YSERIE") ) > 0
					cAux := Alltrim(SF1->F1_YSERIE)
				EndIf
			Else
				cSerie:= TRB4->F3_SERIE
				IF !Empty(TRB4->F3_SERIE2)
					cSerie:=TRB4->F3_SERIE2
				EndIf
				
				lRetnSer := .T.
				If ExistBlock("FISR12AS")
					lRetnSer:=ExecBlock("FISR12AS",.F.,.F.,{cSerie,TRB4->F1_TPDOC})
				Endif
				
				cAux := (Alltrim(Iif(lRetnSer,RetNewSer(cserie),cserie)))	
				    				    				                                                           	
				If Len(Alltrim(cAux))==3
					cAux := "0"+cAux
				EndIf
			EndIf
			
		EndIf
	
		cLin += If(Empty(cAux),"-",cAux)
		cLin += cSep
				
		//07- Numero del comprobante de pago
		cLin += Right(AllTrim(TRB4->F3_NFISCAL),8)
		cLin += cSep
				
		//08 - Valor de las adquisiciones N„o obrigatÛrio	
		cLin += "" 
		cLin += cSep
				
		//09 - Otros conceptos adicionales N„o obrigatÛrio		
		cLin += "" 
		cLin += cSep
				
		//10 - Importe total de las adquisiciones registradas seg˙n comprobante de pago o documento
		
		cLin += AllTrim(StrTran(Transform(TRB4->F3_VALCONT,"@E 999999999.99"),",","."))
		cLin += cSep
				
		//11 - Tipo de Comprobante de Pago o Documento que sustenta el crÈdito fiscal N„o obrigatÛrio		
		cLin += "" 
		cLin += cSep		

		//12 - Serie del comprobante de pago o documento que sustenta el crÈdito fiscal N„o obrigatÛrio		
		cLin += "" 
		cLin += cSep		

		//13 - AÒo de emisiÛn de la DUA o DSI que sustenta el crÈdito fiscal N„o obrigatÛrio		
		cLin += "" 
       cLin += cSep		

		//14 - N˙mero del comprobante de pago o documento o n˙mero de orden del 
		//formulario fÌsico o virtual donde conste el pago del impuesto  N„o obrigatÛrio		
		cLin += "" 
       cLin += cSep      

       //15 - Monto de retenciÛn del IGV N„o obrigatÛrio	
		cLin += "" 
       cLin += cSep
       
       //16 - CÛdigo  de la Moneda (Tabla 4)
       If AllTrim(TRB4->F3_ESPECIE) $ "NCP|NDI"
			If SYF->(Dbseek(xFilial("SYF")+(GetMV("MV_SIMB"+cValToChar(((TRB4->F2_MOEDA))))))) .And. !Empty(AllTrim(SYF->YF_ISO))			
				cLin += AllTrim(SYF->YF_ISO)
			EndIf	
		Else      
	       	If SYF->(Dbseek(xFilial("SYF")+(GetMV("MV_SIMB"+cValToChar(((TRB4->F1_MOEDA))))))) .And. !Empty(AllTrim(SYF->YF_ISO))
	       		cLin += AllTrim(SYF->YF_ISO) 
	       	EndIf     	      			   
       EndIf
       
       cLin += cSep             
       
       //17 - Tipo de cambio. ObrigatÛrio  se o campo 16 <> PEN (Nuevo Sol o Sol)
       If AllTrim(SYF->YF_ISO) == "PEN"
       		cLin += ""	
		ElseIf AllTrim(TRB4->F3_ESPECIE) $ "NCP|NDI"
			cLin += AllTrim(StrTran(Transform(Round(TRB4->F2_TXMOEDA,3),"@E 9999.999"),",","."))
		ElseIf AllTrim(TRB4->F3_ESPECIE) <> "NCP|NDI"
			cLin += AllTrim(StrTran(Transform(Round(TRB4->F1_TXMOEDA,3),"@E 9999.999"),",","."))
		EndIf
       	cLin += cSep
       	
       //18 - Pais de la residencia del sujeto no domiciliado
		cLin += AllTrim(TRB4->A2_CODNAC)
       cLin += cSep
       
       //19 - Apellidos y nombres, denominaciÛn o razÛn social  del sujeto no domiciliado. En caso de personas naturales se debe consignar los datos en el siguiente orden:
	   cLin += Subs(AllTrim(TRB4->A2_NOME),1,30) 
       cLin += cSep
       
       //20 - Domicilio en el extranjero del sujeto no domiciliado  N„o obrigatÛrio		
		cLin += "" 
       cLin += cSep
       
       //21 - N˙mero de identificaciÛn del sujeto no domiciliado
        If !Empty(TRB4->A2_CGC)
			cLin += AllTrim(TRB4->A2_CGC)
		ElseIf !Empty(TRB4->A2_PFISICA)
			cLin += AllTrim(TRB4->A2_PFISICA)
		Else	
			cLin += "0"
		EndIf
		cLin += cSep       		
		      
       //22 - N˙mero de identificaciÛn fiscal del beneficiario efectivo de los pagos  N„o obrigatÛrio      
       cLin += "" 
       cLin += cSep		
       //23 - Apellidos y nombres, denominaciÛn o razÛn social  del beneficiario efectivo de los pagos N„o obrigatÛrio     
       cLin += "" 
       cLin += cSep			
		//24 - Pais de la residencia del beneficiario efectivo de los pagos N„o obrigatÛrio     
       cLin += "" 
       cLin += cSep       
		//25 - VÌnculo entre el contribuyente y el residente en el extranjero N„o obrigatÛrio      
       cLin += "" 
       cLin += cSep       
		//26 - Renta Bruta N„o obrigatÛrio     
       cLin += "" 
       cLin += cSep      
		//27 - DeducciÛn / Costo de EnajenaciÛn de bienes de capital N„o obrigatÛrio      
       cLin += "" 
       cLin += cSep       
		//28 - Renta Neta N„o obrigatÛrio      
       cLin += "" 
       cLin += cSep     
		//29 - Tasa de retenciÛn N„o obrigatÛrio      
       cLin += "" 
       cLin += cSep       
		//30 - Impuesto retenido N„o obrigatÛrio      
       cLin += "" 
       cLin += cSep
       
		//31 - Convenios para evitar la doble imposiciÛn
       cLin += "0" + AllTrim(TRB4->A2_CONVEN)
       cLin += cSep
            
		//32 - ExoneraciÛn aplicada N„o obrigatÛrio       
       cLin += "" 
       cLin += cSep
       
		//33 - Tipo de Renta  VERIFICAR
	   If Empty(AllTrim(TRB4->F1_TPRENTA))       
       		cLin += AllTrim(TRB4->F2_TPRENTA)
       Else
       		cLin += AllTrim(TRB4->F1_TPRENTA)
       Endif	
       cLin += cSep
       
		//34 - Modalidad del servicio prestado por el no domiciliado  N„o obrigatÛrio       
       cLin += "" 
       cLin += cSep       
		//35 - AplicaciÛn del penultimo parrafo del Art. 76∞ de la Ley del Impuesto a la Renta N„o obrigatÛrio      
       cLin += "" 
       cLin += cSep
             
		//36 - Estado que identifica la oportunidad de la anotaciÛn o indicaciÛn si Èsta corresponde a un ajuste.
		cLin += "0" 
		cLin += cSep
					
		cLin += chr(13)+chr(10)
			
		fWrite(nHdl,cLin)
		TRB4->(dbSkip())
	EndDo
	fClose(nHdl)
MsgAlert(STR0064) // "ARCHIVO TXT GENERADO CON EXITO "
EndIf

Return Nil

/*/
±±⁄ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥ Funcao     ≥ GerArq2   ≥                            ≥ Data ≥ 28.07.2016 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Descricao  ≥ Arquivo em branco para no sujeitos sem movimentaÁ„o        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Parametros ≥ cDir - Diretorio de criacao do arquivo.                    ≥±±
±±≥            ≥ cArq - Nome do arquivo com extensao do arquivo.            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Retorno    ≥ Nulo                                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso        ≥ Fiscal Peru - Livro de compra - Arquivo Magnetico          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
/*/
Static Function GerArq2(cDir)
Local nHdl    := 0
Local cLin    := ""
Local cSep    := "|"
Local cArq    := ""
Local nCont   := 0
Local nX      := ""

cArq += "LE"                            // Fixo  'LE'
cArq +=  AllTrim(SM0->M0_CGC)           // Ruc
cArq +=  AllTrim(Str(Year(dFecFin)))   // Ano
cArq +=  AllTrim(Strzero(Month(dFecFin),2))  // Mes
cArq +=  "00"                            // Fixo '00'

If nGenArc == 1 .And. nDomicil == 2
	cArq += "080200"                         // Fixo '080200'
Else
	cArq += "080100"                         // Fixo '080100'
EndIf

cArq += "00"                             // Fixo '00'
cArq += "1"
TRB3->(dbGoTop())
dbSelectArea("TRB3")
If TRB3->(!EOF())		
	cArq += "1"
Else          
	cArq += "0" 
EndIf
cArq += "1"
cArq += "1"
cArq += ".TXT" // Extensao

FOR nCont:=LEN(AllTrim(cDir)) TO 1 STEP -1
   IF SUBSTR(cDir,nCont,1)=='\' 
      cDir:=Substr(cDir,1,nCont)
      EXIT
   ENDIF   

NEXT 

nHdl := fCreate(cDir+cArq,nil,nil,.f.)
If nHdl <= 0
	ApMsgStop("Ocorreu um erro ao criar o arquivo.")
Else

	fWrite(nHdl,cLin)
	fClose(nHdl)
MsgAlert(STR0064) // "ARCHIVO TXT GENERADO CON EXITO "
EndIf
Return Nil

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥DetIGVFin ∫Autor  ≥                    ∫ Data ≥  28/07/2016 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function DetIGVFn(cCodFor,cLojaFor,dDataIni,dDataFim)
Local aArea	:= GetArea()
Local cQry	:= GetNextAlias()
Local aRet	:= {}
Local cRelSEK:=''
Local cRelSE5:=''

#IFDEF TOP
 	cRelSE5:=" E5_FILIAL='+"+XFILIAL("SE5")+"' "
   IF EMPTY(FWFILIAL("SE5")) //Si financiero compartido
   	  cRelSEK:=" SE5.E5_FILORIG=SEK.EK_FILIAL "
  
   ELSE
   	  cRelSEK:=" SEK.EK_FILIAL='"+XFILIAL("SEK")+"' "
   	 
   ENDIF   
	BeginSql Alias cQry
		SELECT
			SE5.E5_PREFIXO PREFIXO,
			SE5.E5_NUMERO NUMERO,
			SE5.E5_DATA DTMOV,
			SE5.E5_VALOR VALOR,   
			SE5.E5_PARCELA PARCELA,
			SEK.EK_PREFIXO PRFPAGO,
			SEK.EK_NUM NUMPAGO,
			SEK.EK_PARCELA,
			SEK.EK_TIPO TIPO,
			SEK.EK_VALOR VALPAGO
		
		FROM
			%Table:SE5% SE5 LEFT JOIN %Table:SEK% SEK ON SE5.E5_ORDREC = SEK.EK_ORDPAGO   AND SEK.EK_FILIAL = %Exp:xFilial('SEK')% AND     
			SEK.EK_TIPO = %Exp:'TX'% AND	SEK.%NotDel% 
	
		WHERE
			SE5.E5_FILIAL = %Exp:xFilial('SE5')% AND
			SE5.E5_TIPO = %Exp:'TX'% AND
			SE5.E5_DATA BETWEEN %Exp:DtoS(dDataIni)% AND %Exp:DtoS(dDataFim)% AND
			SE5.E5_CLIFOR = %Exp:cCodFor% AND
			SE5.E5_LOJA = %Exp:cLojaFor% AND
			SE5.%NotDel%

		ORDER BY 
			SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_DATA
	EndSql
	
	(cQry)->(dbGoTop())

	While !(cQry)->(Eof())
		aAdd(aRet,{(cQry)->PREFIXO,(cQry)->NUMERO,(cQry)->DTMOV,(cQry)->VALOR, (cQry)->PARCELA ,{(cQry)->PRFPAGO,(cQry)->NUMPAGO,(cQry)->PARCELA,(cQry)->TIPO,(cQry)->VALPAGO}})
		(cQry)->(dbSkip())
	EndDo
	
	(cQry)->(dbCloseArea())
#ENDIF
RestArea(aArea)
Return aRet
/*/
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥BuscaCorre≥ Autor ≥ Totvs                 ≥ Data | Jan/2013 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥Busca Correlativo Caso em Branco                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥BuscaCorre(ExpA1,ExpA2,ExpA3,ExpA4,ExpA5 )                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ExpA1 = Tabela                                              ≥±±
±±≥          ≥ExpA2 = Recno de Origem                                     ≥±±
±±≥          ≥ExpA3 = Nr. Ordem de recebimento                            ≥±±
±±≥          ≥ExpA6 = Fiilal                                              ≥±±
±±≥          ≥ExpA7 = Numero                                              ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function BuscaCorre(cFil,cDoc,cSer,cForn,cLoj,dEmis)

Local nRecno1:=0
Local cNodia:="  "
Local aArea:=GetArea()

If alltrim(TRB4->F3_ESPECIE) $ "NDC|NCE|NCP"
///COLOCAR CONDICION PARA BUSCAR LA NODIA DE LAS NOTAS DE CREDITO.
cSql003:= " SELECT MAX(R_E_C_N_O_) RECNO1  "
cSql003+= " FROM "+ RetSqlName("SF2") + " SF2 "
cSql003+= " WHERE SF2.F2_FILIAL  = '"+cFil+"' "
cSql003+= "   AND SF2.F2_DOC     = '"+cDoc+"' "
cSql003+= "   AND SF2.F2_SERIE   = '"+cSer+"' "
cSql003+= "   AND SF2.F2_CLIENTE = '"+cForn+"' "
cSql003+= "   AND SF2.F2_LOJA    = '"+cLoj+"' "
cSql003+= "   AND SF2.D_E_L_E_T_ = '' "
cAliasCor := GetNextAlias()
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasCor,.T.,.T.)
//(cAliasCor)->(dBGotop())
Else
cSql003:= " SELECT MAX(R_E_C_N_O_) RECNO1  "
cSql003+= " FROM "+ RetSqlName("SF1") + " SF1 "
cSql003+= " WHERE SF1.F1_FILIAL  = '"+cFil+"' "
cSql003+= "   AND SF1.F1_DOC     = '"+cDoc+"' "
cSql003+= "   AND SF1.F1_SERIE   = '"+cSer+"' "
cSql003+= "   AND SF1.F1_FORNECE = '"+cForn+"' "
cSql003+= "   AND SF1.F1_LOJA    = '"+cLoj+"' "
cSql003+= "   AND SF1.D_E_L_E_T_ = '' "
cAliasCor := GetNextAlias()
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasCor,.T.,.T.)
(cAliasCor)->(dBGotop())

EndIf

IF (cAliasCor)->(! EOF())
	nRecno1:=(cAliasCor)->RECNO1
	(cAliasCor)->(DbCLoseArea())
	cSql003:= " SELECT CT2_SEGOFI  "
	cSql003+= " FROM "+ RetSqlName("CV3") + " CV3, "+ RetSqlName("CT2") + " CT2 "
	cSql003+= " WHERE CV3.CV3_FILIAL = '"+cFil+"' "
   If TRB4->F3_ESPECIE $ "NF|NDC"
		cSql003+= "   AND CV3.CV3_TABORI  = 'SF2' "
   Else
		cSql003+= "   AND CV3.CV3_TABORI  = 'SF1' "   
   EndIf
	cSql003+= "   AND CV3.CV3_RECORI  = '"+ALLTRIM(str(nRecno1,17))+"' "
	cSql003+= "   AND CV3.D_E_L_E_T_ = ' ' "
	cSql003+= "   AND CV3.CV3_FILIAL  = CT2.CT2_FILIAL  "
	cSql003+= "   AND CV3.CV3_DTSEQ   = CT2.CT2_DATA  "
	cSql003+= "   AND CV3.CV3_SEQUEN  = CT2.CT2_SEQUEN  "
	cSql003+= "   AND CT2.CT2_SEGOFI <> '        '  "
	cSql003+= "   AND CT2.D_E_L_E_T_ = ' ' "
	cAliasCor := GetNextAlias()
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasCor,.T.,.T.)

	IF (cAliasCor)->(! EOF()) .AND. !Empty((cAliasCor)->CT2_SEGOFI)
		cNodia :=(cAliasCor)->CT2_SEGOFI
	ENDIF
ENDIF
RestArea(aArea)
(cAliasCor)->(DbCLoseArea())

Return(cNodia)


Static Function Revisa()
Local lImprime := .F.
Local aRet:={}
Local aRetMes:={}
Local nPos:=0
Local cPrefixo  := 0
Local cNumero  := 0
Local cParcela  := 0
Local cTipo  := 0
Local cFilSE2:=''

If AllTrim(TRB4->F1_TPDOC) $ '14'
		IF TRB4->F3_ENTRADA < TRB4->E2_VENCTO 
			IF TRB4->E2_BAIXA <= TRB4->E2_VENCTO
				IF  (TRB4->E2_BAIXA < dFecIni .OR. TRB4->E2_BAIXA > dFecFin) .AND. (TRB4->E2_BAIXA > dDUtilFin .OR. Empty(TRB4->E2_BAIXA)) 
					Return .f.
				ELSEIF (TRB4->E2_VENCTO < dFecIni .OR. TRB4->E2_VENCTO > dFecFin) .AND. (TRB4->E2_BAIXA > dDUtilFin .OR. Empty(TRB4->E2_BAIXA))
					Return .f.
				EndIf
			ENDIF
		ELSEIF TRB4->F3_ENTRADA < dFecIni .OR. TRB4->F3_ENTRADA > dFecFin //  ENTRADA MAIOR QUE VENCIMENTO E MAIOR QUE BAIXA ANALISO RECEBIMENTO
			Return .f.
		ENDIF
EndIf
	lImprime := .T.
	If TRB4->F3_VALIMP5 >0
		aRet := DetIGVFn(TRB4->F3_CLIEFOR,TRB4->F3_LOJA,(dDUtilInic),(dDUtilFin),TRB4->F3_FILIAL,TRB4->F3_ENTRADA) // Preenche o array aRet de acordo com a funcao		
		aRetMes:= DetIGVFn(TRB4->F3_CLIEFOR,TRB4->F3_LOJA,(dFecIni),(dDUtilFin),TRB4->F3_FILIAL,TRB4->F3_ENTRADA) // Preenche o array aRet de acordo com a funcao		
		nPos :=Ascan(aRet,{|x| x[1]+x[2]+x[5] == TRB4->F3_SERIE+TRB4->F3_NFISCAL+cMV_1DUP})
		nPosMes:=Ascan(aretMes,{|x| x[1]+x[2]+x[5] == TRB4->F3_SERIE+TRB4->F3_NFISCAL+cMV_1DUP})
		lImprime := .F.
		If nPos>0 .and. TRB4->F3_ENTRADA <= dFecFin
			cPrefixo := aRet[nPos,1]//Prefixo 
			cNumero  := aRet[nPos,2]// Numero do Titulo
			cParcela := aRet[nPos,5]// Parcela
			cTipo := "TX"  			 // Tipo que deve ser TX
			cFilSE2:=IIF(!EMPTY(FWFilial('SE2')),TRB4->F3_FILIAL,xFilial('SE2'))
			
			If cNumero == TRB4->F3_NFISCAL //Verifica se o titulo do aRet e o mesmo do TRB4
				DbselectArea("SE2")
				SE2->(DbGoTop())
				SE2->(dbSetOrder(1))
				If SE2->(Dbseek(cFilSE2+cPrefixo+cNumero+cParcela+cTipo)) //Procura o titulo TX no SE2, se encontrar deve imprimir
					lImprime := .T.
				Endif
			Endif
		EndIf
		If nPosMes>0 .and. TRB4->F3_ENTRADA >= dFecIni .and. TRB4->F3_ENTRADA <= dFecFin
			cPrefixo := aretMes[nPosMes,1]//Prefixo
			cNumero  := aretMes[nPosMes,2]// Numero do Titulo
			cParcela := aretMes[nPosMes,5]// Parcela
			cTipo := "TX"  			 // Tipo que deve ser TX
			cFilSE2:=IIF(!EMPTY(FWFilial('SE2')),TRB4->F3_FILIAL,xFilial('SE2'))
			
			If cNumero == TRB4->F3_NFISCAL //Verifica se o titulo do aRet e o mesmo do TRB4
				DbselectArea("SE2")
				SE2->(DbGoTop())
				SE2->(dbSetOrder(1))
				If SE2->(Dbseek(cFilSE2+cPrefixo+cNumero+cParcela+cTipo)) //Procura o titulo TX no SE2, se encontrar deve imprimir
					lImprime := .T.
				Endif
			Endif
		EndIf
	
		If !lImprime // Se nao encontrar nao imprime
			Return .f.
		Endif
	EndIf
Return lImprime
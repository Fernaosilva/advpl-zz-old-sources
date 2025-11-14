#include "Protheus.ch"
#include "Ofiom240.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIOM240 ³ Autor ³  Fabio                ³ Data ³ 12/09/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Devolucao de pecas                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Auto Pecas / Oficina                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOM240
Private cPerg := "FM240A"

ValidPerg(cPerg)

VEC->( dbSetOrder(4) )                    

if Pergunte(cPerg,.t.)
   if MV_PAR01 == 2
		dbSelectArea("SF2")
		dbsetOrder(1)
		RetIndex()
		aIndSF2 := {}
		cChave  := "F2_FILIAL+DTOS(F2_EMISSAO)+F2_DOC+F2_SERIE"
		cCond   := "SF2->F2_TIPO <> 'D' .and. dtos(SF2->F2_EMISSAO) >= '"+dtos(mv_par02)+"' .and. dtos(SF2->F2_EMISSAO) <= '"+dtos(mv_par03)+"' .and. VEC->(dbSeek(xFilial('VEC')+SF2->F2_DOC+SF2->F2_SERIE))"
		nIndSF2 := RetIndex("SF2")
		bFiltraBrw := {|| FilBrowse("SF2",@aIndSF2,@cCond) } // claudia
		Eval(bFiltraBrw)
	Elseif MV_PAR01 == 1
		dbSelectArea("SF1")
		aIndSF1 := {}
		cChave  := "F1_FILIAL+DTOS(F1_EMISSAO)+F1_DOC+F1_SERIE"
		cCond   := "SF1->F1_TIPO == 'D' .and. dtos(SF1->F1_EMISSAO) >= '"+dtos(mv_par02)+"' .and. dtos(SF1->F1_EMISSAO) <= '"+dtos(mv_par03)+"' .and. VEC->(dbSeek(xFilial('VEC')+SF1->F1_DOC+SF1->F1_SERIE))"
		nIndSF1 := RetIndex()
		bFiltraBrw := {|| FilBrowse("SF1",@aIndSF1,@cCond) } // claudia
		Eval(bFiltraBrw)
   Endif
   Processa( {|| OM240BR() } )
Endif   

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OM240BR  ³ Autor ³  Fabio                ³ Data ³ 12/09/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta browse com NFs de Entrada/Saida                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Auto Pecas / Oficina                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OM240BR()

Private aVetCampos  := {} , cArquivo
Private lMsHelpAuto := .t. , lMsErroAuto := .f.
Private cCadastro   := OemToAnsi(STR0001)
Private aRotina     := MenuDef()

if MV_PAR01 == 1
   dbSelectArea("SF1")
   mBrowse( 6, 1,22,75,"SF1")
Else
   dbSelectArea("SF2")
   mBrowse( 6, 1,22,75,"SF2")
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ DevPecNF ³ Autor ³  Fabio                ³ Data ³ 12/09/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa a devolucao da peca                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Auto Pecas / Oficina                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DevPecNF(cAlias,nReg,nOpc)

Local cArqtra , cAliasNf := "SF1" , cAliasNfI := "SD1"
Local nCntFor := 0
Private nCntFor2
Private aCpoEnchoice  :={} , aHeader := {} 
Private cN := "1" 

Private aTELA[0][0],aGETS[0]

aRotina   := {{"",""  ,0,1},;
               {"","" ,0,2} ,;
               {"","" ,0,3} ,;
               {"","" ,0,4} ,;
               {"","" ,0,5} ,;
               {"","" ,0,6}}   
               
If nOpc==3
   if MV_PAR01 == 2
      MsgInfo(STR0014,STR0015) //O cancelamento so podera ser efetuado em notas de devolucao! #Atencao...
      Return(.f.)
   Endif
	nOpc:=5
Elseif nOpc == 2
   if MV_PAR01 == 1
		if bof() .and. eof()
			MsgInfo(STR0016,STR0015)//A tabela esta vazia. Impossivel continuar.##Atencao...
			Return(.f.)
		else
			MsgInfo(STR0017,STR0015)//Esta ja e uma nota de devolucao!##Atencao...
			Return(.f.)
		endif
   Endif
Endif	

If MV_PAR01 == 2
	cN := "2"
	cAliasNf := "SF2" 
	cAliasNfI := "SD2"
	cDoc := SF2->F2_DOC
	cSerie := SF2->F2_SERIE
Else
	cDoc := SF1->F1_DOC
	cSerie := SF1->F1_SERIE
EndIf

DbSelectArea(cAliasNf)
DbSetOrder(1)
DbSeek(xFilial(cAliasNfI)+ cDoc + cSerie )

nOpcE  := 2
nOpcG  := 6
Inclui := .f. 
altera := .t.

aCpoEnchoice  :={}                  
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek(cAliasNf)
While !Eof().and.(x3_arquivo==cAliasNf)

   If X3USO(x3_usado).and.cNivel>=x3_nivel
      AADD(aCpoEnchoice,x3_campo)
   Endif
	
	If x3_visual == "V"   
	   &( "M->"+Alltrim(x3_campo) ) := CriaVar(x3_campo)
	EndIf   
   dbSkip()   

End

DbSelectArea(cAliasNf)
For nCntFor := 1 TO FCount()
   M->&(FieldName(nCntFor)) := FieldGet(nCntFor)
Next

// Cria campos do arquivo de trabalho
aVetCampos := {}

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek( cAliasNfI ) 
Do While !Eof() .And. x3_arquivo == cAliasNfI
 	If X3USO(x3_usado).and.x3_nivel>0
      Aadd(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
         x3_tamanho, x3_decimal ,"",x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
   
      &("M->"+x3_campo) := CriaVar(x3_campo)

	   aAdd(aVetCampos,{ x3_campo , x3_tipo , x3_tamanho , x3_decimal })
	   
	   If Alltrim( x3_campo ) == "D"+cN+"_QUANT" 
	      If nOpc == 2
		   	Aadd( aHeader , aClone( aHeader[Len(aHeader)] ) )
		   	aHeader[Len(aHeader)-1,1] := STR0006
		   	aHeader[Len(aHeader)-1,2] := "D2_QTDDEV"                  
		   	aHeader[Len(aHeader)-1,6] := "FS_VALOM240()"
		   	M->D2_QTDDEV := 0
			EndIf
	   	
	   	aVetCampos[Len(aVetCampos),1] := "D2_QTDDEV"
   
		   aAdd(aVetCampos,{ x3_campo , x3_tipo , x3_tamanho , x3_decimal })

	   	Aadd( aHeader , aClone( aHeader[Len(aHeader)] ) )
	   	aHeader[Len(aHeader),1] := STR0007
	   	aHeader[Len(aHeader),2] := "D2_QTDJDE"                  
	   	M->D2_QTDJDE := 0
		   aAdd(aVetCampos,{ "D2_QTDJDE" , x3_tipo , x3_tamanho , x3_decimal })
	   EndIf

	   If Alltrim( x3_campo ) == "D"+cN+"_TES"
	   	Aadd( aHeader , aClone( aHeader[Len(aHeader)] ) )
	   	aHeader[Len(aHeader)-1,1] := STR0008
	   	aHeader[Len(aHeader)-1,2] := "D2_TESENT"                  
	   	aHeader[Len(aHeader)-1,6] := "FS_VALOM240()"

	   	aVetCampos[Len(aVetCampos),1] := "D2_TESENT"
	   	
		   aAdd(aVetCampos,{ x3_campo , x3_tipo , x3_tamanho , x3_decimal })
	   EndIf
   EndIf  
                                              
	DbSelectArea("SX3")                                   
	DbSkip()
                                   
EndDo   

aAdd(aVetCampos,{ "D2_FLAG"   , "L" , 1  , 0 })  // Tipo de tempo

cArqtra := Criatrab(aVetCampos, .T.)   // Cria arquivo de trabalho
DbUseArea( .T.,, cArqtra , "TMP", .f. )
                                     
// joga valores para o arquivo de Trabalho        
DbSelectArea(cAliasNfI)
DbSetOrder( If(cN=="2",3,1) )
DbSeek(xFilial(cAliasNfI)+&( "SF"+cN+"->F"+cN+"_DOC+SF"+cN+"->F"+cN+"_SERIE" ) )

// Monta filho de pecas
Do While !Eof() .And. &( "SD"+cN+"->D"+cN+"_FILIAL+SD"+cN+"->D"+cN+"_DOC+SD"+cN+"->D"+cN+"_SERIE" ) ==;
                       &( "xFilial('"+cAliasNfI+"')+SF"+cN+"->F"+cN+"_DOC+SF"+cN+"->F"+cN+"_SERIE" )
   DbSelectArea("TMP")   
   RecLock("TMP",.t.)
	For nCntFor := 1 to (FCount()-1)
   	nCntFor2 := nCntFor
		If TMP->( FieldName(nCntFor2) ) # "D2_QTDDEV" .And. TMP->( FieldName(nCntFor2) ) # "D2_TESENT" ;
			.And. TMP->( FieldName(nCntFor2) ) # "D2_QTDJDE" 
			If &( cAliasNfi+"->( FieldPos( TMP->( FieldName(nCntFor2) ) ) )" ) == 0
				&("TMP->"+FieldName(nCntFor2)) := CriaVar( TMP->( FieldName(nCntFor2) ) )
			Else
				&("TMP->"+FieldName(nCntFor2)) := &( "SD"+cN+"->( FieldGet( FieldPos( TMP->( FieldName(nCntFor2) ) ) ) )" )
			EndIf	                                                 
		ElseIf TMP->( FieldName(nCntFor2) ) == "D2_TESENT"
			&("TMP->"+FieldName(nCntFor2)) := Posicione("SB1",7,xFilial("SB1")+IniAuxCod(SD2->D2_COD,"D2_CODGRP")+IniAuxCod(SD2->D2_COD,"D2_CODITE"),"B1_TE")
		ElseIf TMP->( FieldName(nCntFor2) ) == "D2_QTDJDE"
   
			&("TMP->"+FieldName(nCntFor2)) := 0

			DbSelectArea("VEC")
			DbSetOrder(6)
			DbSeek( xFilial("VEC") + &( "SF"+cN+"->F"+cN+"_DOC + SF"+cN+"->F"+cN+"_SERIE")+IniAuxCod(SD2->D2_COD,"D2_CODGRP")+IniAuxCod(SD2->D2_COD,"D2_CODITE") )
			Do While !Eof() .and. VEC->VEC_FILIAL+VEC->VEC_NFIORI+VEC->VEC_SERORI+VEC->VEC_GRUITE+VEC->VEC_CODITE ==;
                     			 xFilial("VEC") + &( "SF"+cN+"->F"+cN+"_DOC + SF"+cN+"->F"+cN+"_SERIE")+;
                     			 IniAuxCod(SD2->D2_COD,"D2_CODGRP")+IniAuxCod(SD2->D2_COD,"D2_CODITE")

				If VEC->VEC_BALOFI $ "X/Y" 
							                                    
					DbSelectArea("TMP")
					&("TMP->"+FieldName(nCntFor2)) += 	VEC->VEC_QTDITE
   
   			EndIf
            
				DbSelectArea("VEC")
				DbSkip()
				
			EndDo 
			
			If nOpc==3
			   TMP->D2_QTDDEV := TMP->D1_QUANT
			Else
  			   TMP->D2_QTDJDE := iif(MV_PAR01==2,(cAliasNfI)->D2_QTDEDEV,(cAliasNfI)->D1_QUANT)
			EndIf
			
			DbSelectArea("TMP")
		EndIf
   Next              
   MsUnLock()

	DbSelectArea(cAliasNfI)
	DbSkip()

EndDo 

If TMP->( RecCount()) # 0
	DEFINE MSDIALOG oDlg TITLE STR0001 From 9,0 to 42,80	of oMainWnd
   EnChoice(cAliasNf,nReg,nOpcE,,,,aCpoEnchoice,{15,1,170,315},,3,,,,,,.F.)
   DbSelectArea("TMP")
   oGetDados := MSGetDB():New(172, 001, 250 , 315, nOpcG , "AllwaysTrue()" , "AllwaysTrue()" ,, If(nOpc==2,.T.,.F.) , If(nOpc==2, {"D2_QTDDEV","D2_TESENT"},{""}) ,,.t.,,"TMP",,,,oDlg)
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If( FS_OM240GRA(nOpc) , oDlg:End() , .f. ) },{|| oDlg:End() }) center
EndIf

dbSelectArea("TMP")
TMP->(dbCloseArea())
FErase(cArqtra+GetDBExtension())

Pergunte("FM240A",.F.)
VEC->( dbSetOrder(4) )

if MV_PAR01 == 1
   dbSelectArea("SF1")
Else
   dbSelectArea("SF2")
Endif

Return
              
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_OM240GRºAutor  ³Fabio               º Data ³  09/13/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava devolucao                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Oficina                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_OM240GRA(nOpc)

Local cStatus := "" , aCab := {} , aItem := {} , cNumOsv
Local cFormul := "N"
Local cTipoNf := GetNewPar("MV_TPNRNFS","1")
Local cCliFor := ""
Local cLojaCF := ""
Local cCond   := ""
Local cNumOri := ""
Local cSerOri := ""
Local cIteOri := ""

Private cNumero := "" , cSerie := "" , lMsHelpAuto := .t., lMsFinalAuto := .f.

lMsHelpAuto := .t.
lMsErroAuto := .f.

If MV_PAR01 == 2
	if nOpc == 2
		If !Pergunte("OFM240",.T.) 
		   Return(.f.)
		EndIf
		If MV_PAR01==1
			If !Sx5NumNota(@cSerie,cTipoNf)
		      Return(.f.)
			EndIf
			cFormul := "S"
			cNumero :=NxtSX5Nota( cSerie)
	   Else
			If !Pergunte("OFM24A",.t.) 
			   Return(.f.)
			EndIf                       
			cFormul := "N"
			cNumero := MV_PAR01     // Nota SF2
			cSerie  := MV_PAR02   // Serie SF2
	   EndIf
	Else
		cNumero := SF2->F2_DOC  		// Nota SF1
		cSerie  := SF2->F2_SERIE     // Serie SF1
	Endif   
   Pergunte("FM240A",.f.)
   cCliFor := SF2->F2_CLIENTE
   cLojaCF := SF2->F2_LOJA
   cCond   := SF2->F2_COND
   cNumOri := SF2->F2_DOC
   cSerOri := SF2->F2_SERIE
Else
	cNumero := SF1->F1_DOC  		// Nota SF1
	cSerie  := SF1->F1_SERIE     // Serie SF1
   cFormul := SF1->F1_FORMUL    // For proprio
   cCliFor := SF1->F1_FORNECE
   cLojaCF := SF1->F1_LOJA
   cCond   := SF1->F1_COND
   cNumOri := SF1->F1_DOC
   cSerOri := SF1->F1_SERIE
EndIf

Begin Transaction                     

	aCab := {	{"F1_TIPO"	   , "D"					,NIL},;
					{"F1_DOC"		, cNumero	 		,NIL},;
					{"F1_SERIE"		, cSerie				,NIL},;
					{"F1_EMISSAO"	, dDataBase      	,NIL},; 
					{"F1_FORNECE"	, cCliFor      	,NIL},; 
					{"F1_LOJA"		, cLojaCF      	,NIL},; 
					{"F1_ESPECIE"  , "NF"            ,Nil},;
					{"F1_COND"     , cCond           ,Nil},;					
					{"F1_FORMUL"	, cFormul			,NIL}}                                                   

	dbSelectArea("TMP")
	dbGoTop()
	n := 0
	Do While !Eof()
		n++      
      If !TMP->D2_FLAG	.And. (IIf(nOPc==2,!Empty( TMP->D2_QTDDEV ),.T.))
  
         DbSelectArea("SB1")
         DbSetOrder(1)
         DbSeek( xFilial("SB1") + &("TMP->D"+cN+"_COD") )
         
         DbSelectArea("SF4")
         DbSetOrder(1)
         DbSeek( xFilial("SF4") + TMP->D2_TESENT )
                                       
			Aadd(aItem , {	{"D1_ITEM"		   , StrZero(n,2)             ,NIL},;
								{"D1_NFORI"		   , cNumOri					    ,NIL},;
								{"D1_SERIORI"		, cSerOri						 ,NIL},;
								{"D1_COD"		   , &("TMP->D"+cN+"_COD")   	 ,NIL},;
								{"D1_ITEMORI"		, &("TMP->D"+cN+"_ITEM")	 ,NIL},;
								{"D1_UM"    		, &("TMP->D"+cN+"_UM")		 ,NIL},;
								{"D1_QUANT"	   	, 0                         ,NIL},;
								{"D1_VUNIT"		   , 0								 ,NIL},;
								{"D1_TOTAL"	   	, 0								 ,NIL},;
								{"D1_TES"	   	, SF4->F4_CODIGO            ,NIL},;
								{"D1_CF"		      , SF4->F4_CF					 ,NIL},;                                                    
								{"D1_RATEIO" 	   , '2'								 ,NIL},;                                                    												
								{"D1_LOCAL"		   , SB1->B1_LOCPAD 				 ,NIL}} )

			If MV_PAR01 == 2
				aItem[Len(aItem),7,2] := Iif(TMP->D2_QTDDEV==0,TMP->D2_QTDJDE,TMP->D2_QTDDEV)
				aItem[Len(aItem),8,2] := &("TMP->D"+cN+"_PRCVEN")			
				aItem[Len(aItem),9,2] := Iif(TMP->D2_QTDDEV==0,TMP->D2_QTDJDE,TMP->D2_QTDDEV)*&("TMP->D"+cN+"_PRCVEN")			
			Else 
				aItem[Len(aItem),7,2] := TMP->D1_QUANT
				aItem[Len(aItem),8,2] := &("TMP->D"+cN+"_VUNIT")			
				aItem[Len(aItem),9,2] := TMP->D1_QUANT*&("TMP->D"+cN+"_VUNIT")
			EndIf   

		EndIf

	   DbSelectArea("TMP")
	   DbSkip()
		
	EndDo 
                         
	If Len(aItem) # 0 

	   // Seleciona a ordem dos arquivos SA2,SB1 p/ funcionar MATA140
	   SA2->( DbSetOrder(1) )
	   SB1->( DbSetOrder(1) )

		MSExecAuto({|x,y,z| MATA103(x,y,z)},aCab,aItem, If(nOpc == 2, 3, 5))
	
	   If lMSErroAuto
	      Disarmtransaction()
	      Break
	   EndIf
	       
		dbSelectarea("SD1")
		dbSetOrder(1)
		dbSeek(xFilial("SD1")+cNumero+cSerie)
		
		dbSelectarea("VEC")
		dbSetOrder(4)
		dbSeek(xFilial("VEC")+cNumero+cSerie)
		
		cStatus := "X"			
		If Upper( VEC->VEC_BALOFI ) $ "O/Y" 
			cStatus := "Y"
		EndIf
	
		cNumOsv := VEC->VEC_NUMOSV

		If nOpc == 2   // Devolucao	                 
			
			DbSelectArea("SD1")   
		
			Do While !Eof() .And. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE == xFilial("SD1")+cNumero+cSerie
		                            
				DbSelectarea("SB1")
				DbSetOrder(1)
				DbSeek( xFilial("SB1") + SD1->D1_COD )
					  
				DbSelectArea("VEC")
				
				RecLock("VEC", .T. )
				                         
		      VEC_FILIAL := xFilial("VEC")
		      VEC_NUMREL := GetSXENum("VEC","VEC_NUMREL")
		      ConfirmSx8()
		      VEC_NUMIDE := GetSXENum("VEC","VEC_NUMIDE")
		      ConfirmSx8()
		      VEC_NUMNFI := SD1->D1_DOC
		      VEC_SERNFI := SD1->D1_SERIE
		      VEC_NFIORI := cNumero
		      VEC_SERORI := cSerie
		      VEC_PECINT := SB1->B1_COD
		      VEC_CODMAR := VO1->VO1_CODMAR
		      VEC_TIPTEM := VOI->VOI_TIPTEM
		      VEC_MODVEI := VV1->VV1_MODVEI
		      VEC_DATVEN := dDataBase
		      VEC_GRUITE := SB1->B1_GRUPO
		      VEC_CODITE := SB1->B1_CODITE
		      VEC_QTDITE := SD1->D1_QUANT
		      VEC_VALBRU := SD1->D1_TOTAL
		      VEC_VALVDA := SD1->D1_TOTAL
		
		      VEC_VALICM := SD1->D1_VALICM
		      VEC_ALQICM := SD1->D1_PICM
		
		      VEC_BALOFI := cStatus // Devolucao
		
		      VEC_NUMOSV := cNumOsv
		
		      MsUnlock()
			      
				DbSelectArea("SD1")
				DbSkip()
			
			EndDo 
			
		Else
		
			DbSelectArea("VEC")
			
			Do While !Eof() .And. VEC->VEC_FILIAL+VEC->VEC_NUMNFI+VEC->VEC_SERNFI == xFilial("VEC")+cNumero+cSerie
				  
				If Upper( VEC->VEC_BALOFI ) $ "X/Y"        
				     
					RecLock("VEC",.f.,.t.)     	                       					
				   dbdelete()
				   MsUnlock()
				   WriteSx2("VEC")
	          
				EndIf
				
				DbSelectArea("VEC")
				DbSkip()
	
			EndDo			
		
	   EndIf
	Else
      lMsErroAuto := .T.
      Disarmtransaction()
      Break
	EndIf

End transaction

If lMsErroAuto .AND.  Len(aItem) # 0 
	MostraErro()     
	lMserroAuto := .f.
EndIf
lMsHelpAuto := .t. 


Return( !lMsErroAuto ) 
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_VALOM24ºAutor  ³Fabio               º Data ³  09/13/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida quantidade                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/               
Function FS_VALOM240()

If M->D2_QTDDEV+TMP->D2_QTDJDE > TMP->D2_QUANT

	Help(" ",1,"DEVREQPECA")	
     
	Return( .F. )   
   
EndIf   
                      
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OFM240LEG ºAutor  ³Fabio               º Data ³  09/18/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Legenda                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    
Function OFM240LEG()
BrwLegenda(STR0001,STR0009,{{"BR_VERDE",STR0012},{"BR_VERMELHO",STR0013}})
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PESQOM240 ºAutor  ³Ricardo Farinelli   º Data ³  28/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Substitui o AxPesq                                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao de Concessionarias                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PesqOM240()

Local oDlgPesq
Local nOpcao

Private oTipMov  	
Private oDoc
Private oSerie
Private cDoc := Criavar("F2_DOC",.F.)
Private cSerie := Criavar("F2_SERIE",.F.)
Private cTipMov:= " "

DEFINE MSDIALOG oDlgPesq TITLE OemToAnsi(STR0018) From 3,0 to 7,70 of oMainWnd //Pesquisa Documento
	                 
	@ 003,001 TO 031,230 LABEL '' OF oDlgPesq PIXEL
	@ 013.5,005 SAY Oemtoansi(STR0019) Of oDlgPesq Pixel Size 38,9   //Entrada/Saida
	@ 013,050 MSGET oTipMov Var cTipMov Pict "@!" Of oDlgPesq Pixel Size 15,9
	@ 013.5,070 SAY Oemtoansi(STR0020) Of oDlgPesq Pixel Size 38,9  //Documento
	@ 013,105 MSGET oDoc Var cDoc Pict "@!" Of oDlgPesq Pixel Size 38,9
	@ 013.5,150 SAY Oemtoansi(STR0021) Of oDlgPesq Pixel Size 15,9  //Serie
	@ 013,170 MSGET oSerie Var cSerie Pict "@!" Of oDlgPesq Pixel Size 15,9

   DEFINE SBUTTON FROM 005,240 TYPE 1 ACTION (nOpcao := 1,oDlgPesq:End()) ENABLE OF oDlgPesq
   DEFINE SBUTTON FROM 018,240 TYPE 2 ACTION (nOpcao := 2,oDlgPesq:End()) ENABLE OF oDlgPesq

ACTIVATE MSDIALOG oDlgPesq CENTER 

//If nOpcao == 1 
//   If !TRB->(DBseek(xFilial("SD1")+cTipMov+cDoc+cSerie))
//      Help(1,,"REGNOIS")
//   Endif  
//Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ValidPerg³ Autor ³ ANDRE                 ³ Data ³ 10/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida as perguntas do parametros                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function ValidPerg(cPerg)

Local i,j
Local _sAlias := Alias()
Local aRegs   := {}

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,len(SX1->X1_GRUPO))
aAdd(aRegs,{cPerg,"01","Tipo de Movimento","","","mv_ch1","N", 01,0,0,"C","NaoVazio()","mv_par01","Devolucoes","","","","","Vendas","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Data Inicial"     ,"","","mv_ch2","D", 08,0,0,"G",          "","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Data Final"       ,"","","mv_ch3","D", 08,0,0,"G",          "","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !DbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			EndIf
		Next
		MsUnlock()
	EndIf
Next
                           
&& Exclui duplicidade
dbSelectArea("SX1")
dbSetOrder(1)
If DbSeek(cPerg)

	cRegOld := ""
	Do While !SX1->( Eof() ) .And. SX1->X1_GRUPO == cPerg
	           
		If cRegOld == SX1->X1_GRUPO+SX1->X1_ORDEM

			RecLock("SX1",.F.,.T.)
		   dbdelete()
			MsUnLock()
			                                  
		EndIf

		cRegOld := SX1->X1_GRUPO+SX1->X1_ORDEM
		
		dbSelectArea("SX1")
		DbSkip()

	EndDo

EndIf   

DbSelectArea(_sAlias)

Return

Static Function MenuDef()
Local aRotina := {{OemToAnsi(STR0002),"PesqOM240" ,0,2},;
                  {OemToAnsi(STR0003),"DevPecNF"  ,0,3},;
                  {OemToAnsi(STR0004),"DevPecNF"  ,0,5}}
Return aRotina

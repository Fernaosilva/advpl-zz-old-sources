// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 007    º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "protheus.ch"
#include "topconn.ch"
#include "fileio.ch"
#include "OFINJD14.ch"
#include "MSGRAPHI.CH"

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | OFINJD14   | Autor | Luis Delorme          | Data | 19/08/13 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Consulta de Nível de Atendimento John Deere                  |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OFINJD14()
//
Local nCntFor
Local aObjects 	:= {}
Local aSizeAut	:= MsAdvSize(.t.)

Private oFnt3 := TFont():New( "Arial", , 14,.t. )
Private oVerm    := LoadBitmap( GetResources() , "BR_VERMELHO" )	// Pedido
Private oVerd    := LoadBitmap( GetResources() , "BR_VERDE" ) 	// Reservados
Private lNewGrpDPM := (SBM->(FieldPos('BM_VAIDPM')) > 0)
Private cMarcas := ""
cQryAl001 := GetNextAlias()
cQuery := "SELECT B1_COD FROM " + RetSqlName("SB1")
cQuery += " WHERE B1_FILIAL ='" + xFilial("SB1")+ "' AND"
cQuery += " LEFT(B1_COD,4) = 'TS00' AND  D_E_L_E_T_=' '"
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryAl001, .F., .T. )

aVet := {}

while !((cQryAl001)->(eof()))
	aAdd( aVet, (cQryAl001)->(B1_COD) )
	(cQryAl001)->(DBSkip())
enddo

AAdd( aObjects, { 0,	60, .T., .F. } )
AAdd( aObjects, { 0,	60, .T., .F. } )
AAdd( aObjects, { 0,	00, .T., .T. } )

aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ],aSizeAut[ 3 ] ,aSizeAut[ 4 ], 3, 3 }	// Tamanho total da tela
aPosObj := MsObjSize( aInfo, aObjects ) 										// Monta objetos conforme especificacoes

oDlgXX001 := MSDIALOG() :New(aSizeAut[7],0,aSizeAut[6],aSizeAut[5],STR0001,,,,128,,,,,.t.)
// oDlgXX001:bInit := {|| EnchoiceBar(oDlgXX001, { || FS_APLICA() } , { || oDlgXX001:End()  },,{} )}
oDlgXX001:lCentered := .F.

oPanel1 := TPanel():New(aPosObj[1,1] ,aPosObj[1,2],"",oDlgXX001,NIL,.T.,.F.,NIL,NIL,aPosObj[1,4] - aPosObj[1,2], aPosObj[1,3] - aPosObj[1,1],.T.,.F.)
oPanel2 := TPanel():New(aPosObj[2,1] ,aPosObj[2,2],"",oDlgXX001,NIL,.T.,.F.,NIL,NIL,aPosObj[2,4] - aPosObj[1,2], aPosObj[2,3] - aPosObj[2,1],.T.,.F.)

nLarg4 = (aPosObj[1,4] - 6) / 4
nLarg2 = (aPosObj[1,4] - 6) / 2
nLarg1 = (aPosObj[1,4] - 6)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
aPosObj1 := {}
aAdd(aPosObj1,{3,3         , aPosObj[1,3] - aPosObj[1,1] - 6 , nLarg4  })
aAdd(aPosObj1,{3,nLarg4    , aPosObj[1,3] - aPosObj[1,1] - 6 , nLarg4 * 3 })
oPanel1_1 := TPanel():New(aPosObj1[1,1] ,aPosObj1[1,2],"",oPanel1,NIL,.T.,.F.,NIL,NIL,aPosObj1[1,4],aPosObj1[1,3],.T.,.F.)
oPanel1_2 := TPanel():New(aPosObj1[2,1] ,aPosObj1[2,2],"",oPanel1,NIL,.T.,.F.,NIL,NIL,aPosObj1[2,4],aPosObj1[2,3],.T.,.F.)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
dDatIni := stod(STRZERO(Year(ddatabase),4) + STRZERO(Month(ddatabase),2) + "01")
dDatFim := dDatabase
nLin := aPosObj1[1,3] / 4
oSay01 := TSay():New(  3 ,3,{|| STR0002 },oPanel1_1,,oFnt3,,,,.t.,CLR_BLACK,,120,8)
@3 , aPosObj1[1,4] / 2 MSGET oDatIni VAR dDatIni PICTURE "@D" SIZE aPosObj1[1,4] / 2 - 4 ,8 PIXEL OF oPanel1_1
oSay01 := TSay():New(nLin ,3,{|| STR0003 },oPanel1_1,,oFnt3,,,,.t.,CLR_BLACK,,120,8)
@ nLin , aPosObj1[1,4] / 2 MSGET oDatFim VAR dDatFim PICTURE "@D" SIZE aPosObj1[1,4] / 2 - 4 ,8 PIXEL OF oPanel1_1
@ nLin*2,3 BUTTON oSalvar PROMPT STR0004 OF oPanel1_1 SIZE aPosObj1[1,4] - 8 ,10 PIXEL ACTION ( FS_APLICA() ) 
@ nLin*3,3 BUTTON oSalvar2 PROMPT STR0027 OF oPanel1_1 SIZE aPosObj1[1,4] - 8 ,10 PIXEL ACTION ( oDlgXX001:End() ) 
/////////////////////////////////////////////////////////////////////////////////////////////////////////
nCel := ((aPosObj1[2,4])-10) / 4
aSM0       := FS_Filiais()
@ 0,0 LISTBOX oLbEmp FIELDS HEADER " ",STR0005,STR0010 COLSIZES 10,nCel*1,nCel*3 SIZE aPosObj1[2,4]-3,aPosObj1[2,3] OF oPanel1_2 ;
ON DBLCLICK (aSM0[oLbEmp:nAt,1] := !aSM0[oLbEmp:nAt,1]) PIXEL
oLbEmp:SetArray(aSM0)
oLbEmp:bLine := { || { IIF(aSM0[oLbEmp:nAt,01],oVerd,oVerm) , aSM0[oLbEmp:nAt,02] , aSM0[oLbEmp:nAt,03] }}
lMarcarEmp := .f.
oLbEmp:bHeaderClick := { |oObj,nCol| IIf( nCol == 1 , ( lMarcarEmp := !lMarcarEmp , aEval( aSM0 , { |x| x[1] := lMarcarEmp } ) ) ,Nil) , oLbEmp:Refresh() }
/////////////////////////////////////////////////////////////////////////////////////////////////////////
aPosObj2 := {}
aAdd(aPosObj2,{3,3         , aPosObj[2][3] - aPosObj[2][1] - 6 , nLarg2 })
aAdd(aPosObj2,{3,nLarg2    , aPosObj[2][3] - aPosObj[2][1] - 6 , nLarg2 })
oPanel2_1 := TPanel():New(aPosObj2[1,1] ,aPosObj2[1,2],"",oPanel2,NIL,.T.,.F.,NIL,NIL,aPosObj2[1,4],aPosObj2[1,3],.T.,.F.)
oPanel2_2 := TPanel():New(aPosObj2[2,1] ,aPosObj2[2,2],"",oPanel2,NIL,.T.,.F.,NIL,NIL,aPosObj2[2,4],aPosObj2[2,3],.T.,.F.)
oSay01 := TSay():New(3,3,{|| STR0006 },oPanel2_1,,oFnt3,,,,.t.,CLR_BLACK,,120,8)
oSay01 := TSay():New(3,3,{|| STR0007 },oPanel2_2,,oFnt3,,,,.t.,CLR_BLACK,,120,8)
/////////////////////////////////////////////////////////////////////////////////////////////////////////
nCel := ((aPosObj1[2,4])-10) / 4
aVE1 := FS_Marcas()
@ 0,0 LISTBOX oLbMar FIELDS HEADER " ",STR0005,STR0006;
COLSIZES 10,nCel*1,nCel*3 SIZE aPosObj2[1,4]-3,aPosObj2[1,3] OF oPanel2_1;
ON DBLCLICK (aVE1[oLbMar:nAt,1] := !aVE1[oLbMar:nAt,1], FS_REFSBM())  PIXEL
oLbMar:SetArray(aVE1)
oLbMar:bLine := { || { IIF(aVE1[oLbMar:nAt,01],oVerd,oVerm) , aVE1[oLbMar:nAt,02] , aVE1[oLbMar:nAt,03] }}
lMarcarMar := .f.
oLbMar:bHeaderClick := { |oObj,nCol| IIf( nCol == 1 , ( lMarcarMar := !lMarcarMar , aEval( aVE1 , { |x| x[1] := lMarcarMar } ) ) ,Nil) , oLbMar:Refresh(),FS_REFSBM() }
/////////////////////////////////////////////////////////////////////////////////////////////////////////
nCel := ((aPosObj1[2,4])-10) / 4
aSBM := {{.f.,"",""}}
@ 0,0 LISTBOX oLbGru FIELDS HEADER " ",STR0005,STR0007;
COLSIZES 10,nCel*1,nCel*3 SIZE aPosObj2[2,4]-3,aPosObj2[2,3] OF oPanel2_2 ;
ON DBLCLICK (aSBM[oLbGru:nAt,1] := !aSBM[oLbGru:nAt,1]) PIXEL
oLbGru:SetArray(aSBM)
oLbGru:bLine := { || { IIF(aSBM[oLbGru:nAt,01],oVerd,oVerm) , aSBM[oLbGru:nAt,02] , aSBM[oLbGru:nAt,03] }}
lMarcarGru := .f.
oLbGru:bHeaderClick := { |oObj,nCol| IIf( nCol == 1 , ( lMarcarGru := !lMarcarGru , aEval( aSBM , { |x| x[1] := lMarcarGru } ) ) ,Nil) , oLbGru:Refresh() }
/////////////////////////////////////////////////////////////////////////////////////////////////////////

nCel := (aPosObj[3,4]-10)/3
nCel16 := (aPosObj[3,4]-10)/16
nCel17 := (aPosObj[3,4]-10)/17
//
aNivAte := {{" ",0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}}
aNivAteP := {{" ",0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}}
//
aTitulo = { STR0001,STR0008,STR0009 }
 
oFoldX001 := TFolder():New(aPosObj[3,1],aPosObj[3,2],aTitulo,{}, oDlgXX001,,,,.t.,.f.,aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1])
// oFoldX001:bSetOption := { |x| MsgInfo("Aqui") }
oFoldX001:SetOption(1)

@ 0,0 LISTBOX oLbNivAte FIELDS HEADER STR0010,STR0011, STR0012,STR0013,STR0014,STR0015,STR0016, STR0012,STR0013,STR0014,STR0015,STR0017, STR0012,STR0013,STR0014,STR0015 ;
COLSIZES nCel16,nCel16,nCel16,nCel16,nCel16,nCel16,nCel16,nCel16,nCel16,nCel16,nCel16,nCel16,nCel16,nCel16,nCel16,nCel16 SIZE aPosObj[3,4] - aPosObj[3,2] - 1 ,aPosObj[3,3]-aPosObj[3,1]-14 OF oFoldX001:aDialogs[1] ; 
ON CHANGE ( FS_GRAFICO() ) PIXEL 
oLbNivAte:SetArray(aNivAte)
oLbNivAte:bLine := { || { aNivAte[oLbNivAte:nAt,01] , ; //empresa
Transform(aNivAte[oLbNivAte:nAt,02],"@E 9999999"), ; //HITS B
Transform(aNivAte[oLbNivAte:nAt,03]*100,"@E 999.99%"), ; // IMED
Transform(aNivAte[oLbNivAte:nAt,04]*100,"@E 999.99%"), ; // 8
Transform(aNivAte[oLbNivAte:nAt,05]*100,"@E 999.99%"), ; // 8D
Transform(aNivAte[oLbNivAte:nAt,06]*100,"@E 999.99%"), ; // 24
Transform(aNivAte[oLbNivAte:nAt,07],"@E 9999999"), ;
Transform(aNivAte[oLbNivAte:nAt,08]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,09]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,10]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,11]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,12],"@E 9999999"), ;
Transform(aNivAte[oLbNivAte:nAt,13]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,14]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,15]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,16]*100,"@E 999.99%") }}

@ 0,0 LISTBOX oLbNivAte2 FIELDS HEADER STR0018,STR0011, STR0012,STR0013,STR0014,STR0014,STR0016, STR0012,STR0013,STR0014,STR0014,STR0017, STR0012,STR0013,STR0014,STR0014 ;
COLSIZES nCel17 * 2,nCel17,nCel17,nCel17,nCel17,nCel17,nCel17,nCel17,nCel17,nCel17,nCel17,nCel17,nCel17,nCel17,nCel17,nCel17 SIZE aPosObj[3,4] - aPosObj[3,2] - 1 ,aPosObj[3,3]-aPosObj[3,1]-14 OF oFoldX001:aDialogs[3] 
// ON CHANGE ( FS_GRAFICO() ) PIXEL 
oLbNivAte2:SetArray(aNivAteP)
oLbNivAte2:bLine := { || { aNivAteP[oLbNivAte2:nAt,01] , ;
Transform(aNivAteP[oLbNivAte2:nAt,02],"@E 9999999"), ;
Transform(aNivAteP[oLbNivAte2:nAt,03]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,04]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,05]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,06]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,07],"@E 9999999"), ;
Transform(aNivAteP[oLbNivAte2:nAt,08]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,09]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,10]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,11]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,12],"@E 9999999"), ;
Transform(aNivAteP[oLbNivAte2:nAt,13]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,14]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,15]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,16]*100,"@E 999.99%") }}


oPanel3_21 := TPanel():New(3 ,3,"",oFoldX001:aDialogs[2],NIL,.T.,.F.,NIL,NIL,nCel, aPosObj[3,3] - aPosObj[3,1] - 15 ,.T.,.F.)
oPanel3_22 := TPanel():New(3 ,3 + nCel,"",oFoldX001:aDialogs[2],NIL,.T.,.F.,NIL,NIL,nCel, aPosObj[3,3] - aPosObj[3,1] - 15,.T.,.F.)
oPanel3_23 := TPanel():New(3 ,3 + nCel * 2,"",oFoldX001:aDialogs[2],NIL,.T.,.F.,NIL,NIL,nCel, aPosObj[3,3] - aPosObj[3,1] - 15,.T.,.F.)

oDlgXX001:Activate()
//
return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Funcao    | FS_Filiais | Autor |  Manoel		          | Data | 13/09/13 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descricao | Retorna as Filiais da Empresa                                |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_Filiais()
Local nCntFor := 0
Local aSM0_1  := FWLoadSM0()
Local aSM0_2  := {}

For nCntFor := 1 to Len(aSM0_1)
	If aSM0_1[nCntFor,SM0_GRPEMP] == cEmpAnt
		aadd(aSM0_2,{.f., aSM0_1[nCntFor,SM0_CODFIL], aSM0_1[nCntFor,SM0_NOMRED]})
	Endif
Next

Return(aSM0_2)
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Funcao    | FS_Marcas  | Autor |  Manoel		          | Data | 13/09/13 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descricao | Retorna as Marcas  da Empresa                                |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_Marcas()
Local aRet  := {}
DBSelectArea("VE1")
DBSetOrder(1)
DbSeek(xFilial('VE1'))
while !eof() .AND. VE1->VE1_FILIAL == xFilial('VE1')
	aAdd( aRet, {.f.,VE1->VE1_CODMAR, VE1->VE1_DESMAR})
	DBSkip()
enddo
if Empty(aRet)
	aAdd(aRet, {.f.,'Nenhuma', 'Nenhuma'})
endif
Return(aRet)

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Funcao    | FS_REFSBM  | Autor |  Manoel		          | Data | 13/09/13 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descricao | Retorna os grupos de peças das marcas                        |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_REFSBM()
//
Local nCntFor
//
cMarcas := "("
For nCntFor := 1 to Len(aVE1)
	if aVE1[nCntFor,1]
		cMarcas += "'"+aVE1[nCntFor,2]+"',"
	endif
next
if cMarcas == "("
	aSBM := {{.f.,"",""}}
else
	cMarcas = Left(cMarcas,Len(cMarcas)-1)
	cMarcas += ")"
	cQryAl001 := GetNextAlias()
	cQuery := "SELECT BM_GRUPO, BM_DESC FROM " + RetSqlName("SBM")
	cQuery += " WHERE BM_FILIAL ='" + xFilial("SBM")+ "' AND"
	cQuery += " BM_CODMAR IN " + cMarcas + " AND"
	cQuery += " D_E_L_E_T_=' '"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryAl001, .F., .T. )
	aSBM := {}
	while !((cQryAl001)->(eof()))
	 	aAdd(aSBM,{.f.,(cQryAl001)->(BM_GRUPO), (cQryAl001)->(BM_DESC)})
		(cQryAl001)->(DBSkip())
	enddo
	(cQryAl001)->(dbCloseArea())
	if Len(aSBM) == 0
		aSBM := {{.f.,"",""}}
	endif
endif

oLbGru:SetArray(aSBM)
oLbGru:bLine := { || { IIF(aSBM[oLbGru:nAt,01],oVerd,oVerm) , aSBM[oLbGru:nAt,02] , aSBM[oLbGru:nAt,03] }}
oLbGru:Refresh()

Return
/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Funcao    | FS_APLICA  | Autor |  Luis Delorme         | Data | 13/09/13 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descricao | Monta resultados das consultas (tabelas e gráficos)          |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Veiculos                                                     |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_APLICA()
Local nCntFor

If lNewGrpDPM
	cGrupos := "(SELECT BM_GRUPO FROM "+RetSqlName('SBM')+" WHERE BM_FILIAL = '"+xFilial('SBM')+"' AND BM_VAIDPM = '1' AND D_E_L_E_T_ = ' ')"
Else
	cGrupos := "("
	For nCntFor := 1 to Len(aSBM)
		if aSBM[nCntFor,1]
			cGrupos += "'"+aSBM[nCntFor,2]+"',"
		endif
	next
	if cGrupos == "("
		return
	endif

	cGrupos = Left(cGrupos,Len(cGrupos)-1)
	cGrupos += ")"
Endif 
//
cFiliais := "("
For nCntFor := 1 to Len(aSM0)
	if aSM0[nCntFor,1]
		cFiliais += "'"+aSM0[nCntFor,2]+"',"
	endif
next
if cFiliais == "("
	return
endif

cFiliais = Left(cFiliais,Len(cFiliais)-1)
cFiliais += ")"
//
cQryAl001 := GetNextAlias()   //VQ3_ANO, VQ3_MES, VQ3_DIA, 
cQuery := "SELECT VQ3_FILIAL, SUM(VQ3_HIPERB) VDPERB, SUM(VQ3_HITSB) HITSB, SUM(VQ3_IMEDB) IMEDB, SUM(VQ3_8HRDB) HRDB8, SUM(VQ3_8HROB) HROB8,"
cQuery += "SUM(VQ3_24HRB) HRB24, SUM(VQ3_HITSO) HITSO, SUM(VQ3_IMEDO) IMEDO, SUM(VQ3_8HRDO) HRDO8, SUM(VQ3_8HROO) HROO8, SUM(VQ3_24HRO) HRO24, "
cQuery += "SUM(VQ3_HITSI) HITSI, SUM(VQ3_IMEDI) IMEDI, SUM(VQ3_8HRDI) HRDI8, SUM(VQ3_8HROI) HROI8, SUM(VQ3_24HRI) HRI24 "
cQuery += " FROM " + RetSQLName("VQ3") + " VQ3 "
cQuery += " INNER JOIN "+ RetSQLName("SB1") + " SB1 ON"
cQuery += "       VQ3_PRODUT = B1_COD AND"
cQuery += "       B1_FILIAL = '"+xFilial("SB1")+ "' AND"
cQuery += "       B1_GRUPO IN " + cGrupos
cQuery += "       JOIN " + RetSQLName("SBM") + " SBM ON BM_FILIAL = '"+xFilial('SBM')+"' AND BM_GRUPO = B1_GRUPO AND SBM.D_E_L_E_T_ = ' ' " + IIF(Empty(cMarcas) .OR. ALLTRIM(cMarcas) == "(", "", " AND BM_CODMAR IN "+cMarcas)
cQuery += " WHERE (VQ3_ANO " + FG_CONVSQL("CONCATENA") + " VQ3_MES " + FG_CONVSQL("CONCATENA") + " VQ3_DIA) >= '" + dtos(dDatIni) + "' AND"
cQuery += "       (VQ3_ANO " + FG_CONVSQL("CONCATENA") + " VQ3_MES " + FG_CONVSQL("CONCATENA") + " VQ3_DIA) <= '" + dtos(dDatFim) + "' AND"
cQuery += "       VQ3_FILIAL IN " +cFiliais
cQuery += " GROUP BY VQ3_FILIAL ORDER BY VQ3_FILIAL"

cQryAl002 := GetNextAlias()   
cQuery2 := "SELECT B1_GRUPO, B1_CODITE, SUM(VQ3_HITSB) HITSB, SUM(VQ3_IMEDB) IMEDB, SUM(VQ3_8HRDB) HRDB8, SUM(VQ3_8HROB) HROB8,"
cQuery2 += "SUM(VQ3_24HRB) HRB24, SUM(VQ3_HITSO) HITSO, SUM(VQ3_IMEDO) IMEDO, SUM(VQ3_8HRDO) HRDO8, SUM(VQ3_8HROO) HROO8, SUM(VQ3_24HRO) HRO24, "
cQuery2 += "SUM(VQ3_HITSI) HITSI, SUM(VQ3_IMEDI) IMEDI, SUM(VQ3_8HRDI) HRDI8, SUM(VQ3_8HROI) HROI8, SUM(VQ3_24HRI) HRI24 "
cQuery2 += " FROM " + RetSQLName("VQ3") + " VQ3 "
cQuery2 += " INNER JOIN "+ RetSQLName("SB1") + " SB1 ON"
cQuery2 += "       VQ3_PRODUT = B1_COD AND"
cQuery2 += "       B1_FILIAL = '"+xFilial("SB1")+ "' AND"
cQuery2 += "       B1_GRUPO IN " + cGrupos
cQuery2 += "       JOIN " + RetSQLName("SBM") + " SBM ON BM_FILIAL = '"+xFilial('SBM')+"' AND BM_GRUPO = B1_GRUPO AND SBM.D_E_L_E_T_ = ' ' " + IIF(Empty(cMarcas) .OR. ALLTRIM(cMarcas) == "(", "", " AND BM_CODMAR IN "+cMarcas)
cQuery2 += " WHERE (VQ3_ANO " + FG_CONVSQL("CONCATENA") + " VQ3_MES " + FG_CONVSQL("CONCATENA") + " VQ3_DIA) >= '" + dtos(dDatIni) + "' AND"
cQuery2 += "       (VQ3_ANO " + FG_CONVSQL("CONCATENA") + " VQ3_MES " + FG_CONVSQL("CONCATENA") + " VQ3_DIA) <= '" + dtos(dDatFim) + "' AND"
cQuery2 += "       VQ3_FILIAL IN " +cFiliais
cQuery2 += " GROUP BY B1_GRUPO, B1_CODITE ORDER BY B1_GRUPO, B1_CODITE "

dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryAl001, .F., .T. )
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery2 ), cQryAl002, .F., .T. )

aTotal := {STR0018,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
nVPerdB := 0
nVPerdO := 0
aNivAte := {}
while !((cQryAl001)->(eof()))
	aNiv := {}
	aAdd(aNiv, (cQryAl001)->(VQ3_FILIAL) ) 

	aAdd(aNiv, ( (cQryAl001)->(HITSB)+(cQryAl001)->(VDPERB)))
	aAdd(aNiv, ((cQryAl001)->(IMEDB)) / ((cQryAl001)->(HITSB)+(cQryAl001)->(VDPERB)))
	aAdd(aNiv, ((cQryAl001)->(HRDB8)) / ((cQryAl001)->(HITSB)+(cQryAl001)->(VDPERB)))
	aAdd(aNiv, ((cQryAl001)->(HROB8)) / ((cQryAl001)->(HITSB)+(cQryAl001)->(VDPERB)))
	aAdd(aNiv, ((cQryAl001)->(HRB24)) / ((cQryAl001)->(HITSB)+(cQryAl001)->(VDPERB)))
   
	aAdd(aNiv, ((cQryAl001)->(HITSO)) )
	aAdd(aNiv, ((cQryAl001)->(IMEDO)) / ((cQryAl001)->(HITSO)))
	aAdd(aNiv, ((cQryAl001)->(HRDO8)) / ((cQryAl001)->(HITSO)))
	aAdd(aNiv, ((cQryAl001)->(HROO8)) / ((cQryAl001)->(HITSO)))
	aAdd(aNiv, ((cQryAl001)->(HRO24)) / ((cQryAl001)->(HITSO)))
	
	nImedB := aNiv[2] * aNiv[3] / 100
	nImedO := aNiv[7] * aNiv[8] / 100
	  
	aAdd(aNiv, aNiv[2] + aNiv[7] )
	aAdd(aNiv, 100 *  (nImedB + nImedO) / (aNiv[2] + aNiv[7]) )
	aAdd(aNiv, 0 )
	aAdd(aNiv, 0 )
	aAdd(aNiv, 0 )
	
	aTotal[2] += aNiv[2]
	aTotal[3] += nImedB
	aTotal[4] += 0
	aTotal[5] += 0
	aTotal[6] += 0
	aTotal[7] += aNiv[7]
	aTotal[8] += nImedO
	aTotal[9] += 0
	aTotal[10] += 0
	aTotal[11] += 0
	aTotal[12] += aNiv[2] + aNiv[7]
	aTotal[13] += (nImedB + nImedO)
	aTotal[14] += 0
	aTotal[15] += 0
	aTotal[16] += 0

//	nVPerdO += (cQryAl001)->(VDPERB)

/*	aAdd(aNiv, ((cQryAl001)->(HITSI)) )
	aAdd(aNiv, ((cQryAl001)->(IMEDI)) / ((cQryAl001)->(HITSI)))
	aAdd(aNiv, ((cQryAl001)->(HRDI8)) / ((cQryAl001)->(HITSI)))
	aAdd(aNiv, ((cQryAl001)->(HROI8)) / ((cQryAl001)->(HITSI)))
	aAdd(aNiv, ((cQryAl001)->(HRI24)) / ((cQryAl001)->(HITSI)))
*/	
	aAdd(aNivAte, aNiv)
	(cQryAl001)->(DBSkip())
enddo  

aTotal[3] = 100 * aTotal[3] / aTotal[2]

aTotal[8] = 100 * aTotal[8] / aTotal[7]

aTotal[13] = 100 * aTotal[13] / aTotal[12] 

aAdd(aNivAte, aTotal)


aNivAteP := {}
while !((cQryAl002)->(eof()))
	aNiv := {}
	aAdd(aNiv, (cQryAl002)->(B1_GRUPO) + " " +(cQryAl002)->(B1_CODITE)  )

	aAdd(aNiv, (cQryAl002)->(HITSB) )
	aAdd(aNiv, ((cQryAl002)->(IMEDB)) / ((cQryAl002)->(HITSB)))
	aAdd(aNiv, ((cQryAl002)->(HRDB8)) / ((cQryAl002)->(HITSB)))
	aAdd(aNiv, ((cQryAl002)->(HROB8)) / ((cQryAl002)->(HITSB)))
	aAdd(aNiv, ((cQryAl002)->(HRB24)) / ((cQryAl002)->(HITSB)))
   
	aAdd(aNiv, ((cQryAl002)->(HITSO)) )
	aAdd(aNiv, ((cQryAl002)->(IMEDO)) / ((cQryAl002)->(HITSO)))
	aAdd(aNiv, ((cQryAl002)->(HRDO8)) / ((cQryAl002)->(HITSO)))
	aAdd(aNiv, ((cQryAl002)->(HROO8)) / ((cQryAl002)->(HITSO)))
	aAdd(aNiv, ((cQryAl002)->(HRO24)) / ((cQryAl002)->(HITSO)))

	aAdd(aNiv, ((cQryAl002)->(HITSI)) )
	aAdd(aNiv, ((cQryAl002)->(IMEDI)) / ((cQryAl002)->(HITSI)))
	aAdd(aNiv, ((cQryAl002)->(HRDI8)) / ((cQryAl002)->(HITSI)))
	aAdd(aNiv, ((cQryAl002)->(HROI8)) / ((cQryAl002)->(HITSI)))
	aAdd(aNiv, ((cQryAl002)->(HRI24)) / ((cQryAl002)->(HITSI)))
	
	aAdd(aNivAteP, aNiv)
	(cQryAl002)->(DBSkip())
enddo


if Len(aNivAte) == 0
	aNivAte := {{" ",0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}}
endif 

if Len(aNivAteP) == 0
	aNivAteP := {{" ",0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}}
endif

aSort(aNivAteP,,,{|x,y| x[2] > y[2] })

(cQryAl001)->(dbCloseArea())
(cQryAl002)->(dbCloseArea())

oLbNivAte:SetArray(aNivAte)
oLbNivAte:bLine := { || { aNivAte[oLbNivAte:nAt,01] , ;
Transform(aNivAte[oLbNivAte:nAt,02],"@E 9999999"), ;
Transform(aNivAte[oLbNivAte:nAt,03]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,04]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,05]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,06]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,07],"@E 9999999"), ;
Transform(aNivAte[oLbNivAte:nAt,08]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,09]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,10]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,11]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,12],"@E 9999999"), ;
Transform(aNivAte[oLbNivAte:nAt,13]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,14]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,15]*100,"@E 999.99%"), ;
Transform(aNivAte[oLbNivAte:nAt,16]*100,"@E 999.99%") }}
oLbNivAte:Refresh()

oLbNivAte2:SetArray(aNivAteP)
oLbNivAte2:bLine := { || { aNivAteP[oLbNivAte2:nAt,01] , ;
Transform(aNivAteP[oLbNivAte2:nAt,02],"@E 9999999"), ;
Transform(aNivAteP[oLbNivAte2:nAt,03]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,04]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,05]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,06]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,07],"@E 9999999"), ;
Transform(aNivAteP[oLbNivAte2:nAt,08]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,09]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,10]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,11]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,12],"@E 9999999"), ;
Transform(aNivAteP[oLbNivAte2:nAt,13]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,14]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,15]*100,"@E 999.99%"), ;
Transform(aNivAteP[oLbNivAte2:nAt,16]*100,"@E 999.99%") }}
oLbNivAte2:Refresh()

FS_GRAFICO()

return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_GRAFICO ³ Autor ³ Luis Delorme        ³ Data ³ 19/09/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta os Gráficos                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_GRAFICO()

oGraphic1 := TMSGraphic():New( 3,3,oPanel3_21,,,RGB(239,239,239),(aPosObj[3,4]-10)/3,aPosObj[3,3] - aPosObj[3,1] - 15)
oGraphic1:SetMargins(2,6,6,6)
oGraphic1:SetLegenProp(GRP_SCRBOTTOM, CLR_LIGHTGRAY, GRP_AUTO,.T.)
oGraphic1:SetTitle(STR0001, STR0019, CLR_BLACK, A_CENTER, .f. )

oGraphic2 := TMSGraphic():New( 3,3,oPanel3_22,,,RGB(239,239,239),(aPosObj[3,4]-10)/3,aPosObj[3,3] - aPosObj[3,1] - 15)
oGraphic2:SetMargins(2,6,6,6)
oGraphic2:SetLegenProp(GRP_SCRBOTTOM, CLR_LIGHTGRAY, GRP_AUTO,.T.)             
oGraphic2:SetTitle(STR0001, STR0020, CLR_BLACK, A_CENTER, .f. )

oGraphic3 := TMSGraphic():New( 3,3,oPanel3_23,,,RGB(239,239,239),(aPosObj[3,4]-10)/3,aPosObj[3,3] - aPosObj[3,1] - 15)
oGraphic3:SetMargins(2,6,6,6)
oGraphic3:SetLegenProp(GRP_SCRBOTTOM, CLR_LIGHTGRAY, GRP_AUTO,.T.)
oGraphic3:SetTitle(STR0001, STR0021, CLR_BLACK, A_CENTER, .f. )

nSerie1 := oGraphic1:CreateSerie( GRP_PIE )
nSerie2 := oGraphic2:CreateSerie( GRP_PIE )
nSerie3 := oGraphic3:CreateSerie( GRP_PIE )

oGraphic1:Add(nSerie1, Round(aNivAte[oLbNivAte:nAt,3]*100,1), STR0022, CLR_HGREEN )
oGraphic1:Add(nSerie1, Round(aNivAte[oLbNivAte:nAt,4]*100,1), STR0023, CLR_GREEN )
oGraphic1:Add(nSerie1, Round(aNivAte[oLbNivAte:nAt,5]*100,1), STR0024, CLR_YELLOW )
oGraphic1:Add(nSerie1, Round(aNivAte[oLbNivAte:nAt,6]*100,1), STR0025, CLR_HCYAN )
oGraphic1:Add(nSerie1, Round((1 - aNivAte[oLbNivAte:nAt,3] - aNivAte[oLbNivAte:nAt,4] - aNivAte[oLbNivAte:nAt,5] - aNivAte[oLbNivAte:nAt,6]) *100,2), STR0026, CLR_RED )

oGraphic2:Add(nSerie2, Round(aNivAte[oLbNivAte:nAt,8]*100,1), STR0022, CLR_HGREEN )
oGraphic2:Add(nSerie2, Round(aNivAte[oLbNivAte:nAt,9]*100,1), STR0023, CLR_GREEN )
oGraphic2:Add(nSerie2, Round(aNivAte[oLbNivAte:nAt,10]*100,1), STR0024, CLR_YELLOW )
oGraphic2:Add(nSerie2, Round(aNivAte[oLbNivAte:nAt,11]*100,1), STR0025, CLR_HCYAN )
oGraphic2:Add(nSerie2, Round((1 - aNivAte[oLbNivAte:nAt,8] - aNivAte[oLbNivAte:nAt,9] - aNivAte[oLbNivAte:nAt,10] - aNivAte[oLbNivAte:nAt,11]) *100,2), STR0026, CLR_RED )

oGraphic3:Add(nSerie3, Round(aNivAte[oLbNivAte:nAt,13]*100,1), STR0022, CLR_HGREEN )
oGraphic3:Add(nSerie3, Round(aNivAte[oLbNivAte:nAt,14]*100,1), STR0023, CLR_GREEN )
oGraphic3:Add(nSerie3, Round(aNivAte[oLbNivAte:nAt,15]*100,1), STR0024, CLR_YELLOW )
oGraphic3:Add(nSerie3, Round(aNivAte[oLbNivAte:nAt,16]*100,1), STR0025, CLR_HCYAN )
oGraphic3:Add(nSerie3, Round((1 - aNivAte[oLbNivAte:nAt,13] - aNivAte[oLbNivAte:nAt,14] - aNivAte[oLbNivAte:nAt,15] - aNivAte[oLbNivAte:nAt,16]) *100,2), STR0026, CLR_RED )

Return

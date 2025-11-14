// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 010    º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "protheus.ch"
#include "topconn.ch"
#include "fileio.ch"  
#include "OFIXA021.CH"

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | OFIXA021   | Autor | Luis Delorme          | Data | 19/11/14 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Faturamento agrupado de orçamentos de Peças                  |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OFIXA021()

Local cDesc1  := STR0001
Local cDesc2  := STR0002
Local cDesc3  := STR0003
Local cQuery
Local nCntFor := .f.        
Local cAliasVS3 := "SQLVS3"
Local cAliasVEC := "SQLVEC"

Private cPerg    := "OFIXA021"
Private _cNomArq := "OFIXA021"
Private cCliente := ""
Private cTitulo  := STR0004
Private aSay := {}
Private aButton := {}
Private aTotais    := {}
Private cQryAl001

Private aOrcFat := {}
Private nImprRoman := 0

//Verifica se existe o paramentro 2 da pergunta OF011F12
If ( SX1->( DbSeek( PadR("OF011F12" , Len(SX1->X1_GRUPO) ) + "02" ) ) )
	Pergunte("OF011F12",.f.)
	nImprRoman := MV_PAR02
EndIf

INCLUI := .T. 

aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )
//
CriaSX1()
//
nOpc := 0
aAdd( aButton, { 5, .T., {|| Pergunte(cPerg,.T. )    }} )
aAdd( aButton, { 1, .T., {|| nOpc := 1, FechaBatch() }} )
aAdd( aButton, { 2, .T., {|| FechaBatch()            }} )
//
FormBatch( cTitulo, aSay, aButton )
//
If nOpc <> 1
	Return
Endif
//

Pergunte(cPerg,.f.) 

cQryAl001 := GetNextAlias()

cQuery := "SELECT VS1_NUMORC, VS1_DATORC,VS1_VTOTNF, VS1_TIPORC FROM "+RetSQLName("VS1")+" VS1 "
cQuery += " WHERE VS1.VS1_FILIAL = '"+xFilial("VS1")+"'"
cQuery +=   " AND VS1.VS1_CLIFAT = '" + MV_PAR01 + "'"
cQuery +=   " AND VS1.VS1_LOJA = '" + MV_PAR02 + "'"
If !Empty(MV_PAR03) .and. !Empty(MV_PAR04)
	cQuery +=   " AND VS1.VS1_DATORC >= '" + Dtos(MV_PAR03) + "'"
	cQuery +=   " AND VS1.VS1_DATORC <= '" + Dtos(MV_PAR04) + "'"
Endif
If !Empty(MV_PAR05)
	cQuery +=   " AND VS1.VS1_CODVEN = '" + MV_PAR05 + "'"
Endif
cQuery +=   " AND VS1.VS1_TIPORC = '1' "
cQuery +=   " AND VS1.D_E_L_E_T_ = ' ' AND VS1.VS1_STATUS = 'F'"

dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryAl001, .F., .T. )
//
aIntCab := {}
aIntIte := {}
aAdd(aIntCab,{STR0005     ,"C",60,"@!"               }) 
aAdd(aIntCab,{STR0006     ,"C",60,"@!"               }) 
aAdd(aIntCab,{STR0007     ,"D",35,"@D"     })           
aAdd(aIntCab,{STR0008     ,"N",55,"@E 999,999,999.99"}) 


aAdd(aTotais,{STR0014,0,0}) // TOTAL GERAL
aAdd(aTotais,{STR0015,0,0}) // TOTAL SELECIONADO
                 
nPosVet := 1
while !((cQryAl001)->(eof()))
	
	aAdd(aIntIte,{;
	(cQryAl001)->(VS1_NUMORC),;
	(cQryAl001)->(VS1_TIPORC),;
	stod((cQryAl001)->(VS1_DATORC)),;
	(cQryAl001)->(VS1_VTOTNF) })                 

	// Ponto de entrada para inclusão de campo no listbox da tela  
	If ExistBlock("OX021TEL")
		ExecBlock("OX021TEL",.f.,.f.,{nPosVet,.f.})
	EndIf
	
	aTotais[1,2] ++
	aTotais[1,3] += (cQryAl001)->(VS1_VTOTNF)
//	aTotais[2,2] ++
//	aTotais[2,3] += 0//(cQryAl001)->(VS1_VTOTNF)   
	nPosVet++

	
	(cQryAl001)->(dbSkip())
enddo    

(cQryAl001)->(DBCloseArea())  


cNome := FM_SQL(" SELECT A1_NOME FROM " +RetSqlName('SA1')+ " WHERE A1_FILIAL = '"+xFilial("SA1")+"' AND A1_COD = '"+MV_PAR01+"' AND A1_LOJA = '"+MV_PAR02+"' AND D_E_L_E_T_ = ' ' ")
if OX021AGRU(MV_PAR01 , cTitulo , aIntCab , aIntIte , .f. , MV_PAR02 , cNome ) == 1
	
	aOrcs := {}
	
	for nCntFor := 1 to Len(aIntIte)
		if aIntIte[nCntFor,1]
			aAdd(aOrcs,aIntIte[nCntFor,2])
		endif
	next
	if LEN(aOrcs) <= 0
		MsgInfo(STR0026) //"Nenhum orçamentos selecionado para agrupar"
		OFIXA021()
		return
	endif
	nVerParFat := 2
	if OFIXX004("VS1",3,aOrcs)
		lAchou := .f.
		for nCntFor := 1 to Len(aOrcs)
			dbSelectArea("VS1")
			dbSetOrder(1)
			dbSeek(xFilial("VS1")+aOrcs[nCntFor])
			If VS1->VS1_STATUS == "X" // Orcamento Faturado    
				// Gravacao do VEC_NUMORC       

				if !lAchou
					cQuery := "SELECT VEC.R_E_C_N_O_ VECRECNO "
					cQuery += "FROM "
					cQuery += RetSqlName( "VEC" ) + " VEC "
					cQuery += "WHERE "
					cQuery += "VEC.VEC_FILIAL='"+ xFilial("VEC")+ "' AND VEC.VEC_NUMNFI = '"+VS1->VS1_NUMNFI+"' AND VEC.VEC_SERNFI = '"+VS1->VS1_SERNFI+"' AND "
					cQuery += "VEC.D_E_L_E_T_=' '"
					
					dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasVEC, .T., .T. )
					
					Do While !( cAliasVEC )->( Eof() )
						
						dbSelectArea("VEC")
						DBGoto(( cAliasVEC )->(VECRECNO))
						RecLock("VEC",.f.)
						VEC->VEC_NUMORC := ""
						MsUnLock()
						lAchou := .t.
						dbSelectArea(cAliasVEC)
						( cAliasVEC )->(dbSkip())
					Enddo
					(cAliasVEC)->(DBCloseArea())
				Endif
				
				cQuery := "SELECT VS3.VS3_GRUITE , VS3.VS3_CODITE , VS3.VS3_QTDITE , VS3.VS3_VALTOT "
				cQuery += "FROM "
				cQuery += RetSqlName( "VS3" ) + " VS3 "
				cQuery += "WHERE "
				cQuery += "VS3.VS3_FILIAL='"+ xFilial("VS3")+ "' AND VS3.VS3_NUMORC = '"+VS1->VS1_NUMORC+"' AND "
				cQuery += "VS3.D_E_L_E_T_=' '"
				
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasVS3, .T., .T. )
				
				Do While !( cAliasVS3 )->( Eof() )
					
					cQuery := "SELECT VEC.R_E_C_N_O_ VECRECNO "
					cQuery += "FROM "
					cQuery += RetSqlName( "VEC" ) + " VEC "
					cQuery += "WHERE "
					cQuery += "VEC.VEC_FILIAL='"+ xFilial("VEC")+ "' AND VEC.VEC_NUMNFI = '"+VS1->VS1_NUMNFI+"' AND VEC.VEC_SERNFI = '"+VS1->VS1_SERNFI+"' AND "
					cQuery += "VEC.VEC_GRUITE = '"+( cAliasVS3 )->VS3_GRUITE+"' AND VEC.VEC_CODITE = '"+( cAliasVS3 )->VS3_CODITE+"' AND VEC.VEC_QTDITE = "+Alltrim(str(( cAliasVS3 )->VS3_QTDITE))+" AND "
					cQuery += "VEC.VEC_VALVDA = "+Alltrim(str(( cAliasVS3 )->VS3_VALTOT))+" AND VEC.VEC_NUMORC = ' ' AND "
					cQuery += "VEC.D_E_L_E_T_=' '"
					nRecno := FM_SQL(cQuery)
					
					If nRecno > 0
						dbSelectArea("VEC")
						DBGoto(nRecno)     
						RecLock("VEC",.f.)
						VEC->VEC_NUMORC := VS1->VS1_NUMORC
						MsUnLock()
					Endif
					
					dbSelectArea(cAliasVS3)
					( cAliasVS3 )->(dbSkip())
					
				Enddo
				(cAliasVS3)->(DBCloseArea())
				dbSelectArea("VS1")
									
				OX001CEV("F",VS1->VS1_NUMORC,VS1->VS1_TIPORC) // Gerar CEV na Finalizacao do Orcamento ( Pos-Venda )
			endif
		next

		If nImprRoman == 2 .and. ExistBlock("ROMBALCAO")
			ExecBlock("ROMBALCAO",.f.,.f.,{VS1->VS1_SERNFI,VS1->VS1_NUMNFI})
		EndIf
		
		OFIXA021() // Chamar novamente a tela de parametro ao confirmar a rotina
	endif
Else
	if len(aIntIte) == 0 
		MsgInfo(STR0025)
	Endif
	OFIXA021() // Chamar novamente a tela de parametro ao cancelar a rotina
Endif
return

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | CriaSX1    | Autor |  Luis Delorme         | Data | 30/05/11 |##
##+----------+------------+-------+-----------------------+------+----------+##
###############################################################################
===============================================================================
*/
Static Function CriaSX1()
Local aSX1    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0
Local lSX1	  := .F.


dbSelectArea("SX1")
dbSetOrder(1)
cSX1 := left("OFIXA021"+space(10),len(SX1->X1_GRUPO))
if dbSeek(cSX1+"02")
	if SX3->X3_TAMANHO <> TamSX3("A1_LOJA")[1]
        RecLock("SX1",.F.,.T.)
   	    dbdelete()   
   		MsUnlock()
   	Endif
Endif   		

aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL"	,;
"X1_GSC"    ,"X1_VALID","X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02"  ,"X1_DEF02"  ,"X1_DEFSPA2"	,;
"X1_DEFENG2","X1_CNT02","X1_VAR03"  ,"X1_DEF03" ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04"  ,"X1_DEF04"  ,"X1_DEFSPA4"	,;
"X1_DEFENG4","X1_CNT04","X1_VAR05"  ,"X1_DEF05" ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3"     ,"X1_GRPSXG" ,"X1_PYME"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aAdd a Pergunta                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd(aSX1,{cPerg,"01",STR0009,"","","MV_CH1","C",TamSX3("A1_COD")[1],0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1","","S"})
aAdd(aSX1,{cPerg,"02",STR0010,   "","","MV_CH2","C",TamSX3("A1_LOJA")[1],0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})
aAdd(aSX1,{cPerg,"03",STR0011,   "","","MV_CH3","D",TamSX3("VS1_DATORC")[1],0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})
aAdd(aSX1,{cPerg,"04",STR0012,   "","","MV_CH4","D",TamSX3("VS1_DATORC")[1],0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})
aAdd(aSX1,{cPerg,"05",STR0024,   "","","MV_CH5","C",TamSX3("VS1_CODVEN")[1],0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA3","","S"})

ProcRegua(Len(aSX1))

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !Empty(aSX1[i][1])
		If !dbSeek(Left(Alltrim(aSX1[i,1])+SPACE(100),Len(SX1->X1_GRUPO))+aSX1[i,2])
			lSX1 := .T.
			RecLock("SX1",.T.)
			
			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc()
		EndIf
	EndIf
Next i

return

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | OX021AGRU  | Autor | Thiago                | Data | 25/01/16 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Seleciona orcamentos para faturamento.		                   |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function OX021AGRU( _cCliente , _cTitulo , _aIntCab , _aIntIte , _lAbrXML , _cLoja , _cNome )
Local ni         := 0
Local nj         := 0
Local nTam       := 0
Local lMarca     := .t.
Local aObjects   := {} , aInfo := {}, aPos := {}
Local aSizeHalf  := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local _aCabImp   := {}
Private oOkTik   := LoadBitmap( GetResources() , "LBTIK" )
Private oNoTik   := LoadBitmap( GetResources() , "LBNO" )
Private nOrd     := 0
Private cCreDec  := "<"
Default _cNomArq := "OX021AGRU"
Default _cTitulo := ""
Default _aIntCab := {}
Default _aIntIte := {}
Default _lAbrXML := .f.   


nRet := 0

If len(_aIntCab) > 0 .and. len(_aIntIte) > 0
	aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
	aAdd( aObjects, { 0 , 43 , .T. , .F. } ) // Cliente / Totais / Botoes
	aAdd( aObjects, { 0 ,  0 , .T. , .T. } ) // ListBox
	aPos := MsObjSize( aInfo, aObjects )
	For ni := 1 to len(_aIntIte) // Adicionar campo de TIK no vetor (1a.coluna)
		_aIntIte[ni] := aSize(_aIntIte[ni],Len(_aIntIte[ni])+1) // Criar uma posicao a mais no vetor
		_aIntIte[ni] := aIns(_aIntIte[ni],1) // inserir 1a. coluna
		_aIntIte[ni,1] := .f.
	Next
	_aCabImp := aClone(_aIntCab)
	For ni := 1 to len(_aCabImp)
		If _aCabImp[ni,2] == "C" // alinhar colunas CARACTER
			nTam := 1
			For nj := 1 to len(_aIntIte)
				If nTam < len(_aIntIte[nj,ni+1])
					nTam := len(_aIntIte[nj,ni+1])
				EndIf
			Next
			_aCabImp[ni,1] := left(_aCabImp[ni,1]+space(nTam),nTam)
			For nj := 1 to len(_aIntIte)
				_aIntIte[nj,ni+1] := left(_aIntIte[nj,ni+1]+space(nTam),nTam)
			Next
		ElseIf _aCabImp[ni,2] == "D" // alinhar colunas DATA
			nTam := len(Transform(dDatabase,_aCabImp[ni,4]))
			_aCabImp[ni,1] := left(_aCabImp[ni,1]+space(nTam),nTam)
		ElseIf _aCabImp[ni,2] == "N" // alinhar colunas NUMERICO
			nTam := len(Transform(1,_aCabImp[ni,4]))
			_aCabImp[ni,1] := right(space(nTam)+_aCabImp[ni,1],nTam)
		EndIf
	Next
	DEFINE MSDIALOG oDlgVisual FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE (cTitulo) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS
	oDlgVisual:lEscClose := .F.
	oLbVisual := TWBrowse():New(aPos[2,1]+2,aPos[2,2]+2,(aPos[2,4]-aPos[2,2]-4),(aPos[2,3]-aPos[2,1]-4),,,,oDlgVisual,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oLbVisual:nAT := 1
	oLbVisual:SetArray(_aIntIte)
	oLbVisual:addColumn( TCColumn():New( "" , { || IIf(_aIntIte[oLbVisual:nAt,1] , oOkTik , oNoTik ) } ,,,,"LEFT" ,05,.T.,.F.,,,,.F.,) ) // Tik
	For ni := 1 to len(_aIntCab)
		If _aIntCab[ni,2] == "L"
			oLbVisual:addColumn( TCColumn():New( _aIntCab[ni,1] , &("{ || _aIntIte[oLbVisual:nAt,"+Alltrim(str(ni+1))+"] }")	,,,, "LEFT" , _aIntCab[ni,3],.F.,.F.,,,,.F.,) )	// Colunas LOGICAS
		Else
			oLbVisual:addColumn( TCColumn():New( _aIntCab[ni,1] , &("{ || Transform(_aIntIte[oLbVisual:nAt,"+Alltrim(str(ni+1))+"],_aIntCab["+Alltrim(str(ni))+",4]) }")	,,,, IIf(_aIntCab[ni,2]<>"N","LEFT","RIGHT") , _aIntCab[ni,3],.F.,.F.,,,,.F.,) ) // DEMAIS Colunas
		EndIf
	Next
	oLbVisual:bLDblClick := { || FS_DBCLICK(_aIntIte,oLbVisual:nAt) }
	oLbVisual:bHeaderClick := { |oObj,nCol| IIf( nCol==1, ( lMarca := !lMarca , aEval( _aIntIte , { |x| x[1] := lMarca } ) , FS_MARCA(_aIntIte) , oLbVisual:Refresh() ) , FGX_IMPVI("O",,,,_aIntIte,nCol,) ) }
	oLbVisual:Refresh()   
	
	@ aPos[1,1]+010,aPos[1,1]+010 SAY oNomTitulo VAR STR0016+(_cCliente)+"/"+(_cLoja) SIZE 450,08 OF oDlgVisual PIXEL
	@ aPos[1,1]+019,aPos[1,1]+010 SAY oNomTitulo VAR STR0017+(_cNome) SIZE 450,08 OF oDlgVisual PIXEL 

	
	@ aPos[1,1]+012,aPos[1,4]-250 BUTTON oImprimir PROMPT STR0018 OF oDlgVisual SIZE 80,11 PIXEL ACTION FS_IMPR(_cNomArq,_cTitulo,_aCabImp,_aIntIte) // Imprimir
	@ aPos[1,1]+026,aPos[1,4]-250 BUTTON oExpExcel PROMPT STR0019 OF oDlgVisual SIZE 80,11 PIXEL ACTION FS_GERAXML(_cNomArq,_cTitulo,_aIntCab,_aIntIte,_lAbrXML) // Exportar XML

	@ aPos[1,1] + 003 , aPos[1,2] TO aPos[1,3] , aPos[1,4]-163 LABEL OF oDlgVisual PIXEL 


	@ aPos[1,1],aPos[1,4]-162 LISTBOX oLblValor FIELDS HEADER  STR0020,STR0021,STR0022 COLSIZES 60,30,50 SIZE 160,47 OF oDlgVisual PIXEL
	oLblValor:SetArray(aTotais)
	oLblValor:bLine := { || { aTotais[oLblValor:nAt,1],;
	Transform(aTotais[oLblValor:nAt,2],"@E 999999"),;
	Transform(aTotais[oLblValor:nAt,3],"@E 999,999,999.99")}}

	ACTIVATE MSDIALOG oDlgVisual ON INIT EnchoiceBar(oDlgVisual,{|| nRet := 1, oDlgVisual:End() },{|| nRet := 2, oDlgVisual:End() },,)
EndIf
Return(nRet)

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | FS_DBCLICK | Autor | Thiago                | Data | 25/01/16 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Seleciona orcamentos.							                   |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_DBCLICK(_aIntIte,nLin)                           


If ExistBlock("OX021TEL")
	ExecBlock("OX021TEL",.f.,.f.,{nLin,.t.}) // Passado .t. no 2o Parâmetro quando se tratar de Duplo Clique
EndIf

_aIntIte[nLin,1] := !_aIntIte[nLin,1]           

if _aIntIte[nLin,1]
	aTotais[2,2] ++
	aTotais[2,3] += _aIntIte[nLin,5]
Else
	aTotais[2,2] --
	aTotais[2,3] -= _aIntIte[nLin,5]
Endif
           
oLblValor:SetArray(aTotais)
oLblValor:bLine := { || { aTotais[oLblValor:nAt,1],;
Transform(aTotais[oLblValor:nAt,2],"@E 999999"),;
Transform(aTotais[oLblValor:nAt,3],"@E 999,999,999.99")}}
oLblValor:refresh()

Return(.t.)

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | FS_IMPR    | Autor | Thiago                | Data | 25/01/16 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Impressão.											                   |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_IMPR(_cNomArq,_cTitulo,_aCabImp,_aIntIte)  
Local aImpTot := {} 
                                         
aImpTot := aClone( _aIntIte )
aAdd(aImpTot,{.t.,STR0023,aTotais[2,2],space(len(dtoc(aImpTot[1,4]))),aTotais[2,3]})

FGX_IMPVI("I",_cNomArq,_cTitulo,_aCabImp,aImpTot,,)

Return

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | FS_GERAXML | Autor | Thiago                | Data | 25/01/16 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Gera planilha excel. 							                   |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_GERAXML(_cNomArq,_cTitulo,_aIntCab,_aIntIte,_lAbrXML)                           

aImpTot := aClone( _aIntIte )
aAdd(aImpTot,{.t.,STR0023,aTotais[2,2],"        ",aTotais[2,3]})

FGX_IMPVI("E",_cNomArq,_cTitulo,_aIntCab,aImpTot,,_lAbrXML)

Return

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | FS_GERAXML | Autor | Thiago                | Data | 25/01/16 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Seleciana orçamentos. 							                   |##
##+----------+--------------------------------------------------------------+##
##|Uso       |                                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_MARCA(_aIntIte)
Local _i := 0

aTotais[2,2] := 0
aTotais[2,3] := 0

For _i := 1 to Len(_aIntIte)

	if _aIntIte[_i,1]
		aTotais[2,2] ++
		aTotais[2,3] += _aIntIte[_i,5]
	Endif

Next
           
oLblValor:SetArray(aTotais)
oLblValor:bLine := { || { aTotais[oLblValor:nAt,1],;
Transform(aTotais[oLblValor:nAt,2],"@E 999999"),;
Transform(aTotais[oLblValor:nAt,3],"@E 999,999,999.99")}}
oLblValor:refresh()

Return()

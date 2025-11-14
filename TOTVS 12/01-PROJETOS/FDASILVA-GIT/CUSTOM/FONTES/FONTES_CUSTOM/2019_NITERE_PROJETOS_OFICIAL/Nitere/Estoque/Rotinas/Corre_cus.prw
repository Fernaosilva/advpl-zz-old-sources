#INCLUDE "rwmake.ch"
#include 'protheus.ch'
#INCLUDE 'TOPCONN.CH'
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO7     บ Autor ณ AP6 IDE            บ Data ณ  13/04/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP6 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function Corre_cus()
local cPerg		:= 'CORRECUST '
local aPergs	:= {}

// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal

Aadd(aPergs,{"De OP"					,"","","mv_ch1","C",13,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","SC2","","","",""})
Aadd(aPergs,{"Ate OP"					,"","","mv_ch2","C",13,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","SC2","","","",""})
//Aadd(aPergs,{"Aglut. Num. Serial ?"		,"","","mv_ch3","C",1 ,0,0,"C","","MV_PAR03","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","",""})
//Aadd(aPergs,{"Salta pg por Produto?"	,"","","mv_ch4","C",1 ,0,0,"C","","MV_PAR04","Nao","","","","","Sim","","","","","","","","","","","","","","","","","","","","","","",""})

AjustaSx1(cPerg,aPergs)	// rotina para criar a pergunta nos arquivo do microsiga

pergunte(cPerg,.f.)

DEFINE MSDIALOG _oDlg TITLE "Corre็ใo de custo" FROM 178,181 TO 334,718 PIXEL

	// Cria as Groups do Sistema
	@ 005,007 TO 070,262 LABEL "" PIXEL OF _oDlg

	// Cria Componentes Padroes do Sistema
	@ 016,022 Say "Esta rotina tem como defini็ใo ajustar os valores de custos dos movimentos e apontamento" Size 218,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 027,022 Say "onde os parametros limitaram a janela de analise." Size 218,008 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 062,096 Button "Parametros" Size 037,012 PIXEL OF _oDlg Action(pergunte(cPerg,.t.))
	@ 062,170 Button "Confirmar" Size 037,012 PIXEL OF _oDlg Action(processa({||CUSTO_SD3(),'Analisando e corrigindo custos.'}))
	@ 062,218 Button "Sair" Size 037,012 PIXEL OF _oDlg Action(_oDlg:end())

ACTIVATE MSDIALOG _oDlg CENTERED 

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCORRE_CUS บAutor  ณMicrosiga           บ Data ณ  04/13/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function CUSTO_SD3()
LOCAL cQuery	:= ''
local cAlias	:= 'TRB'
local aStru		:= sd3->(dbstruct())
local nValor	:= 0
local nRec		:= 0
local aProd		:= {}
local nPos		:= 0
local nValTot	:= 0
local nVlUnit	:= 0
local nQtd		:= 0
local nQtdInt	:= 0
local nRegSC2	:= 0
local nQtdOpt	:= 0

dbselectarea('SC2')
dbsetorder(1) 	// filial + op

dbseek(xfilial('SC2')+alltrim(mv_par01))

while !eof() .and. alltrim(sc2->(c2_num+c2_item+c2_sequen)) >= alltrim(mv_par01)  .and. alltrim(sc2->(c2_num+c2_item+c2_sequen)) <= alltrim(mv_par02)

	incproc()
    
	if sc2->c2_sequen # '001'
		dbskip()
		loop
	endif
	
	nQtd	:= sc2->c2_quant

	if select(cAlias) # 0
		dbselectarea(cAlias)
		dbclosearea()
	endif

	cQuery	:= "SELECT * FROM "+RetSqlName('SD3')+" WHERE "
	cQuery	+= "D3_FILIAL = '"+xfilial('SD3')+"' AND "
	cQuery	+= "D_E_L_E_T_ <> '*' AND "
	cQuery	+= "SUBSTRING(D3_OP,1,6) = '"+sc2->c2_num+"' "
	cQuery	+= "ORDER BY D3_OP DESC, D3_TM DESC, D3_SEQCALC"
	
	TCQuery cQuery New Alias &cAlias
	
	For nX := 1 To Len(aStru)
		TcSetField(cAlias,aStru[nX,1],aStru[nX,2],aStru[nX,3],aStru[nX,4])
	Next nX
	
	dbgotop()
	dbselectarea(cAlias)
	//
	nValor	:= 0
	nValTot	:= 0
	nVlUnit	:= 0
	aProd	:= {}
	//
	while !eof()
	
		if (cAlias)->d3_tm == '999'
			nValor	+= (cAlias)->d3_custo1
		elseif (cAlias)->d3_tm == '010' .and. substr((cAlias)->d3_op,9,3) # '001'
			
			nRegSC2	:= sc2->(recno())

			dbselectarea('SC2')
			dbseek(xfilial('SC2')+alltrim((cAlias)->d3_op))

			nQtdInt		:= sc2->c2_quant
			
			if nQtdInt	== (cAlias)->d3_quant

				nRec	:= (cAlias)->r_e_c_n_o_
				dbselectarea('SD3')
				dbgoto(nRec)
				reclock('SD3',.f.)
					sd3->d3_custo1	:= nValor
				msunlock()
				dbselectarea(cAlias)
				
				nQtdOpt	+= (cAlias)->d3_quant
			else
			
				nRec	:= (cAlias)->r_e_c_n_o_
				dbselectarea('SD3')
				dbgoto(nRec)
				reclock('SD3',.f.)
					sd3->d3_custo1	:= (nValor / nQtdInt) * (cAlias)->d3_quant
				msunlock()
				dbselectarea(cAlias)
				
				nQtdOpt	+= (cAlias)->d3_quant
			endif

			nPos	:= aScan(aProd,{|x|alltrim(x[1]) == alltrim((cAlias)->d3_cod)})
			if nPos == 0
				aadd(aProd,{alltrim((cAlias)->d3_cod),(cAlias)->d3_quant,sd3->d3_custo1,.f.})
			else
				aProd[nPos,2] += (cAlias)->d3_quant
				aProd[nPos,3] += sd3->d3_custo1
			endif

			if nQtdOpt == nQtdInt
				nValor	:= 0
				nQtdOpt	:= 0
			endif
	    elseif (cAlias)->d3_tm == '600' .and. substr((cAlias)->d3_op,9,3) == '001'
			nPos	:= aScan(aProd,{|x|alltrim(x[1]) == alltrim((cAlias)->d3_cod)})
			
			if nPos # 0
	            if !aProd[nPos,4]
					nRec	:= (cAlias)->r_e_c_n_o_
					dbselectarea('SD3')
					dbgoto(nRec)
					reclock('SD3',.f.)
		            	if aProd[nPos,2]  # (cAlias)->d3_quant
			            	sd3->d3_custo1	:= (aProd[nPos,3]/aProd[nPos,2]) * sd3->d3_quant
		            	else
							sd3->d3_custo1	:= aProd[nPos,3]
						endif
					msunlock()
					
					aProd[nPos,4]	:= .t.
				else
					nRec	:= (cAlias)->r_e_c_n_o_
					dbselectarea('SD3')
					dbgoto(nRec)
					reclock('SD3',.f.)
						sd3->d3_custo1	:= (aProd[nPos,3]/aProd[nPos,2]) * sd3->d3_quant
					msunlock()
				endif
			else
				nRec	:= (cAlias)->r_e_c_n_o_
				dbselectarea('SD3')
				dbgoto(nRec)
			endif
			
			dbselectarea(cAlias)
			nValTot		+= sd3->d3_custo1
		elseif (cAlias)->d3_tm == '010' .and. substr((cAlias)->d3_op,9,3) == '001'
			if nVlUnit	== 0
				nVlUnit		:= (nValTot / nQtd)
			endif
		
			nRec	:= (cAlias)->r_e_c_n_o_
			dbselectarea('SD3')
			dbgoto(nRec)
			reclock('SD3',.f.)
				sd3->d3_custo1	:= nVlUnit
			msunlock()
			dbselectarea(cAlias)		
	    
	    endif
	
		dbskip()
	enddo
	
	dbselectarea('SC2')
	
	dbskip()
enddo
//
//
return
/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ AjustaSx1    ณ Autor ณ Microsiga            	ณ Data ณ 13/10/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Verifica/cria SX1 a partir de matriz para verificacao          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Especifico para Clientes Microsiga                    	  	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AjustaSX1(cPerg, aPergs)

Local _sAlias	:= Alias()
Local aCposSX1	:= {}
Local nX 		:= 0
Local lAltera	:= .F.
Local nCondicao
Local cKey		:= ""
Local nJ			:= 0

aCposSX1:={"X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO",;
			"X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID",;
			"X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01",;
			"X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02",;
			"X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03",;
			"X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04",;
			"X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05",;
			"X1_F3", "X1_GRPSXG", "X1_PYME","X1_HELP" }

dbSelectArea("SX1")
dbSetOrder(1)
For nX:=1 to Len(aPergs)
	lAltera := .F.
	If MsSeek(cPerg+Right(aPergs[nX][11], 2))
		If (ValType(aPergs[nX][Len(aPergs[nx])]) = "B" .And.;
			 Eval(aPergs[nX][Len(aPergs[nx])], aPergs[nX] ))
			aPergs[nX] := ASize(aPergs[nX], Len(aPergs[nX]) - 1)
			lAltera := .T.
		Endif
	Endif
	
	If ! lAltera .And. Found() .And. X1_TIPO <> aPergs[nX][5]	
 		lAltera := .T.		// Garanto que o tipo da pergunta esteja correto
 	Endif	
	
	If ! Found() .Or. lAltera
		RecLock("SX1",If(lAltera, .F., .T.))
		Replace X1_GRUPO with cPerg
		Replace X1_ORDEM with Right(aPergs[nX][11], 2)
		For nj:=1 to Len(aCposSX1)
			If 	Len(aPergs[nX]) >= nJ .And. aPergs[nX][nJ] <> Nil .And.;
				FieldPos(AllTrim(aCposSX1[nJ])) > 0
				Replace &(AllTrim(aCposSX1[nJ])) With aPergs[nx][nj]
			Endif
		Next nj
		MsUnlock()
		cKey := "P."+AllTrim(X1_GRUPO)+AllTrim(X1_ORDEM)+"."

		If ValType(aPergs[nx][Len(aPergs[nx])]) = "A"
			aHelpSpa := aPergs[nx][Len(aPergs[nx])]
		Else
			aHelpSpa := {}
		Endif
		
		If ValType(aPergs[nx][Len(aPergs[nx])-1]) = "A"
			aHelpEng := aPergs[nx][Len(aPergs[nx])-1]
		Else
			aHelpEng := {}
		Endif

		If ValType(aPergs[nx][Len(aPergs[nx])-2]) = "A"
			aHelpPor := aPergs[nx][Len(aPergs[nx])-2]
		Else
			aHelpPor := {}
		Endif

		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	Endif
Next

return
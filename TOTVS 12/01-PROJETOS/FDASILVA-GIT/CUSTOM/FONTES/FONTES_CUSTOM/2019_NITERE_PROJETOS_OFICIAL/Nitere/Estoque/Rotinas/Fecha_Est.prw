#INCLUDE "rwmake.ch"
#include 'topconn.ch'
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO14    บ Autor ณ AP6 IDE            บ Data ณ  23/11/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP6 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function Fecha_Est()
local cPeriodo		:= getmv('MV_#ULMES')
local cMes			:= ''
local cAno			:= ''

// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal

private cTabela		:= ''
private cIndex		:= ''

if empty(cPeriodo)
	cPeriodo	:= '012015'
else
	cMes	:= substr(cPeriodo,1,2)
	cAno	:= substr(cPeriodo,3,4)
	
	if val(cMes) < 13
		cMes	:= soma1(cMes,2)
	else
		cMes	:= '01'
		cAno	:= soma1(cAno,4)
	endif
	
	cPeriodo	:= cMes + cAno
endif

DEFINE MSDIALOG _oDlg TITLE "Fechamento de estoque" FROM 178,181 TO 354,601 PIXEL

	// Cria as Groups do Sistema
	@ 003,004 TO 078,207 LABEL "" PIXEL OF _oDlg

	// Cria Componentes Padroes do Sistema
	@ 012,013 Say "Esta rotina tem como fun็ใo, executar o fechamento por periodo no armazem" Size 185,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 023,013 Say "onde o sistema ira gravar na tabela." Size 185,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 040,013 Say "Fechamento de:" Size 049,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 040,074 MsGet cPeriodo Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg 
	//@ 040,134 MsGet dMesFecha2 Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg 
	//@ 072,113 Button "Parametros" Size 037,012 PIXEL OF _oDlg Action(pergunte(cPerg,.t.))
	@ 072,113 Button "Confirmar" Size 037,012 PIXEL OF _oDlg Action(processa({||confirma(cPeriodo)},'Compilando dados...'),_oDlg:end())
	@ 072,161 Button "Sair" Size 037,012 PIXEL OF _oDlg Action(_oDlg:end())

ACTIVATE MSDIALOG _oDlg CENTERED 

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO14    บAutor  ณMicrosiga           บ Data ณ  11/23/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function confirma(cPeriodo)
local aStru			:= {}
local aStruSB9		:= {}
local cQuery		:= ''
local cAlias1		:= 'TMP1'
local cAlias2		:= 'TMP2'
local cChave		:= 'COD'
local cInicial		:= '201412'
local cFiltro		:= ''
local nQuant		:= 0
local nCusto		:= 0
local cErro			:= ''
local cEOL			:= chr(13)
local xPeriodo		:= substr(cPeriodo,3,4)+substr(cPeriodo,1,2)
Local aCabExcel 	:= {}
Local aItensExcel 	:= {}
local aItem			:= {}

Private _oDlg_				// Dialog Principal

//dbselectarea()
if getmv('MV_#ULMES') >= cPeriodo
	msgalert('Periodo solicitado jแ foi processado.')
	return
endif

dbselectarea('SZR')
dbgotop()

if szr->(eof())

	incproc()

	if select(cAlias1) # 0
		dbselectarea(cAlias1)
		dbclosearea()
	endif

	aStruSB9	:= sb9->(dbstruct())
	
	cQuery	:= " select * from " + RetSqlName('SB9') + " where "
	cQuery	+= " B9_FILIAL = '"+xfilial('SB9')+"' and "
	cQuery	+= " D_E_L_E_T_ <> '*' and "
	cQuery	+= " B9_LOCAL = '71' and "
	cQuery	+= " substring(B9_DATA,1,6) = '"+cInicial+"' "

	TCQuery cQuery New Alias &cAlias1

	For nX := 1 To Len(aStruSB9)
		TcSetField(cAlias1,aStruSB9[nX,1],aStruSB9[nX,2],aStruSB9[nX,3],aStruSB9[nX,4])
	Next nX

    dbgotop()
	
	while !eof()
	
		if (cAlias1)->b9_qini # 0
			dbselectarea('SZR')
			if !dbseek(xfilial('SZR')+(cAlias1)->b9_cod)
				reclock('SZR',.t.)
					szr->zr_filial	:= xfilial('SZR')
					szr->zr_produto	:= (cAlias1)->b9_cod
					szr->zr_local	:= '71'
					szr->zr_lote	:= cInicial
					szr->zr_qtdori	:= (cAlias1)->b9_qini
					szr->zr_Saldo	:= (cAlias1)->b9_qini
					szr->zr_cm1		:= (cAlias1)->b9_cm1
				msunlock()
			endif
		endif
		
		dbselectarea(cAlias1)
		dbskip()
	enddo

endif

aStru			:= {}

aadd(aStru,{'D3_COD'		,'C',15,0})
aadd(aStru,{'D3_QUANT'		,'N',10,0})
AADD(aStru,{'D3_EMISSAO'	,'C',6 ,0})
aadd(aStru,{'D3_CUSTO1'		,'N',16,6})

if select(cAlias1) # 0
	dbselectarea(cAlias1)
	dbclosearea()
endif
//
//	entrada
//
cQuery	:= " select D3_COD, "
//cQuery	+= " (case substring(D3_CF,1,2) WHEN 'DE' THEN sum(D3_QUANT) ELSE 0 END) as D3_QUANT, "
cQuery	+= " sum(D3_QUANT) as D3_QUANT, "
cQuery	+= " substring(D3_EMISSAO,1,6) as D3_EMISSAO,sum(D3_CUSTO1) as D3_CUSTO1 from " + RetSqlName('SD3') + " where "
cQuery	+= " D3_FILIAL = '"+xfilial('SD3')+"' and "
cQuery	+= " D_E_L_E_T_ <> '*' and "
cQuery	+= " D3_LOCAL = '71' "
cQuery	+= " and substring(D3_CF,1,2) = 'DE' "
cQuery	+= " and substring(D3_EMISSAO,1,6) between '"+xPeriodo+"' and '"+xPeriodo+"' "
cQuery	+= " group by D3_COD, substring(D3_EMISSAO,1,6) "
cQuery	+= " order by D3_EMISSAO, D3_COD "

TCQuery cQuery New Alias &cAlias1
dbgotop()

For nX := 1 To Len(aStru)
	TcSetField(cAlias1,aStru[nX,1],aStru[nX,2],aStru[nX,3],aStru[nX,4])
Next nX

while !eof()

	incproc()
				
	dbselectarea('SZR')
	dbsetorder(4)
	reclock('SZR',.t.)
		szr->zr_filial	:= xfilial('SZR')
		szr->zr_produto	:= (cAlias1)->d3_cod
		szr->zr_local	:= '71'
		szr->zr_lote	:= (cAlias1)->D3_EMISSAO
		szr->zr_qtdori	:= (cAlias1)->D3_QUANT
		szr->zr_saldo	:= (cAlias1)->D3_QUANT
		szr->zr_cm1		:= (cAlias1)->d3_custo1
	msunlock()
	
	dbselectarea(cAlias1)
	dbskip()
	
enddo
//
if select(cAlias1) # 0
	dbselectarea(cAlias1)
	dbclosearea()
endif
//
//	saida
//
cQuery	:= " select D3_COD, "
//cQuery	+= " (case substring(D3_CF,1,2) WHEN 'RE' THEN sum(D3_QUANT) ELSE 0 END) AS D3_QUANT, "
cQuery	+= " sum(D3_QUANT) as D3_QUANT, "
cQuery	+= " substring(D3_EMISSAO,1,6) as D3_EMISSAO,sum(D3_CUSTO1) as D3_CUSTO1 from " + RetSqlName('SD3') + " where "
cQuery	+= " D3_FILIAL = '"+xfilial('SD3')+"' and "
cQuery	+= " D_E_L_E_T_ <> '*' and "
cQuery	+= " D3_LOCAL = '71' "
cQuery	+= " and substring(D3_CF,1,2) = 'RE' "
cQuery	+= " and substring(D3_EMISSAO,1,6) between '"+xPeriodo+"' and '"+xPeriodo+"' "
cQuery	+= " group by D3_COD,substring(D3_EMISSAO,1,6)"
cQuery	+= " order by D3_EMISSAO, D3_COD "

TCQuery cQuery New Alias &cAlias1
dbgotop()
	
For nX := 1 To Len(aStru)
	TcSetField(cAlias1,aStru[nX,1],aStru[nX,2],aStru[nX,3],aStru[nX,4])
Next nX
   
dbselectarea('SZR')
dbsetorder(4)

set filter to alltrim(str(ZR_SALDO))<>'0'
//DBFILTER()

dbselectarea(cAlias1)

while !eof()
	
	incproc()
				
	if (cAlias1)->D3_QUANT # 0
		nQuant	:= (cAlias1)->d3_quant
		nCusto	:= (cAlias1)->d3_custo1
		
		dbselectarea('SZR')
		if !dbseek(XFILIAL('SZR')+(cAlias1)->d3_cod)
			reclock('SZR',.t.)
				szr->zr_filial	:= xfilial('SZR')
				szr->zr_produto	:= (cAlias1)->d3_cod
				szr->zr_local	:= '71'
				szr->zr_lote	:= (cAlias1)->D3_EMISSAO
				szr->zr_qtdori	-= nQuant
				szr->zr_cm1		:= nCusto
			msunlock()
		else
			while nQuant # 0 .and. alltrim(szr->zr_produto)	== alltrim((cAlias1)->d3_cod)
			
				dbselectarea('SZR')
				if szr->zr_saldo <= nQuant
	
					nQuant	-= szr->zr_saldo
					nCusto	-= szr->zr_cm1
				
					reclock('SZR',.f.)
						szr->zr_saldo	:= 0
						szr->zr_cm1		:= 0
					msunlock()
				else
					reclock('SZR',.f.)
						szr->zr_saldo	-= nQuant
						szr->zr_cm1		-= nCusto
					msunlock()				
					
					nQuant := 0
				endif
				
				dbskip()
			enddo
			
		endif
	endif
	
	dbselectarea(cAlias1)
	dbskip()
	
enddo

dbselectarea('SZR')
set filter to
dbclosearea()

dbselectarea('SZR')
dbgotop()

while !eof()

	incproc()
	
	if szr->zr_saldo == 0
		dbskip()
		loop
	endif
	
	dbselectarea('SB2')
	if dbseek(xfilial('SB2')+szr->(zr_produto+zr_local))
		reclock('SZR',.f.)
			szr->zr_cm1	:= szr->zr_saldo * sb2->b2_cm1
		msunlock()
	endif
	
	dbselectarea('SZR')
	dbskip()
	
enddo

if msgyesno('Deseja gerar planilah do Excel ?')

	aCabExcel	:= szr->(dbstruct())

	if select(cAlias1) # 0
		dbselectarea(cAlias1)
		dbclosearea()
	endif

	cQuery	:= " select * from " + RetSqlName('SZR') + " where "
	cQuery	+= " ZR_SALDO <> 0 "
	cQuery	+= " order by ZR_LOTE "
	
	TCQuery cQuery New Alias &cAlias1
	dbgotop()
		
	For nX := 1 To Len(aStru)
		TcSetField(cAlias1,aCabExcel[nX,1],aCabExcel[nX,2],aCabExcel[nX,3],aCabExcel[nX,4])
	Next nX

	While (cAlias1)->(!EOF())
	
		incproc()
	
		aItem := Array(Len(aCabExcel))
		
		For nX := 1 to Len(aCabExcel)
			IF aCabExcel[nX,1] == "ZR_CM1"
				aItem[nX] := transform((cAlias1)->&(aCabExcel[nX,1]),'@E 9999999.99999')
			else
				aItem[nX] := (cAlias1)->&(aCabExcel[nX,1])
			endif
		Next nX
	
		AADD(aItensExcel,aItem)
		aItem := {}
		(cAlias1)->(dbSkip())
	
	End

	MsgRun(	"Favor Aguardar.....", "Exportando os Registros para o Excel",{||DlgToExcel({{"GETDADOS",;
			"Posi็ใo de saldo de RMA.",aCabExcel,aItensExcel}})})

endif

putmv('MV_#ULMES',cPeriodo)

return
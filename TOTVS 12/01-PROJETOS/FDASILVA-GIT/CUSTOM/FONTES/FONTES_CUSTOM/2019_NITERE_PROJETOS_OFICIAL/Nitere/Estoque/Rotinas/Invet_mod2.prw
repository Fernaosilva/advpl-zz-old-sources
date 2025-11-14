#INCLUDE "rwmake.ch"
#INCLUDE "TopConn.ch"
#include 'protheus.ch'
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณ Invet_mod2บ Autor ณ Roberto                   ณ 05/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro solicitacao de transferencia de produto por       บฑฑ
ฑฑบ          ณ armazem.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function Invet_mod2()

Private cCadastro 	:= "Cadastro de Inventario."
// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal
private lLib		:= .f.
private lMsErroAuto	:= .f.
private lMsHelpAuto	:= .f.

private cDoc		:= space(9)
private dData		:= ddatabase

private aCpoGet		:= {}
private aAlterGet	:= {}
private aCols		:= {}
private aHeader		:= {}
private aAlt		:= {}

private oDlg
private oGet
private oEnch
private aTELA[0][0]
private aGets[0]
private cIndex		:= ''

Private aRotina := { 	{"Pesquisar"	,"AxPesqui"		,0,1} ,;
						{"Visualizar"	,"U_InvMont"	,0,2} ,;
						{"Incluir"		,"U_InvMont"	,0,3} ,;
						{"Alterar"		,"U_InvMont"	,0,4} ,;
						{'Zerar'		,'u_InvZera'	,0,3} ,;
						{'Ajusta Dt.'	,'u_DtZera'		,0,7} ,;
						{"Excluir"		,"U_InvMont"	,0,5} }
						
private aCores	:=	{}

Private cAlias	:= "SB7"

PERGUNTE('MTA270A',.F.)

set key VK_F12 TO MTA270PERG()

dbSelectArea(cAlias)
dbSetOrder(1)
dbgotop()

mBrowse( 6,1,22,75,cAlias,,,,,,aCores)

SET KEY VK_F12 TO

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ LgdSol   บ Autor ณ Roberto                   ณ 05/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro solicitacao de transferencia de produto por       บฑฑ
ฑฑบ          ณ armazem.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
static function MTA270PERG
PERGUNTE('MTA270A',.T.)
return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ InvMont  บ Autor ณ Roberto                   ณ 05/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro solicitacao de transferencia de produto por       บฑฑ
ฑฑบ          ณ armazem.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function InvMont(cAlias,nReg,nOpc)

local nCols			:= 0
local lOk			:= .f.
local aAlter		:= {}
local aPos			:= {}
local nModelo		:= 3
local lF3			:= .f.
local lMemoria		:= .t.
local lColumn		:= .f.
local caTela		:= ''
local lNoFolder		:= .f.
local lProperty		:= .f.
local nTopGet		:= 0
local nBotGet		:= 0
Local dDataFec   := If(FindFunction('MVUlmes'),MVUlmes(),GetMV('MV_ULMES'))

local nMax			:= 9999
local nFreeze		:= 0
LOCAL nPosDes		:= 0

local cLinOK		:= 'u_InvLinOk'
local cTudoOK		:= 'u_InvTudOk'
local cDelOK		:= 'AllWaysTrue'
local cSuperDel		:= ''
Local cFieldOk		:= 'AllWaysTrue'

local aSize			:= MsAdvSize()
local aInfo			:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}

// Exemplo: Aadd(aButtons,{"USER", {|| Alert("Inclua a Acao")}, "Contatos"})
Local aButtons		:= {}

local lExec			:= .f.

local cCampos		:= 'B7_COD|B7_QUANT|B7_LOCAL|B7_DESC|B7_TIPO'

// Variaveis Private da Funcao
Private oDlg				// Dialog Principal
Private _oDlg				// Dialog Principal

aCols		:= {}
aHeader		:= {}
aAlt		:= {}
aCpo		:= {}

dbselectarea('SX3')
dbsetorder(1)
//
//  monta o aHeader
//
dbseek(cAlias)

while !eof() .and. sx3->x3_arquivo == cAlias
	
	if ALLTRIM(SX3->X3_CAMPO) $ cCampos
		aadd(aCpo	,sx3->x3_campo)
	endif
	
	dbskip()
enddo

aAlterGet	:= aclone(aCpo)

dbseek(cAlias)

while !eof() .and. sx3->x3_arquivo == cAlias
	
	if ALLTRIM(SX3->X3_CAMPO) $ cCampos
		aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,;
		x3_tamanho,x3_decimal,'AllWaysTrue()',;
		x3_usado,x3_tipo,x3_arquivo, x3_context})
	endif
	
	dbskip()
enddo

//
// faz a montagem a linha do aCols
//

if nOpc == 3

	aadd(aCols,array(len(aHeader)+1))
	for t:= 1 to len(aHeader)
		aCols[1,t]	:= criavar(aHeader[t,2])
	next

	//nPosDes	:= ascan(aHeader,{|x|alltrim(x[2])=='B7_DESC'})
	//aCols[1,nPosDes]	:= ''
	aCols[1,len(aHeader)+1]	:= .f.

	dData		:= ddatabase
	cDoc		:= if(empty(mv_par07),space(9),mv_par07)
	
elseif nOpc <> 3 
	
	if nOpc == 4
		
		dData		:= SB7->B7_DATA
		cDoc		:= SB7->B7_DOC
				
		dbselectarea(cAlias)
		dbsetorder(3)	// filial + doc
		dbseek(xfilial(cAlias)+cDoc)
		
		while !eof() .and. dtos((cAlias)->(b7_data)) == dtos(dData) .and. alltrim((cAlias)->(b7_doc)) == alltrim(cDoc)
			aadd(aCols,array(len(aHeader)+1))
			nCols++
			for t:= 1 to len(aHeader)
				if trim(aHeader[t,10]) <> 'V'
					aCols[nCols,t]	:= fieldget(fieldpos(aHeader[t,2]))
				else
	 				aCols[nCols,t]	:= criavar(aHeader[t,2])
	 				
	 				if alltrim(aHeader[t,2]) == 'B7_DESC'
	 					aCols[nCols,t]	:= POSICIONE('SB1',1,XFILIAL('SB1')+aCols[nCols,1],'B1_DESC')
	 				endif
			    endif
			    aCols[nCols,len(aHeader)+1]	:= .f.
			next
			aadd(aAlt,recno())
			dbskip()
		enddo

	else

		dData		:= SB7->B7_DATA
		cDoc		:= SB7->B7_DOC

		dbselectarea(cAlias)
		dbsetorder(3)	// filial + documento
		
		while !eof() .and. alltrim((cAlias)->(b7_doc)) == alltrim(cDoc)
			aadd(aCols,array(len(aHeader)+1))
			nCols++
			for t:= 1 to len(aHeader)
				if trim(aHeader[t,10]) <> 'V'
					aCols[nCols,t]	:= fieldget(fieldpos(aHeader[t,2]))
				else
	 				aCols[nCols,t]	:= criavar(aHeader[t,2])
	 				
	 				if alltrim(aHeader[t,2]) == 'B7_DESC'
	 					aCols[nCols,t]	:= POSICIONE('SB1',1,XFILIAL('SB1')+aCols[nCols,1],'B1_DESC')
	 				endif
			    endif
			    aCols[nCols,len(aHeader)+1]	:= .f.
			next
			aadd(aAlt,recno())
			dbskip()
		enddo

	endif
		
endif

// cria as variaveis de m-> filho
regtomemory(cAlias,if(nOpc==3,.t.,.f.))

nTopGet		:= round((aInfo[4]/6),0)
nBotGet		:= aInfo[4]// - nTopGet - 50

// Exemplo: Aadd(aButtons,{"USER", {|| Alert("Inclua a Acao")}, "Contatos"})
//aadd(aButtons,{"PRODUTO", {|| CarOP()}, "Ord. Producao"})

define msdialog oDlg title cCadastro from aSize[7],0 to aSize[6],aSize[5] of oMainWnd pixel
    	
	@ 1.5, 00.5 SAY   OemToAnsi('Numero Documento')
	//@ 1.5, 08.0 MSGET cDoc Picture PesqPict('SD3','D3_DOC') Valid A240Doc() SIZE 65,08 OF oDlg
	@ 1.5, 08.0 MSGET cDoc Picture PesqPict('SD3','D3_DOC') SIZE 65,08 OF oDlg
	@ 1.5, 18.0 SAY   OemToAnsi('Emissao') 
	@ 1.5, 21.0 MSGET dData Valid (dDataFec < dData) .And. VldUser('D3_EMISSAO')

	oGet	:= mSGetDados():New(nTopGet,002,nBotGet - 20,aInfo[3] - 5,nOpc, 'U_InvLinOk', 'u_InvTudOK','',.T.,;
								aAlterGet, ,.f., nMax,,cSuperDel,,cDelOK,oDlg)

	oGet:oBrowse:lhscroll	:= .f.

activate msdialog oDlg on INIT EnchoiceBar(oDlg, {||iif(oGet:TudoOk(),(oDlg:end(),lOk := .t.),lOk := .f.)},{||oDlg:end()},,aButtons)

if lOk
	IF nOpc == 3
		begin transaction
			GrvDados()
		end transaction
	elseif nOpc	== 4
		begin transaction
			AltDados()
		end transaction	
	elseif nOpc	== 7
		begin transaction
			processa({||ExclDados()})
		end transaction	
	endif
else
	rollbacksx8()
endif  

return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GrvDados บ Autor ณ Roberto                   ณ 05/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro solicitacao de transferencia de produto por       บฑฑ
ฑฑบ          ณ armazem.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
static function GrvDados
local bCampo	:= {|nField|field(nField)}
local nItem		:= 0
local nCont		:= 0

procregua(len(aCols)+Fcount())

dbselectarea(cAlias)
dbsetorder(1)

for t := 1 to len(aCols)

	incproc()
	
    if !aCols[t,len(aHeader)+1]
		reclock(cAlias,.t.)

			for z:= 1 to len(aHeader)
				if aHeader[z,10] <> 'V'
					fieldput(fieldpos(aHeader[z,2]),aCols[t,z])
				endif
			next		
			(cAlias)->b7_filial		:= xfilial('SB7')
			(cAlias)->b7_doc		:= cDoc
			(cAlias)->b7_data		:= dData
			(cAlias)->b7_status		:= '1'
			(cAlias)->B7_DTVALID	:= dData
		msunlock()
	endif

next t

confirmsx8()

return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AltDados บ Autor ณ Roberto                   ณ 05/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro solicitacao de transferencia de produto por       บฑฑ
ฑฑบ          ณ armazem.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
static function AltDados
local bCampo	:= {|nField|field(nField)}
local nItem		:= 0

procregua(len(aCols)+fcount())

dbselectarea(cAlias)
dbsetorder(2)	 //filial + documento
dbseek(xfilial(cAlias)+cDoc)
            
for t := 1 to len(aCols)

	if t <= len(aAlt)

		dbgoto(aAlt[t])
		
		reclock(cAlias,.f.)
		
			if aCols[t,len(aheader)+1]
				dbdelete()
			else
				for z:= 1 to len(aHeader)
					fieldput(fieldpos(trim(aHeader[z,2])),aCols[t,z])
				next 
			endif
		msunlock()
	else
		if !aCols[t,len(aHeader) + 1]
			reclock(cAlias,.t.)
				for z:= 1 to len(aHeader)
					fieldput(fieldpos(trim(aHeader[z,2])),aCols[t,z])
				next 
				
				(cAlias)->b7_filial		:= xfilial('SB7')
				(cAlias)->b7_doc		:= cDoc
				(cAlias)->b7_data		:= dData
				(cAlias)->b7_status		:= '1'
				(cAlias)->B7_DTVALID	:= dData
			msunlock()
			
			nItem++
			
		endif
	endif
next t	

return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ExclDadosบ Autor ณ Roberto                   ณ 05/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro solicitacao de transferencia de produto por       บฑฑ
ฑฑบ          ณ armazem.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
static function ExclDados
Local dDataFec	:= If(FindFunction("MVUlmes"),MVUlmes(),GetMV("MV_ULMES")),cOldAlias:=Alias()
locAL lRet 		:= .t.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verificar data do ultimo fechamento em SX6.                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If dDataFec >= dDataBase
	Help ( " ", 1, "FECHTO" )
	lRet := .F.
EndIf

If lRet

	procregua(len(aCols)+1)
	
	dbselectarea(cAlias)
	dbsetorder(1)
	dbseek(xfilial(cAlias)+dtos(dData))
	
	while !eof() .and. dtos((cAlias)->b7_data) == dtos(dData) .and. alltrim((cAlias)->b7_doc) == alltrim(cDoc)
		
		incproc()
		
		reclock(cAlias,.f.)
			dbdelete()
		msunlock()
		
	    dbskip()
	    
	enddo

endif
	
return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ SolTudOk บ Autor ณ Roberto                   ณ 05/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro solicitacao de transferencia de produto por       บฑฑ
ฑฑบ          ณ armazem.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
user function InvTudOk()
local lRet		:= .t.
local nDel		:= 0
local nCont		:= 0
local lRetMenos	:= .f.
local lRetMais	:= .f.

for t := 1 to len(aCols)
	if aCols[t,len(aheader)+1]
		nDel++
	endif
next

if nDel == len(aCols)
	msginfo('Para excluir todos os itens, utilize a opcao EXCLUIR !',cCadastro)
	lRet	:= .f.
endif

return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ InvLinok บ Autor ณ Roberto                   ณ 05/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro solicitacao de transferencia de produto por       บฑฑ
ฑฑบ          ณ armazem.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
user function InvLinok()
local lRet		:= .t.
local nPosArm	:= ascan(aHeader,{|x|alltrim(x[2])=='B7_LOCAL'})
local nPosProd	:= ascan(aHeader,{|x|alltrim(x[2])=='B7_COD'})
//LOCAL nPosQtd	:= ascan(aHeader,{|x|alltrim(x[2])=='B7_QUANT'})

if !aCols[n,len(aHeader)+1]
	if alltrim(aCols[n,nPosProd]) == '' .or. alltrim(aCols[n,nPosArm]) == ''// .or. aCols[n,nPosQtd] == 0
		msgalert('Produto ou Armazem estao sem preenchimento !')
		lRet	:= .f.
	endif
endif

return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณINVET_MOD2บAutor  ณMicrosiga           บ Data ณ  11/19/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
user function InvZera
// Variaveis Locais da Funcao
Local xDoc	 	:= Space(9)
Local xData		:= ddatabase
local lExec		:= .f.

PERGUNTE('MTA270A',.F.)
xDoc	:= mv_par07

// Variaveis Private da Funcao
Private oDlg				// Dialog Principal

DEFINE MSDIALOG oDlg TITLE "Zera inventario" FROM 211,266 TO 369,635 PIXEL

	// Cria as Groups do Sistema
	@ 004,006 TO 066,176 LABEL "" PIXEL OF oDlg

	// Cria Componentes Padroes do Sistema
	@ 019,015 Say "Numero do Documento" Size 057,008 COLOR CLR_BLACK PIXEL OF oDlg
	@ 019,074 MsGet xDoc Size 060,009 COLOR CLR_BLACK PIXEL OF oDlg
	@ 039,016 Say "Data de Emissใo" Size 042,008 COLOR CLR_BLACK PIXEL OF oDlg
	@ 039,074 MsGet xData Size 060,009 COLOR CLR_BLACK PIXEL OF oDlg
	@ 060,089 Button "Confirma" Size 037,012 PIXEL OF oDlg Action(oDlg:end(),lExec	:= .t.)
	@ 060,131 Button "Sair" Size 037,012 PIXEL OF oDlg Action(oDlg:end(),lExec	:= .f.)

ACTIVATE MSDIALOG oDlg CENTERED 
	
if lExec
	if msgyesno('Deseja realmente continuar com o processo de zerar o inventario ?')
	    processa({||ZeraInv(xData,xDoc)})
	endif
endif

return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณINVET_MOD2บAutor  ณMicrosiga           บ Data ณ  11/19/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function ZeraInv(xData,xDoc)

dbselectarea('SB2')
procregua(sb2->(reccount()))

while !eof()
    
	incProc()

	if sb2->b2_local # '99'

		reclock('SB7',.t.)
					
			sb7->b7_filial		:= xfilial('SB7')
			sb7->b7_cod			:= sb2->b2_cod
			sb7->b7_local		:= sb2->b2_local
			sb7->b7_doc			:= xDoc
			sb7->b7_data		:= xData
			sb7->b7_status		:= '1'
			sb7->B7_DTVALID		:= xData
			sb7->b7_quant		:= 0
			sb7->b7_tipo		:= posicione('SB1',1,xfilial('SB1')+sb2->b2_cod,'B1_TIPO')
			
		msunlock()
	
	endif

	dbselectarea('SB2')

	dbskip()
enddo

dbselectarea('SB7')
dbgotop()

return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณINVET_MOD2บAutor  ณMicrosiga           บ Data ณ  11/19/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
user function DtZera
// Variaveis Locais da Funcao
Local xDoc	 	:= Space(9)
local lExec		:= .f.

PERGUNTE('MTA270A',.F.)
xDoc	:= mv_par07

// Variaveis Private da Funcao
Private oDlg				// Dialog Principal

DEFINE MSDIALOG oDlg TITLE "Ajusta Data onde zera inventario" FROM 211,266 TO 369,635 PIXEL

	// Cria as Groups do Sistema
	@ 004,006 TO 066,176 LABEL "" PIXEL OF oDlg

	// Cria Componentes Padroes do Sistema
	@ 019,015 Say "Numero do Documento" Size 057,008 COLOR CLR_BLACK PIXEL OF oDlg
	@ 019,074 MsGet xDoc Size 060,009 COLOR CLR_BLACK PIXEL OF oDlg
	@ 060,089 Button "Confirma" Size 037,012 PIXEL OF oDlg Action(oDlg:end(),lExec	:= .t.)
	@ 060,131 Button "Sair" Size 037,012 PIXEL OF oDlg Action(oDlg:end(),lExec	:= .f.)

ACTIVATE MSDIALOG oDlg CENTERED 
	
if lExec
	if msgyesno('Deseja realmente continuar com o processo de zerar o inventario ?')
	    processa({||DtZeraInv(xDoc)})
	endif
endif

return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณINVET_MOD2บAutor  ณMicrosiga           บ Data ณ  12/12/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function DtZeraInv(xDoc)
local cCod		:= ''
local dData		:= ctod('')

dbselectarea('SB7')
dbsetorder(3)
dbgotop()
dbseek(xfilial('SB7')+alltrim(xDoc))

while !eof() .and. alltrim(xDoc) == alltrim(sb7->b7_Doc)

	incproc()
	
	cCod	:= sb7->b7_cod

	dbskip()
	
	if sb7->b7_cod == cCod
		
		dData	:= sb7->b7_data
		
		dbskip(-1)
	
		reclock('SB7',.f.)
			sb7->b7_data	:= dData
			sb7->b7_dtvalid	:= dData
		msunlock()
		
		dbskip(2)
		
	endif
	
enddo

return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณINVET_MOD2บAutor  ณMicrosiga           บ Data ณ  03/03/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
user function Ver_prod()
local lret		:= .t.
local nPosArm	:= ascan(aHeader,{|x|alltrim(x[2])=='B7_LOCAL'})
local nPosProd	:= ascan(aHeader,{|x|alltrim(x[2])=='B7_COD'})
LOCAL nPosTipo	:= ascan(aHeader,{|x|alltrim(x[2])=='B7_TIPO'})
local nPosDesc	:= ascan(aHeader,{|x|alltrim(x[2])=='B7_DESC'})

//sb1->(dbseek(xfilial('SB1')+aCols[n,nPosProd]))
sb1->(dbseek(xfilial('SB1')+m->b7_cod))

aCols[n,nPosProd]	:= m->b7_cod
aCols[n,nPosArm]	:= sb1->b1_locpad
aCols[n,nPosTipo]	:= sb1->b1_tipo
aCols[n,nPosDesc]	:= sb1->b1_desc

oGet:Setarray(aCols,.t.)
oGet:refresh()

return lRet
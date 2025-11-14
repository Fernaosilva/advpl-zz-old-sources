#Include "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSP200
Importação do PTU A200

@author  Lucas Nonato
@version P12
@since   16/04/2018
/*/
//------------------------------------------------------------------- 
function PLSP200

local cPerg     	:= "PLSP200"
local cDirArq		:= ""
local cCodLay		:= ""

local nFileStat		:= 0

local oTempTable	:= nil

local aStruc		:= { {"CAMPO","C",100,0}}
local aRet			:= {}

local lDelete		:= .f.

DE1->(dbSetOrder(1))
B5F->(dbSetOrder(1))

if pergunte(cPerg,.T.)   
	cCodLay		:=	Upper(alltrim(mv_par01)) 	// Layout
	cDirArq		:= 	Upper(alltrim(mv_par02)) 	// Nome do Arquivo
	lDelete		:= 	iif(mv_par03 == 2,.f., .t.) // Excluir?

	if Empty(cDirArq)
		MsgInfo('Informe o Arquivo!')
		return PLSP200()	                                 
	endif
	
	if empty(cCodLay)
		MsgInfo('Informe o layout!')
		return PLSP200()
	endif

	if !DE1->(MsSeek(xFilial("DE1")+cCodLay))
		MsgInfo('O layout informado não existe!')
		return PLSP200()
	endif
	
	oTempTable := FWTemporaryTable():New( "Trb" )
	oTempTable:SetFields( aStruc )

	if( select( "Trb" ) > 0 )
		Trb->( dbCloseArea() )
	endif

	oTempTable:Create()
	
	Trb->(dbSelectArea("Trb"))
	nFileStat := AppFromTXT(cDirArq)
	
	if nFileStat = 0 // OK
		lFileOpen := .T.		
		if Empty(Trb->Campo)
			Trb->(RecLock("Trb",.F.))
			Trb->(DbDelete())
			Trb->(MsUnLock())
		endif
		Trb->(DbGoTop())
	elseif nFileStat = -1
		// Falha de abertura
		lFileOpen := .F.
		MsgStop("Falha na Abertura do Arquivo. Codigo do erro -1")
	elseif nFileStat = -2
		// Falha de abertura
		lFileOpen := .F.
		MsgStop("Falha na Abertura do Arquivo. Codigo do erro -2")
	elseif nFileStat = -3
		// Falha de abertura
		lFileOpen := .F.
		MsgStop("Falha na Abertura do Arquivo. Codigo do erro -3")
	endif

	if  lFileOpen
		MsAguarde( {|| aRet := P200Proc(cCodLay, cDirArq, lDelete) }, "Aguarde...",'Retorno de Movimentação Cadastral de Beneficiário', .T.)
	endif

	Trb->(dbCloseArea())

	if Len(aRet) <> 0 .and. !lDelete
		PLSCRIGEN(aRet,{ {"Matricula","@C",017},{"Codigo","@C",040},{"Descricao","@C",080} }, "Resumo da Importação",NIL,NIL,NIL,NIL, NIL,NIL,"G",220)
	elseif lDelete
		MsgAlert("Realizada reversão do arquivo com sucesso!")
	endif

endif

return

//-------------------------------------------------------------------
/*/{Protheus.doc} P200Proc
Processamento do arquivo

@author  Lucas Nonato
@version P12
@since   16/04/2018
/*/
//------------------------------------------------------------------- 
function P200Proc(cCodLay, cDirArq, lDelete)
local cCodUni	:= ""
local cMatric	:= ""
local cCodRet	:= ""
local cOpeEnv	:= ""
local cMatHab  := ""

local nPosInREG		:= 9
local nTamREG		:= 3

local a100Pos	:= getLayout(cCodLay)
local aBenef	:= {}
local aCampos	:= {}
local aRetMov	:= {}
local lMatHabit := B5F->(FieldPos("B5F_MATHAB")) > 0
  
aRetMov := retA200()
BA1->(dbSetOrder(2))
B5F->(dbSetOrder(1))

while !Trb->(eof())

	if Subs(Trb->Campo,nPosInREG,nTamREG) == "201"
		cOpeEnv	:= PLSA100GCF("R201","CD_UNI_ORI",a100Pos)	
	elseif Subs(Trb->Campo,nPosInREG,nTamREG) == "202"
		cCodUni	:= PLSA100GCF("R202","CD_UNI",a100Pos)
		cMatric	:= PLSA100GCF("R202","ID_BENEF",a100Pos)
		cCodRet := PLSA100GCF("R202","CD_MENS_ER",a100Pos)
		cMatHab := PLSA100GCF("R202","CD_UNI_CAD",a100Pos) + PLSA100GCF("R202","ID_BENEF_C",a100Pos)

		nPos	:= aScan(aRetMov, {|x| AllTrim(x[1]) == cCodRet})
		
		if lDelete
			aadd( aCampos,{ "B5F_CODRET", ""							} )
			aadd( aCampos,{ "B5F_MSGRET", ""							} )
			aadd( aCampos,{ "B5F_ARQEDI", ""							} )
			aadd( aCampos,{ "B5F_STATUS", "2"							} )
		else
			aadd( aCampos,{ "B5F_CODRET", cCodRet						} )
			aadd( aCampos,{ "B5F_MSGRET", aRetMov[nPos][2] 				} )
			aadd( aCampos,{ "B5F_ARQEDI", cDirArq						} )
			aadd( aCampos,{ "B5F_STATUS", iif(aRetMov[nPos][3],"3","4")	} )	
			If lMatHabit
				aadd( aCampos,{ "B5F_MATHAB", cMatHab						} )
			EndIf	
		endif
		
		aadd(aBenef, {cCodUni + cMatric, cCodRet, aRetMov[nPos][2]})

		if BA1->(msseek(xFilial("BA1") + cCodUni + cMatric)) .and. PLS272VLD(cCodUni, cOpeEnv, cMatric, DDATABASE)	
			if !PLS272GRV(4,aCampos)
				aBenef[len(aBenef)][2]	:= "LOG"	
				aBenef[len(aBenef)][3]	:= "Ocorreu um erro na gravação verifique o arquivo LOGPLS/RN430.log"
			endif
		else
			aBenef[len(aBenef)][2]	:= "9999"	
			aBenef[len(aBenef)][3]	:= "Beneficiario não encontrado"
		endif
	endif
	Trb->(dbskip())
enddo

return aBenef

//-------------------------------------------------------------------
/*/{Protheus.doc} retA200
Carrega Tabela de Mensagens de Erros - Mensagem de Retorno Inadimplência disponivel no Anexos PTU Batch

@author  Lucas Nonato
@version P12
@since   24/04/2018
/*/
//------------------------------------------------------------------- 
static function retA200()

local aRetMov	:= {}

aAdd(aRetMov,{"3201","Beneficiário incluso.",.t.})
aAdd(aRetMov,{"3202","Beneficiário alterado.",.t.})
aAdd(aRetMov,{"3203","Beneficiário excluído.",.t.})
aAdd(aRetMov,{"3204","Beneficiário transferido de plano.",.t.})
aAdd(aRetMov,{"3205","Transferência de código não efetuada, novo código existente.",.f.})
aAdd(aRetMov,{"3206","Transferência de plano não efetuada, beneficiário não existente.",.f.})
aAdd(aRetMov,{"3207","Beneficiário reativado.",.t.})
aAdd(aRetMov,{"3208","Solicitação de via de cartão atendida: via nº: xx.",.t.})
aAdd(aRetMov,{"3209","Inclusão ou alteração de Beneficiário com Plano e/ou Empresa Empresa inválido.",.t.})
aAdd(aRetMov,{"3210","Alteração de dados cadastrais não permitidos.",.f.})
aAdd(aRetMov,{"3211","Alteração ou exclusão de beneficiário não existente.",.f.})
aAdd(aRetMov,{"3212","Registro com dados inválidos.",.f.})
aAdd(aRetMov,{"3213","Inclusão de beneficiário já existente.",.f.})
aAdd(aRetMov,{"3214","Troca de titularidade não permitida.",.f.})
aAdd(aRetMov,{"3215","Sem acordo para repasse.",.f.})

return aRetMov 
//-------------------------------------------------------------------
/*/{Protheus.doc} AppFromTXT
Função de Importação de TXT para alias exclusivo TRB
Identifica linhas com CRLF e apenas LF ( formatos windows e Linux )

@author  Lucas Nonato
@version P12
@since   16/04/2018
/*/
//------------------------------------------------------------------- 
static function AppFromTXT(cTXTFile)
local nH		:= 0 	
local nTam 		:= 0
local nBuff 	:= 0
local cBuff 	:= ""
local cTXTBuff 	:= ""

nH := fopen(cTXTFile)

if nH == -1
	Return -1 // Falha de abertura
endif

nTam := fseek(nH,0,2)
fseek(nH,0)
if nTam <= 0
	fclose(nH)
	return -2 // Tamanho do arquivo invalido
endif

while nTam > 0 .or. !empty(cTXTBuff)
	
	if len(cTXTBuff) < 10000 .and. nTam > 0
		// Mantem um buffer minimo de 10K do arquivo em memória
		nBuff := min(10000,nTam)
		cBuff := space(nBuff)
		nRead := fread(nH,@cBuff,nBuff)
		if nRead<>nBuff
			fclose(nH)
			Return -3 // Falha de Leitura
		endif
		cTXTBuff += left(cBuff,nBuff)
		nTam := nTam - nBuff
	endif
	
	// Identifica linhas do arquivo com CRLF e LF
	nPos := at(chr(10),cTXTBuff)
	if nPos > 0
		if substr(cTXTBuff,nPos-1,1) == chr(13)
			cLine := substr(cTXTBuff,1,nPos-2)
		else
			cLine := substr(cTXTBuff,1,nPos-1)
		endif
		cTXTBuff := substr(cTXTBuff,nPos+1)
		
		// Alimenta campo com a linha
		TRB->(dbappend(.T.))
		TRB->CAMPO := cLine		
	else
		
		cLine := cTXTBuff
		cTXTBuff := ''
		
		if !empty(cLine)
			// Alimenta campo com a ultima linha
			// Apenas se tiver conteudo
			Trb->(dbappend(.T.))
			Trb->CAMPO := cLine
		endif
		
	endif
	
enddo

fclose(nH)

// Reposiciona no topo a tabela
TRB->(dbCommit())
Trb->(DbGoTop())

return 0 // Append Ok

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSA100GCF
Retorna conteudo do campo

@author  Lucas Nonato
@version P12
@since   16/04/2018
/*/
//------------------------------------------------------------------- 
static function PLSA100GCF(cTipReg,cDado, a100Pos)
local nPos	:= 0
local cRet	:= ""

nPos := Ascan( a100Pos , {  | x | x[1] == cTipReg .and. x[2] == cDado  } )

if nPos > 0
	cRet := Subs(Trb->Campo,a100Pos[nPos,3],(a100Pos[nPos,4]-a100Pos[nPos,3])+1)	
endif
	
return(cRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} getLayout
Retorna campos do layout

@author  Lucas Nonato
@version P12
@since   16/04/2018
/*/
//------------------------------------------------------------------- 
static function getLayout(cLayPLS)
local a100Pos	:= {}

if DE1->(MsSeek(xFilial("DE1")+cLayPLS))
	while !DE1->(eof()) .and. DE1->DE1_FILIAL == xFilial("DE1") .and. alltrim(DE1->DE1_CODLAY) == cLayPLS
		aadd(a100Pos,{AllTrim(DE1->DE1_CODREG),AllTrim(DE1->DE1_CAMPO),Val(DE1->DE1_POSINI),Val(DE1->DE1_POSFIM), Val(DE1->DE1_POSFIM)-Val(DE1->DE1_POSINI)+1,DE1->DE1_SEQUEN})
		DE1->(DbSkip())
	enddo
endif
	
return a100Pos

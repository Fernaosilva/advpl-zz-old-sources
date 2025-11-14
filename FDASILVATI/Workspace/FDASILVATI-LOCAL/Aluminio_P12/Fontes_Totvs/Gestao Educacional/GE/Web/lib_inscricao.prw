#INCLUDE "PROTHEUS.CH"   
#INCLUDE "APWEBEX.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "Ap5Mail.CH"
#INCLUDE "LIB_INSC.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWINSCLOC  บAutor  ณWilker Valladares   บ Data ณ  08/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ funcao que retorna os locais/unidades disponiveis para     บฑฑ
ฑฑบ          ณ inscricao                                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

FUNCTION WINSCLOC(cLocalCur)
// guarda ambiente anterior
Local nOrder  := JA3->(indexord())
Local aRet    := {}

Default cLocalCur := ""

// ordem por codigo ( processo seletivo )
JA3->(dbSetorder(1))
JA3->(dbgotop())

// navegar pelo processo
While JA3->JA3_FILIAL == xFilial("JA3") .and.  ! JA3->(EOF())
	if JA3->JA3_TIPO == "1"
		if !Empty(cLocalCur)
			if ALLTRIM(JA3->JA3_CODLOC) == ALLTRIM(cLocalCur)
				AADD(aRet,{ALLTRIM(JA3->JA3_CODLOC),ALLTRIM(JA3->JA3_DESLOC) } )
			endif
		else
			AADD(aRet,{ALLTRIM(JA3->JA3_CODLOC),ALLTRIM(JA3->JA3_DESLOC) } )
		endif
	endif
	JA3->(dbskip())
End

// restaurar ambiente anterior
JA3->(dbSetOrder(nOrder))
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWINSCCUR  บAutor  ณWilker Valladares   บ Data ณ  08/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que retorna os cursos que nao seja para processo    บฑฑ
ฑฑบ          ณ seletivo ( por local )                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cLocal    - Codigo do Local                                บฑฑ
ฑฑบ          ณ cGrupo    - Codigo do Grupo                                บฑฑ
ฑฑบ          ณ cCursoPdr - Codigo do Curso Padrao                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

FUNCTION WINSCCUR(cLocalCur,cGrupo,cCursoPdr, lCurExt)
Local cQuery      := ""
Local aRet        := {}

Default cGrupo    := ""
Default cCursoPdr := ""

iif(!Empty(cCursoPdr), cCursoPdr:= "'"+StrTran( cCursoPdr, ",", "','")+"'", cCursoPdr:="")
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTodos os cursos vigentes (JAH), que nใo necessitam processo seletivo (JAH_PRCSEL='2'), ณ
//ณque estejam com o perํodo 01 (JAR) e com a data base compreendida                      ณ
//ณentre o perํodo de matrํcula (JAR_DATA1 e JAR_DATA2) .                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cQuery := "  SELECT DISTINCT JAH_CODIGO, JAH_TURNO, JAH_DESC "
cQuery += "   FROM "+ RetSqlName("JAH")+" JAH, "+RetSqlName("JAF")+" JAF "
cQuery += " WHERE "
cQuery += "    JAH_FILIAL  = "+ valtosql( xfilial("JAH") )


cQuery += " AND JAH_CODIGO  IN ( "
cQuery += " SELECT JAR_CODCUR "
cQuery += " FROM "+ RetSqlName("JAR")+" JAR, "+ RetSqlName("JBO")+" JBO "
cQuery += " WHERE JAR_FILIAL = "+ valtosql( xFilial("JAR") )
cQuery += " AND   JAR_PERLET = '01' "
cQuery += " AND   JAR_DTMAT1 <= " + valtosql( dtos(date()) )
cQuery += " AND   JAR_DTMAT2 >= " + valtosql( dtos(date()) )
cQuery += " AND   JAR.D_E_L_E_T_ <> '*' "
cQuery += " AND   JBO_FILIAL = " + valtosql( xFilial("JBO") )
cQuery += " AND   JBO_CODCUR = JAR_CODCUR "
cQuery += " AND   JBO_PERLET = '01' "
// somente as que possuirem vagas - sera feita outra validacao no momento do fechamento da inscricao ( transacional )
cQuery += " AND   JBO_LIVRE > 0 "
cQuery += " AND   JBO.D_E_L_E_T_ <> '*' "

cQuery += " ) "

cQuery += " AND JAH_PRCSEL = '2' "
cQuery += " AND JAH_UNIDAD = " + valtosql(cLocalCur)
if lCurExt
	cQuery += " AND JAH_GRUPO = '009'"
Elseif !Empty(cGrupo)
	cQuery += " AND JAH_GRUPO = "+ valtosql( cGrupo )
endif

if !Empty(cCursoPdr)
	cQuery += " AND JAH_CURSO IN ("+cCursoPdr+")"
endif  
cQuery += " AND JAH.D_E_L_E_T_ <> '*' "
cQuery += " AND JAF_FILIAL = " + valtosql( xFilial("JAF") )
cQuery += " AND JAF_COD = JAH_CURSO "
cQuery += " AND JAF_ATIVO = '1' "
cQuery += " AND JAF.D_E_L_E_T_ <> '*' "


OPEN QUERY cQuery ALIAS "CURSOS"


While ! CURSOS->(  Eof() )
	
	AADD(aRet,{ CURSOS->JAH_CODIGO, ALLTRIM(CURSOS->JAH_DESC), ALLTRIM( Tabela("F5",CURSOS->JAH_TURNO,.F.) ) })
	
	CURSOS->(dbskip())
End

CLOSE QUERY "CURSOS"
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWGRVINSC  บAutor  ณWilker Valladares   บ Data ณ  12/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que efetiva os dados do formulario para a tabela de บฑฑ
ฑฑบ          ณ alunos. Inscricoes OUTROS CURSOS                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ aDados - Dados do formulario de inscricao                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function WGRVINSC(aDados)
Local aRet          := {} // utilizado para o retorno para web ( uso web )
Local nX
Local nPos01,nPos02 := 0 // utilizado para a web
Local aCep          := {} // uso web
Local aCepPRF       := {} // uso web
Local nErro         := 0 // uso web

Local nPosCpo		:= 0  // utilizada pela funcao de gravacao - posicao de campos na base
Local nPosN1        := 0
Local nPosN2        := 0
Local nPosN3        := 0

Local nPNumRA       := aScan( aDados, { |x| Alltrim(x[1]) == "JA2_NUMRA"	} )
Local nPEnd		    := aScan( aDados, { |x| Alltrim(x[1]) == "JA2_END"	} )
Local nPEndPrf	    := aScan( aDados, { |x| Alltrim(x[1]) == "JA2_ENDPRF"} )
Local nPBai		    := aScan( aDados, { |x| Alltrim(x[1]) == "JA2_BAIRRO"} )
Local nPBaiPrf	    := aScan( aDados, { |x| Alltrim(x[1]) == "JA2_BAIPRF"} )

Local cNumRa        := if( nPNumRA	> 0, aDados[ nPNumRa ][ 2 ], "" )
Local cEnd		    := if( nPEnd	> 0, aDados[ nPEnd	 ][ 2 ], "" )
Local cEndPrf	    := if( nPEndPrf	> 0, aDados[ nPEndPrf ][ 2 ], "" )
Local cBai		    := if( nPBai	> 0, aDados[ nPBai	 ][ 2 ], "" )
Local cBaiPrf	    := if( nPBaiPrf	> 0, aDados[ nPBaiPrf ][ 2 ], "" )
Local bCep          := GetNewPar("MV_ACWCEP",.T.) // valida cep sim ou nao

Local nPosNRes      := 0 // posicao numero residencial
Local nPosNCom      := 0 // posicao numero comercial
Local cEnderecoTmp  := "" // usado no site
Local cBairroTmp    := "" // usado no site
Local cCidadeTmp    := "" // usado no site
Local cEstadoTmp    := "" // usado no site

Local cEndPrfTmp	:= "" // usado no site
Local cBaiPrfTmp	:= "" // usado no site
Local cCidPrfTmp	:= "" // usado no site
Local cEstPrfTmp	:= "" // usado no site

Local cCurso        := "" // codigo do curso inscricao
Local cLocalCur     := "" // codigo do local unidade
Local cTurno        := "" // codigo do turno
Local cTurma        := "" // codigo da turma
Local lAcheiTurma   := .F.
Local lReserva      := .F.

Local lGeraBol      := .F.
Local lGeraMat      := .F.
Local lBanco        := .F. 
Local lMatBol		:= .F. 
Local aRetBol       := {}
Local cRetBol       := ""
Local cKeySE1       := ""

Local cCodCli       := ""
Local cCodLoja      := ""
Local lAltera       := .F.

Local cCursoP       := "" // curso padrao
Local cCodVar       := ""
Local i
Local lGeraRA		:= ExistBlock("LIBINS01")
Local cNewRA		:= ""

nPosN3		:= aScan( aDados, { |x| Alltrim(x[1])=="JA2_CPF" } )
// DEFINICAO DA REGRA DO CEP - REFERENCIA WEBGALU()
// -------------------------------------------------------------------------------------------------
// -------------------------------------------------------------------------------------------------

if bCep
	
	nPos1		:= aScan( aDados, { |x| Alltrim(x[1])=="JA2_CEP" } )
	nPos2		:= aScan( aDados, { |x| Alltrim(x[1])=="JA2_CEPPRF" } )
	nPosN1		:= aScan( aDados, { |x| Alltrim(x[1])=="JA2_NUMEND" } )
	nPosN2		:= aScan( aDados, { |x| Alltrim(x[1])=="JA2_NUMPRF" } )
	nPosN3		:= aScan( aDados, { |x| Alltrim(x[1])=="JA2_CPF" } )
	
	
	// PRIMEIRA VERIFICACAO DE CEP..
	// VERIFICAR SE EXISTEM RESTRICOES PARA O NUMERO INFORMADO E O CEP DIGITADO
	// PARA VERIFICAR CEP ( <parametro cep>,6,lweb,numero a ser verificado )
	
	// numero residencia
	If nPosN1 > 0 .And. !Empty(aDados[nPos1][2])
		aCep	     	:= Cep(aDados[nPos1][2],6,.T.,aDados[nPosN1][2])
		
		if len(aCep) > 0
			
			// retornar para o site
			AADD(aRet,{STR0006,aCep[1]}) //"ERRO"
			
			Return aRet
			
		endif
		
	Endif
	
	// numero comercial
	If nPosN2 > 0 
	
		//Este CEP nใo ้ campo obrigat๓rio somente se for digitado devemos fazer a verifica็ใo
		if !Empty(aDados[nPos2][2])
			aCep	     	:= Cep(aDados[nPos2][2],6,.T.,aDados[nPosN2][2])
		
			if len(aCep) > 0
			
				// retornar para o site
				AADD(aRet,{STR0006,aCep[1]}) //"ERRO"
			
				Return aRet
			
			endif
		endif			
		
	Endif
	
	//Este CEP ้ obrigat๓rio na tela de inscri็ใo, por isso devemos validar
	If nPos1 > 0
		aCep	     	:= Cep(aDados[nPos1][2],5)
		If Empty(aCep[3])
			nErro := 1
		ELSE
			cEnderecoTmp	 := if( !Empty(aCEP[1]), aCEP[1], cEnd )
			cBairroTmp   	 := if( !Empty(cBai), cBai, aCEP[2] )
			cCidadeTmp  	 := aCEP[3]
			cEstadoTmp       := aCEP[4]
			
			// verifica se houve erro na digitacao do endereco
			if ( !Empty(aCEP[1]) .AND. Alltrim(cEnd) != alltrim(aCEP[1]) )
				nErro := 3
			endif
		ENDIF
	Endif
	
	If nPos2 > 0
		
		// se tiver cep ::: fazer verificacao
		if !Empty(aDados[nPos2][2])
			
			aCEPPrf	    := Cep(aDados[nPos2][2],5)
			If Empty(aCEPprf[3])
				nErro := 2
			Else
				cEndPrfTmp	:= if( !Empty(aCEPprf[1]), aCEPprf[1], cEndPrf )
				cBaiPrfTmp	:= if( !Empty(cBaiPrf), cBaiPrf, aCEPprf[2] )
				cCidPrfTmp	:= aCEPPrf[3]
				cEstPrfTmp	:= aCEPPrf[4]
				// verifica se houve erro na digitacao do endereco
				if ( !Empty(aCEPPrf[1]) .AND. Alltrim(cEndPrf) != alltrim(aCEPPrf[1]) )
					nErro := 3
				endif
			EndIf
			
		Endif
		
	Endif
	
Endif

If nErro >0
	if nErro > 0 .AND. nErro < 4
		cRet := Alltrim(aCep[5])+STR0001 //"Inconsist๊ncia : Erro no CEP - Informa็๕es do endere็o nใo confere com cep digitado"
	Else
		cRet := Alltrim(aCep[5])+STR0002 //"Dados Invแlidos "
	Endif
	
	// retornar para o site o c๓digo da inscricao e o boleto gerado
	AADD(aRet,{STR0006,cRet}) //"ERRO"
	Return aRet
Endif
// FIM DA REGRA DO CEP

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerificar qual eh o curso e o local da inscricaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPos1		:= aScan( aDados, { |x| Alltrim(x[1])=="CURSO" } )
nPos2		:= aScan( aDados, { |x| Alltrim(x[1])=="LOCAL" } )
nPos3		:= aScan( aDados, { |x| Alltrim(x[1])=="TURNO" } )


if nPos1 > 0
	cCurso := aDados[nPos1][2]
endif

if nPos2 > 0
	cLocalCur := aDados[nPos2][2]
endif

if nPos3 > 0
	cTurno := aDados[nPos3][2]
endif

cCurso := Padr(cCurso,TamSx3("JAR_CODCUR")[1])

dbselectarea("JAH")
dbsetorder(1)
if JAH->( dbseek(xFilial("JAH")+cCurso) )
	cCursoP    := JAH->JAH_CURSO
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ --- DOCUMENTACAO DE REFERENCIA ---    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ. Para cursos que tenham valor (JAH_VALOR = "1") e nos quais a matrํcula esteja atrelada ao pagamento (JB5_MATPAG = "1"),             ณ
//ณo site deverแ criar o aluno provis๓rio (JA2), o cliente (SA1) e gerar o boleto de matrํcula para este aluno (SE1)                     ณ
//ณutilizando a fun็ใo AC680Bolet(), que recebeu um novo parโmetro para tratar esta situa็ใo.                                            ณ
//ณ                                                                                                                                      ณ
//ณ. Para cursos que tenham valor (JAH_VALOR = "1") e nos quais a matrํcuna nใo esteja atrelada ao pagamento (JB5_MATPAG <> "1"),        ณ
//ณ o site deverแ criar o aluno provis๓rio (JA2), o cliente (SA1) e gerar o boleto de matrํcula para este aluno (SE1)                    ณ
//ณutilizando a fun็ใo AC680Bolet() e depois matricular o aluno no curso, utilizando a fun็ใo AC880Grava(), criada para este prop๓sito.  ณ
//ณ                                                                                                                                      ณ
//ณ. Para cursos que nใo t๊m valor (JAH_VALOR <> "1"), o site deverแ criar o aluno provis๓rio (JA2), o cliente (SA1) e depois matricular ณ
//ณo aluno no curso, utilizando a fun็ใo AC880Grava().                                                                                   ณ
//ณ                                                                                                                                      ณ
//ณ. Quando o aluno jแ for cadastrado no sistema e apenas se matricular num curso de extensใo,                                           ณ
//ณos mesmos procedimentos acima devem ser seguidos, mas sem a cria็ใo do aluno (JA2) e do cliente (SA1).                                ณ
//ณ                                                                                                                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


// SE o valor for igual a zero, nao precisa consultar tabela financeira X CURSO FINANCEIRO
dbselectarea("JAH")
dbsetorder(1)
if JAH->( dbseek(xFilial("JAH")+cCurso) )
	
	if JAH->JAH_VALOR == "1"
	
		dbselectarea("JB5")
		dbsetorder(1)
		JB5->( dbsetorder(1) )
		if JB5->( dbseek( xFilial("JB5")+cCurso ) )
		
			JCB->( dbSetOrder(2) )
			JCB->( dbSeek( xFilial("JCB")+JB5->JB5_CODFIN ) )

			if Empty( JCB->JCB_BANCO )
				lBanco := .F.
			else
				lBanco := .T.
			endif

			if JB5->JB5_MATPAG == "1"
				
				lGeraBol := .T.
				lGeraMat := .T.
				lMatBol	 := .T.
			else
				
				lGeraBol := .T.
				lGeraMat := .F.
				lMatBol	 := .T.
			endif
			
		else
			
			// retornar para o site
			
			AADD(aRet,{STR0006,STR0003}) //"ERRO" - //"Curso x Financeiro - Nใo encontrada a parcela. Inscri็ใo Abortada"
			
			Return aRet
			
		endif
			
	else // curso sem valor
		lGeraBol := .F.
		lGeraMat := .T.
		lMatBol	 := .T.
	endif
else
	// retornar para o site
	AADD(aRet,{STR0006,STR0004}) //"ERRO" - //"Nใo encontrado o Curso Vigente. Inscri็ใo Abortada."
	
	//abortar gravacao e voltar para o apw -- houve erro
	Return aRet
	
endif


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFaz a gravacao do JA2 - Cadastro de Candidatos ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

// Primeiro cria o numero da inscericao

if ! HttpSession->ves_altera
	
	// criar as variaveis de memoria para ser utilizadas dentro do acagera()
	if nPosN3 > 0
		Httpsession->web_cpf         := 	aDados[nPosN3][2]
	else
		Httpsession->web_cpf         := ""
	endif
	
	Httpsession->web_cpadrao     := cCursoP
	Httpsession->web_cvigente    := cCurso
	
	if Empty(Httpsession->web_cpf)
		// retornar para o site
		AADD(aRet,{STR0006,STR0005}) //"ERRO" - //"CPF nใo recebido"
		Return aRet
	endif
	
	dbSelectArea("JA2")
	dbSetOrder(2) 						//Ordena por CPF para localizar o RA aluno alterado, pois a interface WEB sempre solicita esta informacao
	if dbseek(xFilial("JA2")+Httpsession->web_cpf)
		cCodVar := JA2->JA2_NUMRA
	else
		cCodVar := Httpsession->web_cpf
	endif
else

	cCodVar := 	aDados[nPosN3][2]
	dbSelectArea("JA2")
	dbSetOrder(2) 						//Ordena por CPF para localizar o RA aluno alterado, pois a interface WEB sempre solicita esta informacao
	if dbseek(xFilial("JA2")+cCodVar)
		cCodVar := JA2->JA2_NUMRA
	endif
endif

if	Empty(cCodVar)
	
	// retornar para o site
	AADD(aRet,{STR0006,STR0005}) //"ERRO" - //"CPF nใo recebido !"
	
	//abortar gravacao e voltar para o apw -- houve erro
	Return aRet
	
endif

if lGeraRA
	dbSelectArea("JA2")
	dbSetOrder(2) 						//Ordena por CPF para localizar o RA aluno alterado, pois a interface WEB sempre solicita esta informacao
	if dbseek(xFilial("JA2")+cCodVar)
		HttpSession->ves_altera := .T.
		cCodVar := JA2->JA2_NUMRA
	else
		dbSetOrder(1) 						//Ordena por CPF para localizar o RA aluno alterado, pois a interface WEB sempre solicita esta informacao
		if dbseek(xFilial("JA2")+cCodVar)
			
			HttpSession->ves_altera := .T.
			cCodVar := JA2->JA2_NUMRA
		else
			//Em casos de inclusao gero um novo codigo para o RA do aluno
			cNewRa := ExecBlock("LIBINS01",.F.,.F.,{cCurso,aDados[nPosN3][2]})
			
			if Empty(cNewRa)
				
				lGeraRA := .F.
			else
				
				cCodVar := cNewRA
			endIf
		endif
	endif
else
	// verificar se eh uma alteracao mesmo
	if 	HttpSession->ves_altera
		// se for uma alteracao, mas aluno de graduacao, fazer a inclusao do registro por cpf
		if alltrim(cNumRa) != alltrim(cCodVar)
			HttpSession->ves_altera := .F.
		endif	
	endif
endif

// antes de iniciar a gravacao , faz uma s้rie de verifica็๕es ( vagas, grade de aula, matriculado, etc )
if lGeraMat
	cRetBol := AC880Grava( Padr( cCodVar, TamSX3("JA2_NUMRA")[1]), cCurso, , , .T. )
	if !Empty(cRetBol) 
 		AADD(aRet,{"ERRO",cRetBol})
 		Return aRet
	endif
endif

// -=-=-=-=-=-=-=-=-=-=-=- inicio do bloco de abertura de transacao -=-=-=-=-=-=-=-=-=-=-
BEGIN TRANSACTION
// -=-=-=-=-=-=-=-=-=-=-=- inicio do bloco de abertura de transacao -=-=-=-=-=-=-=-=-=-=-

dbSelectArea("JA2")
dbSetOrder(1)

// verifica se ja existe um ra cadastrado por cpf
if dbseek(xFilial("JA2")+cCodVar)
	HttpSession->ves_altera := .T.
endif


if 	HttpSession->ves_altera
	
	dbseek(xFilial("JA2")+cCodVar)
	
	cCodCli       := JA2->JA2_CLIENT
	cCodLoja      := JA2->JA2_LOJA
	
	RecLock("JA2",.F.)
	
	
else
	
	// verifica se ja nao existe uma ocorrencia com o mesmo ra
	
	
	RecLock("JA2",.T.)
	
	// Incluir candidato
	
	JA2->JA2_FILIAL 	:= xFilial("JA2")		// incluir codigo de inscricao do candidato
	JA2->JA2_NUMRA  	:= cCodVar		     	// nao existe no formulario os campos abaixo...fora do loop
	JA2->JA2_TIPCPF     := "1"                 //  proprio
	JA2->JA2_WPSS   := StrZero(Int(Randomize(0, 10^TamSx3("JA2_WPSS")[1])),TamSx3("JA2_WPSS")[1])
	
	JA2->JA2_STATUS     := "2"
	
endif

JA2->JA2_END	 	:= cEnderecoTmp
JA2->JA2_BAIRRO	 	:= cBairroTmp
JA2->JA2_CIDADE	 	:= cCidadeTmp
JA2->JA2_EST     	:= cEstadoTmp

JA2->JA2_ENDPRF	 	:= cEndPrfTmp
JA2->JA2_BAIPRF  	:= cBaiPrfTmp
JA2->JA2_CIDPRF  	:= cCidPrfTmp
JA2->JA2_ESTPRF	 	:= cEstPrfTmp
JA2->JA2_DATA	 	:= Date()

// efetivar os demais itens que estao vindo no formulario
// :: formulario ::

For nX := 1 To Len(aDados)
	nPosCpo := FieldPos(aDados[nX][1])
	If nPosCpo > 0
		FieldPut( nPosCpo , aDados[nX][2] )
	Endif
Next nX


JA2->( MsUnlock() )

If ExistBlock("ACMATEXT")
	ExecBlock( "ACMATEXT", .F., .F. )
Endif


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ-ฟ
//ณ Fazer a grava็ใo do SA1 - Cliente    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ-ู

dbSelectArea("SA1")
dbSetOrder(1)

if HttpSession->ves_altera
	if SA1->( dbseek(xFilial("SA1")+cCodCli+cCodLoja ) )
		RecLock("SA1",.F.)
	else
		cCodCli := GetSXENum("SA1","A1_COD")
	RecLock("SA1",.T.)
	

		SA1->( dbSetOrder(1) )
		while SA1->( dbSeek( xFilial("SA1")+cCodCli ) )
			cCodCli := GetSXENum("SA1","A1_COD")
			ConfirmSx8()
		end
		
		RecLock("SA1",.T.)
		SA1->A1_COD  	:= cCodCli
		SA1->A1_LOJA 	:= "01"
	endif
else
	cCodCli := GetSXENum("SA1","A1_COD")
	ConfirmSx8()

	SA1->( dbSetOrder(1) )
	while SA1->( dbSeek( xFilial("SA1")+cCodCli ) )
		cCodCli := GetSXENum("SA1","A1_COD")
		ConfirmSx8()
	end

	RecLock("SA1",.T.)	
	SA1->A1_COD  	:= cCodCli
	SA1->A1_LOJA 	:= "01"
endif 
SA1->A1_FILIAL		:= xFilial("SA1")
SA1->A1_NOME		:= JA2->JA2_NOME
SA1->A1_NREDUZ  	:= JA2->JA2_NOME
SA1->A1_PESSOA	 	:= "F"
SA1->A1_TIPO   		:= "F"
SA1->A1_END    		:=  JA2->JA2_END+", "+JA2->JA2_NUMEND
SA1->A1_MUN    		:=  JA2->JA2_CIDADE
SA1->A1_EST    		:=  JA2->JA2_EST
SA1->A1_BAIRRO 		:=  JA2->JA2_BAIRRO
SA1->A1_CEP    		:=  JA2->JA2_CEP
SA1->A1_TEL    		:=  JA2->JA2_FRESID
SA1->A1_ENDCOB 		:=  JA2->JA2_ENDCOB+", "+JA2->JA2_NUMCOB  
 
if HttpSession->ves_altera
SA1->A1_CGC    		:=  JA2->JA2_CPF
else
SA1->A1_CGC    		:=  Alltrim(cCodVar)
endif

SA1->A1_EMAIL  		:=  JA2->JA2_EMAIL
SA1->A1_RG     		:=  JA2->JA2_RG
SA1->A1_DTNASC 		:=  JA2->JA2_DTNASC
SA1->A1_BAIRROC		:=  JA2->JA2_BAICOB
SA1->A1_CEPC   		:=  JA2->JA2_CEPCOB
SA1->A1_MUNC   		:=  JA2->JA2_CIDCOB
SA1->A1_ESTC   		:=  JA2->JA2_ESTCOB
SA1->A1_NATUREZ		:=  &(GetMv("MV_ACNATMT")) 

if HttpSession->ves_altera
SA1->A1_NUMRA		:=  JA2->JA2_NUMRA
else 
SA1->A1_NUMRA		:=  Alltrim(cCodVar)
endif

SA1->( MsUnlock() )
if ! HttpSession->ves_altera
	// atualizar campo ja2
	JA2->JA2_CLIENT     := SA1->A1_COD
	JA2->JA2_LOJA       := SA1->A1_LOJA
endif
SA1->( MsUnlock() )   

dbselectarea("JAH")
dbsetorder(1)
JAH->( dbseek(xFilial("JAH")+cCurso) )
	
if JAH->JAH_VALOR == "2"   .And. JAH->JAH_GRUPO == "009"
	If AcaVerJAR(cCurso, "01", "", 1) 
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Grava um registro na Movimentacao de Reservas. ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbselectarea("JBM")
		dbsetorder(1)
		If JBM->( !dbseek(xFilial("JBM")+ cCodVar + "2" + cCurso + "01" ) )
	   
			JBM->(RecLock("JBM", .T.))
			JBM->JBM_FILIAL := xFilial("JBM")
			JBM->JBM_NUM    := GetSXENum("JBM", "JBM_NUM")
			JBM->JBM_TIPO   := "2"
			JBM->JBM_CODIDE := cCodVar
			JBM->JBM_DATA   := dDataBase
			JBM->JBM_CURSO  := cCurso
			JBM->JBM_PERLET := "01"
			JBM->JBM_HABILI := ""
			JBM->(MsUnLock())
			ConfirmSX8()
		Endif
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Grava um registro no Arquivo de Lista de Espera (JBB). ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		dbselectarea("JBB")
		dbsetorder(2)
		If JBB->( !dbseek(xFilial("JBB")+cCurso + cCodVar) )
		
			JBB->(RecLock("JBB", .T.))
			
			JBB->JBB_FILIAL := xFilial("JBB")
			JBB->JBB_NUMRA  := cCodVar
			JBB->JBB_CODCUR := cCurso
			JBB->JBB_SEQUEN := GetSXENum("JBB", "JBB_SEQUEN")
			JBB->JBB_DTINSC := dDataBase
			
			JBB->(MsUnLock())
			ConfirmSX8()
		Endif
	EndIf
Endif				

dbselectarea("JB5")
dbsetorder(1)
JB5->( dbsetorder(1) )
JB5->( dbseek( xFilial("JB5")+cCurso ) )

if JAH->JAH_VALOR == "1"   .And. JAH->JAH_GRUPO == "009" .And. JB5->JB5_MATPAG == '2'
	If AcaVerJAR(cCurso, "01", "", 1) 
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Grava um registro na Movimentacao de Reservas. ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbselectarea("JBM")
		dbsetorder(1)
		If JBM->( !dbseek(xFilial("JBM")+ cCodVar + "2" + cCurso + "01" ) )
	   
			JBM->(RecLock("JBM", .T.))
			JBM->JBM_FILIAL := xFilial("JBM")
			JBM->JBM_NUM    := GetSXENum("JBM", "JBM_NUM")
			JBM->JBM_TIPO   := "2"
			JBM->JBM_CODIDE := cCodVar
			JBM->JBM_DATA   := dDataBase
			JBM->JBM_CURSO  := cCurso
			JBM->JBM_PERLET := "01"
			JBM->JBM_HABILI := ""
			JBM->(MsUnLock())
			ConfirmSX8()
		Endif
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Grava um registro no Arquivo de Lista de Espera (JBB). ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		dbselectarea("JBB")
		dbsetorder(2)
		If JBB->( !dbseek(xFilial("JBB")+cCurso + cCodVar) )
		
			JBB->(RecLock("JBB", .T.))
			
			JBB->JBB_FILIAL := xFilial("JBB")
			JBB->JBB_NUMRA  := cCodVar
			JBB->JBB_CODCUR := cCurso
			JBB->JBB_SEQUEN := GetSXENum("JBB", "JBB_SEQUEN")
			JBB->JBB_DTINSC := dDataBase
			
			JBB->(MsUnLock())
			ConfirmSX8()
		Endif
	EndIf
Endif				

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ chamada de funcoes do erp que irao completar a operacao  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

HttpSession->CryptMat := nil
/*gera a matricula e agarda o pagamento do boleto para efetivar o aluno
lGeraBol := .T.
lGeraMat := .F.
lMatBol	 := .T.
Nใo cobra a matricula mas cobra valor ้ gerado o titulo e o aluno fica efetivo
lGeraBol := .T.
lGeraMat := .T.
lMatBol	 := .T.
nใo cobra valor e o aluno fica efetivo
lGeraBol := .F.
lGeraMat := .T.
lMatBol	 := .T.*/
			
If   JAH->JAH_GRUPO != "009"
	If lGeraBol .and. !lGeraMat .and. lMatBol
	
		AC880Grava( Padr( cCodVar, TamSX3("JA2_NUMRA")[1]), cCurso )
	elseIf lGeraBol .and. lGeraMat .and. lMatBol
	
		AC880Grava( Padr( cCodVar, TamSX3("JA2_NUMRA")[1]), cCurso,,,.T. )
	elseIf !lGeraBol .and. lGeraMat .and. lMatBol
	
		AC880Grava( Padr( cCodVar, TamSX3("JA2_NUMRA")[1]), cCurso,,,,.F. )
	Endif
Endif
if lGeraBol
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerificar se existe boleto em aberto, caso exista nao deixar gerar um novoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	lTemBol := Acverbex( JA2->JA2_NUMRA, cCurso )
	
	if ! lTemBol
  		aRetBol  := AC680Bolet( ,"010",JA2->JA2_NUMRA,JA2->JA2_NUMRA,cCurso,cCurso,1, , ,JAH->JAH_UNIDAD,JAH->JAH_UNIDAD, ,.T. ,.T.)
	else
		AADD(aRet,{STR0006,STR0013})
	endif
	
endif

if len(aRetBol) > 0
	for i := 1 to len(aRetBol)
		cKeySE1 := aRetBol[i]
		HttpSession->CryptMat := ACAWCrip(cKeySE1)
		if lBanco == .F.
			HttpSession->CryptMat := nil
		Endif	
	next i
endif

AADD(aRet,{cCodVar,cCurso,cLocalCur,cTurno})
// -=-=-=-=-=-=-=-=-=-=-=- inicio do bloco de fechamento de transacao -=-=-=-=-=-=-=-=-=-=-
END TRANSACTION

If empty(aRet)
	AADD(aRet,{STR0006,"*** "+STR0011+" "+Procname(0)+" ***"})   //"ERRO"   - "ERRO FATAL NA"
Endif

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEMAILINC  บAutor  ณWilker Valladares   บ Data ณ  12/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que efetiva os dados do formulario para a tabela de บฑฑ
ฑฑบ          ณ alunos. Inscricoes OUTROS CURSOS                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ aDados - Dados do formulario de inscricao                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function Emailinc(cRa,cCurso,cLocalCur,cTurno)
Local     cSmtp		  := ""
Local     cConta	  := ""
Local     cCorpo      := ""
Local     cSenha	  := ""
Local     cEmailFrom  := ""
Local     cEmailTo	  := ""
Local     cRet        := ""
Local     cBCC         := ""

Private   cTitulo	  := STR0012 + cRa //"CONFIRMAวรO DE PRษ INSCRIวรO - RA :"
Private   ctmp_ra     := cRa
Private   ctmp_curso  := cCurso
Private   ctmp_local  := cLocalCur
Private   ctmp_turno  := cTurno

// configuracao do email
// :::::::::::::::::::::::::::::::::::::::::::::::::::::::::
cSmtp      := GetMv("MV_RELSERV")
cConta     := GetMv("MV_RELACNT")
cSenha     := GetMv("MV_RELPSW")
cEmailfrom := GetMv("MV_RELACNT")

//*********************************************
//*	Corpo do E-mail                           *
//*********************************************
HTTPSetPart(.F.)

dbselectarea("JA2")
dbsetorder(1)

if JA2->(dbseek(xFilial("JA2")+cRa))
	
	cEmailTo   := ALLTRIM(JA2->JA2_EMAIL)
	cCorpo     := ExecInPage("ves_emin")
	
	HTTPSetPart(.T.)
	cRet := w_Envmail(cSmtp,cConta,cSenha,cEmailFrom,cEmailTo,cTitulo,cCorpo,,cBCC)
else
	cRet := "-10" // erro nao achou
endif
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcverbex  บAutor  ณWilker Valladares   บ Data ณ  27/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que verifica se existe boleto em aberto, para impe- บฑฑ
ฑฑบ          ณ dir a geracao de um novo boleto.                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cRa    - Numero do RA                                      บฑฑ
ฑฑบ          ณ cCurso - Codigo do Curso                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function Acverbex( cRa, cCurso )          
Local cQuery   := ""  
Local lRetorno := .F.
               
cQuery := "  SELECT COUNT(*) AS CONTA FROM "+RetSqlName("SE1") 
cQuery += "  WHERE E1_FILIAL = '" + xFilial("SE1") + "'"
cQuery += "  AND E1_NUMRA = '" + cRa + "'"
cQuery += "  AND E1_PREFIXO = 'MAT'  "
cQuery += "  AND E1_NRDOC like '" + cCurso +"%'"
cQuery += "  AND E1_SALDO > 0        "
cQuery += "  AND D_E_L_E_T_ = ' '    "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYSE1", .F., .F. )

if QRYSE1->CONTA > 0
   lRetorno := .T.
else
   lRetorno := .F.
endif

QRYSE1->( dbclosearea() )

Return lRetorno
